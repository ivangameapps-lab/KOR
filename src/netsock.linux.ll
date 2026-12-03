; ===== Linux-рантайм KOR =====
; Сгенерировано из netsock_linux.c командой tools/gen-linux.ps1.
; Править нужно исходник на C, а этот файл — пересобрать.


%struct.kor_sockaddr_in = type { i16, i16, i32, [8 x i8] }
%struct.kor_timeval = type { i64, i64 }

@kor_tcp_recv.buffer = internal global [65536 x i8] zeroinitializer, align 16
@kor_net_error = internal global [256 x i8] c"no network calls yet\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 16

; Function Attrs: nounwind
define dso_local range(i64 0, 2147483648) i64 @kor_tcp_connect(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr uwtable {
  %3 = alloca %struct.kor_sockaddr_in, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 2
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 4
  store <8 x i8> zeroinitializer, ptr %5, align 4
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 12
  store <4 x i8> zeroinitializer, ptr %6, align 4
  store i16 2, ptr %3, align 4
  %7 = trunc i64 %1 to i16
  %8 = tail call zeroext i16 @htons(i16 noundef zeroext %7)
  store i16 %8, ptr %4, align 2
  %9 = load ptr, ptr %0, align 8
  %10 = call i32 @inet_pton(i32 noundef 2, ptr noundef %9, ptr noundef nonnull %5)
  %11 = icmp eq i32 %10, 1
  br i1 %11, label %13, label %12

12:                                               ; preds = %2
  store <16 x i8> <i8 98, i8 97, i8 100, i8 32, i8 73, i8 80, i8 118, i8 52, i8 32, i8 97, i8 100, i8 100, i8 114, i8 101, i8 115, i8 115>, ptr @kor_net_error, align 16
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 16), align 16
  br label %24

13:                                               ; preds = %2
  %14 = call i32 @socket(i32 noundef 2, i32 noundef 1, i32 noundef 6)
  %15 = icmp slt i32 %14, 0
  br i1 %15, label %16, label %17

16:                                               ; preds = %13
  store <16 x i8> <i8 115, i8 111, i8 99, i8 107, i8 101, i8 116, i8 40, i8 41, i8 32, i8 102, i8 97, i8 105, i8 108, i8 101, i8 100, i8 0>, ptr @kor_net_error, align 16
  br label %24

17:                                               ; preds = %13
  %18 = call i32 @connect(i32 noundef %14, ptr noundef nonnull %3, i32 noundef 16)
  %19 = icmp eq i32 %18, 0
  br i1 %19, label %22, label %20

20:                                               ; preds = %17
  store <16 x i8> <i8 99, i8 111, i8 110, i8 110, i8 101, i8 99, i8 116, i8 40, i8 41, i8 32, i8 102, i8 97, i8 105, i8 108, i8 101, i8 100>, ptr @kor_net_error, align 16
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 16), align 16
  %21 = call i32 @close(i32 noundef %14)
  br label %24

22:                                               ; preds = %17
  %23 = zext nneg i32 %14 to i64
  br label %24

24:                                               ; preds = %16, %20, %22, %12
  %25 = phi i64 [ 0, %12 ], [ 0, %16 ], [ 0, %20 ], [ %23, %22 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  ret i64 %25
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)






; Function Attrs: nounwind
define dso_local range(i64 -1, -9223372036854775808) i64 @kor_tcp_send(i64 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr uwtable {
  %3 = trunc i64 %0 to i32
  %4 = load ptr, ptr %1, align 8
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = tail call i64 @send(i32 noundef %3, ptr noundef %4, i64 noundef %6, i32 noundef 0)
  %8 = icmp slt i64 %7, 0
  br i1 %8, label %9, label %10

9:                                                ; preds = %2
  store <8 x i8> <i8 115, i8 101, i8 110, i8 100, i8 40, i8 41, i8 32, i8 102>, ptr @kor_net_error, align 16
  store <4 x i8> <i8 97, i8 105, i8 108, i8 101>, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 8), align 8
  store i8 100, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 12), align 4
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 13), align 1
  br label %10

10:                                               ; preds = %2, %9
  %11 = phi i64 [ -1, %9 ], [ %7, %2 ]
  ret i64 %11
}


