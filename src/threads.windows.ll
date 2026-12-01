; ===== Потоки KOR: Win32 threads =====
; Сгенерировано из tools/threads.c командой tools/gen-threads.ps1.
; Править нужно threads.c, а этот файл — пересобрать.


; Function Attrs: nounwind uwtable
define dso_local i64 @kor_thread_start(ptr noundef %0, ptr noundef %1) local_unnamed_addr {
  %3 = tail call noalias dereferenceable_or_null(16) ptr @malloc(i64 noundef 16)
  %4 = icmp eq ptr %3, null
  br i1 %4, label %12, label %5

5:                                                ; preds = %2
  store ptr %0, ptr %3, align 8
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store ptr %1, ptr %6, align 8
  %7 = tail call ptr @CreateThread(ptr noundef null, i64 noundef 0, ptr noundef nonnull @kor_thread_proc, ptr noundef nonnull %3, i32 noundef 0, ptr noundef null)
  %8 = icmp eq ptr %7, null
  br i1 %8, label %9, label %10

9:                                                ; preds = %5
  tail call void @free(ptr noundef nonnull %3)
  br label %12

10:                                               ; preds = %5
  %11 = ptrtoint ptr %7 to i64
  br label %12

12:                                               ; preds = %9, %10, %2
  %13 = phi i64 [ 0, %2 ], [ 0, %9 ], [ %11, %10 ]
  ret i64 %13
}

; Function Attrs: mustprogress nofree nounwind willreturn allockind("alloc,uninitialized") allocsize(0) memory(inaccessiblemem: readwrite)


; Function Attrs: nounwind uwtable
define internal noundef i32 @kor_thread_proc(ptr noundef captures(none) %0) {
  %2 = load ptr, ptr %0, align 8
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8
  tail call void %2(ptr noundef %4)
  tail call void @free(ptr noundef %0)
  ret i32 0
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)

; Function Attrs: nounwind uwtable
define dso_local void @kor_thread_join(i64 noundef %0) local_unnamed_addr {
  %2 = icmp eq i64 %0, 0
  br i1 %2, label %7, label %3

3:                                                ; preds = %1
  %4 = inttoptr i64 %0 to ptr
  %5 = tail call i32 @WaitForSingleObject(ptr noundef nonnull %4, i32 noundef -1)
  %6 = tail call i32 @CloseHandle(ptr noundef nonnull %4)
  br label %7

7:                                                ; preds = %1, %3
  ret void
}



; Function Attrs: nounwind uwtable
define dso_local void @kor_thread_sleep(i64 noundef %0) local_unnamed_addr {
  %2 = tail call i64 @llvm.smax.i64(i64 %0, i64 0)
  %3 = trunc i64 %2 to i32
  tail call void @Sleep(i32 noundef %3)
  ret void
}


; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)



