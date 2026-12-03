; ===== Сеть KOR: TCP-клиент (Windows, Winsock2) =====
; Сгенерировано из tools/netsock.c командой tools/gen-netsock.ps1.
; Править нужно netsock.c, а этот файл — пересобрать.


%struct.WSAData = type { i16, i16, i16, i16, ptr, [257 x i8], [129 x i8] }
%struct.sockaddr_in = type { i16, i16, %struct.in_addr, [8 x i8] }
%struct.in_addr = type { %union.anon }
%union.anon = type { i32 }
%struct.addrinfo = type { i32, i32, i32, i32, i64, ptr, ptr, ptr }

@kor_net_started = internal unnamed_addr global i1 false, align 4
@kor_tcp_recv.buffer = internal global [65536 x i8] zeroinitializer, align 16
@kor_net_error = internal global [256 x i8] c"no network calls yet\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 16

; Function Attrs: nounwind uwtable
define dso_local range(i64 0, -1) i64 @kor_tcp_connect(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr uwtable {
  %3 = alloca %struct.WSAData, align 8
  %4 = alloca %struct.sockaddr_in, align 4
  %5 = alloca %struct.addrinfo, align 8
  %6 = alloca ptr, align 8
  %7 = load i1, ptr @kor_net_started, align 4
  br i1 %7, label %14, label %8

8:                                                ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  %9 = call i32 @WSAStartup(i16 noundef 514, ptr noundef nonnull %3)
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %13, label %11

11:                                               ; preds = %8
  %12 = call i32 @WSAGetLastError()
  store <16 x i8> <i8 87, i8 83, i8 65, i8 83, i8 116, i8 97, i8 114, i8 116, i8 117, i8 112, i8 32, i8 102, i8 97, i8 105, i8 108, i8 101>, ptr @kor_net_error, align 16
  store i8 100, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 16), align 16
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 17), align 1
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  br label %53

13:                                               ; preds = %8
  store i1 true, ptr @kor_net_started, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  br label %14

14:                                               ; preds = %13, %2
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
  %15 = getelementptr inbounds nuw i8, ptr %4, i64 4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %15, i8 0, i64 12, i1 false)
  store i16 2, ptr %4, align 4
  %16 = trunc i64 %1 to i16
  %17 = call i16 @htons(i16 noundef %16)
  %18 = getelementptr inbounds nuw i8, ptr %4, i64 2
  store i16 %17, ptr %18, align 2
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %20 = load ptr, ptr %0, align 8
  %21 = call i32 @inet_pton(i32 noundef 2, ptr noundef %20, ptr noundef nonnull %19)
  %22 = icmp eq i32 %21, 1
  br i1 %22, label %40, label %23

23:                                               ; preds = %14
  call void @llvm.lifetime.start.p0(ptr nonnull %5)
  call void @llvm.lifetime.start.p0(ptr nonnull %6)
  store ptr null, ptr %6, align 8
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(48) %5, i8 0, i64 48, i1 false)
  %24 = getelementptr inbounds nuw i8, ptr %5, i64 4
  store i32 2, ptr %24, align 4
  %25 = getelementptr inbounds nuw i8, ptr %5, i64 8
  store i32 1, ptr %25, align 8
  %26 = getelementptr inbounds nuw i8, ptr %5, i64 12
  store i32 6, ptr %26, align 4
  %27 = load ptr, ptr %0, align 8
  %28 = call i32 @getaddrinfo(ptr noundef %27, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %6)
  %29 = icmp eq i32 %28, 0
  %30 = load ptr, ptr %6, align 8
  %31 = icmp ne ptr %30, null
  %32 = select i1 %29, i1 %31, i1 false
  br i1 %32, label %35, label %33

33:                                               ; preds = %23
  %34 = call i32 @WSAGetLastError()
  store <16 x i8> <i8 68, i8 78, i8 83, i8 32, i8 108, i8 111, i8 111, i8 107, i8 117, i8 112, i8 32, i8 102, i8 97, i8 105, i8 108, i8 101>, ptr @kor_net_error, align 16
  store i8 100, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 16), align 16
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 17), align 1
  call void @llvm.lifetime.end.p0(ptr nonnull %6)
  call void @llvm.lifetime.end.p0(ptr nonnull %5)
  br label %51

