; ===== Потоки KOR: Win32 threads =====
; Сгенерировано из tools/threads.c командой tools/gen-threads.ps1.
; Править нужно threads.c, а этот файл — пересобрать.


%struct._RTL_CRITICAL_SECTION = type { ptr, i32, i32, ptr, ptr, i64 }
%struct._RTL_CONDITION_VARIABLE = type { ptr }

@kor_task_lock = internal global %struct._RTL_CRITICAL_SECTION zeroinitializer, align 8
@kor_task_tail = internal unnamed_addr global ptr null, align 8
@kor_task_head = internal unnamed_addr global ptr null, align 8
@kor_task_work = internal global %struct._RTL_CONDITION_VARIABLE zeroinitializer, align 8
@kor_task_done = internal global %struct._RTL_CONDITION_VARIABLE zeroinitializer, align 8
@kor_task_started = internal unnamed_addr global i1 false, align 4

; Function Attrs: nounwind uwtable
define dso_local i64 @kor_thread_start(ptr noundef %0, ptr noundef %1) local_unnamed_addr uwtable {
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
define internal noundef i32 @kor_thread_proc(ptr noundef captures(none) %0) uwtable {
  %2 = load ptr, ptr %0, align 8
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load ptr, ptr %3, align 8
  tail call void %2(ptr noundef %4)
  tail call void @free(ptr noundef %0)
  ret i32 0
}

; Function Attrs: mustprogress nounwind willreturn allockind("free") memory(argmem: readwrite, inaccessiblemem: readwrite)

; Function Attrs: nounwind uwtable
define dso_local void @kor_thread_join(i64 noundef %0) local_unnamed_addr uwtable {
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
define dso_local void @kor_thread_sleep(i64 noundef %0) local_unnamed_addr uwtable {
  %2 = tail call i64 @llvm.smax.i64(i64 %0, i64 0)
  %3 = trunc i64 %2 to i32
  tail call void @Sleep(i32 noundef %3)
  ret void
}


; Function Attrs: nounwind uwtable
define dso_local noundef i64 @kor_task_start(ptr noundef %0, ptr noundef %1) local_unnamed_addr uwtable {
  %3 = load i1, ptr @kor_task_started, align 4
  br i1 %3, label %9, label %4

4:                                                ; preds = %2
  tail call void @InitializeCriticalSection(ptr noundef nonnull @kor_task_lock)
  tail call void @InitializeConditionVariable(ptr noundef nonnull @kor_task_work)
  tail call void @InitializeConditionVariable(ptr noundef nonnull @kor_task_done)
  %5 = tail call ptr @CreateThread(ptr noundef null, i64 noundef 0, ptr noundef nonnull @kor_task_worker, ptr noundef null, i32 noundef 0, ptr noundef null)
  %6 = tail call ptr @CreateThread(ptr noundef null, i64 noundef 0, ptr noundef nonnull @kor_task_worker, ptr noundef null, i32 noundef 0, ptr noundef null)
  %7 = tail call ptr @CreateThread(ptr noundef null, i64 noundef 0, ptr noundef nonnull @kor_task_worker, ptr noundef null, i32 noundef 0, ptr noundef null)
  %8 = tail call ptr @CreateThread(ptr noundef null, i64 noundef 0, ptr noundef nonnull @kor_task_worker, ptr noundef null, i32 noundef 0, ptr noundef null)
  store i1 true, ptr @kor_task_started, align 4
  br label %9

9:                                                ; preds = %2, %4
  %10 = tail call noalias dereferenceable_or_null(32) ptr @malloc(i64 noundef 32)
  %11 = icmp eq ptr %10, null
  br i1 %11, label %23, label %12

12:                                               ; preds = %9
  store ptr %0, ptr %10, align 8
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 8
  store ptr %1, ptr %13, align 8
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 16
  store ptr null, ptr %14, align 8
  %15 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store i32 0, ptr %15, align 8
  tail call void @EnterCriticalSection(ptr noundef nonnull @kor_task_lock)
  %16 = load ptr, ptr @kor_task_tail, align 8
  %17 = icmp eq ptr %16, null
  br i1 %17, label %20, label %18

18:                                               ; preds = %12
  %19 = getelementptr inbounds nuw i8, ptr %16, i64 16
  store ptr %10, ptr %19, align 8
  br label %21

20:                                               ; preds = %12
  store ptr %10, ptr @kor_task_head, align 8
  br label %21

21:                                               ; preds = %20, %18
  store ptr %10, ptr @kor_task_tail, align 8
  tail call void @WakeConditionVariable(ptr noundef nonnull @kor_task_work)
  tail call void @LeaveCriticalSection(ptr noundef nonnull @kor_task_lock)
  %22 = ptrtoint ptr %10 to i64
  br label %23

23:                                               ; preds = %9, %21
  %24 = phi i64 [ %22, %21 ], [ 0, %9 ]
  ret i64 %24
}




; Function Attrs: nounwind uwtable
define dso_local void @kor_task_await(i64 noundef %0) local_unnamed_addr uwtable {
  %2 = inttoptr i64 %0 to ptr
  %3 = icmp eq i64 %0, 0
  br i1 %3, label %13, label %4

4:                                                ; preds = %1
  tail call void @EnterCriticalSection(ptr noundef nonnull @kor_task_lock)
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 24
  %6 = load i32, ptr %5, align 8
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %12

8:                                                ; preds = %4, %8
  %9 = tail call i32 @SleepConditionVariableCS(ptr noundef nonnull @kor_task_done, ptr noundef nonnull @kor_task_lock, i32 noundef -1)
  %10 = load i32, ptr %5, align 8
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %8, label %12

12:                                               ; preds = %8, %4
  tail call void @LeaveCriticalSection(ptr noundef nonnull @kor_task_lock)
  tail call void @free(ptr noundef nonnull %2)
  br label %13

13:                                               ; preds = %1, %12
  ret void
}




; Function Attrs: noreturn nounwind uwtable
define internal noundef i32 @kor_task_worker(ptr readnone captures(none) %0) uwtable {
  br label %2

2:                                                ; preds = %1, %15
  tail call void @EnterCriticalSection(ptr noundef nonnull @kor_task_lock)
  %3 = load ptr, ptr @kor_task_head, align 8
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %9

5:                                                ; preds = %2, %5
  %6 = tail call i32 @SleepConditionVariableCS(ptr noundef nonnull @kor_task_work, ptr noundef nonnull @kor_task_lock, i32 noundef -1)
  %7 = load ptr, ptr @kor_task_head, align 8
  %8 = icmp eq ptr %7, null
  br i1 %8, label %5, label %9

9:                                                ; preds = %5, %2
  %10 = phi ptr [ %3, %2 ], [ %7, %5 ]
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 16
  %12 = load ptr, ptr %11, align 8
  store ptr %12, ptr @kor_task_head, align 8
  %13 = icmp eq ptr %12, null
  br i1 %13, label %14, label %15

14:                                               ; preds = %9
  store ptr null, ptr @kor_task_tail, align 8
  br label %15

15:                                               ; preds = %14, %9
  tail call void @LeaveCriticalSection(ptr noundef nonnull @kor_task_lock)
  %16 = load ptr, ptr %10, align 8
  %17 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %18 = load ptr, ptr %17, align 8
  tail call void %16(ptr noundef %18)
  tail call void @EnterCriticalSection(ptr noundef nonnull @kor_task_lock)
  %19 = getelementptr inbounds nuw i8, ptr %10, i64 24
  store i32 1, ptr %19, align 8
  tail call void @WakeAllConditionVariable(ptr noundef nonnull @kor_task_done)
  tail call void @LeaveCriticalSection(ptr noundef nonnull @kor_task_lock)
  br label %2
}


; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)



