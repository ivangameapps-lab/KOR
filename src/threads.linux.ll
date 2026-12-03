; ===== Linux-рантайм KOR =====
; Сгенерировано из threads_linux.c командой tools/gen-linux.ps1.
; Править нужно исходник на C, а этот файл — пересобрать.


@kor_task_lock = internal unnamed_addr global ptr null, align 8
@kor_task_tail = internal unnamed_addr global ptr null, align 8
@kor_task_head = internal unnamed_addr global ptr null, align 8
@kor_task_work = internal unnamed_addr global ptr null, align 8
@kor_task_done = internal unnamed_addr global ptr null, align 8
@kor_task_started = internal unnamed_addr global i1 false, align 4

; Function Attrs: nounwind
define dso_local i64 @kor_thread_start(ptr noundef %0, ptr noundef %1) local_unnamed_addr uwtable {
  %3 = alloca i64, align 8
  %4 = tail call ptr @malloc(i64 noundef 16)
  %5 = icmp eq ptr %4, null
  br i1 %5, label %15, label %6

6:                                                ; preds = %2
  store ptr %0, ptr %4, align 8
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store ptr %1, ptr %7, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  store i64 0, ptr %3, align 8
  %8 = call i32 @pthread_create(ptr noundef nonnull %3, ptr noundef null, ptr noundef nonnull @kor_thread_proc, ptr noundef nonnull %4)
  %9 = icmp eq i32 %8, 0
  br i1 %9, label %11, label %10

10:                                               ; preds = %6
  call void @free(ptr noundef nonnull %4)
  br label %13

11:                                               ; preds = %6
  %12 = load i64, ptr %3, align 8
  br label %13

13:                                               ; preds = %11, %10
  %14 = phi i64 [ 0, %10 ], [ %12, %11 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  br label %15

15:                                               ; preds = %2, %13
  %16 = phi i64 [ %14, %13 ], [ 0, %2 ]
  ret i64 %16
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)



; Function Attrs: nounwind
define internal noalias noundef ptr @kor_thread_proc(ptr noundef %0) uwtable {
  %2 = load ptr, ptr %0, align 8
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8
  tail call void %2(ptr noundef %4)
  tail call void @free(ptr noundef nonnull %0)
  ret ptr null
}


; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)

; Function Attrs: nounwind
define dso_local void @kor_thread_join(i64 noundef %0) local_unnamed_addr uwtable {
  %2 = icmp eq i64 %0, 0
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = tail call i32 @pthread_join(i64 noundef %0, ptr noundef null)
  br label %5

5:                                                ; preds = %1, %3
  ret void
}


; Function Attrs: nounwind
define dso_local void @kor_thread_sleep(i64 noundef %0) local_unnamed_addr uwtable {
  %2 = tail call i64 @llvm.smax.i64(i64 %0, i64 0)
  %3 = trunc i64 %2 to i32
  %4 = mul i32 %3, 1000
  %5 = tail call i32 @usleep(i32 noundef %4)
  ret void
}


; Function Attrs: nounwind
define dso_local i64 @kor_task_start(ptr noundef %0, ptr noundef %1) local_unnamed_addr uwtable {
  %3 = alloca i64, align 8
  %4 = load i1, ptr @kor_task_started, align 4
  br i1 %4, label %19, label %5

5:                                                ; preds = %2
  %6 = tail call ptr @malloc(i64 noundef 64)
  store ptr %6, ptr @kor_task_lock, align 8
  %7 = tail call ptr @malloc(i64 noundef 64)
  store ptr %7, ptr @kor_task_work, align 8
  %8 = tail call ptr @malloc(i64 noundef 64)
  store ptr %8, ptr @kor_task_done, align 8
  %9 = load ptr, ptr @kor_task_lock, align 8
  %10 = tail call i32 @pthread_mutex_init(ptr noundef %9, ptr noundef null)
  %11 = load ptr, ptr @kor_task_work, align 8
  %12 = tail call i32 @pthread_cond_init(ptr noundef %11, ptr noundef null)
  %13 = load ptr, ptr @kor_task_done, align 8
  %14 = tail call i32 @pthread_cond_init(ptr noundef %13, ptr noundef null)
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  store i64 0, ptr %3, align 8
  %15 = call i32 @pthread_create(ptr noundef nonnull %3, ptr noundef null, ptr noundef nonnull @kor_task_worker, ptr noundef null)
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  store i64 0, ptr %3, align 8
  %16 = call i32 @pthread_create(ptr noundef nonnull %3, ptr noundef null, ptr noundef nonnull @kor_task_worker, ptr noundef null)
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  store i64 0, ptr %3, align 8
  %17 = call i32 @pthread_create(ptr noundef nonnull %3, ptr noundef null, ptr noundef nonnull @kor_task_worker, ptr noundef null)
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  store i64 0, ptr %3, align 8
  %18 = call i32 @pthread_create(ptr noundef nonnull %3, ptr noundef null, ptr noundef nonnull @kor_task_worker, ptr noundef null)
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  store i1 true, ptr @kor_task_started, align 4
  br label %19

19:                                               ; preds = %2, %5
  %20 = call ptr @malloc(i64 noundef 32)
  %21 = icmp eq ptr %20, null
  br i1 %21, label %39, label %22

22:                                               ; preds = %19
  store ptr %0, ptr %20, align 8
  %23 = getelementptr inbounds nuw i8, ptr %20, i64 8
  store ptr %1, ptr %23, align 8
  %24 = getelementptr inbounds nuw i8, ptr %20, i64 16
  store ptr null, ptr %24, align 8
  %25 = getelementptr inbounds nuw i8, ptr %20, i64 24
  store i32 0, ptr %25, align 8
  %26 = load ptr, ptr @kor_task_lock, align 8
  %27 = call i32 @pthread_mutex_lock(ptr noundef %26)
  %28 = load ptr, ptr @kor_task_tail, align 8
  %29 = icmp eq ptr %28, null
  br i1 %29, label %32, label %30

30:                                               ; preds = %22
  %31 = getelementptr inbounds nuw i8, ptr %28, i64 16
  store ptr %20, ptr %31, align 8
  br label %33

32:                                               ; preds = %22
  store ptr %20, ptr @kor_task_head, align 8
  br label %33

33:                                               ; preds = %32, %30
  store ptr %20, ptr @kor_task_tail, align 8
  %34 = load ptr, ptr @kor_task_work, align 8
  %35 = call i32 @pthread_cond_broadcast(ptr noundef %34)
  %36 = load ptr, ptr @kor_task_lock, align 8
  %37 = call i32 @pthread_mutex_unlock(ptr noundef %36)
  %38 = ptrtoint ptr %20 to i64
  br label %39

39:                                               ; preds = %19, %33
  %40 = phi i64 [ %38, %33 ], [ 0, %19 ]
  ret i64 %40
}