35:                                               ; preds = %23
  %36 = getelementptr inbounds nuw i8, ptr %30, i64 32
  %37 = load ptr, ptr %36, align 8
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 4
  %39 = load i32, ptr %38, align 4
  store i32 %39, ptr %19, align 4
  call void @freeaddrinfo(ptr noundef nonnull %30)
  call void @llvm.lifetime.end.p0(ptr nonnull %6)
  call void @llvm.lifetime.end.p0(ptr nonnull %5)
  br label %40

40:                                               ; preds = %35, %14
  %41 = call i64 @socket(i32 noundef 2, i32 noundef 1, i32 noundef 6)
  %42 = icmp eq i64 %41, -1
  br i1 %42, label %43, label %45

43:                                               ; preds = %40
  %44 = call i32 @WSAGetLastError()
  store <16 x i8> <i8 115, i8 111, i8 99, i8 107, i8 101, i8 116, i8 40, i8 41, i8 32, i8 102, i8 97, i8 105, i8 108, i8 101, i8 100, i8 0>, ptr @kor_net_error, align 16
  br label %51

45:                                               ; preds = %40
  %46 = call i32 @connect(i64 noundef %41, ptr noundef nonnull %4, i32 noundef 16)
  %47 = icmp eq i32 %46, 0
  br i1 %47, label %51, label %48

48:                                               ; preds = %45
  %49 = call i32 @WSAGetLastError()
  store <16 x i8> <i8 99, i8 111, i8 110, i8 110, i8 101, i8 99, i8 116, i8 40, i8 41, i8 32, i8 102, i8 97, i8 105, i8 108, i8 101, i8 100>, ptr @kor_net_error, align 16
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 16), align 16
  %50 = call i32 @closesocket(i64 noundef %41)
  br label %51

51:                                               ; preds = %33, %43, %48, %45
  %52 = phi i64 [ 0, %33 ], [ 0, %43 ], [ 0, %48 ], [ %41, %45 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4)
  br label %53

53:                                               ; preds = %11, %51
  %54 = phi i64 [ %52, %51 ], [ 0, %11 ]
  ret i64 %54
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)



; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)








; Function Attrs: nounwind uwtable
define dso_local range(i64 -2147483648, 2147483648) i64 @kor_tcp_send(i64 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr uwtable {
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %4 = load i64, ptr %3, align 8
  %5 = trunc i64 %4 to i32
  %6 = load ptr, ptr %1, align 8
  %7 = tail call i32 @send(i64 noundef %0, ptr noundef %6, i32 noundef %5, i32 noundef 0)
  %8 = icmp eq i32 %7, -1
  br i1 %8, label %9, label %11

9:                                                ; preds = %2
  %10 = tail call i32 @WSAGetLastError()
  store <8 x i8> <i8 115, i8 101, i8 110, i8 100, i8 40, i8 41, i8 32, i8 102>, ptr @kor_net_error, align 16
  store <4 x i8> <i8 97, i8 105, i8 108, i8 101>, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 8), align 8
  store i8 100, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 12), align 4
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 13), align 1
  br label %13

11:                                               ; preds = %2
  %12 = sext i32 %7 to i64
  br label %13

13:                                               ; preds = %11, %9
  %14 = phi i64 [ -1, %9 ], [ %12, %11 ]
  ret i64 %14
}


; Function Attrs: nounwind uwtable
define dso_local ptr @kor_tcp_recv(i64 noundef %0, i64 noundef %1) local_unnamed_addr uwtable {
  %3 = icmp slt i64 %1, 1
  %4 = trunc i64 %1 to i32
  %5 = tail call i32 @llvm.smin.i32(i32 %4, i32 65536)
  %6 = select i1 %3, i32 4096, i32 %5
  %7 = tail call i32 @recv(i64 noundef %0, ptr noundef nonnull @kor_tcp_recv.buffer, i32 noundef %6, i32 noundef 0)
  %8 = icmp slt i32 %7, 1
  br i1 %8, label %9, label %13

9:                                                ; preds = %2
  %10 = icmp slt i32 %7, 0
  br i1 %10, label %11, label %15

11:                                               ; preds = %9
  %12 = tail call i32 @WSAGetLastError()
  store <8 x i8> <i8 114, i8 101, i8 99, i8 118, i8 40, i8 41, i8 32, i8 102>, ptr @kor_net_error, align 16
  store <4 x i8> <i8 97, i8 105, i8 108, i8 101>, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 8), align 8
  store i8 100, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 12), align 4
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 13), align 1
  br label %15