; Function Attrs: nounwind
define dso_local ptr @kor_tcp_recv(i64 noundef %0, i64 noundef %1) local_unnamed_addr uwtable {
  %3 = icmp slt i64 %1, 1
  %4 = trunc i64 %1 to i32
  %5 = tail call i32 @llvm.smin.i32(i32 %4, i32 65536)
  %6 = trunc i64 %0 to i32
  %7 = sext i32 %5 to i64
  %8 = select i1 %3, i64 4096, i64 %7
  %9 = tail call i64 @recv(i32 noundef %6, ptr noundef nonnull @kor_tcp_recv.buffer, i64 noundef %8, i32 noundef 0)
  %10 = icmp slt i64 %9, 1
  br i1 %10, label %11, label %14

11:                                               ; preds = %2
  %12 = icmp slt i64 %9, 0
  br i1 %12, label %13, label %14

13:                                               ; preds = %11
  store <8 x i8> <i8 114, i8 101, i8 99, i8 118, i8 40, i8 41, i8 32, i8 102>, ptr @kor_net_error, align 16
  store <4 x i8> <i8 97, i8 105, i8 108, i8 101>, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 8), align 8
  store i8 100, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 12), align 4
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 13), align 1
  br label %14

14:                                               ; preds = %2, %11, %13
  %15 = phi i64 [ 0, %11 ], [ 0, %13 ], [ %9, %2 ]
  %16 = tail call ptr @kor_str_new(ptr noundef nonnull @kor_tcp_recv.buffer, i64 noundef %15)
  ret ptr %16
}



; Function Attrs: nounwind
define dso_local range(i64 0, 2147483648) i64 @kor_tcp_listen(i64 noundef %0) local_unnamed_addr uwtable {
  %2 = alloca i32, align 4
  %3 = alloca %struct.kor_sockaddr_in, align 4
  %4 = tail call i32 @socket(i32 noundef 2, i32 noundef 1, i32 noundef 6)
  %5 = icmp slt i32 %4, 0
  br i1 %5, label %6, label %7

6:                                                ; preds = %1
  store <16 x i8> <i8 115, i8 111, i8 99, i8 107, i8 101, i8 116, i8 40, i8 41, i8 32, i8 102, i8 97, i8 105, i8 108, i8 101, i8 100, i8 0>, ptr @kor_net_error, align 16
  br label %27

7:                                                ; preds = %1
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  store i32 1, ptr %2, align 4
  %8 = call i32 @setsockopt(i32 noundef %4, i32 noundef 1, i32 noundef 2, ptr noundef nonnull %2, i32 noundef 4)
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 2
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 4
  store <8 x i8> zeroinitializer, ptr %10, align 4
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 12
  store <4 x i8> zeroinitializer, ptr %11, align 4
  store i16 2, ptr %3, align 4
  %12 = trunc i64 %0 to i16
  %13 = call zeroext i16 @htons(i16 noundef zeroext %12)
  store i16 %13, ptr %9, align 2
  %14 = call i32 @bind(i32 noundef %4, ptr noundef nonnull %3, i32 noundef 16)
  %15 = icmp eq i32 %14, 0
  br i1 %15, label %18, label %16

16:                                               ; preds = %7
  store <8 x i8> <i8 98, i8 105, i8 110, i8 100, i8 40, i8 41, i8 32, i8 102>, ptr @kor_net_error, align 16
  store <4 x i8> <i8 97, i8 105, i8 108, i8 101>, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 8), align 8
  store i8 100, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 12), align 4
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 13), align 1
  %17 = call i32 @close(i32 noundef %4)
  br label %25

18:                                               ; preds = %7
  %19 = call i32 @listen(i32 noundef %4, i32 noundef 16)
  %20 = icmp eq i32 %19, 0
  br i1 %20, label %23, label %21

21:                                               ; preds = %18
  store <16 x i8> <i8 108, i8 105, i8 115, i8 116, i8 101, i8 110, i8 40, i8 41, i8 32, i8 102, i8 97, i8 105, i8 108, i8 101, i8 100, i8 0>, ptr @kor_net_error, align 16
  %22 = call i32 @close(i32 noundef %4)
  br label %25

23:                                               ; preds = %18
  %24 = zext nneg i32 %4 to i64
  br label %25

25:                                               ; preds = %23, %21, %16
  %26 = phi i64 [ 0, %16 ], [ 0, %21 ], [ %24, %23 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  br label %27

27:                                               ; preds = %25, %6
  %28 = phi i64 [ 0, %6 ], [ %26, %25 ]
  ret i64 %28
}




