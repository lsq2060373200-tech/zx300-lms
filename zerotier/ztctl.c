/* SPDX-License-Identifier: MIT. Root-only manual ZeroTier start/stop helper for ZX300A. */
#define _GNU_SOURCE
#include <arpa/inet.h>
#include <ctype.h>
#include <errno.h>
#include <fcntl.h>
#include <netinet/in.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

#define BASE "/system/vendor/rockbox-zx300/zerotier"
#define ZT_BIN BASE "/zerotier-one"
#define ZT_CLI BASE "/zerotier-cli"
#define DATA "/data/zerotier-one"
#define PIDFILE DATA "/zerotier-one.pid"
#define NETWORK "d2f9778bf02036c8"
#define CTL_PORT 18090
#define CTL_LOG "/tmp/zerotier-ctl.log"

static int read_pid(void)
{
    FILE *f = fopen(PIDFILE, "r");
    int pid = 0;
    if (!f) return 0;
    if (fscanf(f, "%d", &pid) != 1) pid = 0;
    fclose(f);
    return pid > 1 ? pid : 0;
}

static int daemon_running(void)
{
    int pid = read_pid();
    return pid > 1 && kill(pid, 0) == 0;
}

static void ensure_tun(void)
{
    struct stat st;
    if (stat("/dev/net/tun", &st) == 0) return;
    mkdir("/dev/net", 0755);
    if (stat("/dev/tun", &st) == 0) {
        if (symlink("/dev/tun", "/dev/net/tun") != 0 && errno != EEXIST) {
            int fd = open("/dev/net/tun", O_CREAT | O_RDWR, 0600);
            if (fd >= 0) close(fd);
        }
    }
}

static int run_cli(const char *args, char *out, size_t cap)
{
    char cmd[512];
    if (out && cap) out[0] = 0;
    snprintf(cmd, sizeof cmd,
             "PATH=/system/xbin:/system/bin:%s %s -D%s %s 2>/dev/null",
             BASE, ZT_CLI, DATA, args);
    FILE *f = popen(cmd, "r");
    if (!f) return -1;
    if (out && cap) {
        size_t used = 0;
        while (used + 1 < cap) {
            int c = fgetc(f);
            if (c == EOF) break;
            out[used++] = (char)c;
        }
        out[used] = 0;
    }
    return pclose(f);
}

static int wait_for_daemon(void)
{
    char buf[256];
    for (int i = 0; i < 40; i++) {
        int rc = run_cli("info", buf, sizeof buf);
        if (rc == 0 && strstr(buf, "200 info ")) return 1;
        usleep(100000);
    }
    return 0;
}

static void start_daemon(void)
{
    ensure_tun();
    if (daemon_running()) return;
    pid_t p = fork();
    if (p == 0) {
        setsid();
        int in = open("/dev/null", O_RDONLY);
        int log = open("/tmp/zerotier-one.log", O_WRONLY | O_CREAT | O_APPEND, 0644);
        if (in >= 0) { dup2(in, STDIN_FILENO); if (in > 2) close(in); }
        if (log >= 0) {
            dup2(log, STDOUT_FILENO);
            dup2(log, STDERR_FILENO);
            if (log > 2) close(log);
        }
        execl(ZT_BIN, "zerotier-one", "-U", "-d", DATA, (char *)NULL);
        _exit(127);
    }
    if (p > 0) waitpid(p, NULL, 0);
    if (wait_for_daemon()) {
        char args[128];
        snprintf(args, sizeof args, "join %s", NETWORK);
        run_cli(args, NULL, 0);
        snprintf(args, sizeof args, "set %s allowDefault=0", NETWORK);
        run_cli(args, NULL, 0);
    }
}

static void stop_daemon(void)
{
    int pid = read_pid();
    if (pid <= 1) return;
    kill(pid, SIGTERM);
    for (int i = 0; i < 30; i++) {
        if (kill(pid, 0) != 0) break;
        usleep(100000);
    }
    if (kill(pid, 0) == 0) kill(pid, SIGKILL);
}

static int token_has_mac(const char *s)
{
    int colons = 0;
    size_t n = strlen(s);
    if (n != 17) return 0;
    for (size_t i = 0; i < n; i++) {
        if (s[i] == ':') { colons++; continue; }
        if (!isxdigit((unsigned char)s[i])) return 0;
    }
    return colons == 5;
}

