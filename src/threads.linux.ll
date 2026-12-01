; ===== Linux-рантайм KOR =====
; Сгенерировано из threads_linux.c командой tools/gen-linux.ps1.
; Править нужно исходник на C, а этот файл — пересобрать.


; Function Attrs: nounwind
define dso_local i64 @kor_thread_start(ptr noundef %0, ptr noundef %1) local_unnamed_addr {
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
define internal noalias noundef ptr @kor_thread_proc(ptr noundef %0) {
  %2 = load ptr, ptr %0, align 8
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8
  tail call void %2(ptr noundef %4)
  tail call void @free(ptr noundef nonnull %0)
  ret ptr null
}


; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)

; Function Attrs: nounwind
define dso_local void @kor_thread_join(i64 noundef %0) local_unnamed_addr {
  %2 = icmp eq i64 %0, 0
  br i1 %2, label %5, label %3

3:                                                ; preds = %1
  %4 = tail call i32 @pthread_join(i64 noundef %0, ptr noundef null)
  br label %5

5:                                                ; preds = %1, %3
  ret void
}


; Function Attrs: nounwind
define dso_local void @kor_thread_sleep(i64 noundef %0) local_unnamed_addr {
  %2 = tail call i64 @llvm.smax.i64(i64 %0, i64 0)
  %3 = trunc i64 %2 to i32
  %4 = mul i32 %3, 1000
  %5 = tail call i32 @usleep(i32 noundef %4)
  ret void
}


; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)



