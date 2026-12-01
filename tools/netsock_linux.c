/* Сеть KOR для Linux (BSD-сокеты).
 *
 * Компилируется без заголовков: все структуры и константы объявлены вручную,
 * чтобы IR можно было собрать на Windows-машине (Linux-заголовков тут нет).
 *
 * Из этого файла генерируется src/netsock.linux.ll (tools/gen-linux.ps1).
 */

typedef unsigned long long kor_size;

typedef struct KorStr {
    char *data;
    long long len;
    long long cap;
    long long rc;
} KorStr;

extern void *kor_str_new(void *data, long long len);

extern int socket(int domain, int type, int protocol);
extern int connect(int fd, const void *address, unsigned int length);
extern long long send(int fd, const void *buffer, kor_size length, int flags);
extern long long recv(int fd, void *buffer, kor_size length, int flags);
extern int bind(int fd, const void *address, unsigned int length);
extern int listen(int fd, int backlog);
extern int accept(int fd, void *address, void *length);
extern int close(int fd);
extern int inet_pton(int family, const char *text, void *address);
extern unsigned short htons(unsigned short port);

#define KOR_AF_INET 2
#define KOR_SOCK_STREAM 1
#define KOR_IPPROTO_TCP 6

struct kor_sockaddr_in {
    unsigned short family;
    unsigned short port;
    unsigned int address;
    unsigned char padding[8];
};

static char kor_net_error[256] = "no network calls yet";

static void kor_net_set_error(const char *prefix) {
    int index = 0;
    while (prefix[index] != 0 && index < 200) {
        kor_net_error[index] = prefix[index];
        index += 1;
    }
    kor_net_error[index] = 0;
}

long long kor_tcp_connect(void *host_handle, long long port) {
    KorStr *host = (KorStr *)host_handle;

    struct kor_sockaddr_in address;
    for (kor_size index = 0; index < sizeof address; index += 1) {
        ((char *)&address)[index] = 0;
    }
    address.family = KOR_AF_INET;
    address.port = htons((unsigned short)port);

    if (inet_pton(KOR_AF_INET, host->data, &address.address) != 1) {
        kor_net_set_error("bad IPv4 address");
        return 0;
    }

    int fd = socket(KOR_AF_INET, KOR_SOCK_STREAM, KOR_IPPROTO_TCP);
    if (fd < 0) {
        kor_net_set_error("socket() failed");
        return 0;
    }
    if (connect(fd, &address, (unsigned int)sizeof address) != 0) {
        kor_net_set_error("connect() failed");
        close(fd);
        return 0;
    }
    return (long long)fd;
}

long long kor_tcp_send(long long handle, void *text_handle) {
    KorStr *text = (KorStr *)text_handle;
    long long sent = send((int)handle, text->data, (kor_size)text->len, 0);
    if (sent < 0) {
        kor_net_set_error("send() failed");
        return -1;
    }
    return sent;
}

void *kor_tcp_recv(long long handle, long long max_bytes) {
    static char buffer[65536];
    int limit = (int)(max_bytes <= 0 ? 4096 : max_bytes);
    if (limit > (int)sizeof buffer) {
        limit = (int)sizeof buffer;
    }
    long long got = recv((int)handle, buffer, (kor_size)limit, 0);
    if (got <= 0) {
        if (got < 0) {
            kor_net_set_error("recv() failed");
        }
        return kor_str_new(buffer, 0);
    }
    return kor_str_new(buffer, got);
}

long long kor_tcp_listen(long long port) {
    int fd = socket(KOR_AF_INET, KOR_SOCK_STREAM, KOR_IPPROTO_TCP);
    if (fd < 0) {
        kor_net_set_error("socket() failed");
        return 0;
    }

    int reuse = 1;
    extern int setsockopt(int fd, int level, int name, const void *value, unsigned int length);
    setsockopt(fd, 1, 2, &reuse, (unsigned int)sizeof reuse);

    struct kor_sockaddr_in address;
    for (kor_size index = 0; index < sizeof address; index += 1) {
        ((char *)&address)[index] = 0;
    }
    address.family = KOR_AF_INET;
    address.port = htons((unsigned short)port);

    if (bind(fd, &address, (unsigned int)sizeof address) != 0) {
        kor_net_set_error("bind() failed");
        close(fd);
        return 0;
    }
    if (listen(fd, 16) != 0) {
        kor_net_set_error("listen() failed");
        close(fd);
        return 0;
    }
    return (long long)fd;
}

long long kor_tcp_accept(long long listener) {
    int client = accept((int)listener, 0, 0);
    if (client < 0) {
        kor_net_set_error("accept() failed");
        return 0;
    }
    return (long long)client;
}

/* Таймаут приёма/передачи в миллисекундах: 1 — получилось, 0 — нет. */
long long kor_tcp_set_timeout(long long handle, long long millis) {
    struct kor_timeval {
        long long seconds;
        long long microseconds;
    };
    struct kor_timeval value;
    value.seconds = millis / 1000;
    value.microseconds = (millis % 1000) * 1000;

    extern int setsockopt(int fd, int level, int name, const void *value, unsigned int length);
    if (setsockopt((int)handle, 1, 20, &value, (unsigned int)sizeof value) != 0) {
        kor_net_set_error("setsockopt(SO_RCVTIMEO) failed");
        return 0;
    }
    if (setsockopt((int)handle, 1, 21, &value, (unsigned int)sizeof value) != 0) {
        kor_net_set_error("setsockopt(SO_SNDTIMEO) failed");
        return 0;
    }
    return 1;
}

long long kor_tcp_send_bytes(long long handle, void *buffer, long long count) {
    if (count <= 0) {
        return 0;
    }
    long long sent = send((int)handle, buffer, (kor_size)count, 0);
    if (sent < 0) {
        kor_net_set_error("send() failed");
        return -1;
    }
    return sent;
}

long long kor_tcp_recv_bytes(long long handle, void *buffer, long long capacity) {
    if (capacity <= 0) {
        return 0;
    }
    long long got = recv((int)handle, buffer, (kor_size)capacity, 0);
    if (got < 0) {
        kor_net_set_error("recv() failed");
        return -1;
    }
    return got;
}

long long kor_tcp_set_nodelay(long long handle) {
    int value = 1;
    extern int setsockopt(int fd, int level, int name, const void *value, unsigned int length);
    if (setsockopt((int)handle, 6, 1, &value, (unsigned int)sizeof value) != 0) {
        kor_net_set_error("setsockopt(TCP_NODELAY) failed");
        return 0;
    }
    return 1;
}

long long kor_tcp_set_buffer(long long handle, long long receive_size, long long send_size) {
    int receive_value = (int)receive_size;
    int send_value = (int)send_size;
    extern int setsockopt(int fd, int level, int name, const void *value, unsigned int length);
    if (receive_value > 0) {
        setsockopt((int)handle, 1, 8, &receive_value, (unsigned int)sizeof receive_value);
    }
    if (send_value > 0) {
        setsockopt((int)handle, 1, 7, &send_value, (unsigned int)sizeof send_value);
    }
    return 1;
}

void kor_tcp_close(long long handle) {
    close((int)handle);
}

void *kor_tcp_error(void) {
    long long length = 0;
    while (kor_net_error[length] != 0) {
        length += 1;
    }
    return kor_str_new(kor_net_error, length);
}
