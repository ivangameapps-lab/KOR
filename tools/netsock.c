/* Сеть KOR: TCP-клиент для Windows (Winsock2).
 *
 * Из этого файла генерируется src/netsock.windows.ll (tools/gen-netsock.ps1),
 * который встраивается в компилятор. Для Linux пока заглушка в runtime.rs.
 *
 * Ошибки не роняют программу: функции возвращают 0 / -1 / пустую строку,
 * а текст последней ошибки отдаёт kor_tcp_error().
 */

#include <winsock2.h>
#include <ws2tcpip.h>
#include <string.h>

typedef struct KorStr {
    char *data;
    long long len;
    long long cap;
    long long rc;
} KorStr;

extern void *kor_str_new(void *data, long long len);

static int kor_net_started = 0;
static char kor_net_error[256] = "no network calls yet";

/* Без printf-семейства: только копирование текста ошибки. */
static void kor_net_set_error(const char *prefix, int code) {
    int index = 0;
    (void)code;
    while (prefix[index] != 0 && index < 200) {
        kor_net_error[index] = prefix[index];
        index += 1;
    }
    kor_net_error[index] = 0;
}

/* Подключение к IPv4-адресу: возвращает сокет или 0. */
long long kor_tcp_connect(void *host_handle, long long port) {
    KorStr *host = (KorStr *)host_handle;

    if (!kor_net_started) {
        WSADATA data;
        if (WSAStartup(0x0202, &data) != 0) {
            kor_net_set_error("WSAStartup failed", WSAGetLastError());
            return 0;
        }
        kor_net_started = 1;
    }

    struct sockaddr_in address;
    memset(&address, 0, sizeof address);
    address.sin_family = AF_INET;
    address.sin_port = htons((unsigned short)port);

    /* Сначала пробуем IP, иначе разрешаем имя через DNS. */
    if (inet_pton(AF_INET, host->data, &address.sin_addr) != 1) {
        struct addrinfo hints;
        struct addrinfo *result = 0;
        memset(&hints, 0, sizeof hints);
        hints.ai_family = AF_INET;
        hints.ai_socktype = SOCK_STREAM;
        hints.ai_protocol = IPPROTO_TCP;
        if (getaddrinfo(host->data, 0, &hints, &result) != 0 || result == 0) {
            kor_net_set_error("DNS lookup failed", WSAGetLastError());
            return 0;
        }
        struct sockaddr_in *resolved = (struct sockaddr_in *)result->ai_addr;
        address.sin_addr = resolved->sin_addr;
        freeaddrinfo(result);
    }

    SOCKET handle = socket(AF_INET, SOCK_STREAM, IPPROTO_TCP);
    if (handle == INVALID_SOCKET) {
        kor_net_set_error("socket() failed", WSAGetLastError());
        return 0;
    }
    if (connect(handle, (struct sockaddr *)&address, (int)sizeof address) != 0) {
        kor_net_set_error("connect() failed", WSAGetLastError());
        closesocket(handle);
        return 0;
    }
    return (long long)handle;
}

/* Отправка строки: число отправленных байт или -1. */
long long kor_tcp_send(long long handle, void *text_handle) {
    KorStr *text = (KorStr *)text_handle;
    int sent = send((SOCKET)handle, text->data, (int)text->len, 0);
    if (sent == SOCKET_ERROR) {
        kor_net_set_error("send() failed", WSAGetLastError());
        return -1;
    }
    return (long long)sent;
}

/* Чтение до max байт: строка (возможно пустая). */
void *kor_tcp_recv(long long handle, long long max_bytes) {
    static char buffer[65536];
    int limit = (int)(max_bytes <= 0 ? 4096 : max_bytes);
    if (limit > (int)sizeof buffer) {
        limit = (int)sizeof buffer;
    }
    int got = recv((SOCKET)handle, buffer, limit, 0);
    if (got <= 0) {
        if (got < 0) {
            kor_net_set_error("recv() failed", WSAGetLastError());
        }
        return kor_str_new(buffer, 0);
    }
    return kor_str_new(buffer, (long long)got);
}

