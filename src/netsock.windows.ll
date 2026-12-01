; ===== Сеть KOR: TCP-клиент (Windows, Winsock2) =====
; Сгенерировано из tools/netsock.c командой tools/gen-netsock.ps1.
; Править нужно netsock.c, а этот файл — пересобрать.


%struct.WSAData = type { i16, i16, i16, i16, ptr, [257 x i8], [129 x i8] }
%struct.sockaddr_in = type { i16, i16, %struct.in_addr, [8 x i8] }
%struct.in_addr = type { %union.anon }
%union.anon = type { i32 }

@kor_net_started = internal unnamed_addr global i1 false, align 4
@kor_tcp_recv.buffer = internal global [65536 x i8] zeroinitializer, align 16
@kor_net_error = internal global [256 x i8] c"no network calls yet\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 16

; Function Attrs: nounwind uwtable
define dso_local range(i64 0, -1) i64 @kor_tcp_connect(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr {
  %3 = alloca %struct.WSAData, align 8
  %4 = alloca %struct.sockaddr_in, align 4
  %5 = load i1, ptr @kor_net_started, align 4
  br i1 %5, label %12, label %6

6:                                                ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  %7 = call i32 @WSAStartup(i16 noundef 514, ptr noundef nonnull %3)
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %11, label %9

9:                                                ; preds = %6
  %10 = call i32 @WSAGetLastError()
  store <16 x i8> <i8 87, i8 83, i8 65, i8 83, i8 116, i8 97, i8 114, i8 116, i8 117, i8 112, i8 32, i8 102, i8 97, i8 105, i8 108, i8 101>, ptr @kor_net_error, align 16
  store i8 100, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 16), align 16
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 17), align 1
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  br label %35

11:                                               ; preds = %6
  store i1 true, ptr @kor_net_started, align 4
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  br label %12

12:                                               ; preds = %11, %2
  call void @llvm.lifetime.start.p0(ptr nonnull %4)
  %13 = getelementptr inbounds nuw i8, ptr %4, i64 4
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %13, i8 0, i64 12, i1 false)
  store i16 2, ptr %4, align 4
  %14 = trunc i64 %1 to i16
  %15 = call i16 @htons(i16 noundef %14)
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 2
  store i16 %15, ptr %16, align 2
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %18 = load ptr, ptr %0, align 8
  %19 = call i32 @inet_pton(i32 noundef 2, ptr noundef %18, ptr noundef nonnull %17)
  %20 = icmp eq i32 %19, 1
  br i1 %20, label %22, label %21

21:                                               ; preds = %12
  store <16 x i8> <i8 98, i8 97, i8 100, i8 32, i8 73, i8 80, i8 118, i8 52, i8 32, i8 97, i8 100, i8 100, i8 114, i8 101, i8 115, i8 115>, ptr @kor_net_error, align 16
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 16), align 16
  br label %33

22:                                               ; preds = %12
  %23 = call i64 @socket(i32 noundef 2, i32 noundef 1, i32 noundef 6)
  %24 = icmp eq i64 %23, -1
  br i1 %24, label %25, label %27

25:                                               ; preds = %22
  %26 = call i32 @WSAGetLastError()
  store <16 x i8> <i8 115, i8 111, i8 99, i8 107, i8 101, i8 116, i8 40, i8 41, i8 32, i8 102, i8 97, i8 105, i8 108, i8 101, i8 100, i8 0>, ptr @kor_net_error, align 16
  br label %33

27:                                               ; preds = %22
  %28 = call i32 @connect(i64 noundef %23, ptr noundef nonnull %4, i32 noundef 16)
  %29 = icmp eq i32 %28, 0
  br i1 %29, label %33, label %30

30:                                               ; preds = %27
  %31 = call i32 @WSAGetLastError()
  store <16 x i8> <i8 99, i8 111, i8 110, i8 110, i8 101, i8 99, i8 116, i8 40, i8 41, i8 32, i8 102, i8 97, i8 105, i8 108, i8 101, i8 100>, ptr @kor_net_error, align 16
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 16), align 16
  %32 = call i32 @closesocket(i64 noundef %23)
  br label %33

33:                                               ; preds = %25, %30, %27, %21
  %34 = phi i64 [ 0, %21 ], [ 0, %25 ], [ 0, %30 ], [ %23, %27 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4)
  br label %35

35:                                               ; preds = %9, %33
  %36 = phi i64 [ %34, %33 ], [ 0, %9 ]
  ret i64 %36
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)



; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)






; Function Attrs: nounwind uwtable
define dso_local range(i64 -2147483648, 2147483648) i64 @kor_tcp_send(i64 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr {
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
define dso_local ptr @kor_tcp_recv(i64 noundef %0, i64 noundef %1) local_unnamed_addr {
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
define dso_local range(i64 0, -1) i64 @kor_tcp_listen(i64 noundef %0) local_unnamed_addr {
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
define dso_local range(i64 0, -1) i64 @kor_tcp_accept(i64 noundef %0) local_unnamed_addr {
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
define dso_local void @kor_tcp_close(i64 noundef %0) local_unnamed_addr {
  %2 = tail call i32 @closesocket(i64 noundef %0)
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local ptr @kor_tcp_error() local_unnamed_addr {
  %1 = tail call i64 @strlen(ptr noundef nonnull dereferenceable(1) @kor_net_error)
  %2 = tail call ptr @kor_str_new(ptr noundef nonnull @kor_net_error, i64 noundef %1)
  ret ptr %2
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: read)

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)