13:                                               ; preds = %2
  %14 = zext nneg i32 %7 to i64
  br label %15

15:                                               ; preds = %9, %11, %13
  %16 = phi i64 [ %14, %13 ], [ 0, %11 ], [ 0, %9 ]
  %17 = tail call ptr @kor_str_new(ptr noundef nonnull @kor_tcp_recv.buffer, i64 noundef %16)
  ret ptr %17
}



; Function Attrs: nounwind uwtable
define dso_local range(i64 0, -1) i64 @kor_tcp_listen(i64 noundef %0) local_unnamed_addr uwtable {
  %2 = alloca %struct.WSAData, align 8
  %3 = alloca i32, align 4
  %4 = alloca %struct.sockaddr_in, align 4
  %5 = load i1, ptr @kor_net_started, align 4
  br i1 %5, label %12, label %6

6:                                                ; preds = %1
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  %7 = call i32 @WSAStartup(i16 noundef 514, ptr noundef nonnull %2)
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %11, label %9

9:                                                ; preds = %6
  %10 = call i32 @WSAGetLastError()
  store <16 x i8> <i8 87, i8 83, i8 65, i8 83, i8 116, i8 97, i8 114, i8 116, i8 117, i8 112, i8 32, i8 102, i8 97, i8 105, i8 108, i8 101>, ptr @kor_net_error, align 16
  store i8 100, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 16), align 16
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 17), align 1
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  br label %38

11:                                               ; preds = %6
  store i1 true, ptr @kor_net_started, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  br label %12

12:                                               ; preds = %11, %1
  %13 = call i64 @socket(i32 noundef 2, i32 noundef 1, i32 noundef 6)
  %14 = icmp eq i64 %13, -1
  br i1 %14, label %15, label %17

15:                                               ; preds = %12
  %16 = call i32 @WSAGetLastError()
  store <16 x i8> <i8 115, i8 111, i8 99, i8 107, i8 101, i8 116, i8 40, i8 41, i8 32, i8 102, i8 97, i8 105, i8 108, i8 101, i8 100, i8 0>, ptr @kor_net_error, align 16
  br label %38

17:                                               ; preds = %12
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  store i32 1, ptr %3, align 4
  %18 = call i32 @setsockopt(i64 noundef %13, i32 noundef 65535, i32 noundef 4, ptr noundef nonnull %3, i32 noundef 4)
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 0, ptr %19, align 4
  store i16 2, ptr %4, align 4
  %20 = call i32 @htonl(i32 noundef 0)
  %21 = getelementptr inbounds nuw i8, ptr %4, i64 4
  store i32 %20, ptr %21, align 4
  %22 = trunc i64 %0 to i16
  %23 = call i16 @htons(i16 noundef %22)
  %24 = getelementptr inbounds nuw i8, ptr %4, i64 2
  store i16 %23, ptr %24, align 2
  %25 = call i32 @bind(i64 noundef %13, ptr noundef nonnull %4, i32 noundef 16)
  %26 = icmp eq i32 %25, 0
  br i1 %26, label %29, label %27

27:                                               ; preds = %17
  %28 = call i32 @WSAGetLastError()
  store <8 x i8> <i8 98, i8 105, i8 110, i8 100, i8 40, i8 41, i8 32, i8 102>, ptr @kor_net_error, align 16
  store <4 x i8> <i8 97, i8 105, i8 108, i8 101>, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 8), align 8
  store i8 100, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 12), align 4
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 13), align 1
  br label %34

29:                                               ; preds = %17
  %30 = call i32 @listen(i64 noundef %13, i32 noundef 16)
  %31 = icmp eq i32 %30, 0
  br i1 %31, label %36, label %32

32:                                               ; preds = %29
  %33 = call i32 @WSAGetLastError()
  store <16 x i8> <i8 108, i8 105, i8 115, i8 116, i8 101, i8 110, i8 40, i8 41, i8 32, i8 102, i8 97, i8 105, i8 108, i8 101, i8 100, i8 0>, ptr @kor_net_error, align 16
  br label %34

34:                                               ; preds = %27, %32
  %35 = call i32 @closesocket(i64 noundef %13)
  br label %36

36:                                               ; preds = %34, %29
  %37 = phi i64 [ %13, %29 ], [ 0, %34 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4)
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  br label %38