; Function Attrs: nounwind
define dso_local range(i64 0, 2147483648) i64 @kor_tcp_accept(i64 noundef %0) local_unnamed_addr uwtable {
  %2 = trunc i64 %0 to i32
  %3 = tail call i32 @accept(i32 noundef %2, ptr noundef null, ptr noundef null)
  %4 = icmp slt i32 %3, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %1
  store <16 x i8> <i8 97, i8 99, i8 99, i8 101, i8 112, i8 116, i8 40, i8 41, i8 32, i8 102, i8 97, i8 105, i8 108, i8 101, i8 100, i8 0>, ptr @kor_net_error, align 16
  br label %8

6:                                                ; preds = %1
  %7 = zext nneg i32 %3 to i64
  br label %8

8:                                                ; preds = %6, %5
  %9 = phi i64 [ 0, %5 ], [ %7, %6 ]
  ret i64 %9
}


; Function Attrs: nounwind
define dso_local range(i64 0, 2) i64 @kor_tcp_set_timeout(i64 noundef %0, i64 noundef %1) local_unnamed_addr uwtable {
  %3 = alloca %struct.kor_timeval, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  %4 = sdiv i64 %1, 1000
  store i64 %4, ptr %3, align 8
  %5 = srem i64 %1, 1000
  %6 = mul nsw i64 %5, 1000
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store i64 %6, ptr %7, align 8
  %8 = trunc i64 %0 to i32
  %9 = call i32 @setsockopt(i32 noundef %8, i32 noundef 1, i32 noundef 20, ptr noundef nonnull %3, i32 noundef 16)
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %11, label %14

11:                                               ; preds = %2
  %12 = call i32 @setsockopt(i32 noundef %8, i32 noundef 1, i32 noundef 21, ptr noundef nonnull %3, i32 noundef 16)
  %13 = icmp eq i32 %12, 0
  br i1 %13, label %18, label %14

14:                                               ; preds = %11, %2
  %15 = phi i8 [ 82, %2 ], [ 83, %11 ]
  %16 = phi i8 [ 67, %2 ], [ 78, %11 ]
  %17 = phi i8 [ 86, %2 ], [ 68, %11 ]
  store <8 x i8> <i8 115, i8 101, i8 116, i8 115, i8 111, i8 99, i8 107, i8 111>, ptr @kor_net_error, align 16
  store <4 x i8> <i8 112, i8 116, i8 40, i8 83>, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 8), align 8
  store i8 79, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 12), align 4
  store i8 95, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 13), align 1
  store i8 %15, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 14), align 2
  store i8 %16, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 15), align 1
  store i8 %17, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 16), align 16
  store <8 x i8> <i8 84, i8 73, i8 77, i8 69, i8 79, i8 41, i8 32, i8 102>, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 17), align 1
  store <4 x i8> <i8 97, i8 105, i8 108, i8 101>, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 25), align 1
  store i8 100, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 29), align 1
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 30), align 2
  br label %18

18:                                               ; preds = %14, %11
  %19 = phi i64 [ 1, %11 ], [ 0, %14 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  ret i64 %19
}

; Function Attrs: nounwind
define dso_local range(i64 -1, -9223372036854775808) i64 @kor_tcp_send_bytes(i64 noundef %0, ptr noundef %1, i64 noundef %2) local_unnamed_addr uwtable {
  %4 = icmp slt i64 %2, 1
  br i1 %4, label %10, label %5

5:                                                ; preds = %3
  %6 = trunc i64 %0 to i32
  %7 = tail call i64 @send(i32 noundef %6, ptr noundef %1, i64 noundef %2, i32 noundef 0)
  %8 = icmp slt i64 %7, 0
  br i1 %8, label %9, label %10

9:                                                ; preds = %5
  store <8 x i8> <i8 115, i8 101, i8 110, i8 100, i8 40, i8 41, i8 32, i8 102>, ptr @kor_net_error, align 16
  store <4 x i8> <i8 97, i8 105, i8 108, i8 101>, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 8), align 8
  store i8 100, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 12), align 4
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 13), align 1
  br label %10

10:                                               ; preds = %9, %5, %3
  %11 = phi i64 [ 0, %3 ], [ -1, %9 ], [ %7, %5 ]
  ret i64 %11
}