; Function Attrs: nounwind
define dso_local void @kor_task_await(i64 noundef %0) local_unnamed_addr uwtable {
  %2 = inttoptr i64 %0 to ptr
  %3 = icmp eq i64 %0, 0
  br i1 %3, label %19, label %4

4:                                                ; preds = %1
  %5 = load ptr, ptr @kor_task_lock, align 8
  %6 = tail call i32 @pthread_mutex_lock(ptr noundef %5)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 24
  %8 = load i32, ptr %7, align 8
  %9 = icmp eq i32 %8, 0
  br i1 %9, label %10, label %16

10:                                               ; preds = %4, %10
  %11 = load ptr, ptr @kor_task_done, align 8
  %12 = load ptr, ptr @kor_task_lock, align 8
  %13 = tail call i32 @pthread_cond_wait(ptr noundef %11, ptr noundef %12)
  %14 = load i32, ptr %7, align 8
  %15 = icmp eq i32 %14, 0
  br i1 %15, label %10, label %16

16:                                               ; preds = %10, %4
  %17 = load ptr, ptr @kor_task_lock, align 8
  %18 = tail call i32 @pthread_mutex_unlock(ptr noundef %17)
  tail call void @free(ptr noundef nonnull %2)
  br label %19

19:                                               ; preds = %1, %16
  ret void
}




; Function Attrs: noreturn nounwind
define internal noalias noundef nonnull ptr @kor_task_worker(ptr readnone captures(none) %0) uwtable {
  br label %2

2:                                                ; preds = %1, %19
  %3 = load ptr, ptr @kor_task_lock, align 8
  %4 = tail call i32 @pthread_mutex_lock(ptr noundef %3)
  %5 = load ptr, ptr @kor_task_head, align 8
  %6 = icmp eq ptr %5, null
  br i1 %6, label %7, label %13

7:                                                ; preds = %2, %7
  %8 = load ptr, ptr @kor_task_work, align 8
  %9 = load ptr, ptr @kor_task_lock, align 8
  %10 = tail call i32 @pthread_cond_wait(ptr noundef %8, ptr noundef %9)
  %11 = load ptr, ptr @kor_task_head, align 8
  %12 = icmp eq ptr %11, null
  br i1 %12, label %7, label %13

13:                                               ; preds = %7, %2
  %14 = phi ptr [ %5, %2 ], [ %11, %7 ]
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 16
  %16 = load ptr, ptr %15, align 8
  store ptr %16, ptr @kor_task_head, align 8
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %19

18:                                               ; preds = %13
  store ptr null, ptr @kor_task_tail, align 8
  br label %19

19:                                               ; preds = %18, %13
  %20 = load ptr, ptr @kor_task_lock, align 8
  %21 = tail call i32 @pthread_mutex_unlock(ptr noundef %20)
  %22 = load ptr, ptr %14, align 8
  %23 = getelementptr inbounds nuw i8, ptr %14, i64 8
  %24 = load ptr, ptr %23, align 8
  tail call void %22(ptr noundef %24)
  %25 = load ptr, ptr @kor_task_lock, align 8
  %26 = tail call i32 @pthread_mutex_lock(ptr noundef %25)
  %27 = getelementptr inbounds nuw i8, ptr %14, i64 24
  store i32 1, ptr %27, align 8
  %28 = load ptr, ptr @kor_task_done, align 8
  %29 = tail call i32 @pthread_cond_broadcast(ptr noundef %28)
  %30 = load ptr, ptr @kor_task_lock, align 8
  %31 = tail call i32 @pthread_mutex_unlock(ptr noundef %30)
  br label %2
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)