38:                                               ; preds = %9, %15, %36
  %39 = phi i64 [ 0, %9 ], [ 0, %15 ], [ %37, %36 ]
  ret i64 %39
}





; Function Attrs: nounwind uwtable
define dso_local range(i64 0, -1) i64 @kor_tcp_accept(i64 noundef %0) local_unnamed_addr uwtable {
  %2 = alloca %struct.sockaddr_in, align 4
  %3 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  store i32 16, ptr %3, align 4
  %4 = call i64 @accept(i64 noundef %0, ptr noundef nonnull %2, ptr noundef nonnull %3)
  %5 = icmp eq i64 %4, -1
  br i1 %5, label %6, label %8

6:                                                ; preds = %1
  %7 = call i32 @WSAGetLastError()
  store <16 x i8> <i8 97, i8 99, i8 99, i8 101, i8 112, i8 116, i8 40, i8 41, i8 32, i8 102, i8 97, i8 105, i8 108, i8 101, i8 100, i8 0>, ptr @kor_net_error, align 16
  br label %8

8:                                                ; preds = %1, %6
  %9 = phi i64 [ 0, %6 ], [ %4, %1 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  ret i64 %9
}


; Function Attrs: nounwind uwtable
define dso_local range(i64 0, 2) i64 @kor_tcp_set_timeout(i64 noundef %0, i64 noundef %1) local_unnamed_addr uwtable {
  %3 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  %4 = tail call i64 @llvm.smax.i64(i64 %1, i64 0)
  %5 = trunc i64 %4 to i32
  store i32 %5, ptr %3, align 4
  %6 = call i32 @setsockopt(i64 noundef %0, i32 noundef 65535, i32 noundef 4102, ptr noundef nonnull %3, i32 noundef 4)
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %11

8:                                                ; preds = %2
  %9 = call i32 @setsockopt(i64 noundef %0, i32 noundef 65535, i32 noundef 4101, ptr noundef nonnull %3, i32 noundef 4)
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %16, label %11

11:                                               ; preds = %8, %2
  %12 = phi i8 [ 82, %2 ], [ 83, %8 ]
  %13 = phi i8 [ 67, %2 ], [ 78, %8 ]
  %14 = phi i8 [ 86, %2 ], [ 68, %8 ]
  %15 = call i32 @WSAGetLastError()
  store <8 x i8> <i8 115, i8 101, i8 116, i8 115, i8 111, i8 99, i8 107, i8 111>, ptr @kor_net_error, align 16
  store <4 x i8> <i8 112, i8 116, i8 40, i8 83>, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 8), align 8
  store i8 79, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 12), align 4
  store i8 95, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 13), align 1
  store i8 %12, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 14), align 2
  store i8 %13, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 15), align 1
  store i8 %14, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 16), align 16
  store <8 x i8> <i8 84, i8 73, i8 77, i8 69, i8 79, i8 41, i8 32, i8 102>, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 17), align 1
  store <4 x i8> <i8 97, i8 105, i8 108, i8 101>, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 25), align 1
  store i8 100, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 29), align 1
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 30), align 2
  br label %16

16:                                               ; preds = %11, %8
  %17 = phi i64 [ 1, %8 ], [ 0, %11 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  ret i64 %17
}

; Function Attrs: nounwind uwtable
define dso_local range(i64 -2147483648, 2147483648) i64 @kor_tcp_send_bytes(i64 noundef %0, ptr noundef %1, i64 noundef %2) local_unnamed_addr uwtable {
  %4 = icmp slt i64 %2, 1
  br i1 %4, label %13, label %5

5:                                                ; preds = %3
  %6 = trunc i64 %2 to i32
  %7 = tail call i32 @send(i64 noundef %0, ptr noundef %1, i32 noundef %6, i32 noundef 0)
  %8 = icmp eq i32 %7, -1
  br i1 %8, label %9, label %11

9:                                                ; preds = %5
  %10 = tail call i32 @WSAGetLastError()
  store <8 x i8> <i8 115, i8 101, i8 110, i8 100, i8 40, i8 41, i8 32, i8 102>, ptr @kor_net_error, align 16
  store <4 x i8> <i8 97, i8 105, i8 108, i8 101>, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 8), align 8
  store i8 100, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 12), align 4
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 13), align 1
  br label %13

11:                                               ; preds = %5
  %12 = sext i32 %7 to i64
  br label %13