static void collect_status(char *body, size_t cap)
{
    char info[256], nets[4096];
    int running = daemon_running();
    int online = 0, joined = 0;
    char ip[64] = "", netstatus[64] = "", err[128] = "";
    char *save = NULL;

    if (!running) {
        snprintf(body, cap, "running=0\nonline=0\njoined=0\nnetwork=%s\nip=\nerror=\n", NETWORK);
        return;
    }
    if (run_cli("info", info, sizeof info) != 0 || !strstr(info, "200 info ")) {
        snprintf(err, sizeof err, "info unavailable");
    } else {
        /* 200 info <node> <version> ONLINE|OFFLINE */
        char *tok = strtok_r(info, " \r\n", &save);
        int field = 0;
        while (tok) {
            field++;
            if (field == 5 && strcmp(tok, "ONLINE") == 0) online = 1;
            tok = strtok_r(NULL, " \r\n", &save);
        }
    }
    if (run_cli("listnetworks", nets, sizeof nets) == 0) {
        char *line = strtok_r(nets, "\n", &save);
        while (line) {
            if (strstr(line, NETWORK)) {
                char copy[1024];
                strncpy(copy, line, sizeof copy - 1);
                copy[sizeof copy - 1] = 0;
                char *save2 = NULL, *tok = strtok_r(copy, " \t\r", &save2);
                int seen_nwid = 0, seen_mac = 0, after_mac = 0;
                char *field[8] = {0};
                while (tok) {
                    if (strcmp(tok, NETWORK) == 0) seen_nwid = 1;
                    else if (seen_nwid) {
                        if (!seen_mac) {
                            if (token_has_mac(tok)) { seen_mac = 1; after_mac = 0; }
                        } else {
                            if (after_mac < 8) field[after_mac++] = tok;
                        }
                    }
                    tok = strtok_r(NULL, " \t\r", &save2);
                }
                if (seen_mac && after_mac >= 4) {
                    joined = 1;
                    snprintf(netstatus, sizeof netstatus, "%s", field[0]);
                    char *isave = NULL, *ipart = strtok_r(field[3], ",", &isave);
                    char *first_ip = NULL;
                    while (ipart) {
                        if (!first_ip) first_ip = ipart;
                        if (strchr(ipart, '.') && strchr(ipart, '/')) {
                            char *slash = strchr(ipart, '/');
                            *slash = 0;
                            snprintf(ip, sizeof ip, "%s", ipart);
                            break;
                        }
                        ipart = strtok_r(NULL, ",", &isave);
                    }
                    if (!ip[0] && first_ip) {
                        char *slash = strchr(first_ip, '/');
                        if (slash) *slash = 0;
                        snprintf(ip, sizeof ip, "%s", first_ip);
                    }
                } else {
                    joined = 1;
                }
                break;
            }
            line = strtok_r(NULL, "\n", &save);
        }
    }
    snprintf(body, cap,
             "running=1\nonline=%d\njoined=%d\nnetwork=%s\nstatus=%s\nip=%s\nerror=%s\n",
             online, joined, NETWORK, netstatus, ip, err);
}

static void send_all(int fd, const char *p, size_t n)
{
    while (n > 0) {
        ssize_t w = write(fd, p, n);
        if (w <= 0) break;
        p += w;
        n -= (size_t)w;
    }
}

static void reply(int fd, int code, const char *body)
{
    char hdr[256], *out;
    int n = snprintf(hdr, sizeof hdr,
                     "HTTP/1.0 %d %s\r\nContent-Type: text/plain; charset=utf-8\r\n"
                     "Content-Length: %zu\r\nConnection: close\r\n\r\n",
                     code, code == 200 ? "OK" : "Error", strlen(body));
    send_all(fd, hdr, (size_t)n);
    size_t blen = strlen(body);
    out = malloc(blen + 1);
    if (out) {
        memcpy(out, body, blen + 1);
        send_all(fd, out, blen);
        free(out);
    } else {
        send_all(fd, body, blen);
    }
}

static void handle_client(int cfd)
{
    char req[2048], method[16], path[256];
    ssize_t n = read(cfd, req, sizeof req - 1);
    if (n <= 0) { close(cfd); return; }
    req[n] = 0;
    if (sscanf(req, "%15s %255s", method, path) != 2) {
        reply(cfd, 400, "bad request\n");
        close(cfd);
        return;
    }
    char body[8192];
    if (strcmp(path, "/start") == 0) {
        start_daemon();
        collect_status(body, sizeof body);
        reply(cfd, 200, body);
    } else if (strcmp(path, "/stop") == 0) {
        stop_daemon();
        collect_status(body, sizeof body);
        reply(cfd, 200, body);
    } else if (strcmp(path, "/status") == 0) {
        collect_status(body, sizeof body);
        reply(cfd, 200, body);
    } else {
        reply(cfd, 404, "not found\n");
    }
    close(cfd);
}

int main(void)
{
    signal(SIGPIPE, SIG_IGN);
    struct sockaddr_in a;
    int s = socket(AF_INET, SOCK_STREAM, 0);
    if (s < 0) return 1;
    int one = 1;
    setsockopt(s, SOL_SOCKET, SO_REUSEADDR, &one, sizeof one);
    memset(&a, 0, sizeof a);
    a.sin_family = AF_INET;
    a.sin_port = htons(CTL_PORT);
    a.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
    if (bind(s, (struct sockaddr *)&a, sizeof a) != 0 || listen(s, 8) != 0) {
        perror("bind/listen");
        close(s);
        return 2;
    }
    for (;;) {
        int c = accept(s, NULL, NULL);
        if (c < 0) {
            if (errno == EINTR) continue;
            break;
        }
        handle_client(c);
    }
    close(s);
    return 0;
}