; Function Attrs: nounwind
define dso_local range(i64 -1, -9223372036854775808) i64 @kor_tcp_recv_bytes(i64 noundef %0, ptr noundef %1, i64 noundef %2) local_unnamed_addr uwtable {
  %4 = icmp slt i64 %2, 1
  br i1 %4, label %10, label %5

5:                                                ; preds = %3
  %6 = trunc i64 %0 to i32
  %7 = tail call i64 @recv(i32 noundef %6, ptr noundef %1, i64 noundef %2, i32 noundef 0)
  %8 = icmp slt i64 %7, 0
  br i1 %8, label %9, label %10

9:                                                ; preds = %5
  store <8 x i8> <i8 114, i8 101, i8 99, i8 118, i8 40, i8 41, i8 32, i8 102>, ptr @kor_net_error, align 16
  store <4 x i8> <i8 97, i8 105, i8 108, i8 101>, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 8), align 8
  store i8 100, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 12), align 4
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 13), align 1
  br label %10

10:                                               ; preds = %9, %5, %3
  %11 = phi i64 [ 0, %3 ], [ -1, %9 ], [ %7, %5 ]
  ret i64 %11
}

; Function Attrs: nounwind
define dso_local range(i64 0, 2) i64 @kor_tcp_set_nodelay(i64 noundef %0) local_unnamed_addr uwtable {
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  store i32 1, ptr %2, align 4
  %3 = trunc i64 %0 to i32
  %4 = call i32 @setsockopt(i32 noundef %3, i32 noundef 6, i32 noundef 1, ptr noundef nonnull %2, i32 noundef 4)
  %5 = icmp eq i32 %4, 0
  br i1 %5, label %7, label %6

6:                                                ; preds = %1
  store <16 x i8> <i8 115, i8 101, i8 116, i8 115, i8 111, i8 99, i8 107, i8 111, i8 112, i8 116, i8 40, i8 84, i8 67, i8 80, i8 95, i8 78>, ptr @kor_net_error, align 16
  store <8 x i8> <i8 79, i8 68, i8 69, i8 76, i8 65, i8 89, i8 41, i8 32>, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 16), align 16
  store <4 x i8> <i8 102, i8 97, i8 105, i8 108>, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 24), align 8
  store i8 101, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 28), align 4
  store i8 100, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 29), align 1
  store i8 0, ptr getelementptr inbounds nuw (i8, ptr @kor_net_error, i64 30), align 2
  br label %7

7:                                                ; preds = %1, %6
  %8 = phi i64 [ 0, %6 ], [ 1, %1 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  ret i64 %8
}

; Function Attrs: nounwind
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
  br i1 %8, label %9, label %12

9:                                                ; preds = %3
  %10 = trunc i64 %0 to i32
  %11 = call i32 @setsockopt(i32 noundef %10, i32 noundef 1, i32 noundef 8, ptr noundef nonnull %4, i32 noundef 4)
  br label %12

12:                                               ; preds = %9, %3
  %13 = icmp sgt i32 %7, 0
  br i1 %13, label %14, label %17

14:                                               ; preds = %12
  %15 = trunc i64 %0 to i32
  %16 = call i32 @setsockopt(i32 noundef %15, i32 noundef 1, i32 noundef 7, ptr noundef nonnull %5, i32 noundef 4)
  br label %17

17:                                               ; preds = %14, %12
  call void @llvm.lifetime.end.p0(ptr nonnull %5)
  call void @llvm.lifetime.end.p0(ptr nonnull %4)
  ret i64 1
}

; Function Attrs: nounwind
define dso_local void @kor_tcp_close(i64 noundef %0) local_unnamed_addr uwtable {
  %2 = trunc i64 %0 to i32
  %3 = tail call i32 @close(i32 noundef %2)
  ret void
}

; Function Attrs: nounwind
define dso_local ptr @kor_tcp_error() local_unnamed_addr uwtable {
  br label %1

1:                                                ; preds = %1, %0
  %2 = phi i64 [ 0, %0 ], [ %6, %1 ]
  %3 = getelementptr inbounds nuw i8, ptr @kor_net_error, i64 %2
  %4 = load i8, ptr %3, align 1
  %5 = icmp eq i8 %4, 0
  %6 = add nuw nsw i64 %2, 1
  br i1 %5, label %7, label %1

7:                                                ; preds = %1
  %8 = tail call ptr @kor_str_new(ptr noundef nonnull @kor_net_error, i64 noundef %2)
  ret ptr %8
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)