13:                                               ; preds = %9, %11, %3
  %14 = phi i64 [ 0, %3 ], [ -1, %9 ], [ %12, %11 ]
  ret i64 %14
}

; Function Attrs: nounwind uwtable
define dso_local range(i64 -2147483648, 2147483648) i64 @kor_tcp_recv_bytes(i64 noundef %0, ptr noundef %1, i64 noundef %2) local_unnamed_addr uwtable {
  %4 = icmp slt i64 %2, 1
  br i1 %4, label %13, label %5

5:                                                ; preds = %3
  %6 = trunc i64 %2 to i32
  %7 = tail call i32 @recv(i64 noundef %0, ptr noundef %1, i32 noundef %6, i32 noundef 0)
  %8 = icmp eq i32 %7, -1
  br i1 %8, label %9, label %11

9:                                                ; preds = %5
  %10 = tail call i32 @WSAGetLastError()
  store <8 x i8> <i8 114, i8 101, i8 99, i8 118, i8 40, i8 41, i8 32, i8 102>, ptr @kor_net_error, align 16
  store <4 x i8> <i8 97, i8 105, i8 108, i8 101>, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 8), align 8
  store i8 100, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 12), align 4
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 13), align 1
  br label %13

11:                                               ; preds = %5
  %12 = sext i32 %7 to i64
  br label %13

13:                                               ; preds = %9, %11, %3
  %14 = phi i64 [ 0, %3 ], [ -1, %9 ], [ %12, %11 ]
  ret i64 %14
}

; Function Attrs: nounwind uwtable
define dso_local range(i64 0, 2) i64 @kor_tcp_set_nodelay(i64 noundef %0) local_unnamed_addr uwtable {
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  store i32 1, ptr %2, align 4
  %3 = call i32 @setsockopt(i64 noundef %0, i32 noundef 6, i32 noundef 1, ptr noundef nonnull %2, i32 noundef 4)
  %4 = icmp eq i32 %3, 0
  br i1 %4, label %7, label %5

5:                                                ; preds = %1
  %6 = call i32 @WSAGetLastError()
  store <16 x i8> <i8 115, i8 101, i8 116, i8 115, i8 111, i8 99, i8 107, i8 111, i8 112, i8 116, i8 40, i8 84, i8 67, i8 80, i8 95, i8 78>, ptr @kor_net_error, align 16
  store <8 x i8> <i8 79, i8 68, i8 69, i8 76, i8 65, i8 89, i8 41, i8 32>, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 16), align 16
  store <4 x i8> <i8 102, i8 97, i8 105, i8 108>, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 24), align 8
  store i8 101, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 28), align 4
  store i8 100, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 29), align 1
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 30), align 2
  br label %7

7:                                                ; preds = %1, %5
  %8 = phi i64 [ 0, %5 ], [ 1, %1 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  ret i64 %8
}

; Function Attrs: nounwind uwtable
define dso_local noundef i64 @kor_tcp_set_buffer(i64 noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr uwtable {
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
  %6 = trunc i64 %1 to i32
  store i32 %6, ptr %4, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %5)
  %7 = trunc i64 %2 to i32
  store i32 %7, ptr %5, align 4
  %8 = icmp sgt i32 %6, 0
  br i1 %8, label %9, label %11

9:                                                ; preds = %3
  %10 = call i32 @setsockopt(i64 noundef %0, i32 noundef 65535, i32 noundef 4098, ptr noundef nonnull %4, i32 noundef 4)
  br label %11

11:                                               ; preds = %9, %3
  %12 = icmp sgt i32 %7, 0
  br i1 %12, label %13, label %15

13:                                               ; preds = %11
  %14 = call i32 @setsockopt(i64 noundef %0, i32 noundef 65535, i32 noundef 4097, ptr noundef nonnull %5, i32 noundef 4)
  br label %15

15:                                               ; preds = %13, %11
  call void @llvm.lifetime.end.p0(ptr nonnull %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %4)
  ret i64 1
}

; Function Attrs: nounwind uwtable
define dso_local void @kor_tcp_close(i64 noundef %0) local_unnamed_addr uwtable {
  %2 = tail call i32 @closesocket(i64 noundef %0)
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local ptr @kor_tcp_error() local_unnamed_addr uwtable {
  %1 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) @kor_net_error)
  %2 = tail call ptr @kor_str_new(ptr noundef nonnull @kor_net_error, i64 noundef %1)
  ret ptr %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)