/* Открывает слушающий сокет на порту: возвращает handle или 0. */
long long kor_tcp_listen(long long port) {
    if (!kor_net_started) {
        WSADATA data;
        if (WSAStartup(0x0202, &data) != 0) {
            kor_net_set_error("WSAStartup failed", WSAGetLastError());
            return 0;
        }
        kor_net_started = 1;
    }

    SOCKET handle = socket(AF_INET, SOCK_STREAM, IPPROTO_TCP);
    if (handle == INVALID_SOCKET) {
        kor_net_set_error("socket() failed", WSAGetLastError());
        return 0;
    }

    BOOL reuse = 1;
    setsockopt(handle, SOL_SOCKET, SO_REUSEADDR, (const char *)&reuse, sizeof reuse);

    struct sockaddr_in address;
    memset(&address, 0, sizeof address);
    address.sin_family = AF_INET;
    address.sin_addr.s_addr = htonl(0);
    address.sin_port = htons((unsigned short)port);
    if (bind(handle, (struct sockaddr *)&address, (int)sizeof address) != 0) {
        kor_net_set_error("bind() failed", WSAGetLastError());
        closesocket(handle);
        return 0;
    }
    if (listen(handle, 16) != 0) {
        kor_net_set_error("listen() failed", WSAGetLastError());
        closesocket(handle);
        return 0;
    }
    return (long long)handle;
}

/* Ждёт клиента и возвращает сокет или 0. */
long long kor_tcp_accept(long long listener) {
    struct sockaddr_in address;
    int length = (int)sizeof address;
    SOCKET client = accept((SOCKET)listener, (struct sockaddr *)&address, &length);
    if (client == INVALID_SOCKET) {
        kor_net_set_error("accept() failed", WSAGetLastError());
        return 0;
    }
    return (long long)client;
}

/* Таймаут приёма/передачи в миллисекундах: 1 — получилось, 0 — нет. */
long long kor_tcp_set_timeout(long long handle, long long millis) {
    DWORD value = (DWORD)(millis < 0 ? 0 : millis);
    if (setsockopt((SOCKET)handle, SOL_SOCKET, SO_RCVTIMEO, (const char *)&value, sizeof value) != 0) {
        kor_net_set_error("setsockopt(SO_RCVTIMEO) failed", WSAGetLastError());
        return 0;
    }
    if (setsockopt((SOCKET)handle, SOL_SOCKET, SO_SNDTIMEO, (const char *)&value, sizeof value) != 0) {
        kor_net_set_error("setsockopt(SO_SNDTIMEO) failed", WSAGetLastError());
        return 0;
    }
    return 1;
}

/* Быстрый режим: отправка и приём сырых байтов без строк. */
long long kor_tcp_send_bytes(long long handle, void *buffer, long long count) {
    if (count <= 0) {
        return 0;
    }
    int sent = send((SOCKET)handle, (const char *)buffer, (int)count, 0);
    if (sent == SOCKET_ERROR) {
        kor_net_set_error("send() failed", WSAGetLastError());
        return -1;
    }
    return (long long)sent;
}

long long kor_tcp_recv_bytes(long long handle, void *buffer, long long capacity) {
    if (capacity <= 0) {
        return 0;
    }
    int got = recv((SOCKET)handle, (char *)buffer, (int)capacity, 0);
    if (got == SOCKET_ERROR) {
        kor_net_set_error("recv() failed", WSAGetLastError());
        return -1;
    }
    return (long long)got;
}

/* TCP_NODELAY: не копить мелкие пакеты. */
long long kor_tcp_set_nodelay(long long handle) {
    BOOL value = 1;
    if (setsockopt((SOCKET)handle, IPPROTO_TCP, TCP_NODELAY, (const char *)&value, sizeof value) != 0) {
        kor_net_set_error("setsockopt(TCP_NODELAY) failed", WSAGetLastError());
        return 0;
    }
    return 1;
}

/* Размеры буферов приёма и передачи. */
long long kor_tcp_set_buffer(long long handle, long long receive_size, long long send_size) {
    int receive_value = (int)receive_size;
    int send_value = (int)send_size;
    if (receive_value > 0) {
        setsockopt((SOCKET)handle, SOL_SOCKET, SO_RCVBUF, (const char *)&receive_value, sizeof receive_value);
    }
    if (send_value > 0) {
        setsockopt((SOCKET)handle, SOL_SOCKET, SO_SNDBUF, (const char *)&send_value, sizeof send_value);
    }
    return 1;
}

void kor_tcp_close(long long handle) {
    closesocket((SOCKET)handle);
}

/* Текст последней ошибки сети. */
void *kor_tcp_error(void) {
    return kor_str_new(kor_net_error, (long long)strlen(kor_net_error));
}
