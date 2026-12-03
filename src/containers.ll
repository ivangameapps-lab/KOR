; ===== Рантайм контейнеров KOR: list<T> и dict<T> =====
; Сгенерировано из tools/containers.c командой tools/gen-containers.ps1.
; Править нужно containers.c, а этот файл — пересобрать.


%struct.KorDictEntry = type { ptr, i64, i32, i32 }
%struct.KorMemEntry = type { ptr, i64, i32, i32 }

@kor_try_count = internal thread_local unnamed_addr global i32 0, align 4
@kor_try_buffers = internal thread_local unnamed_addr global [256 x ptr] zeroinitializer, align 16
@kor_last_error = internal thread_local unnamed_addr global ptr null, align 8
@.kor.containers.str = private unnamed_addr constant [1 x i8] zeroinitializer, align 1
@.kor.containers.str.1 = private unnamed_addr constant [2 x i8] c"?\00", align 1
@.kor.containers.str.2 = private unnamed_addr constant [12 x i8] c"kor_runtime\00", align 1
@.kor.containers.str.3 = private unnamed_addr constant [29 x i8] c"List index is out of bounds.\00", align 1
@.kor.containers.str.4 = private unnamed_addr constant [31 x i8] c"Cannot pop from an empty list.\00", align 1
@.kor.containers.str.5 = private unnamed_addr constant [2 x i8] c"[\00", align 1
@.kor.containers.str.6 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.kor.containers.str.7 = private unnamed_addr constant [2 x i8] c"]\00", align 1
@.kor.containers.str.8 = private unnamed_addr constant [33 x i8] c"Key not found in the dictionary.\00", align 1
@kor_pool_free_list = internal unnamed_addr global [9 x ptr] zeroinitializer, align 16
@kor_pool_left = internal unnamed_addr global i64 0, align 8
@kor_pool_slab = internal unnamed_addr global ptr null, align 8
@.kor.containers.str.9 = private unnamed_addr constant [3 x i8] c"rb\00", align 1
@.kor.containers.str.10 = private unnamed_addr constant [30 x i8] c"Cannot open file for reading.\00", align 1
@.kor.containers.str.11 = private unnamed_addr constant [3 x i8] c"ab\00", align 1
@.kor.containers.str.12 = private unnamed_addr constant [3 x i8] c"wb\00", align 1
@.kor.containers.str.13 = private unnamed_addr constant [30 x i8] c"Cannot open file for writing.\00", align 1
@.kor.containers.str.14 = private unnamed_addr constant [19 x i8] c"Cannot write file.\00", align 1
@.kor.containers.str.15 = private unnamed_addr constant [2 x i8] c"{\00", align 1
@.kor.containers.str.16 = private unnamed_addr constant [3 x i8] c": \00", align 1
@.kor.containers.str.17 = private unnamed_addr constant [2 x i8] c"}\00", align 1
@.kor.containers.str.18 = private unnamed_addr constant [52 x i8] c"Memory error\0A\0AIndex out of the memory block bounds.\00", align 1
@.kor.containers.str.19 = private unnamed_addr constant [15 x i8] c"Out of memory.\00", align 1
@.kor.containers.str.20 = private unnamed_addr constant [64 x i8] c"Memory error\0A\0AThis pointer is not linked to an allocated block.\00", align 1
@kor_mem_slots = internal unnamed_addr global ptr null, align 8
@.kor.containers.str.21 = private unnamed_addr constant [50 x i8] c"Memory error\0A\0AThis memory has already been freed.\00", align 1
@.kor.containers.str.22 = private unnamed_addr constant [61 x i8] c"Type error\0A\0AExpected: num 0..255\0AReceived: out of byte range\00", align 1
@kor_mem_capacity = internal unnamed_addr global i64 0, align 8
@.kor.containers.str.23 = private unnamed_addr constant [20 x i8] c"KOR WARNING\0A\0AFile: \00", align 1
@.kor.containers.str.24 = private unnamed_addr constant [8 x i8] c"\0ALine: \00", align 1
@.kor.containers.str.25 = private unnamed_addr constant [28 x i8] c"\0A\0AWarning\0A\0AMemory block of \00", align 1
@.kor.containers.str.26 = private unnamed_addr constant [78 x i8] c" bytes was not freed.\0A\0AHint: add free for the pointer that holds this block.\0A\00", align 1
@.kor.containers.str.27 = private unnamed_addr constant [18 x i8] c"KOR ERROR\0A\0AFile: \00", align 1
@.kor.containers.str.28 = private unnamed_addr constant [3 x i8] c"\0A\0A\00", align 1
@.kor.containers.str.29 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.kor.containers.str.30 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.kor.containers.str.31 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.kor.containers.str.32 = private unnamed_addr constant [5 x i8] c"none\00", align 1
@kor_pool_lock = internal global i32 0, align 4
@kor_mem_used = internal unnamed_addr global i64 0, align 8
@.kor.containers.str.33 = private unnamed_addr constant [35 x i8] c"Memory error\0A\0AUse of freed memory.\00", align 1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none)
define dso_local void @kor_try_push(ptr noundef %0) local_unnamed_addr #0 uwtable {
  %2 = tail call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @kor_try_count)
  %3 = load i32, ptr %2, align 4
  %4 = icmp slt i32 %3, 256
  br i1 %4, label %5, label %10

5:                                                ; preds = %1
  %6 = tail call align 16 ptr @llvm.threadlocal.address.p0(ptr align 16 @kor_try_buffers)
  %7 = sext i32 %3 to i64
  %8 = getelementptr inbounds ptr, ptr %6, i64 %7
  store ptr %0, ptr %8, align 8
  %9 = add nsw i32 %3, 1
  store i32 %9, ptr %2, align 4
  br label %10

10:                                               ; preds = %5, %1
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none)
define dso_local void @kor_try_pop() local_unnamed_addr #0 uwtable {
  %1 = tail call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @kor_try_count)
  %2 = load i32, ptr %1, align 4
  %3 = icmp sgt i32 %2, 0
  br i1 %3, label %4, label %6

4:                                                ; preds = %0
  %5 = add nsw i32 %2, -1
  store i32 %5, ptr %1, align 4
  br label %6

6:                                                ; preds = %4, %0
  ret void
}

; Function Attrs: nounwind
define dso_local ptr @kor_error_text() local_unnamed_addr #2 uwtable {
  %1 = tail call align 8 ptr @llvm.threadlocal.address.p0(ptr align 8 @kor_last_error)
  %2 = load ptr, ptr %1, align 8
  %3 = icmp eq ptr %2, null
  br i1 %3, label %4, label %6

4:                                                ; preds = %0
  %5 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str, i64 noundef 0) #15
  br label %8

6:                                                ; preds = %0
  tail call void @kor_str_retain(ptr noundef nonnull %2) #15
  %7 = load ptr, ptr %1, align 8
  br label %8

8:                                                ; preds = %6, %4
  %9 = phi ptr [ %5, %4 ], [ %7, %6 ]
  ret ptr %9
}



; Function Attrs: nounwind
define dso_local void @kor_raise_text(ptr noundef %0) local_unnamed_addr #2 uwtable {
  tail call fastcc void @kor_set_error(ptr noundef %0) #16
  %2 = tail call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @kor_try_count)
  %3 = load i32, ptr %2, align 4
  %4 = icmp sgt i32 %3, 0
  br i1 %4, label %5, label %11

5:                                                ; preds = %1
  %6 = add nsw i32 %3, -1
  store i32 %6, ptr %2, align 4
  %7 = tail call align 16 ptr @llvm.threadlocal.address.p0(ptr align 16 @kor_try_buffers)
  %8 = zext nneg i32 %6 to i64
  %9 = getelementptr inbounds nuw ptr, ptr %7, i64 %8
  %10 = load ptr, ptr %9, align 8
  tail call void @longjmp(ptr noundef %10, i32 noundef 1) #15
  br label %11

11:                                               ; preds = %5, %1
  %12 = tail call ptr @kor_stderr() #15
  %13 = tail call i32 @fputs(ptr noundef %0, ptr noundef %12) #15
  tail call void @exit(i32 noundef 1) #15
  ret void
}

; Function Attrs: nounwind
define internal fastcc void @kor_set_error(ptr noundef %0) unnamed_addr #2 uwtable {
  %2 = load i8, ptr %0, align 1
  %3 = icmp eq i8 %2, 75
  br i1 %3, label %4, label %33

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 1
  %6 = load i8, ptr %5, align 1
  %7 = icmp eq i8 %6, 79
  br i1 %7, label %8, label %33

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 2
  %10 = load i8, ptr %9, align 1
  %11 = icmp eq i8 %10, 82
  br i1 %11, label %12, label %33

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 3
  %14 = load i8, ptr %13, align 1
  %15 = icmp eq i8 %14, 32
  br i1 %15, label %16, label %33

16:                                               ; preds = %12, %29
  %17 = phi i8 [ %30, %29 ], [ 75, %12 ]
  %18 = phi ptr [ %32, %29 ], [ %0, %12 ]
  %19 = phi ptr [ %31, %29 ], [ %0, %12 ]
  switch i8 %17, label %20 [
    i8 0, label %33
    i8 10, label %23
  ]

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %18, i64 1
  %22 = load i8, ptr %21, align 1
  br label %29

23:                                               ; preds = %16
  %24 = getelementptr inbounds nuw i8, ptr %18, i64 1
  %25 = load i8, ptr %24, align 1
  %26 = icmp eq i8 %25, 10
  %27 = getelementptr inbounds nuw i8, ptr %18, i64 2
  %28 = select i1 %26, ptr %27, ptr %19
  br label %29

29:                                               ; preds = %20, %23
  %30 = phi i8 [ %22, %20 ], [ %25, %23 ]
  %31 = phi ptr [ %19, %20 ], [ %28, %23 ]
  %32 = getelementptr inbounds nuw i8, ptr %18, i64 1
  br label %16

33:                                               ; preds = %16, %12, %8, %4, %1
  %34 = phi ptr [ %0, %1 ], [ %0, %12 ], [ %0, %8 ], [ %0, %4 ], [ %19, %16 ]
  br label %35

35:                                               ; preds = %35, %33
  %36 = phi i64 [ 0, %33 ], [ %40, %35 ]
  %37 = getelementptr inbounds nuw i8, ptr %34, i64 %36
  %38 = load i8, ptr %37, align 1
  %39 = icmp eq i8 %38, 0
  %40 = add nuw nsw i64 %36, 1
  br i1 %39, label %41, label %35

41:                                               ; preds = %35
  %42 = icmp eq i64 %36, 0
  br i1 %42, label %50, label %43

43:                                               ; preds = %41, %48
  %44 = phi i64 [ %45, %48 ], [ %36, %41 ]
  %45 = add nsw i64 %44, -1
  %46 = getelementptr inbounds nuw i8, ptr %34, i64 %45
  %47 = load i8, ptr %46, align 1
  switch i8 %47, label %50 [
    i8 10, label %48
    i8 13, label %48
  ]

48:                                               ; preds = %43, %43
  %49 = icmp sgt i64 %44, 1
  br i1 %49, label %43, label %50

50:                                               ; preds = %48, %43, %41
  %51 = phi i64 [ 0, %41 ], [ %44, %43 ], [ 0, %48 ]
  %52 = tail call ptr @kor_str_new(ptr noundef nonnull %34, i64 noundef %51) #15
  %53 = tail call align 8 ptr @llvm.threadlocal.address.p0(ptr align 8 @kor_last_error)
  %54 = load ptr, ptr %53, align 8
  %55 = icmp eq ptr %54, null
  br i1 %55, label %57, label %56

56:                                               ; preds = %50
  tail call void @kor_str_release(ptr noundef nonnull %54) #15
  br label %57

57:                                               ; preds = %56, %50
  store ptr %52, ptr %53, align 8
  ret void
}




; Function Attrs: nounwind
define dso_local ptr @kor_list_new(i64 noundef %0, i64 noundef %1) local_unnamed_addr #2 uwtable {
  %3 = tail call ptr @malloc(i64 noundef 48) #15
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %6

5:                                                ; preds = %2
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef nonnull @.kor.containers.str.1, i32 noundef 0) #16
  br label %6

6:                                                ; preds = %2, %5
  store ptr null, ptr %3, align 8
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store i64 0, ptr %7, align 8
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 16
  store i64 0, ptr %8, align 8
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 24
  store i64 1, ptr %9, align 8
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 32
  store i64 %0, ptr %10, align 8
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 40
  store i64 0, ptr %11, align 8
  %12 = icmp sgt i64 %1, 0
  br i1 %12, label %13, label %19

13:                                               ; preds = %6
  %14 = shl i64 %1, 3
  %15 = tail call ptr @malloc(i64 noundef %14) #15
  %16 = icmp eq ptr %15, null
  br i1 %16, label %17, label %18

17:                                               ; preds = %13
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef nonnull @.kor.containers.str.1, i32 noundef 0) #16
  br label %18

18:                                               ; preds = %13, %17
  store ptr %15, ptr %3, align 8
  store i64 %1, ptr %8, align 8
  br label %19

19:                                               ; preds = %18, %6
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #4

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local void @kor_list_retain(ptr noundef captures(address_is_null) %0) local_unnamed_addr #5 uwtable {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %7, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8
  %6 = add nsw i64 %5, 1
  store i64 %6, ptr %4, align 8
  br label %7

7:                                                ; preds = %3, %1
  ret void
}

; Function Attrs: nounwind
define dso_local void @kor_list_reserve(ptr noundef captures(none) %0, i64 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #2 uwtable {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load i64, ptr %5, align 8
  %7 = icmp sgt i64 %1, %6
  br i1 %7, label %8, label %22

8:                                                ; preds = %4
  %9 = icmp eq i64 %6, 0
  %10 = select i1 %9, i64 8, i64 %6
  br label %11

11:                                               ; preds = %11, %8
  %12 = phi i64 [ %10, %8 ], [ %14, %11 ]
  %13 = icmp slt i64 %12, %1
  %14 = shl nsw i64 %12, 1
  br i1 %13, label %11, label %15

15:                                               ; preds = %11
  %16 = load ptr, ptr %0, align 8
  %17 = shl i64 %12, 3
  %18 = tail call ptr @realloc(ptr noundef %16, i64 noundef %17) #15
  %19 = icmp eq ptr %18, null
  br i1 %19, label %20, label %21

20:                                               ; preds = %15
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef %2, i32 noundef %3) #16
  br label %21

21:                                               ; preds = %15, %20
  store ptr %18, ptr %0, align 8
  store i64 %12, ptr %5, align 8
  br label %22

22:                                               ; preds = %21, %4
  ret void
}

; Function Attrs: alwaysinline nounwind
define dso_local void @kor_list_release(ptr noundef %0) local_unnamed_addr #6 uwtable {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %34, label %3

3:                                                ; preds = %1
  %4 = tail call i32 @kor_memory_manual() #15
  %5 = icmp eq i32 %4, 0
  br i1 %5, label %6, label %34

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load i64, ptr %7, align 8
  %9 = add nsw i64 %8, -1
  store i64 %9, ptr %7, align 8
  %10 = icmp sgt i64 %8, 1
  br i1 %10, label %34, label %11

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %13 = load i64, ptr %12, align 8
  %14 = icmp sgt i64 %13, 0
  br i1 %14, label %15, label %17

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 32
  br label %19

17:                                               ; preds = %30, %11
  %18 = load ptr, ptr %0, align 8
  tail call void @free(ptr noundef %18) #15
  tail call void @free(ptr noundef nonnull %0) #15
  br label %34

19:                                               ; preds = %15, %30
  %20 = phi i64 [ %13, %15 ], [ %31, %30 ]
  %21 = phi i64 [ 0, %15 ], [ %32, %30 ]
  %22 = load i64, ptr %16, align 8
  %23 = icmp eq i64 %22, 2
  br i1 %23, label %24, label %30

24:                                               ; preds = %19
  %25 = load ptr, ptr %0, align 8
  %26 = getelementptr inbounds nuw i64, ptr %25, i64 %21
  %27 = load i64, ptr %26, align 8
  %28 = inttoptr i64 %27 to ptr
  tail call void @kor_str_release(ptr noundef %28) #15
  %29 = load i64, ptr %12, align 8
  br label %30

30:                                               ; preds = %19, %24
  %31 = phi i64 [ %20, %19 ], [ %29, %24 ]
  %32 = add nuw nsw i64 %21, 1
  %33 = icmp slt i64 %32, %31
  br i1 %33, label %19, label %17

34:                                               ; preds = %6, %1, %3, %17
  ret void
}



; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define dso_local i64 @kor_list_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 uwtable {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8
  ret i64 %3
}

; Function Attrs: alwaysinline nounwind
define dso_local void @kor_list_append_num(ptr noundef captures(none) %0, i64 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #6 uwtable {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load i64, ptr %7, align 8
  %9 = icmp eq i64 %6, %8
  br i1 %9, label %12, label %10

10:                                               ; preds = %4
  %11 = load ptr, ptr %0, align 8
  br label %27

12:                                               ; preds = %4
  %13 = icmp eq i64 %6, 0
  %14 = select i1 %13, i64 8, i64 %6
  br label %15

15:                                               ; preds = %15, %12
  %16 = phi i64 [ %14, %12 ], [ %18, %15 ]
  %17 = icmp sgt i64 %16, %6
  %18 = shl nsw i64 %16, 1
  br i1 %17, label %19, label %15

19:                                               ; preds = %15
  %20 = load ptr, ptr %0, align 8
  %21 = shl i64 %16, 3
  %22 = tail call ptr @realloc(ptr noundef %20, i64 noundef %21) #15
  %23 = icmp eq ptr %22, null
  br i1 %23, label %24, label %25

24:                                               ; preds = %19
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef %2, i32 noundef %3) #16
  br label %25

25:                                               ; preds = %19, %24
  store ptr %22, ptr %0, align 8
  store i64 %16, ptr %7, align 8
  %26 = load i64, ptr %5, align 8
  br label %27

27:                                               ; preds = %10, %25
  %28 = phi i64 [ %6, %10 ], [ %26, %25 ]
  %29 = phi ptr [ %11, %10 ], [ %22, %25 ]
  %30 = getelementptr inbounds i64, ptr %29, i64 %28
  store i64 %1, ptr %30, align 8
  %31 = load i64, ptr %5, align 8
  %32 = add nsw i64 %31, 1
  store i64 %32, ptr %5, align 8
  ret void
}

; Function Attrs: nounwind
define dso_local void @kor_list_fill_num(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #2 uwtable {
  %4 = icmp slt i64 %2, 1
  br i1 %4, label %59, label %5

5:                                                ; preds = %3
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i64, ptr %6, align 8
  %8 = add nsw i64 %7, %2
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %10 = load i64, ptr %9, align 8
  %11 = icmp sgt i64 %8, %10
  br i1 %11, label %12, label %26

12:                                               ; preds = %5
  %13 = icmp eq i64 %10, 0
  %14 = select i1 %13, i64 8, i64 %10
  br label %15

15:                                               ; preds = %15, %12
  %16 = phi i64 [ %14, %12 ], [ %18, %15 ]
  %17 = icmp slt i64 %16, %8
  %18 = shl nsw i64 %16, 1
  br i1 %17, label %15, label %19

19:                                               ; preds = %15
  %20 = load ptr, ptr %0, align 8
  %21 = shl i64 %16, 3
  %22 = tail call ptr @realloc(ptr noundef %20, i64 noundef %21) #15
  %23 = icmp eq ptr %22, null
  br i1 %23, label %24, label %25

24:                                               ; preds = %19
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef nonnull @.kor.containers.str.2, i32 noundef 0) #16
  br label %25

25:                                               ; preds = %19, %24
  store ptr %22, ptr %0, align 8
  store i64 %16, ptr %9, align 8
  br label %26

26:                                               ; preds = %5, %25
  %27 = load i64, ptr %6, align 8
  %28 = load ptr, ptr %0, align 8
  %29 = getelementptr i64, ptr %28, i64 %27
  %30 = icmp ult i64 %2, 4
  br i1 %30, label %48, label %31

31:                                               ; preds = %26
  %32 = and i64 %2, 9223372036854775804
  %33 = insertelement <2 x i64> poison, i64 %1, i64 0
  %34 = shufflevector <2 x i64> %33, <2 x i64> poison, <2 x i32> zeroinitializer
  %35 = add <2 x i64> splat (i64 2), %34
  br label %36

36:                                               ; preds = %36, %31
  %37 = phi i64 [ 0, %31 ], [ %43, %36 ]
  %38 = phi <2 x i64> [ <i64 0, i64 1>, %31 ], [ %44, %36 ]
  %39 = add nsw <2 x i64> %38, %34
  %40 = add <2 x i64> %38, %35
  %41 = getelementptr i64, ptr %29, i64 %37
  %42 = getelementptr i8, ptr %41, i64 16
  store <2 x i64> %39, ptr %41, align 8
  store <2 x i64> %40, ptr %42, align 8
  %43 = add nuw i64 %37, 4
  %44 = add <2 x i64> %38, splat (i64 4)
  %45 = icmp eq i64 %43, %32
  br i1 %45, label %46, label %36

46:                                               ; preds = %36
  %47 = icmp eq i64 %2, %32
  br i1 %47, label %50, label %48

48:                                               ; preds = %26, %46
  %49 = phi i64 [ 0, %26 ], [ %32, %46 ]
  br label %53

50:                                               ; preds = %53, %46
  %51 = load i64, ptr %6, align 8
  %52 = add nsw i64 %51, %2
  store i64 %52, ptr %6, align 8
  br label %59

53:                                               ; preds = %48, %53
  %54 = phi i64 [ %57, %53 ], [ %49, %48 ]
  %55 = add nsw i64 %54, %1
  %56 = getelementptr i64, ptr %29, i64 %54
  store i64 %55, ptr %56, align 8
  %57 = add nuw nsw i64 %54, 1
  %58 = icmp eq i64 %57, %2
  br i1 %58, label %50, label %53

59:                                               ; preds = %3, %50
  ret void
}

; Function Attrs: nounwind
define dso_local void @kor_list_fill_const(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #2 uwtable {
  %4 = icmp slt i64 %2, 1
  br i1 %4, label %41, label %5

5:                                                ; preds = %3
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i64, ptr %6, align 8
  %8 = add nsw i64 %7, %2
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %10 = load i64, ptr %9, align 8
  %11 = icmp sgt i64 %8, %10
  br i1 %11, label %14, label %12

12:                                               ; preds = %5
  %13 = load ptr, ptr %0, align 8
  br label %30

14:                                               ; preds = %5
  %15 = icmp eq i64 %10, 0
  %16 = select i1 %15, i64 8, i64 %10
  br label %17

17:                                               ; preds = %17, %14
  %18 = phi i64 [ %16, %14 ], [ %20, %17 ]
  %19 = icmp slt i64 %18, %8
  %20 = shl nsw i64 %18, 1
  br i1 %19, label %17, label %21

21:                                               ; preds = %17
  %22 = load ptr, ptr %0, align 8
  %23 = shl i64 %18, 3
  %24 = tail call ptr @realloc(ptr noundef %22, i64 noundef %23) #15
  %25 = icmp eq ptr %24, null
  br i1 %25, label %26, label %27

26:                                               ; preds = %21
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef nonnull @.kor.containers.str.2, i32 noundef 0) #16
  br label %27

27:                                               ; preds = %21, %26
  store ptr %24, ptr %0, align 8
  store i64 %18, ptr %9, align 8
  %28 = load i64, ptr %6, align 8
  %29 = add nsw i64 %28, %2
  br label %30

30:                                               ; preds = %27, %12
  %31 = phi i64 [ %8, %12 ], [ %29, %27 ]
  %32 = phi ptr [ %13, %12 ], [ %24, %27 ]
  br label %33

33:                                               ; preds = %30, %33
  %34 = phi i64 [ %35, %33 ], [ %31, %30 ]
  %35 = add nsw i64 %34, -1
  %36 = getelementptr inbounds i64, ptr %32, i64 %35
  store i64 %1, ptr %36, align 8
  %37 = load i64, ptr %6, align 8
  %38 = icmp sgt i64 %35, %37
  br i1 %38, label %33, label %39

39:                                               ; preds = %33
  %40 = add nsw i64 %37, %2
  store i64 %40, ptr %6, align 8
  br label %41

41:                                               ; preds = %3, %39
  ret void
}

; Function Attrs: alwaysinline nounwind
define dso_local i64 @kor_list_get_num(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #6 uwtable {
  %5 = icmp slt i64 %1, 0
  br i1 %5, label %10, label %6

6:                                                ; preds = %4
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i64, ptr %7, align 8
  %9 = icmp slt i64 %1, %8
  br i1 %9, label %11, label %10

10:                                               ; preds = %6, %4
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.3, ptr noundef %2, i32 noundef %3) #16
  br label %11

11:                                               ; preds = %10, %6
  %12 = load ptr, ptr %0, align 8
  %13 = getelementptr inbounds i64, ptr %12, i64 %1
  %14 = load i64, ptr %13, align 8
  ret i64 %14
}

; Function Attrs: nounwind
define internal fastcc void @kor_fail(ptr noundef %0, ptr noundef %1, i32 noundef %2) unnamed_addr #2 uwtable {
  %4 = alloca [24 x i8], align 16
  tail call fastcc void @kor_set_error(ptr noundef %0) #16
  %5 = tail call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @kor_try_count)
  %6 = load i32, ptr %5, align 4
  %7 = icmp sgt i32 %6, 0
  br i1 %7, label %8, label %14

8:                                                ; preds = %3
  %9 = add nsw i32 %6, -1
  store i32 %9, ptr %5, align 4
  %10 = tail call align 16 ptr @llvm.threadlocal.address.p0(ptr align 16 @kor_try_buffers)
  %11 = zext nneg i32 %9 to i64
  %12 = getelementptr inbounds nuw ptr, ptr %10, i64 %11
  %13 = load ptr, ptr %12, align 8
  tail call void @longjmp(ptr noundef %13, i32 noundef 1) #15
  br label %14

14:                                               ; preds = %8, %3
  %15 = tail call ptr @kor_stderr() #15
  %16 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.27, ptr noundef %15) #15
  %17 = tail call i32 @fputs(ptr noundef %1, ptr noundef %15) #15
  %18 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.24, ptr noundef %15) #15
  %19 = sext i32 %2 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #17
  %20 = icmp slt i32 %2, 0
  br i1 %20, label %21, label %24

21:                                               ; preds = %14
  %22 = tail call i32 @fputc(i32 noundef 45, ptr noundef %15) #15
  %23 = sub nsw i64 0, %19
  br label %24

24:                                               ; preds = %21, %14
  %25 = phi i64 [ %19, %14 ], [ %23, %21 ]
  br label %26

26:                                               ; preds = %24, %26
  %27 = phi i64 [ %37, %26 ], [ 1, %24 ]
  %28 = phi i64 [ %35, %26 ], [ 0, %24 ]
  %29 = phi i64 [ %34, %26 ], [ %25, %24 ]
  %30 = urem i64 %29, 10
  %31 = trunc nuw nsw i64 %30 to i8
  %32 = or disjoint i8 %31, 48
  %33 = getelementptr inbounds nuw i8, ptr %4, i64 %28
  store i8 %32, ptr %33, align 1
  %34 = udiv i64 %29, 10
  %35 = add nuw nsw i64 %28, 1
  %36 = icmp samesign ult i64 %29, 10
  %37 = add nuw i64 %27, 1
  br i1 %36, label %38, label %26

38:                                               ; preds = %26, %38
  %39 = phi i64 [ %40, %38 ], [ %27, %26 ]
  %40 = add nsw i64 %39, -1
  %41 = getelementptr inbounds nuw i8, ptr %4, i64 %40
  %42 = load i8, ptr %41, align 1
  %43 = sext i8 %42 to i32
  %44 = tail call i32 @fputc(i32 noundef %43, ptr noundef %15) #15
  %45 = trunc nuw i64 %39 to i32
  %46 = icmp sgt i32 %45, 1
  br i1 %46, label %38, label %47

47:                                               ; preds = %38
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #17
  %48 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.28, ptr noundef %15) #15
  %49 = tail call i32 @fputs(ptr noundef %0, ptr noundef %15) #15
  %50 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.29, ptr noundef %15) #15
  tail call void @exit(i32 noundef 1) #15
  ret void
}

; Function Attrs: alwaysinline nounwind
define dso_local void @kor_list_set_num(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, ptr noundef %3, i32 noundef %4) local_unnamed_addr #6 uwtable {
  %6 = icmp slt i64 %1, 0
  br i1 %6, label %11, label %7

7:                                                ; preds = %5
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i64, ptr %8, align 8
  %10 = icmp slt i64 %1, %9
  br i1 %10, label %12, label %11

11:                                               ; preds = %7, %5
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.3, ptr noundef %3, i32 noundef %4) #16
  br label %12

12:                                               ; preds = %11, %7
  %13 = load ptr, ptr %0, align 8
  %14 = getelementptr inbounds i64, ptr %13, i64 %1
  store i64 %2, ptr %14, align 8
  ret void
}

; Function Attrs: alwaysinline nounwind
define dso_local void @kor_list_insert_num(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2, ptr noundef %3, i32 noundef %4) local_unnamed_addr #6 uwtable {
  %6 = icmp slt i64 %1, 0
  br i1 %6, label %11, label %7

7:                                                ; preds = %5
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i64, ptr %8, align 8
  %10 = icmp sgt i64 %1, %9
  br i1 %10, label %11, label %14

11:                                               ; preds = %7, %5
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.3, ptr noundef %3, i32 noundef %4) #16
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %13 = load i64, ptr %12, align 8
  br label %14

14:                                               ; preds = %11, %7
  %15 = phi i64 [ %13, %11 ], [ %9, %7 ]
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %18 = load i64, ptr %17, align 8
  %19 = icmp eq i64 %15, %18
  br i1 %19, label %22, label %20

20:                                               ; preds = %14
  %21 = load ptr, ptr %0, align 8
  br label %36

22:                                               ; preds = %14
  %23 = icmp eq i64 %15, 0
  %24 = select i1 %23, i64 8, i64 %15
  br label %25

25:                                               ; preds = %25, %22
  %26 = phi i64 [ %24, %22 ], [ %28, %25 ]
  %27 = icmp sgt i64 %26, %15
  %28 = shl nsw i64 %26, 1
  br i1 %27, label %29, label %25

29:                                               ; preds = %25
  %30 = load ptr, ptr %0, align 8
  %31 = shl i64 %26, 3
  %32 = tail call ptr @realloc(ptr noundef %30, i64 noundef %31) #15
  %33 = icmp eq ptr %32, null
  br i1 %33, label %34, label %35

34:                                               ; preds = %29
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef %3, i32 noundef %4) #16
  br label %35

35:                                               ; preds = %29, %34
  store ptr %32, ptr %0, align 8
  store i64 %26, ptr %17, align 8
  br label %36

36:                                               ; preds = %20, %35
  %37 = phi ptr [ %21, %20 ], [ %32, %35 ]
  %38 = load i64, ptr %16, align 8
  %39 = icmp slt i64 %1, %38
  br i1 %39, label %40, label %47

40:                                               ; preds = %36
  %41 = getelementptr inbounds i64, ptr %37, i64 %1
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 8
  %43 = sub nsw i64 %38, %1
  %44 = shl i64 %43, 3
  %45 = tail call ptr @memmove(ptr noundef nonnull %42, ptr noundef %41, i64 noundef %44) #15
  %46 = load ptr, ptr %0, align 8
  br label %47

47:                                               ; preds = %40, %36
  %48 = phi ptr [ %46, %40 ], [ %37, %36 ]
  %49 = getelementptr inbounds i64, ptr %48, i64 %1
  store i64 %2, ptr %49, align 8
  %50 = load i64, ptr %16, align 8
  %51 = add nsw i64 %50, 1
  store i64 %51, ptr %16, align 8
  ret void
}


; Function Attrs: alwaysinline nounwind
define dso_local void @kor_list_remove_num(ptr noundef captures(none) %0, i64 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #6 uwtable {
  %5 = icmp slt i64 %1, 0
  br i1 %5, label %10, label %6

6:                                                ; preds = %4
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i64, ptr %7, align 8
  %9 = icmp slt i64 %1, %8
  br i1 %9, label %13, label %10

10:                                               ; preds = %6, %4
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.3, ptr noundef %2, i32 noundef %3) #16
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %12 = load i64, ptr %11, align 8
  br label %13

13:                                               ; preds = %10, %6
  %14 = phi i64 [ %12, %10 ], [ %8, %6 ]
  %15 = add nsw i64 %1, 1
  %16 = icmp slt i64 %15, %14
  br i1 %16, label %17, label %25

17:                                               ; preds = %13
  %18 = load ptr, ptr %0, align 8
  %19 = getelementptr inbounds i64, ptr %18, i64 %1
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 8
  %21 = xor i64 %1, -1
  %22 = add i64 %14, %21
  %23 = shl i64 %22, 3
  %24 = tail call ptr @memmove(ptr noundef %19, ptr noundef nonnull %20, i64 noundef %23) #15
  br label %25

25:                                               ; preds = %17, %13
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %27 = load i64, ptr %26, align 8
  %28 = add nsw i64 %27, -1
  store i64 %28, ptr %26, align 8
  ret void
}

; Function Attrs: alwaysinline nounwind
define dso_local i64 @kor_list_pop_num(ptr noundef captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #6 uwtable {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8
  %6 = icmp eq i64 %5, 0
  br i1 %6, label %7, label %9

7:                                                ; preds = %3
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.4, ptr noundef %1, i32 noundef %2) #16
  %8 = load i64, ptr %4, align 8
  br label %9

9:                                                ; preds = %7, %3
  %10 = phi i64 [ %8, %7 ], [ %5, %3 ]
  %11 = add nsw i64 %10, -1
  store i64 %11, ptr %4, align 8
  %12 = load ptr, ptr %0, align 8
  %13 = getelementptr inbounds i64, ptr %12, i64 %11
  %14 = load i64, ptr %13, align 8
  ret i64 %14
}

; Function Attrs: alwaysinline nounwind
define dso_local void @kor_list_append(ptr noundef captures(none) %0, i64 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #6 uwtable {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load i64, ptr %7, align 8
  %9 = icmp eq i64 %6, %8
  br i1 %9, label %10, label %24

10:                                               ; preds = %4
  %11 = icmp eq i64 %6, 0
  %12 = select i1 %11, i64 8, i64 %6
  br label %13

13:                                               ; preds = %13, %10
  %14 = phi i64 [ %12, %10 ], [ %16, %13 ]
  %15 = icmp sgt i64 %14, %6
  %16 = shl nsw i64 %14, 1
  br i1 %15, label %17, label %13

17:                                               ; preds = %13
  %18 = load ptr, ptr %0, align 8
  %19 = shl i64 %14, 3
  %20 = tail call ptr @realloc(ptr noundef %18, i64 noundef %19) #15
  %21 = icmp eq ptr %20, null
  br i1 %21, label %22, label %23

22:                                               ; preds = %17
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef %2, i32 noundef %3) #16
  br label %23

23:                                               ; preds = %17, %22
  store ptr %20, ptr %0, align 8
  store i64 %14, ptr %7, align 8
  br label %24

24:                                               ; preds = %23, %4
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %26 = load i64, ptr %25, align 8
  %27 = icmp eq i64 %26, 2
  br i1 %27, label %28, label %30

28:                                               ; preds = %24
  %29 = inttoptr i64 %1 to ptr
  tail call void @kor_str_retain(ptr noundef %29) #15
  br label %30

30:                                               ; preds = %24, %28
  %31 = load ptr, ptr %0, align 8
  %32 = load i64, ptr %5, align 8
  %33 = getelementptr inbounds i64, ptr %31, i64 %32
  store i64 %1, ptr %33, align 8
  %34 = load i64, ptr %5, align 8
  %35 = add nsw i64 %34, 1
  store i64 %35, ptr %5, align 8
  %36 = load i64, ptr %25, align 8
  %37 = icmp eq i64 %36, 2
  br i1 %37, label %38, label %45

38:                                               ; preds = %30
  %39 = inttoptr i64 %1 to ptr
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 8
  %41 = load i64, ptr %40, align 8
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %43 = load i64, ptr %42, align 8
  %44 = add nsw i64 %43, %41
  store i64 %44, ptr %42, align 8
  br label %45

45:                                               ; preds = %38, %30
  ret void
}

; Function Attrs: alwaysinline nounwind
define dso_local i64 @kor_list_get(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #6 uwtable {
  %5 = icmp slt i64 %1, 0
  br i1 %5, label %10, label %6

6:                                                ; preds = %4
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i64, ptr %7, align 8
  %9 = icmp slt i64 %1, %8
  br i1 %9, label %11, label %10

10:                                               ; preds = %6, %4
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.3, ptr noundef %2, i32 noundef %3) #16
  br label %11

11:                                               ; preds = %6, %10
  %12 = load ptr, ptr %0, align 8
  %13 = getelementptr inbounds i64, ptr %12, i64 %1
  %14 = load i64, ptr %13, align 8
  ret i64 %14
}

; Function Attrs: alwaysinline nounwind
define dso_local void @kor_list_set(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2, ptr noundef %3, i32 noundef %4) local_unnamed_addr #6 uwtable {
  %6 = icmp slt i64 %1, 0
  br i1 %6, label %11, label %7

7:                                                ; preds = %5
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i64, ptr %8, align 8
  %10 = icmp slt i64 %1, %9
  br i1 %10, label %12, label %11

11:                                               ; preds = %7, %5
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.3, ptr noundef %3, i32 noundef %4) #16
  br label %12

12:                                               ; preds = %7, %11
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %14 = load i64, ptr %13, align 8
  %15 = icmp eq i64 %14, 2
  br i1 %15, label %16, label %32

16:                                               ; preds = %12
  %17 = load ptr, ptr %0, align 8
  %18 = getelementptr inbounds i64, ptr %17, i64 %1
  %19 = load i64, ptr %18, align 8
  %20 = inttoptr i64 %19 to ptr
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 8
  %22 = load i64, ptr %21, align 8
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %24 = load i64, ptr %23, align 8
  %25 = sub nsw i64 %24, %22
  store i64 %25, ptr %23, align 8
  %26 = load i64, ptr %18, align 8
  %27 = inttoptr i64 %26 to ptr
  tail call void @kor_str_release(ptr noundef %27) #15
  %28 = load i64, ptr %13, align 8
  %29 = icmp eq i64 %28, 2
  br i1 %29, label %30, label %32

30:                                               ; preds = %16
  %31 = inttoptr i64 %2 to ptr
  tail call void @kor_str_retain(ptr noundef %31) #15
  br label %32

32:                                               ; preds = %12, %16, %30
  %33 = load ptr, ptr %0, align 8
  %34 = getelementptr inbounds i64, ptr %33, i64 %1
  store i64 %2, ptr %34, align 8
  %35 = load i64, ptr %13, align 8
  %36 = icmp eq i64 %35, 2
  br i1 %36, label %37, label %44

37:                                               ; preds = %32
  %38 = inttoptr i64 %2 to ptr
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 8
  %40 = load i64, ptr %39, align 8
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %42 = load i64, ptr %41, align 8
  %43 = add nsw i64 %42, %40
  store i64 %43, ptr %41, align 8
  br label %44

44:                                               ; preds = %37, %32
  ret void
}

; Function Attrs: alwaysinline nounwind
define dso_local void @kor_list_insert(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2, ptr noundef %3, i32 noundef %4) local_unnamed_addr #6 uwtable {
  %6 = icmp slt i64 %1, 0
  br i1 %6, label %11, label %7

7:                                                ; preds = %5
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i64, ptr %8, align 8
  %10 = icmp sgt i64 %1, %9
  br i1 %10, label %11, label %14

11:                                               ; preds = %7, %5
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.3, ptr noundef %3, i32 noundef %4) #16
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %13 = load i64, ptr %12, align 8
  br label %14

14:                                               ; preds = %11, %7
  %15 = phi i64 [ %13, %11 ], [ %9, %7 ]
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %18 = load i64, ptr %17, align 8
  %19 = icmp eq i64 %15, %18
  br i1 %19, label %20, label %34

20:                                               ; preds = %14
  %21 = icmp eq i64 %15, 0
  %22 = select i1 %21, i64 8, i64 %15
  br label %23

23:                                               ; preds = %23, %20
  %24 = phi i64 [ %22, %20 ], [ %26, %23 ]
  %25 = icmp sgt i64 %24, %15
  %26 = shl nsw i64 %24, 1
  br i1 %25, label %27, label %23

27:                                               ; preds = %23
  %28 = load ptr, ptr %0, align 8
  %29 = shl i64 %24, 3
  %30 = tail call ptr @realloc(ptr noundef %28, i64 noundef %29) #15
  %31 = icmp eq ptr %30, null
  br i1 %31, label %32, label %33

32:                                               ; preds = %27
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef %3, i32 noundef %4) #16
  br label %33

33:                                               ; preds = %27, %32
  store ptr %30, ptr %0, align 8
  store i64 %24, ptr %17, align 8
  br label %34

34:                                               ; preds = %33, %14
  %35 = load i64, ptr %16, align 8
  %36 = icmp slt i64 %1, %35
  br i1 %36, label %37, label %44

37:                                               ; preds = %34
  %38 = load ptr, ptr %0, align 8
  %39 = getelementptr inbounds i64, ptr %38, i64 %1
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 8
  %41 = sub nsw i64 %35, %1
  %42 = shl i64 %41, 3
  %43 = tail call ptr @memmove(ptr noundef nonnull %40, ptr noundef %39, i64 noundef %42) #15
  br label %44

44:                                               ; preds = %37, %34
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %46 = load i64, ptr %45, align 8
  %47 = icmp eq i64 %46, 2
  br i1 %47, label %48, label %50

48:                                               ; preds = %44
  %49 = inttoptr i64 %2 to ptr
  tail call void @kor_str_retain(ptr noundef %49) #15
  br label %50

50:                                               ; preds = %44, %48
  %51 = load ptr, ptr %0, align 8
  %52 = getelementptr inbounds i64, ptr %51, i64 %1
  store i64 %2, ptr %52, align 8
  %53 = load i64, ptr %16, align 8
  %54 = add nsw i64 %53, 1
  store i64 %54, ptr %16, align 8
  %55 = load i64, ptr %45, align 8
  %56 = icmp eq i64 %55, 2
  br i1 %56, label %57, label %64

57:                                               ; preds = %50
  %58 = inttoptr i64 %2 to ptr
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 8
  %60 = load i64, ptr %59, align 8
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %62 = load i64, ptr %61, align 8
  %63 = add nsw i64 %62, %60
  store i64 %63, ptr %61, align 8
  br label %64

64:                                               ; preds = %57, %50
  ret void
}

; Function Attrs: alwaysinline nounwind
define dso_local void @kor_list_remove(ptr noundef captures(none) %0, i64 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #6 uwtable {
  %5 = icmp slt i64 %1, 0
  br i1 %5, label %10, label %6

6:                                                ; preds = %4
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i64, ptr %7, align 8
  %9 = icmp slt i64 %1, %8
  br i1 %9, label %11, label %10

10:                                               ; preds = %6, %4
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.3, ptr noundef %2, i32 noundef %3) #16
  br label %11

11:                                               ; preds = %6, %10
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %13 = load i64, ptr %12, align 8
  %14 = icmp eq i64 %13, 2
  br i1 %14, label %15, label %27

15:                                               ; preds = %11
  %16 = load ptr, ptr %0, align 8
  %17 = getelementptr inbounds i64, ptr %16, i64 %1
  %18 = load i64, ptr %17, align 8
  %19 = inttoptr i64 %18 to ptr
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 8
  %21 = load i64, ptr %20, align 8
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %23 = load i64, ptr %22, align 8
  %24 = sub nsw i64 %23, %21
  store i64 %24, ptr %22, align 8
  %25 = load i64, ptr %17, align 8
  %26 = inttoptr i64 %25 to ptr
  tail call void @kor_str_release(ptr noundef %26) #15
  br label %27

27:                                               ; preds = %11, %15
  %28 = add nsw i64 %1, 1
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %30 = load i64, ptr %29, align 8
  %31 = icmp slt i64 %28, %30
  br i1 %31, label %32, label %41

32:                                               ; preds = %27
  %33 = load ptr, ptr %0, align 8
  %34 = getelementptr inbounds i64, ptr %33, i64 %1
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 8
  %36 = xor i64 %1, -1
  %37 = add i64 %30, %36
  %38 = shl i64 %37, 3
  %39 = tail call ptr @memmove(ptr noundef %34, ptr noundef nonnull %35, i64 noundef %38) #15
  %40 = load i64, ptr %29, align 8
  br label %41

41:                                               ; preds = %32, %27
  %42 = phi i64 [ %40, %32 ], [ %30, %27 ]
  %43 = add nsw i64 %42, -1
  store i64 %43, ptr %29, align 8
  ret void
}

; Function Attrs: alwaysinline nounwind
define dso_local i64 @kor_list_pop(ptr noundef captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #6 uwtable {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8
  %6 = icmp eq i64 %5, 0
  br i1 %6, label %7, label %9

7:                                                ; preds = %3
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.4, ptr noundef %1, i32 noundef %2) #16
  %8 = load i64, ptr %4, align 8
  br label %9

9:                                                ; preds = %7, %3
  %10 = phi i64 [ %8, %7 ], [ %5, %3 ]
  %11 = add nsw i64 %10, -1
  store i64 %11, ptr %4, align 8
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %13 = load i64, ptr %12, align 8
  %14 = icmp eq i64 %13, 2
  %15 = load ptr, ptr %0, align 8
  br i1 %14, label %16, label %25

16:                                               ; preds = %9
  %17 = getelementptr inbounds i64, ptr %15, i64 %11
  %18 = load i64, ptr %17, align 8
  %19 = inttoptr i64 %18 to ptr
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 8
  %21 = load i64, ptr %20, align 8
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %23 = load i64, ptr %22, align 8
  %24 = sub nsw i64 %23, %21
  store i64 %24, ptr %22, align 8
  br label %25

25:                                               ; preds = %16, %9
  %26 = getelementptr inbounds i64, ptr %15, i64 %11
  %27 = load i64, ptr %26, align 8
  ret i64 %27
}

; Function Attrs: alwaysinline nounwind
define dso_local void @kor_list_clear(ptr noundef captures(none) %0) local_unnamed_addr #6 uwtable {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8
  %4 = icmp sgt i64 %3, 0
  br i1 %4, label %5, label %7

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 32
  br label %9

7:                                                ; preds = %20, %1
  store i64 0, ptr %2, align 8
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40
  store i64 0, ptr %8, align 8
  ret void

9:                                                ; preds = %5, %20
  %10 = phi i64 [ %3, %5 ], [ %21, %20 ]
  %11 = phi i64 [ 0, %5 ], [ %22, %20 ]
  %12 = load i64, ptr %6, align 8
  %13 = icmp eq i64 %12, 2
  br i1 %13, label %14, label %20

14:                                               ; preds = %9
  %15 = load ptr, ptr %0, align 8
  %16 = getelementptr inbounds nuw i64, ptr %15, i64 %11
  %17 = load i64, ptr %16, align 8
  %18 = inttoptr i64 %17 to ptr
  tail call void @kor_str_release(ptr noundef %18) #15
  %19 = load i64, ptr %2, align 8
  br label %20

20:                                               ; preds = %9, %14
  %21 = phi i64 [ %10, %9 ], [ %19, %14 ]
  %22 = add nuw nsw i64 %11, 1
  %23 = icmp slt i64 %22, %21
  br i1 %23, label %9, label %7
}

; Function Attrs: nounwind
define dso_local void @kor_list_print(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 uwtable {
  %2 = tail call ptr @kor_stdout() #15
  %3 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.5, ptr noundef %2) #15
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8
  %6 = icmp sgt i64 %5, 0
  br i1 %6, label %7, label %14

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %9 = load i64, ptr %8, align 8
  %10 = load ptr, ptr %0, align 8
  %11 = load i64, ptr %10, align 8
  tail call fastcc void @kor_print_word(i64 noundef %11, i64 noundef %9) #16
  %12 = load i64, ptr %4, align 8
  %13 = icmp sgt i64 %12, 1
  br i1 %13, label %16, label %14

14:                                               ; preds = %16, %7, %1
  %15 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.7, ptr noundef %2) #15
  ret void

16:                                               ; preds = %7, %16
  %17 = phi i64 [ %23, %16 ], [ 1, %7 ]
  %18 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.6, ptr noundef %2) #15
  %19 = load ptr, ptr %0, align 8
  %20 = getelementptr inbounds nuw i64, ptr %19, i64 %17
  %21 = load i64, ptr %20, align 8
  %22 = load i64, ptr %8, align 8
  tail call fastcc void @kor_print_word(i64 noundef %21, i64 noundef %22) #16
  %23 = add nuw nsw i64 %17, 1
  %24 = load i64, ptr %4, align 8
  %25 = icmp slt i64 %23, %24
  br i1 %25, label %16, label %14
}


; Function Attrs: nounwind
define internal fastcc void @kor_print_word(i64 noundef %0, i64 noundef %1) unnamed_addr #2 uwtable {
  %3 = alloca i64, align 8
  %4 = alloca double, align 8
  store i64 %0, ptr %3, align 8
  %5 = tail call ptr @kor_stdout() #15
  switch i64 %1, label %16 [
    i64 0, label %6
    i64 1, label %7
    i64 2, label %10
    i64 3, label %12
  ]

6:                                                ; preds = %2
  tail call void @kor_print_int(i64 noundef %0) #15
  br label %18

7:                                                ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #17
  store double 0.000000e+00, ptr %4, align 8
  %8 = call ptr @memcpy(ptr noundef nonnull %4, ptr noundef nonnull %3, i64 noundef 8) #15
  %9 = load double, ptr %4, align 8
  call void @kor_print_float(double noundef %9) #15
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #17
  br label %18

10:                                               ; preds = %2
  %11 = inttoptr i64 %0 to ptr
  tail call void @kor_print_str(ptr noundef %11) #15
  br label %18

12:                                               ; preds = %2
  %13 = icmp eq i64 %0, 0
  %14 = select i1 %13, ptr @.kor.containers.str.31, ptr @.kor.containers.str.30
  %15 = tail call i32 @fputs(ptr noundef nonnull %14, ptr noundef %5) #15
  br label %18

16:                                               ; preds = %2
  %17 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.32, ptr noundef %5) #15
  br label %18

18:                                               ; preds = %16, %12, %10, %7, %6
  ret void
}

; Function Attrs: nounwind
define dso_local void @kor_list_sort(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 uwtable {
  %2 = alloca [256 x i64], align 16
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %4 = load i64, ptr %3, align 8
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %10, label %6

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i64, ptr %7, align 8
  %9 = icmp sgt i64 %8, 1
  br i1 %9, label %56, label %337

10:                                               ; preds = %1
  %11 = load ptr, ptr %0, align 8
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %13 = load i64, ptr %12, align 8
  %14 = icmp sgt i64 %13, 4
  br i1 %14, label %15, label %39

15:                                               ; preds = %10, %35
  %16 = phi i64 [ %37, %35 ], [ 4, %10 ]
  %17 = phi i64 [ %36, %35 ], [ 1, %10 ]
  %18 = getelementptr i64, ptr %11, i64 %17
  %19 = getelementptr i8, ptr %18, i64 -8
  %20 = load i64, ptr %19, align 8
  %21 = load i64, ptr %18, align 8
  %22 = icmp sgt i64 %20, %21
  br i1 %22, label %70, label %23

23:                                               ; preds = %15
  %24 = getelementptr inbounds nuw i8, ptr %18, i64 8
  %25 = load i64, ptr %24, align 8
  %26 = icmp sgt i64 %21, %25
  br i1 %26, label %70, label %27

27:                                               ; preds = %23
  %28 = getelementptr inbounds nuw i8, ptr %18, i64 16
  %29 = load i64, ptr %28, align 8
  %30 = icmp sgt i64 %25, %29
  br i1 %30, label %70, label %31

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw i64, ptr %11, i64 %16
  %33 = load i64, ptr %32, align 8
  %34 = icmp sgt i64 %29, %33
  br i1 %34, label %70, label %35

35:                                               ; preds = %31
  %36 = add nuw nsw i64 %17, 4
  %37 = add nuw nsw i64 %17, 7
  %38 = icmp slt i64 %37, %13
  br i1 %38, label %15, label %39

39:                                               ; preds = %35, %10
  %40 = phi i64 [ 1, %10 ], [ %36, %35 ]
  %41 = icmp slt i64 %40, %13
  br i1 %41, label %42, label %337

42:                                               ; preds = %39, %42
  %43 = phi i64 [ %49, %42 ], [ %40, %39 ]
  %44 = getelementptr i64, ptr %11, i64 %43
  %45 = getelementptr i8, ptr %44, i64 -8
  %46 = load i64, ptr %45, align 8
  %47 = load i64, ptr %44, align 8
  %48 = icmp sle i64 %46, %47
  %49 = add nuw nsw i64 %43, 1
  %50 = icmp slt i64 %49, %13
  %51 = select i1 %48, i1 %50, i1 false
  br i1 %51, label %42, label %66

52:                                               ; preds = %56
  %53 = add nuw nsw i64 %57, 1
  %54 = load i64, ptr %7, align 8
  %55 = icmp slt i64 %53, %54
  br i1 %55, label %56, label %337

56:                                               ; preds = %6, %52
  %57 = phi i64 [ %53, %52 ], [ 1, %6 ]
  %58 = load ptr, ptr %0, align 8
  %59 = getelementptr i64, ptr %58, i64 %57
  %60 = getelementptr i8, ptr %59, i64 -8
  %61 = load i64, ptr %60, align 8
  %62 = load i64, ptr %59, align 8
  %63 = load i64, ptr %3, align 8
  %64 = tail call fastcc i32 @kor_word_compare(i64 noundef %61, i64 noundef %62, i64 noundef %63) #16
  %65 = icmp sgt i32 %64, 0
  br i1 %65, label %67, label %52

66:                                               ; preds = %42
  br i1 %48, label %337, label %70

67:                                               ; preds = %56
  %68 = load i64, ptr %3, align 8
  %69 = icmp eq i64 %68, 0
  br i1 %69, label %70, label %277

70:                                               ; preds = %31, %27, %23, %15, %66, %67
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %72 = load i64, ptr %71, align 8
  %73 = icmp sgt i64 %72, 1
  br i1 %73, label %74, label %291

74:                                               ; preds = %70
  %75 = shl i64 %72, 3
  %76 = tail call ptr @malloc(i64 noundef %75) #15
  %77 = icmp eq ptr %76, null
  br i1 %77, label %78, label %80

78:                                               ; preds = %74
  %79 = load i64, ptr %3, align 8
  br label %277

80:                                               ; preds = %74
  %81 = load ptr, ptr %0, align 8
  %82 = ptrtoint ptr %81 to i64
  %83 = load i64, ptr %71, align 8
  %84 = icmp sgt i64 %83, 0
  %85 = add i64 %83, -1
  %86 = and i64 %83, 1
  %87 = icmp eq i64 %85, 0
  %88 = and i64 %83, 9223372036854775806
  %89 = icmp eq i64 %86, 0
  %90 = icmp ne i64 %86, 0
  %91 = and i64 %83, 1
  %92 = icmp eq i64 %85, 0
  %93 = and i64 %83, 9223372036854775806
  %94 = icmp eq i64 %91, 0
  %95 = icmp ne i64 %91, 0
  br label %136

96:                                               ; preds = %228
  %97 = ptrtoint ptr %139 to i64
  %98 = icmp ne ptr %139, %81
  %99 = and i1 %84, %98
  br i1 %99, label %100, label %335

100:                                              ; preds = %96
  %101 = icmp ult i64 %83, 6
  %102 = sub i64 %82, %97
  %103 = icmp ult i64 %102, 32
  %104 = select i1 %101, i1 true, i1 %103
  br i1 %104, label %119, label %105

105:                                              ; preds = %100
  %106 = and i64 %83, 9223372036854775804
  br label %107

107:                                              ; preds = %107, %105
  %108 = phi i64 [ 0, %105 ], [ %115, %107 ]
  %109 = getelementptr inbounds nuw i64, ptr %139, i64 %108
  %110 = getelementptr inbounds nuw i8, ptr %109, i64 16
  %111 = load <2 x i64>, ptr %109, align 8
  %112 = load <2 x i64>, ptr %110, align 8
  %113 = getelementptr inbounds nuw i64, ptr %81, i64 %108
  %114 = getelementptr inbounds nuw i8, ptr %113, i64 16
  store <2 x i64> %111, ptr %113, align 8
  store <2 x i64> %112, ptr %114, align 8
  %115 = add nuw i64 %108, 4
  %116 = icmp eq i64 %115, %106
  br i1 %116, label %117, label %107

117:                                              ; preds = %107
  %118 = icmp eq i64 %83, %106
  br i1 %118, label %335, label %119

119:                                              ; preds = %100, %117
  %120 = phi i64 [ 0, %100 ], [ %106, %117 ]
  %121 = and i64 %83, 3
  %122 = icmp eq i64 %121, 0
  br i1 %122, label %132, label %123

123:                                              ; preds = %119, %123
  %124 = phi i64 [ %129, %123 ], [ %120, %119 ]
  %125 = phi i64 [ %130, %123 ], [ 0, %119 ]
  %126 = getelementptr inbounds nuw i64, ptr %139, i64 %124
  %127 = load i64, ptr %126, align 8
  %128 = getelementptr inbounds nuw i64, ptr %81, i64 %124
  store i64 %127, ptr %128, align 8
  %129 = add nuw nsw i64 %124, 1
  %130 = add i64 %125, 1
  %131 = icmp eq i64 %130, %121
  br i1 %131, label %132, label %123

132:                                              ; preds = %123, %119
  %133 = phi i64 [ %120, %119 ], [ %129, %123 ]
  %134 = sub nsw i64 %120, %83
  %135 = icmp ugt i64 %134, -4
  br i1 %135, label %335, label %258

136:                                              ; preds = %228, %80
  %137 = phi i64 [ 0, %80 ], [ %229, %228 ]
  %138 = phi ptr [ %81, %80 ], [ %139, %228 ]
  %139 = phi ptr [ %76, %80 ], [ %138, %228 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #17
  br label %140

140:                                              ; preds = %140, %136
  %141 = phi i64 [ 0, %136 ], [ %153, %140 ]
  %142 = getelementptr inbounds nuw i64, ptr %2, i64 %141
  %143 = getelementptr inbounds nuw i8, ptr %142, i64 16
  store <2 x i64> zeroinitializer, ptr %142, align 16
  store <2 x i64> zeroinitializer, ptr %143, align 16
  %144 = getelementptr inbounds nuw i64, ptr %2, i64 %141
  %145 = getelementptr inbounds nuw i8, ptr %144, i64 32
  %146 = getelementptr inbounds nuw i8, ptr %144, i64 48
  store <2 x i64> zeroinitializer, ptr %145, align 16
  store <2 x i64> zeroinitializer, ptr %146, align 16
  %147 = getelementptr inbounds nuw i64, ptr %2, i64 %141
  %148 = getelementptr inbounds nuw i8, ptr %147, i64 64
  %149 = getelementptr inbounds nuw i8, ptr %147, i64 80
  store <2 x i64> zeroinitializer, ptr %148, align 16
  store <2 x i64> zeroinitializer, ptr %149, align 16
  %150 = getelementptr inbounds nuw i64, ptr %2, i64 %141
  %151 = getelementptr inbounds nuw i8, ptr %150, i64 96
  %152 = getelementptr inbounds nuw i8, ptr %150, i64 112
  store <2 x i64> zeroinitializer, ptr %151, align 16
  store <2 x i64> zeroinitializer, ptr %152, align 16
  %153 = add nuw nsw i64 %141, 16
  %154 = icmp eq i64 %153, 256
  br i1 %154, label %155, label %140

155:                                              ; preds = %140
  %156 = shl nuw nsw i64 %137, 3
  br i1 %84, label %157, label %169

157:                                              ; preds = %155
  br i1 %87, label %159, label %170

158:                                              ; preds = %170
  br i1 %89, label %169, label %159

159:                                              ; preds = %158, %157
  %160 = phi i64 [ 0, %157 ], [ %190, %158 ]
  tail call void @llvm.assume(i1 %90)
  %161 = getelementptr inbounds nuw i64, ptr %138, i64 %160
  %162 = load i64, ptr %161, align 8
  %163 = xor i64 %162, -9223372036854775808
  %164 = lshr i64 %163, %156
  %165 = and i64 %164, 255
  %166 = getelementptr inbounds nuw i64, ptr %2, i64 %165
  %167 = load i64, ptr %166, align 8
  %168 = add nsw i64 %167, 1
  store i64 %168, ptr %166, align 8
  br label %169

169:                                              ; preds = %159, %158, %155
  br label %195

170:                                              ; preds = %157, %170
  %171 = phi i64 [ %190, %170 ], [ 0, %157 ]
  %172 = phi i64 [ %191, %170 ], [ 0, %157 ]
  %173 = getelementptr inbounds nuw i64, ptr %138, i64 %171
  %174 = load i64, ptr %173, align 8
  %175 = xor i64 %174, -9223372036854775808
  %176 = lshr i64 %175, %156
  %177 = and i64 %176, 255
  %178 = getelementptr inbounds nuw i64, ptr %2, i64 %177
  %179 = load i64, ptr %178, align 8
  %180 = add nsw i64 %179, 1
  store i64 %180, ptr %178, align 8
  %181 = getelementptr inbounds nuw i64, ptr %138, i64 %171
  %182 = getelementptr inbounds nuw i8, ptr %181, i64 8
  %183 = load i64, ptr %182, align 8
  %184 = xor i64 %183, -9223372036854775808
  %185 = lshr i64 %184, %156
  %186 = and i64 %185, 255
  %187 = getelementptr inbounds nuw i64, ptr %2, i64 %186
  %188 = load i64, ptr %187, align 8
  %189 = add nsw i64 %188, 1
  store i64 %189, ptr %187, align 8
  %190 = add nuw nsw i64 %171, 2
  %191 = add i64 %172, 2
  %192 = icmp eq i64 %191, %88
  br i1 %192, label %158, label %170

193:                                              ; preds = %195
  br i1 %84, label %194, label %228

194:                                              ; preds = %193
  br i1 %92, label %216, label %231

195:                                              ; preds = %195, %169
  %196 = phi i64 [ 0, %169 ], [ %213, %195 ]
  %197 = phi i64 [ 0, %169 ], [ %212, %195 ]
  %198 = getelementptr inbounds nuw i64, ptr %2, i64 %196
  %199 = load i64, ptr %198, align 16
  store i64 %197, ptr %198, align 16
  %200 = add nsw i64 %199, %197
  %201 = getelementptr inbounds nuw i64, ptr %2, i64 %196
  %202 = getelementptr inbounds nuw i8, ptr %201, i64 8
  %203 = load i64, ptr %202, align 8
  store i64 %200, ptr %202, align 8
  %204 = add nsw i64 %203, %200
  %205 = getelementptr inbounds nuw i64, ptr %2, i64 %196
  %206 = getelementptr inbounds nuw i8, ptr %205, i64 16
  %207 = load i64, ptr %206, align 16
  store i64 %204, ptr %206, align 16
  %208 = add nsw i64 %207, %204
  %209 = getelementptr inbounds nuw i64, ptr %2, i64 %196
  %210 = getelementptr inbounds nuw i8, ptr %209, i64 24
  %211 = load i64, ptr %210, align 8
  store i64 %208, ptr %210, align 8
  %212 = add nsw i64 %211, %208
  %213 = add nuw nsw i64 %196, 4
  %214 = icmp eq i64 %213, 256
  br i1 %214, label %193, label %195

215:                                              ; preds = %231
  br i1 %94, label %228, label %216

216:                                              ; preds = %215, %194
  %217 = phi i64 [ 0, %194 ], [ %255, %215 ]
  tail call void @llvm.assume(i1 %95)
  %218 = getelementptr inbounds nuw i64, ptr %138, i64 %217
  %219 = load i64, ptr %218, align 8
  %220 = xor i64 %219, -9223372036854775808
  %221 = lshr i64 %220, %156
  %222 = and i64 %221, 255
  %223 = getelementptr inbounds nuw i64, ptr %2, i64 %222
  %224 = load i64, ptr %223, align 8
  %225 = getelementptr inbounds i64, ptr %139, i64 %224
  store i64 %219, ptr %225, align 8
  %226 = load i64, ptr %223, align 8
  %227 = add nsw i64 %226, 1
  store i64 %227, ptr %223, align 8
  br label %228

228:                                              ; preds = %216, %215, %193
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #17
  %229 = add nuw nsw i64 %137, 1
  %230 = icmp eq i64 %229, 8
  br i1 %230, label %96, label %136

231:                                              ; preds = %194, %231
  %232 = phi i64 [ %255, %231 ], [ 0, %194 ]
  %233 = phi i64 [ %256, %231 ], [ 0, %194 ]
  %234 = getelementptr inbounds nuw i64, ptr %138, i64 %232
  %235 = load i64, ptr %234, align 8
  %236 = xor i64 %235, -9223372036854775808
  %237 = lshr i64 %236, %156
  %238 = and i64 %237, 255
  %239 = getelementptr inbounds nuw i64, ptr %2, i64 %238
  %240 = load i64, ptr %239, align 8
  %241 = getelementptr inbounds i64, ptr %139, i64 %240
  store i64 %235, ptr %241, align 8
  %242 = load i64, ptr %239, align 8
  %243 = add nsw i64 %242, 1
  store i64 %243, ptr %239, align 8
  %244 = getelementptr inbounds nuw i64, ptr %138, i64 %232
  %245 = getelementptr inbounds nuw i8, ptr %244, i64 8
  %246 = load i64, ptr %245, align 8
  %247 = xor i64 %246, -9223372036854775808
  %248 = lshr i64 %247, %156
  %249 = and i64 %248, 255
  %250 = getelementptr inbounds nuw i64, ptr %2, i64 %249
  %251 = load i64, ptr %250, align 8
  %252 = getelementptr inbounds i64, ptr %139, i64 %251
  store i64 %246, ptr %252, align 8
  %253 = load i64, ptr %250, align 8
  %254 = add nsw i64 %253, 1
  store i64 %254, ptr %250, align 8
  %255 = add nuw nsw i64 %232, 2
  %256 = add i64 %233, 2
  %257 = icmp eq i64 %256, %93
  br i1 %257, label %215, label %231

258:                                              ; preds = %132, %258
  %259 = phi i64 [ %275, %258 ], [ %133, %132 ]
  %260 = getelementptr inbounds nuw i64, ptr %139, i64 %259
  %261 = load i64, ptr %260, align 8
  %262 = getelementptr inbounds nuw i64, ptr %81, i64 %259
  store i64 %261, ptr %262, align 8
  %263 = add nuw nsw i64 %259, 1
  %264 = getelementptr inbounds nuw i64, ptr %139, i64 %263
  %265 = load i64, ptr %264, align 8
  %266 = getelementptr inbounds nuw i64, ptr %81, i64 %263
  store i64 %265, ptr %266, align 8
  %267 = add nuw nsw i64 %259, 2
  %268 = getelementptr inbounds nuw i64, ptr %139, i64 %267
  %269 = load i64, ptr %268, align 8
  %270 = getelementptr inbounds nuw i64, ptr %81, i64 %267
  store i64 %269, ptr %270, align 8
  %271 = add nuw nsw i64 %259, 3
  %272 = getelementptr inbounds nuw i64, ptr %139, i64 %271
  %273 = load i64, ptr %272, align 8
  %274 = getelementptr inbounds nuw i64, ptr %81, i64 %271
  store i64 %273, ptr %274, align 8
  %275 = add nuw nsw i64 %259, 4
  %276 = icmp eq i64 %275, %83
  br i1 %276, label %335, label %258

277:                                              ; preds = %78, %67
  %278 = phi i64 [ %68, %67 ], [ %79, %78 ]
  %279 = icmp eq i64 %278, 2
  br i1 %279, label %280, label %291

280:                                              ; preds = %277
  %281 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %282 = load i64, ptr %281, align 8
  %283 = icmp sgt i64 %282, 1
  br i1 %283, label %284, label %291

284:                                              ; preds = %280
  %285 = shl i64 %282, 3
  %286 = tail call ptr @malloc(i64 noundef %285) #15
  %287 = icmp eq ptr %286, null
  br i1 %287, label %291, label %288

288:                                              ; preds = %284
  %289 = load ptr, ptr %0, align 8
  %290 = load i64, ptr %281, align 8
  tail call fastcc void @kor_radix_str(ptr noundef %289, ptr noundef %286, i64 noundef 0, i64 noundef %290, i64 noundef 0) #16
  br label %335

291:                                              ; preds = %70, %284, %280, %277
  %292 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %293 = load i64, ptr %292, align 8
  %294 = icmp sgt i64 %293, 1
  br i1 %294, label %295, label %337

295:                                              ; preds = %291
  %296 = lshr i64 %293, 1
  br label %297

297:                                              ; preds = %295, %303
  %298 = phi i64 [ %304, %303 ], [ %293, %295 ]
  %299 = phi i64 [ %305, %303 ], [ %296, %295 ]
  %300 = icmp slt i64 %299, %298
  br i1 %300, label %301, label %303

301:                                              ; preds = %297
  %302 = load ptr, ptr %0, align 8
  br label %307

303:                                              ; preds = %328, %297
  %304 = phi i64 [ %298, %297 ], [ %333, %328 ]
  %305 = lshr i64 %299, 1
  %306 = icmp eq i64 %305, 0
  br i1 %306, label %337, label %297

307:                                              ; preds = %301, %328
  %308 = phi ptr [ %329, %328 ], [ %302, %301 ]
  %309 = phi i64 [ %332, %328 ], [ %299, %301 ]
  %310 = getelementptr inbounds nuw i64, ptr %308, i64 %309
  %311 = load i64, ptr %310, align 8
  %312 = icmp samesign ult i64 %309, %299
  br i1 %312, label %328, label %313

313:                                              ; preds = %307, %323
  %314 = phi ptr [ %322, %323 ], [ %308, %307 ]
  %315 = phi i64 [ %316, %323 ], [ %309, %307 ]
  %316 = sub nsw i64 %315, %299
  %317 = getelementptr inbounds nuw i64, ptr %314, i64 %316
  %318 = load i64, ptr %317, align 8
  %319 = load i64, ptr %3, align 8
  %320 = tail call fastcc i32 @kor_word_compare(i64 noundef %318, i64 noundef %311, i64 noundef %319) #16
  %321 = icmp sgt i32 %320, 0
  %322 = load ptr, ptr %0, align 8
  br i1 %321, label %323, label %328

323:                                              ; preds = %313
  %324 = getelementptr inbounds i64, ptr %322, i64 %316
  %325 = load i64, ptr %324, align 8
  %326 = getelementptr inbounds nuw i64, ptr %322, i64 %315
  store i64 %325, ptr %326, align 8
  %327 = icmp slt i64 %316, %299
  br i1 %327, label %328, label %313

328:                                              ; preds = %313, %323, %307
  %329 = phi ptr [ %308, %307 ], [ %322, %323 ], [ %322, %313 ]
  %330 = phi i64 [ %309, %307 ], [ %315, %313 ], [ %316, %323 ]
  %331 = getelementptr inbounds i64, ptr %329, i64 %330
  store i64 %311, ptr %331, align 8
  %332 = add nuw nsw i64 %309, 1
  %333 = load i64, ptr %292, align 8
  %334 = icmp slt i64 %332, %333
  br i1 %334, label %307, label %303

335:                                              ; preds = %132, %258, %117, %96, %288
  %336 = phi ptr [ %286, %288 ], [ %76, %96 ], [ %76, %117 ], [ %76, %258 ], [ %76, %132 ]
  tail call void @free(ptr noundef nonnull %336) #15
  br label %337

337:                                              ; preds = %52, %303, %335, %39, %6, %291, %66
  ret void
}

; Function Attrs: nounwind
define internal fastcc range(i32 -1, 2) i32 @kor_word_compare(i64 noundef %0, i64 noundef %1, i64 noundef %2) unnamed_addr #2 uwtable {
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  %6 = alloca double, align 8
  %7 = alloca double, align 8
  store i64 %0, ptr %4, align 8
  store i64 %1, ptr %5, align 8
  switch i64 %2, label %49 [
    i64 0, label %8
    i64 1, label %13
    i64 2, label %22
    i64 3, label %44
  ]

8:                                                ; preds = %3
  %9 = icmp slt i64 %0, %1
  br i1 %9, label %49, label %10

10:                                               ; preds = %8
  %11 = icmp sgt i64 %0, %1
  %12 = zext i1 %11 to i32
  br label %49

13:                                               ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #17
  store double 0.000000e+00, ptr %6, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #17
  store double 0.000000e+00, ptr %7, align 8
  %14 = call ptr @memcpy(ptr noundef nonnull %6, ptr noundef nonnull %4, i64 noundef 8) #15
  %15 = call ptr @memcpy(ptr noundef nonnull %7, ptr noundef nonnull %5, i64 noundef 8) #15
  %16 = load double, ptr %6, align 8
  %17 = load double, ptr %7, align 8
  %18 = fcmp olt double %16, %17
  %19 = fcmp ogt double %16, %17
  %20 = zext i1 %19 to i32
  %21 = select i1 %18, i32 -1, i32 %20
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #17
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #17
  br label %49

22:                                               ; preds = %3
  %23 = inttoptr i64 %0 to ptr
  %24 = inttoptr i64 %1 to ptr
  %25 = getelementptr inbounds nuw i8, ptr %23, i64 8
  %26 = load i64, ptr %25, align 8
  %27 = getelementptr inbounds nuw i8, ptr %24, i64 8
  %28 = load i64, ptr %27, align 8
  %29 = tail call i64 @llvm.smin.i64(i64 %26, i64 %28)
  %30 = load ptr, ptr %23, align 8
  %31 = load ptr, ptr %24, align 8
  %32 = tail call i32 @memcmp(ptr noundef %30, ptr noundef %31, i64 noundef %29) #15
  %33 = icmp eq i32 %32, 0
  br i1 %33, label %37, label %34

34:                                               ; preds = %22
  %35 = icmp sgt i32 %32, -1
  %36 = select i1 %35, i32 1, i32 -1
  br label %49

37:                                               ; preds = %22
  %38 = load i64, ptr %25, align 8
  %39 = load i64, ptr %27, align 8
  %40 = icmp eq i64 %38, %39
  br i1 %40, label %49, label %41

41:                                               ; preds = %37
  %42 = icmp slt i64 %38, %39
  %43 = select i1 %42, i32 -1, i32 1
  br label %49

44:                                               ; preds = %3
  %45 = icmp slt i64 %0, %1
  br i1 %45, label %49, label %46

46:                                               ; preds = %44
  %47 = icmp sgt i64 %0, %1
  %48 = zext i1 %47 to i32
  br label %49

49:                                               ; preds = %3, %44, %34, %41, %37, %8, %46, %13, %10
  %50 = phi i32 [ -1, %44 ], [ %48, %46 ], [ %12, %10 ], [ %21, %13 ], [ -1, %8 ], [ 0, %37 ], [ %36, %34 ], [ %43, %41 ], [ 0, %3 ]
  ret i32 %50
}


; Function Attrs: nounwind
define internal fastcc void @kor_radix_str(ptr noundef captures(none) %0, ptr noundef nonnull captures(none) %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) unnamed_addr #2 uwtable {
  %6 = ptrtoint ptr %1 to i64
  %7 = ptrtoint ptr %0 to i64
  %8 = alloca [257 x i64], align 16
  %9 = alloca [257 x i64], align 16
  %10 = sub nsw i64 %3, %2
  %11 = icmp slt i64 %10, 25
  br i1 %11, label %12, label %40

12:                                               ; preds = %5
  %13 = add nsw i64 %2, 1
  %14 = icmp slt i64 %13, %3
  br i1 %14, label %15, label %280

15:                                               ; preds = %12, %35
  %16 = phi i64 [ %38, %35 ], [ %13, %12 ]
  %17 = getelementptr inbounds i64, ptr %0, i64 %16
  %18 = load i64, ptr %17, align 8
  %19 = inttoptr i64 %18 to ptr
  %20 = icmp sgt i64 %16, %2
  br i1 %20, label %21, label %35

21:                                               ; preds = %15, %31
  %22 = phi i64 [ %23, %31 ], [ %16, %15 ]
  %23 = add nsw i64 %22, -1
  %24 = getelementptr inbounds i64, ptr %0, i64 %23
  %25 = load i64, ptr %24, align 8
  %26 = inttoptr i64 %25 to ptr
  %27 = load ptr, ptr %26, align 8
  %28 = load ptr, ptr %19, align 8
  %29 = tail call i32 @strcmp(ptr noundef %27, ptr noundef %28) #15
  %30 = icmp slt i32 %29, 1
  br i1 %30, label %35, label %31

31:                                               ; preds = %21
  %32 = load i64, ptr %24, align 8
  %33 = getelementptr inbounds i64, ptr %0, i64 %22
  store i64 %32, ptr %33, align 8
  %34 = icmp sgt i64 %23, %2
  br i1 %34, label %21, label %35

35:                                               ; preds = %31, %21, %15
  %36 = phi i64 [ %16, %15 ], [ %2, %31 ], [ %22, %21 ]
  %37 = getelementptr inbounds i64, ptr %0, i64 %36
  store i64 %18, ptr %37, align 8
  %38 = add i64 %16, 1
  %39 = icmp eq i64 %38, %3
  br i1 %39, label %280, label %15

40:                                               ; preds = %5
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #17
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #17
  br label %41

41:                                               ; preds = %41, %40
  %42 = phi i64 [ 0, %40 ], [ %54, %41 ]
  %43 = getelementptr inbounds nuw i64, ptr %8, i64 %42
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 16
  store <2 x i64> zeroinitializer, ptr %43, align 16
  store <2 x i64> zeroinitializer, ptr %44, align 16
  %45 = getelementptr inbounds nuw i64, ptr %8, i64 %42
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 32
  %47 = getelementptr inbounds nuw i8, ptr %45, i64 48
  store <2 x i64> zeroinitializer, ptr %46, align 16
  store <2 x i64> zeroinitializer, ptr %47, align 16
  %48 = getelementptr inbounds nuw i64, ptr %8, i64 %42
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 64
  %50 = getelementptr inbounds nuw i8, ptr %48, i64 80
  store <2 x i64> zeroinitializer, ptr %49, align 16
  store <2 x i64> zeroinitializer, ptr %50, align 16
  %51 = getelementptr inbounds nuw i64, ptr %8, i64 %42
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 96
  %53 = getelementptr inbounds nuw i8, ptr %51, i64 112
  store <2 x i64> zeroinitializer, ptr %52, align 16
  store <2 x i64> zeroinitializer, ptr %53, align 16
  %54 = add nuw nsw i64 %42, 16
  %55 = icmp eq i64 %54, 256
  br i1 %55, label %82, label %41

56:                                               ; preds = %82
  %57 = add i64 %2, 1
  %58 = and i64 %10, 1
  %59 = icmp eq i64 %58, 0
  br i1 %59, label %79, label %60

60:                                               ; preds = %56
  %61 = getelementptr inbounds i64, ptr %0, i64 %2
  %62 = load i64, ptr %61, align 8
  %63 = inttoptr i64 %62 to ptr
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 8
  %65 = load i64, ptr %64, align 8
  %66 = icmp slt i64 %4, %65
  br i1 %66, label %67, label %72

67:                                               ; preds = %60
  %68 = load ptr, ptr %63, align 8
  %69 = getelementptr inbounds i8, ptr %68, i64 %4
  %70 = load i8, ptr %69, align 1
  %71 = zext i8 %70 to i64
  br label %72

72:                                               ; preds = %67, %60
  %73 = phi i64 [ %71, %67 ], [ 0, %60 ]
  %74 = getelementptr inbounds nuw i64, ptr %8, i64 %73
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 8
  %76 = load i64, ptr %75, align 8
  %77 = add nsw i64 %76, 1
  store i64 %77, ptr %75, align 8
  %78 = add nsw i64 %2, 1
  br label %79

79:                                               ; preds = %72, %56
  %80 = phi i64 [ %2, %56 ], [ %78, %72 ]
  %81 = icmp eq i64 %3, %57
  br i1 %81, label %85, label %87

82:                                               ; preds = %41
  %83 = getelementptr inbounds nuw i8, ptr %8, i64 2048
  store i64 0, ptr %83, align 16
  %84 = icmp slt i64 %2, %3
  br i1 %84, label %56, label %85

85:                                               ; preds = %79, %118, %82
  %86 = load i64, ptr %8, align 16
  br label %126

87:                                               ; preds = %79, %118
  %88 = phi i64 [ %124, %118 ], [ %80, %79 ]
  %89 = getelementptr inbounds i64, ptr %0, i64 %88
  %90 = load i64, ptr %89, align 8
  %91 = inttoptr i64 %90 to ptr
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 8
  %93 = load i64, ptr %92, align 8
  %94 = icmp slt i64 %4, %93
  br i1 %94, label %95, label %100

95:                                               ; preds = %87
  %96 = load ptr, ptr %91, align 8
  %97 = getelementptr inbounds i8, ptr %96, i64 %4
  %98 = load i8, ptr %97, align 1
  %99 = zext i8 %98 to i64
  br label %100

100:                                              ; preds = %87, %95
  %101 = phi i64 [ %99, %95 ], [ 0, %87 ]
  %102 = getelementptr inbounds nuw i64, ptr %8, i64 %101
  %103 = getelementptr inbounds nuw i8, ptr %102, i64 8
  %104 = load i64, ptr %103, align 8
  %105 = add nsw i64 %104, 1
  store i64 %105, ptr %103, align 8
  %106 = getelementptr i64, ptr %0, i64 %88
  %107 = getelementptr i8, ptr %106, i64 8
  %108 = load i64, ptr %107, align 8
  %109 = inttoptr i64 %108 to ptr
  %110 = getelementptr inbounds nuw i8, ptr %109, i64 8
  %111 = load i64, ptr %110, align 8
  %112 = icmp slt i64 %4, %111
  br i1 %112, label %113, label %118

113:                                              ; preds = %100
  %114 = load ptr, ptr %109, align 8
  %115 = getelementptr inbounds i8, ptr %114, i64 %4
  %116 = load i8, ptr %115, align 1
  %117 = zext i8 %116 to i64
  br label %118

118:                                              ; preds = %113, %100
  %119 = phi i64 [ %117, %113 ], [ 0, %100 ]
  %120 = getelementptr inbounds nuw i64, ptr %8, i64 %119
  %121 = getelementptr inbounds nuw i8, ptr %120, i64 8
  %122 = load i64, ptr %121, align 8
  %123 = add nsw i64 %122, 1
  store i64 %123, ptr %121, align 8
  %124 = add nsw i64 %88, 2
  %125 = icmp eq i64 %124, %3
  br i1 %125, label %85, label %87

126:                                              ; preds = %126, %85
  %127 = phi i64 [ %86, %85 ], [ %143, %126 ]
  %128 = phi i64 [ 1, %85 ], [ %144, %126 ]
  %129 = getelementptr i64, ptr %8, i64 %128
  %130 = load i64, ptr %129, align 8
  %131 = add nsw i64 %130, %127
  store i64 %131, ptr %129, align 8
  %132 = getelementptr i64, ptr %8, i64 %128
  %133 = getelementptr i8, ptr %132, i64 8
  %134 = load i64, ptr %133, align 8
  %135 = add nsw i64 %134, %131
  store i64 %135, ptr %133, align 8
  %136 = getelementptr i64, ptr %8, i64 %128
  %137 = getelementptr i8, ptr %136, i64 16
  %138 = load i64, ptr %137, align 8
  %139 = add nsw i64 %138, %135
  store i64 %139, ptr %137, align 8
  %140 = getelementptr i64, ptr %8, i64 %128
  %141 = getelementptr i8, ptr %140, i64 24
  %142 = load i64, ptr %141, align 8
  %143 = add nsw i64 %142, %139
  store i64 %143, ptr %141, align 8
  %144 = add nuw nsw i64 %128, 4
  %145 = icmp eq i64 %144, 257
  br i1 %145, label %146, label %126

146:                                              ; preds = %126, %146
  %147 = phi i64 [ %175, %146 ], [ 0, %126 ]
  %148 = getelementptr inbounds nuw i64, ptr %8, i64 %147
  %149 = getelementptr inbounds nuw i8, ptr %148, i64 16
  %150 = load <2 x i64>, ptr %148, align 16
  %151 = load <2 x i64>, ptr %149, align 16
  %152 = getelementptr inbounds nuw i64, ptr %9, i64 %147
  %153 = getelementptr inbounds nuw i8, ptr %152, i64 16
  store <2 x i64> %150, ptr %152, align 16
  store <2 x i64> %151, ptr %153, align 16
  %154 = or disjoint i64 %147, 4
  %155 = getelementptr inbounds nuw i64, ptr %8, i64 %154
  %156 = getelementptr inbounds nuw i8, ptr %155, i64 16
  %157 = load <2 x i64>, ptr %155, align 16
  %158 = load <2 x i64>, ptr %156, align 16
  %159 = getelementptr inbounds nuw i64, ptr %9, i64 %154
  %160 = getelementptr inbounds nuw i8, ptr %159, i64 16
  store <2 x i64> %157, ptr %159, align 16
  store <2 x i64> %158, ptr %160, align 16
  %161 = or disjoint i64 %147, 8
  %162 = getelementptr inbounds nuw i64, ptr %8, i64 %161
  %163 = getelementptr inbounds nuw i8, ptr %162, i64 16
  %164 = load <2 x i64>, ptr %162, align 16
  %165 = load <2 x i64>, ptr %163, align 16
  %166 = getelementptr inbounds nuw i64, ptr %9, i64 %161
  %167 = getelementptr inbounds nuw i8, ptr %166, i64 16
  store <2 x i64> %164, ptr %166, align 16
  store <2 x i64> %165, ptr %167, align 16
  %168 = or disjoint i64 %147, 12
  %169 = getelementptr inbounds nuw i64, ptr %8, i64 %168
  %170 = getelementptr inbounds nuw i8, ptr %169, i64 16
  %171 = load <2 x i64>, ptr %169, align 16
  %172 = load <2 x i64>, ptr %170, align 16
  %173 = getelementptr inbounds nuw i64, ptr %9, i64 %168
  %174 = getelementptr inbounds nuw i8, ptr %173, i64 16
  store <2 x i64> %171, ptr %173, align 16
  store <2 x i64> %172, ptr %174, align 16
  %175 = add nuw nsw i64 %147, 16
  %176 = icmp eq i64 %175, 256
  br i1 %176, label %179, label %146

177:                                              ; preds = %179
  %178 = getelementptr i64, ptr %1, i64 %2
  br label %220

179:                                              ; preds = %146
  %180 = getelementptr inbounds nuw i8, ptr %8, i64 2048
  %181 = load i64, ptr %180, align 16
  %182 = getelementptr inbounds nuw i8, ptr %9, i64 2048
  store i64 %181, ptr %182, align 16
  br i1 %84, label %177, label %241

183:                                              ; preds = %233
  %184 = sub i64 %7, %6
  %185 = icmp ult i64 %184, 32
  br i1 %185, label %202, label %186

186:                                              ; preds = %183
  %187 = and i64 %10, 9223372036854775804
  %188 = add i64 %2, %187
  br label %189

189:                                              ; preds = %189, %186
  %190 = phi i64 [ 0, %186 ], [ %198, %189 ]
  %191 = add i64 %2, %190
  %192 = getelementptr inbounds i64, ptr %1, i64 %191
  %193 = getelementptr inbounds nuw i8, ptr %192, i64 16
  %194 = load <2 x i64>, ptr %192, align 8
  %195 = load <2 x i64>, ptr %193, align 8
  %196 = getelementptr inbounds i64, ptr %0, i64 %191
  %197 = getelementptr inbounds nuw i8, ptr %196, i64 16
  store <2 x i64> %194, ptr %196, align 8
  store <2 x i64> %195, ptr %197, align 8
  %198 = add nuw i64 %190, 4
  %199 = icmp eq i64 %198, %187
  br i1 %199, label %200, label %189

200:                                              ; preds = %189
  %201 = icmp eq i64 %10, %187
  br i1 %201, label %241, label %202

202:                                              ; preds = %183, %200
  %203 = phi i64 [ %2, %183 ], [ %188, %200 ]
  %204 = sub i64 %3, %203
  %205 = and i64 %204, 3
  %206 = icmp eq i64 %205, 0
  br i1 %206, label %216, label %207

207:                                              ; preds = %202, %207
  %208 = phi i64 [ %213, %207 ], [ %203, %202 ]
  %209 = phi i64 [ %214, %207 ], [ 0, %202 ]
  %210 = getelementptr inbounds i64, ptr %1, i64 %208
  %211 = load i64, ptr %210, align 8
  %212 = getelementptr inbounds i64, ptr %0, i64 %208
  store i64 %211, ptr %212, align 8
  %213 = add nsw i64 %208, 1
  %214 = add i64 %209, 1
  %215 = icmp eq i64 %214, %205
  br i1 %215, label %216, label %207

216:                                              ; preds = %207, %202
  %217 = phi i64 [ %203, %202 ], [ %213, %207 ]
  %218 = sub i64 %203, %3
  %219 = icmp ugt i64 %218, -4
  br i1 %219, label %241, label %245

220:                                              ; preds = %177, %233
  %221 = phi i64 [ %2, %177 ], [ %239, %233 ]
  %222 = getelementptr inbounds i64, ptr %0, i64 %221
  %223 = load i64, ptr %222, align 8
  %224 = inttoptr i64 %223 to ptr
  %225 = getelementptr inbounds nuw i8, ptr %224, i64 8
  %226 = load i64, ptr %225, align 8
  %227 = icmp slt i64 %4, %226
  br i1 %227, label %228, label %233

228:                                              ; preds = %220
  %229 = load ptr, ptr %224, align 8
  %230 = getelementptr inbounds i8, ptr %229, i64 %4
  %231 = load i8, ptr %230, align 1
  %232 = zext i8 %231 to i64
  br label %233

233:                                              ; preds = %220, %228
  %234 = phi i64 [ %232, %228 ], [ 0, %220 ]
  %235 = getelementptr inbounds nuw i64, ptr %9, i64 %234
  %236 = load i64, ptr %235, align 8
  %237 = getelementptr i64, ptr %178, i64 %236
  store i64 %223, ptr %237, align 8
  %238 = add nsw i64 %236, 1
  store i64 %238, ptr %235, align 8
  %239 = add nsw i64 %221, 1
  %240 = icmp eq i64 %239, %3
  br i1 %240, label %183, label %220

241:                                              ; preds = %216, %245, %200, %179
  %242 = load i64, ptr %8, align 16
  %243 = add nsw i64 %242, %2
  %244 = add nsw i64 %4, 1
  br label %265

245:                                              ; preds = %216, %245
  %246 = phi i64 [ %262, %245 ], [ %217, %216 ]
  %247 = getelementptr inbounds i64, ptr %1, i64 %246
  %248 = load i64, ptr %247, align 8
  %249 = getelementptr inbounds i64, ptr %0, i64 %246
  store i64 %248, ptr %249, align 8
  %250 = add nsw i64 %246, 1
  %251 = getelementptr inbounds i64, ptr %1, i64 %250
  %252 = load i64, ptr %251, align 8
  %253 = getelementptr inbounds i64, ptr %0, i64 %250
  store i64 %252, ptr %253, align 8
  %254 = add nsw i64 %246, 2
  %255 = getelementptr inbounds i64, ptr %1, i64 %254
  %256 = load i64, ptr %255, align 8
  %257 = getelementptr inbounds i64, ptr %0, i64 %254
  store i64 %256, ptr %257, align 8
  %258 = add nsw i64 %246, 3
  %259 = getelementptr inbounds i64, ptr %1, i64 %258
  %260 = load i64, ptr %259, align 8
  %261 = getelementptr inbounds i64, ptr %0, i64 %258
  store i64 %260, ptr %261, align 8
  %262 = add nsw i64 %246, 4
  %263 = icmp eq i64 %262, %3
  br i1 %263, label %241, label %245

264:                                              ; preds = %276
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #17
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #17
  br label %280

265:                                              ; preds = %241, %276
  %266 = phi i64 [ 1, %241 ], [ %278, %276 ]
  %267 = phi i64 [ %243, %241 ], [ %277, %276 ]
  %268 = getelementptr inbounds nuw i64, ptr %8, i64 %266
  %269 = load i64, ptr %268, align 8
  %270 = getelementptr i8, ptr %268, i64 -8
  %271 = load i64, ptr %270, align 8
  %272 = sub nsw i64 %269, %271
  %273 = icmp sgt i64 %272, 0
  br i1 %273, label %274, label %276

274:                                              ; preds = %265
  %275 = add nsw i64 %272, %267
  tail call fastcc void @kor_radix_str(ptr noundef %0, ptr noundef %1, i64 noundef %267, i64 noundef %275, i64 noundef %244) #16
  br label %276

276:                                              ; preds = %274, %265
  %277 = phi i64 [ %275, %274 ], [ %267, %265 ]
  %278 = add nuw nsw i64 %266, 1
  %279 = icmp eq i64 %278, 256
  br i1 %279, label %264, label %265

280:                                              ; preds = %35, %12, %264
  ret void
}

; Function Attrs: nounwind
define dso_local ptr @kor_dict_new(i64 noundef %0) local_unnamed_addr #2 uwtable {
  %2 = tail call ptr @kor_pool_alloc(i64 noundef 88) #16
  %3 = icmp eq ptr %2, null
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef nonnull @.kor.containers.str.1, i32 noundef 0) #16
  br label %5

5:                                                ; preds = %1, %4
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 40
  store ptr %6, ptr %2, align 8
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 2, ptr %7, align 8
  %8 = tail call ptr @memset(ptr noundef nonnull %6, i32 noundef 0, i64 noundef 48) #15
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 16
  store i64 0, ptr %9, align 8
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i64 1, ptr %10, align 8
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 32
  store i64 %0, ptr %11, align 8
  ret ptr %2
}


; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local void @kor_dict_retain(ptr noundef captures(address_is_null) %0) local_unnamed_addr #8 uwtable {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %7, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8
  %6 = add nsw i64 %5, 1
  store i64 %6, ptr %4, align 8
  br label %7

7:                                                ; preds = %3, %1
  ret void
}

; Function Attrs: nounwind
define dso_local void @kor_dict_release(ptr noundef %0) local_unnamed_addr #2 uwtable {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %94, label %3

3:                                                ; preds = %1
  %4 = tail call i32 @kor_memory_manual() #15
  %5 = icmp eq i32 %4, 0
  br i1 %5, label %6, label %94

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load i64, ptr %7, align 8
  %9 = add nsw i64 %8, -1
  store i64 %9, ptr %7, align 8
  %10 = icmp sgt i64 %8, 1
  br i1 %10, label %94, label %11

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %13 = load i64, ptr %12, align 8
  %14 = icmp sgt i64 %13, 0
  br i1 %14, label %15, label %17

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 32
  br label %23

17:                                               ; preds = %40, %11
  %18 = load ptr, ptr %0, align 8
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %20 = icmp eq ptr %18, %19
  %21 = icmp eq ptr %18, null
  %22 = or i1 %20, %21
  br i1 %22, label %69, label %44

23:                                               ; preds = %15, %40
  %24 = phi i64 [ 0, %15 ], [ %41, %40 ]
  %25 = load ptr, ptr %0, align 8
  %26 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %25, i64 %24
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 20
  %28 = load i32, ptr %27, align 4
  %29 = icmp eq i32 %28, 1
  br i1 %29, label %30, label %40

30:                                               ; preds = %23
  %31 = load ptr, ptr %26, align 8
  tail call void @kor_str_release(ptr noundef %31) #15
  %32 = load i64, ptr %16, align 8
  %33 = icmp eq i64 %32, 2
  br i1 %33, label %34, label %40

34:                                               ; preds = %30
  %35 = load ptr, ptr %0, align 8
  %36 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %35, i64 %24
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 8
  %38 = load i64, ptr %37, align 8
  %39 = inttoptr i64 %38 to ptr
  tail call void @kor_str_release(ptr noundef %39) #15
  br label %40

40:                                               ; preds = %34, %30, %23
  %41 = add nuw nsw i64 %24, 1
  %42 = load i64, ptr %12, align 8
  %43 = icmp slt i64 %41, %42
  br i1 %43, label %23, label %17

44:                                               ; preds = %17
  %45 = getelementptr inbounds i8, ptr %18, i64 -16
  %46 = load i64, ptr %45, align 8
  %47 = add i64 %46, -9
  %48 = icmp ult i64 %47, -8
  br i1 %48, label %49, label %50

49:                                               ; preds = %44
  tail call void @free(ptr noundef nonnull %45) #15
  br label %69

50:                                               ; preds = %44
  %51 = tail call i32 @kor_runtime_threaded() #15
  %52 = icmp eq i32 %51, 0
  br i1 %52, label %63, label %53

53:                                               ; preds = %50
  %54 = atomicrmw xchg ptr @kor_pool_lock, i32 1 seq_cst, align 4
  %55 = icmp eq i32 %54, 0
  br i1 %55, label %63, label %56

56:                                               ; preds = %53, %59
  %57 = load volatile i32, ptr @kor_pool_lock, align 4
  %58 = icmp eq i32 %57, 0
  br i1 %58, label %60, label %59

59:                                               ; preds = %56, %60
  br label %56

60:                                               ; preds = %56
  %61 = atomicrmw xchg ptr @kor_pool_lock, i32 1 seq_cst, align 4
  %62 = icmp eq i32 %61, 0
  br i1 %62, label %63, label %59

63:                                               ; preds = %60, %50, %53
  %64 = getelementptr inbounds nuw ptr, ptr @kor_pool_free_list, i64 %46
  %65 = load ptr, ptr %64, align 8
  store ptr %65, ptr %18, align 8
  store ptr %18, ptr %64, align 8
  %66 = tail call i32 @kor_runtime_threaded() #15
  %67 = icmp eq i32 %66, 0
  br i1 %67, label %69, label %68

68:                                               ; preds = %63
  store atomic i32 0, ptr @kor_pool_lock release, align 4
  br label %69

69:                                               ; preds = %17, %68, %63, %49
  %70 = getelementptr inbounds i8, ptr %0, i64 -16
  %71 = load i64, ptr %70, align 8
  %72 = add i64 %71, -9
  %73 = icmp ult i64 %72, -8
  br i1 %73, label %74, label %75

74:                                               ; preds = %69
  tail call void @free(ptr noundef nonnull %70) #15
  br label %94

75:                                               ; preds = %69
  %76 = tail call i32 @kor_runtime_threaded() #15
  %77 = icmp eq i32 %76, 0
  br i1 %77, label %88, label %78

78:                                               ; preds = %75
  %79 = atomicrmw xchg ptr @kor_pool_lock, i32 1 seq_cst, align 4
  %80 = icmp eq i32 %79, 0
  br i1 %80, label %88, label %81

81:                                               ; preds = %78, %84
  %82 = load volatile i32, ptr @kor_pool_lock, align 4
  %83 = icmp eq i32 %82, 0
  br i1 %83, label %85, label %84

84:                                               ; preds = %81, %85
  br label %81

85:                                               ; preds = %81
  %86 = atomicrmw xchg ptr @kor_pool_lock, i32 1 seq_cst, align 4
  %87 = icmp eq i32 %86, 0
  br i1 %87, label %88, label %84

88:                                               ; preds = %85, %75, %78
  %89 = getelementptr inbounds nuw ptr, ptr @kor_pool_free_list, i64 %71
  %90 = load ptr, ptr %89, align 8
  store ptr %90, ptr %0, align 8
  store ptr %0, ptr %89, align 8
  %91 = tail call i32 @kor_runtime_threaded() #15
  %92 = icmp eq i32 %91, 0
  br i1 %92, label %94, label %93

93:                                               ; preds = %88
  store atomic i32 0, ptr @kor_pool_lock release, align 4
  br label %94

94:                                               ; preds = %74, %88, %93, %6, %1, %3
  ret void
}


; Function Attrs: alwaysinline nounwind
define dso_local void @kor_pool_free(ptr noundef %0) local_unnamed_addr #6 uwtable {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %28, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -16
  %5 = load i64, ptr %4, align 8
  %6 = add i64 %5, -9
  %7 = icmp ult i64 %6, -8
  br i1 %7, label %8, label %9

8:                                                ; preds = %3
  tail call void @free(ptr noundef nonnull %4) #15
  br label %28

9:                                                ; preds = %3
  %10 = tail call i32 @kor_runtime_threaded() #15
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %22, label %12

12:                                               ; preds = %9
  %13 = atomicrmw xchg ptr @kor_pool_lock, i32 1 seq_cst, align 4
  %14 = icmp eq i32 %13, 0
  br i1 %14, label %22, label %15

15:                                               ; preds = %12, %18
  %16 = load volatile i32, ptr @kor_pool_lock, align 4
  %17 = icmp eq i32 %16, 0
  br i1 %17, label %19, label %18

18:                                               ; preds = %15, %19
  br label %15

19:                                               ; preds = %15
  %20 = atomicrmw xchg ptr @kor_pool_lock, i32 1 seq_cst, align 4
  %21 = icmp eq i32 %20, 0
  br i1 %21, label %22, label %18

22:                                               ; preds = %19, %9, %12
  %23 = getelementptr inbounds nuw ptr, ptr @kor_pool_free_list, i64 %5
  %24 = load ptr, ptr %23, align 8
  store ptr %24, ptr %0, align 8
  store ptr %0, ptr %23, align 8
  %25 = tail call i32 @kor_runtime_threaded() #15
  %26 = icmp eq i32 %25, 0
  br i1 %26, label %28, label %27

27:                                               ; preds = %22
  store atomic i32 0, ptr @kor_pool_lock release, align 4
  br label %28

28:                                               ; preds = %27, %22, %8, %1
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define dso_local i64 @kor_dict_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #9 uwtable {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load i64, ptr %2, align 8
  ret i64 %3
}

; Function Attrs: nounwind
define dso_local void @kor_dict_set(ptr noundef captures(address) %0, ptr noundef %1, i64 noundef %2, ptr noundef %3, i32 noundef %4) local_unnamed_addr #2 uwtable {
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i64, ptr %6, align 8
  %8 = icmp eq i64 %7, 0
  br i1 %8, label %16, label %9

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %11 = load i64, ptr %10, align 8
  %12 = shl i64 %11, 2
  %13 = add i64 %12, 4
  %14 = mul nsw i64 %7, 3
  %15 = icmp slt i64 %13, %14
  br i1 %15, label %21, label %16

16:                                               ; preds = %5, %9
  %17 = shl nsw i64 %7, 1
  %18 = select i1 %8, i64 4, i64 %17
  tail call fastcc void @kor_dict_resize(ptr noundef nonnull %0, i64 noundef %18, ptr noundef %3, i32 noundef %4) #16
  %19 = load i64, ptr %6, align 8
  %20 = icmp eq i64 %19, 0
  br i1 %20, label %128, label %21

21:                                               ; preds = %9, %16
  %22 = phi i64 [ %19, %16 ], [ %7, %9 ]
  %23 = add i64 %22, -1
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %25 = load i64, ptr %24, align 8
  %26 = icmp sgt i64 %25, 0
  br i1 %26, label %27, label %81

27:                                               ; preds = %21
  %28 = load ptr, ptr %1, align 8
  %29 = and i64 %25, 3
  %30 = icmp ult i64 %25, 4
  br i1 %30, label %65, label %31

31:                                               ; preds = %27
  %32 = and i64 %25, 9223372036854775804
  br label %33

33:                                               ; preds = %33, %31
  %34 = phi i64 [ 0, %31 ], [ %60, %33 ]
  %35 = phi i64 [ 1469598103934665603, %31 ], [ %59, %33 ]
  %36 = phi i64 [ 0, %31 ], [ %61, %33 ]
  %37 = getelementptr inbounds nuw i8, ptr %28, i64 %34
  %38 = load i8, ptr %37, align 1
  %39 = zext i8 %38 to i64
  %40 = xor i64 %35, %39
  %41 = mul i64 %40, 1099511628211
  %42 = getelementptr inbounds nuw i8, ptr %28, i64 %34
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 1
  %44 = load i8, ptr %43, align 1
  %45 = zext i8 %44 to i64
  %46 = xor i64 %41, %45
  %47 = mul i64 %46, 1099511628211
  %48 = getelementptr inbounds nuw i8, ptr %28, i64 %34
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 2
  %50 = load i8, ptr %49, align 1
  %51 = zext i8 %50 to i64
  %52 = xor i64 %47, %51
  %53 = mul i64 %52, 1099511628211
  %54 = getelementptr inbounds nuw i8, ptr %28, i64 %34
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 3
  %56 = load i8, ptr %55, align 1
  %57 = zext i8 %56 to i64
  %58 = xor i64 %53, %57
  %59 = mul i64 %58, 1099511628211
  %60 = add nuw nsw i64 %34, 4
  %61 = add i64 %36, 4
  %62 = icmp eq i64 %61, %32
  br i1 %62, label %63, label %33

63:                                               ; preds = %33
  %64 = icmp eq i64 %29, 0
  br i1 %64, label %81, label %65

65:                                               ; preds = %63, %27
  %66 = phi i64 [ 0, %27 ], [ %60, %63 ]
  %67 = phi i64 [ 1469598103934665603, %27 ], [ %59, %63 ]
  %68 = icmp ne i64 %29, 0
  tail call void @llvm.assume(i1 %68)
  br label %69

69:                                               ; preds = %69, %65
  %70 = phi i64 [ %66, %65 ], [ %78, %69 ]
  %71 = phi i64 [ %67, %65 ], [ %77, %69 ]
  %72 = phi i64 [ 0, %65 ], [ %79, %69 ]
  %73 = getelementptr inbounds nuw i8, ptr %28, i64 %70
  %74 = load i8, ptr %73, align 1
  %75 = zext i8 %74 to i64
  %76 = xor i64 %71, %75
  %77 = mul i64 %76, 1099511628211
  %78 = add nuw nsw i64 %70, 1
  %79 = add i64 %72, 1
  %80 = icmp eq i64 %79, %29
  br i1 %80, label %81, label %69

81:                                               ; preds = %63, %69, %21
  %82 = phi i64 [ 1469598103934665603, %21 ], [ %59, %63 ], [ %77, %69 ]
  %83 = trunc i64 %82 to i32
  br label %84

84:                                               ; preds = %106, %81
  %85 = phi i64 [ %82, %81 ], [ %107, %106 ]
  %86 = and i64 %85, %23
  %87 = load ptr, ptr %0, align 8
  %88 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %87, i64 %86
  %89 = getelementptr inbounds nuw i8, ptr %88, i64 20
  %90 = load i32, ptr %89, align 4
  switch i32 %90, label %106 [
    i32 0, label %128
    i32 1, label %91
  ]

91:                                               ; preds = %84
  %92 = getelementptr inbounds nuw i8, ptr %88, i64 16
  %93 = load i32, ptr %92, align 8
  %94 = icmp eq i32 %93, %83
  br i1 %94, label %95, label %106

95:                                               ; preds = %91
  %96 = load ptr, ptr %88, align 8
  %97 = getelementptr inbounds nuw i8, ptr %96, i64 8
  %98 = load i64, ptr %97, align 8
  %99 = load i64, ptr %24, align 8
  %100 = icmp eq i64 %98, %99
  br i1 %100, label %101, label %106

101:                                              ; preds = %95
  %102 = load ptr, ptr %96, align 8
  %103 = load ptr, ptr %1, align 8
  %104 = tail call i32 @memcmp(ptr noundef %102, ptr noundef %103, i64 noundef %98) #15
  %105 = icmp eq i32 %104, 0
  br i1 %105, label %108, label %106

106:                                              ; preds = %101, %95, %91, %84
  %107 = add nuw i64 %86, 1
  br label %84

108:                                              ; preds = %101
  %109 = icmp sgt i64 %86, -1
  br i1 %109, label %110, label %128

110:                                              ; preds = %108
  %111 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %112 = load i64, ptr %111, align 8
  %113 = icmp eq i64 %112, 2
  br i1 %113, label %114, label %124

114:                                              ; preds = %110
  %115 = load ptr, ptr %0, align 8
  %116 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %115, i64 %86
  %117 = getelementptr inbounds nuw i8, ptr %116, i64 8
  %118 = load i64, ptr %117, align 8
  %119 = inttoptr i64 %118 to ptr
  tail call void @kor_str_release(ptr noundef %119) #15
  %120 = load i64, ptr %111, align 8
  %121 = icmp eq i64 %120, 2
  br i1 %121, label %122, label %124

122:                                              ; preds = %114
  %123 = inttoptr i64 %2 to ptr
  tail call void @kor_str_retain(ptr noundef %123) #15
  br label %124

124:                                              ; preds = %110, %114, %122
  %125 = load ptr, ptr %0, align 8
  %126 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %125, i64 %86
  %127 = getelementptr inbounds nuw i8, ptr %126, i64 8
  store i64 %2, ptr %127, align 8
  br label %220

128:                                              ; preds = %84, %16, %108
  %129 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %130 = load i64, ptr %129, align 8
  %131 = icmp sgt i64 %130, 0
  br i1 %131, label %132, label %186

132:                                              ; preds = %128
  %133 = load ptr, ptr %1, align 8
  %134 = and i64 %130, 3
  %135 = icmp ult i64 %130, 4
  br i1 %135, label %170, label %136

136:                                              ; preds = %132
  %137 = and i64 %130, 9223372036854775804
  br label %138

138:                                              ; preds = %138, %136
  %139 = phi i64 [ 0, %136 ], [ %165, %138 ]
  %140 = phi i64 [ 1469598103934665603, %136 ], [ %164, %138 ]
  %141 = phi i64 [ 0, %136 ], [ %166, %138 ]
  %142 = getelementptr inbounds nuw i8, ptr %133, i64 %139
  %143 = load i8, ptr %142, align 1
  %144 = zext i8 %143 to i64
  %145 = xor i64 %140, %144
  %146 = mul i64 %145, 1099511628211
  %147 = getelementptr inbounds nuw i8, ptr %133, i64 %139
  %148 = getelementptr inbounds nuw i8, ptr %147, i64 1
  %149 = load i8, ptr %148, align 1
  %150 = zext i8 %149 to i64
  %151 = xor i64 %146, %150
  %152 = mul i64 %151, 1099511628211
  %153 = getelementptr inbounds nuw i8, ptr %133, i64 %139
  %154 = getelementptr inbounds nuw i8, ptr %153, i64 2
  %155 = load i8, ptr %154, align 1
  %156 = zext i8 %155 to i64
  %157 = xor i64 %152, %156
  %158 = mul i64 %157, 1099511628211
  %159 = getelementptr inbounds nuw i8, ptr %133, i64 %139
  %160 = getelementptr inbounds nuw i8, ptr %159, i64 3
  %161 = load i8, ptr %160, align 1
  %162 = zext i8 %161 to i64
  %163 = xor i64 %158, %162
  %164 = mul i64 %163, 1099511628211
  %165 = add nuw nsw i64 %139, 4
  %166 = add i64 %141, 4
  %167 = icmp eq i64 %166, %137
  br i1 %167, label %168, label %138

168:                                              ; preds = %138
  %169 = icmp eq i64 %134, 0
  br i1 %169, label %186, label %170

170:                                              ; preds = %168, %132
  %171 = phi i64 [ 0, %132 ], [ %165, %168 ]
  %172 = phi i64 [ 1469598103934665603, %132 ], [ %164, %168 ]
  %173 = icmp ne i64 %134, 0
  tail call void @llvm.assume(i1 %173)
  br label %174

174:                                              ; preds = %174, %170
  %175 = phi i64 [ %171, %170 ], [ %183, %174 ]
  %176 = phi i64 [ %172, %170 ], [ %182, %174 ]
  %177 = phi i64 [ 0, %170 ], [ %184, %174 ]
  %178 = getelementptr inbounds nuw i8, ptr %133, i64 %175
  %179 = load i8, ptr %178, align 1
  %180 = zext i8 %179 to i64
  %181 = xor i64 %176, %180
  %182 = mul i64 %181, 1099511628211
  %183 = add nuw nsw i64 %175, 1
  %184 = add i64 %177, 1
  %185 = icmp eq i64 %184, %134
  br i1 %185, label %186, label %174

186:                                              ; preds = %168, %174, %128
  %187 = phi i64 [ 1469598103934665603, %128 ], [ %164, %168 ], [ %182, %174 ]
  %188 = trunc i64 %187 to i32
  tail call void @kor_str_retain(ptr noundef nonnull %1) #15
  %189 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %190 = load i64, ptr %189, align 8
  %191 = icmp eq i64 %190, 2
  br i1 %191, label %192, label %194

192:                                              ; preds = %186
  %193 = inttoptr i64 %2 to ptr
  tail call void @kor_str_retain(ptr noundef %193) #15
  br label %194

194:                                              ; preds = %186, %192
  %195 = load i64, ptr %6, align 8
  %196 = add i64 %195, -1
  %197 = and i64 %187, 4294967295
  %198 = and i64 %197, %196
  %199 = load ptr, ptr %0, align 8
  %200 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %199, i64 %198
  %201 = getelementptr inbounds nuw i8, ptr %200, i64 20
  %202 = load i32, ptr %201, align 4
  %203 = icmp eq i32 %202, 1
  br i1 %203, label %204, label %212

204:                                              ; preds = %194, %204
  %205 = phi i64 [ %207, %204 ], [ %198, %194 ]
  %206 = add i64 %205, 1
  %207 = and i64 %206, %196
  %208 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %199, i64 %207
  %209 = getelementptr inbounds nuw i8, ptr %208, i64 20
  %210 = load i32, ptr %209, align 4
  %211 = icmp eq i32 %210, 1
  br i1 %211, label %204, label %212

212:                                              ; preds = %204, %194
  %213 = phi ptr [ %200, %194 ], [ %208, %204 ]
  store ptr %1, ptr %213, align 8
  %214 = getelementptr inbounds nuw i8, ptr %213, i64 8
  store i64 %2, ptr %214, align 8
  %215 = getelementptr inbounds nuw i8, ptr %213, i64 16
  store i32 %188, ptr %215, align 8
  %216 = getelementptr inbounds nuw i8, ptr %213, i64 20
  store i32 1, ptr %216, align 4
  %217 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %218 = load i64, ptr %217, align 8
  %219 = add nsw i64 %218, 1
  store i64 %219, ptr %217, align 8
  br label %220

220:                                              ; preds = %212, %124
  ret void
}

; Function Attrs: nounwind
define internal fastcc void @kor_dict_resize(ptr noundef captures(address) %0, i64 noundef %1, ptr noundef %2, i32 noundef %3) unnamed_addr #2 uwtable {
  %5 = load ptr, ptr %0, align 8
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i64, ptr %6, align 8
  %8 = mul i64 %1, 24
  %9 = tail call ptr @kor_pool_alloc(i64 noundef %8) #16
  %10 = icmp eq ptr %9, null
  br i1 %10, label %11, label %12

11:                                               ; preds = %4
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef %2, i32 noundef %3) #16
  br label %12

12:                                               ; preds = %4, %11
  %13 = tail call ptr @memset(ptr noundef %9, i32 noundef 0, i64 noundef %8) #15
  store ptr %9, ptr %0, align 8
  store i64 %1, ptr %6, align 8
  %14 = icmp sgt i64 %7, 0
  br i1 %14, label %15, label %17

15:                                               ; preds = %12
  %16 = icmp eq ptr %5, null
  br label %22

17:                                               ; preds = %51, %12
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %19 = icmp eq ptr %5, %18
  %20 = icmp eq ptr %5, null
  %21 = or i1 %19, %20
  br i1 %21, label %79, label %54

22:                                               ; preds = %15, %51
  %23 = phi i64 [ 0, %15 ], [ %52, %51 ]
  br i1 %16, label %51, label %24

24:                                               ; preds = %22
  %25 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %5, i64 %23
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 20
  %27 = load i32, ptr %26, align 4
  %28 = icmp eq i32 %27, 1
  br i1 %28, label %29, label %51

29:                                               ; preds = %24
  %30 = load i64, ptr %6, align 8
  %31 = add i64 %30, -1
  %32 = getelementptr inbounds nuw i8, ptr %25, i64 16
  %33 = load i32, ptr %32, align 8
  %34 = zext i32 %33 to i64
  %35 = and i64 %31, %34
  %36 = load ptr, ptr %0, align 8
  %37 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %36, i64 %35
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 20
  %39 = load i32, ptr %38, align 4
  %40 = icmp eq i32 %39, 1
  br i1 %40, label %41, label %49

41:                                               ; preds = %29, %41
  %42 = phi i64 [ %44, %41 ], [ %35, %29 ]
  %43 = add i64 %42, 1
  %44 = and i64 %43, %31
  %45 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %36, i64 %44
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 20
  %47 = load i32, ptr %46, align 4
  %48 = icmp eq i32 %47, 1
  br i1 %48, label %41, label %49

49:                                               ; preds = %41, %29
  %50 = phi ptr [ %37, %29 ], [ %45, %41 ]
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %50, ptr noundef nonnull readonly align 8 dereferenceable(24) %25, i64 24, i1 false)
  br label %51

51:                                               ; preds = %22, %24, %49
  %52 = add nuw nsw i64 %23, 1
  %53 = icmp eq i64 %52, %7
  br i1 %53, label %17, label %22

54:                                               ; preds = %17
  %55 = getelementptr inbounds i8, ptr %5, i64 -16
  %56 = load i64, ptr %55, align 8
  %57 = add i64 %56, -9
  %58 = icmp ult i64 %57, -8
  br i1 %58, label %59, label %60

59:                                               ; preds = %54
  tail call void @free(ptr noundef nonnull %55) #15
  br label %79

60:                                               ; preds = %54
  %61 = tail call i32 @kor_runtime_threaded() #15
  %62 = icmp eq i32 %61, 0
  br i1 %62, label %73, label %63

63:                                               ; preds = %60
  %64 = atomicrmw xchg ptr @kor_pool_lock, i32 1 seq_cst, align 4
  %65 = icmp eq i32 %64, 0
  br i1 %65, label %73, label %66

66:                                               ; preds = %63, %69
  %67 = load volatile i32, ptr @kor_pool_lock, align 4
  %68 = icmp eq i32 %67, 0
  br i1 %68, label %70, label %69

69:                                               ; preds = %66, %70
  br label %66

70:                                               ; preds = %66
  %71 = atomicrmw xchg ptr @kor_pool_lock, i32 1 seq_cst, align 4
  %72 = icmp eq i32 %71, 0
  br i1 %72, label %73, label %69

73:                                               ; preds = %70, %60, %63
  %74 = getelementptr inbounds nuw ptr, ptr @kor_pool_free_list, i64 %56
  %75 = load ptr, ptr %74, align 8
  store ptr %75, ptr %5, align 8
  store ptr %5, ptr %74, align 8
  %76 = tail call i32 @kor_runtime_threaded() #15
  %77 = icmp eq i32 %76, 0
  br i1 %77, label %79, label %78

78:                                               ; preds = %73
  store atomic i32 0, ptr @kor_pool_lock release, align 4
  br label %79

79:                                               ; preds = %59, %73, %78, %17
  ret void
}

; Function Attrs: nounwind
define dso_local i64 @kor_dict_get(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #2 uwtable {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %96, label %8

8:                                                ; preds = %4
  %9 = add i64 %6, -1
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8
  %12 = icmp sgt i64 %11, 0
  br i1 %12, label %13, label %67

13:                                               ; preds = %8
  %14 = load ptr, ptr %1, align 8
  %15 = and i64 %11, 3
  %16 = icmp ult i64 %11, 4
  br i1 %16, label %51, label %17

17:                                               ; preds = %13
  %18 = and i64 %11, 9223372036854775804
  br label %19

19:                                               ; preds = %19, %17
  %20 = phi i64 [ 0, %17 ], [ %46, %19 ]
  %21 = phi i64 [ 1469598103934665603, %17 ], [ %45, %19 ]
  %22 = phi i64 [ 0, %17 ], [ %47, %19 ]
  %23 = getelementptr inbounds nuw i8, ptr %14, i64 %20
  %24 = load i8, ptr %23, align 1
  %25 = zext i8 %24 to i64
  %26 = xor i64 %21, %25
  %27 = mul i64 %26, 1099511628211
  %28 = getelementptr inbounds nuw i8, ptr %14, i64 %20
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 1
  %30 = load i8, ptr %29, align 1
  %31 = zext i8 %30 to i64
  %32 = xor i64 %27, %31
  %33 = mul i64 %32, 1099511628211
  %34 = getelementptr inbounds nuw i8, ptr %14, i64 %20
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 2
  %36 = load i8, ptr %35, align 1
  %37 = zext i8 %36 to i64
  %38 = xor i64 %33, %37
  %39 = mul i64 %38, 1099511628211
  %40 = getelementptr inbounds nuw i8, ptr %14, i64 %20
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 3
  %42 = load i8, ptr %41, align 1
  %43 = zext i8 %42 to i64
  %44 = xor i64 %39, %43
  %45 = mul i64 %44, 1099511628211
  %46 = add nuw nsw i64 %20, 4
  %47 = add i64 %22, 4
  %48 = icmp eq i64 %47, %18
  br i1 %48, label %49, label %19

49:                                               ; preds = %19
  %50 = icmp eq i64 %15, 0
  br i1 %50, label %67, label %51

51:                                               ; preds = %49, %13
  %52 = phi i64 [ 0, %13 ], [ %46, %49 ]
  %53 = phi i64 [ 1469598103934665603, %13 ], [ %45, %49 ]
  %54 = icmp ne i64 %15, 0
  tail call void @llvm.assume(i1 %54)
  br label %55

55:                                               ; preds = %55, %51
  %56 = phi i64 [ %52, %51 ], [ %64, %55 ]
  %57 = phi i64 [ %53, %51 ], [ %63, %55 ]
  %58 = phi i64 [ 0, %51 ], [ %65, %55 ]
  %59 = getelementptr inbounds nuw i8, ptr %14, i64 %56
  %60 = load i8, ptr %59, align 1
  %61 = zext i8 %60 to i64
  %62 = xor i64 %57, %61
  %63 = mul i64 %62, 1099511628211
  %64 = add nuw nsw i64 %56, 1
  %65 = add i64 %58, 1
  %66 = icmp eq i64 %65, %15
  br i1 %66, label %67, label %55

67:                                               ; preds = %49, %55, %8
  %68 = phi i64 [ 1469598103934665603, %8 ], [ %45, %49 ], [ %63, %55 ]
  %69 = trunc i64 %68 to i32
  br label %70

70:                                               ; preds = %92, %67
  %71 = phi i64 [ %68, %67 ], [ %93, %92 ]
  %72 = and i64 %71, %9
  %73 = load ptr, ptr %0, align 8
  %74 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %73, i64 %72
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 20
  %76 = load i32, ptr %75, align 4
  switch i32 %76, label %92 [
    i32 0, label %96
    i32 1, label %77
  ]

77:                                               ; preds = %70
  %78 = getelementptr inbounds nuw i8, ptr %74, i64 16
  %79 = load i32, ptr %78, align 8
  %80 = icmp eq i32 %79, %69
  br i1 %80, label %81, label %92

81:                                               ; preds = %77
  %82 = load ptr, ptr %74, align 8
  %83 = getelementptr inbounds nuw i8, ptr %82, i64 8
  %84 = load i64, ptr %83, align 8
  %85 = load i64, ptr %10, align 8
  %86 = icmp eq i64 %84, %85
  br i1 %86, label %87, label %92

87:                                               ; preds = %81
  %88 = load ptr, ptr %82, align 8
  %89 = load ptr, ptr %1, align 8
  %90 = tail call i32 @memcmp(ptr noundef %88, ptr noundef %89, i64 noundef %84) #15
  %91 = icmp eq i32 %90, 0
  br i1 %91, label %94, label %92

92:                                               ; preds = %87, %81, %77, %70
  %93 = add nuw i64 %72, 1
  br label %70

94:                                               ; preds = %87
  %95 = icmp slt i64 %72, 0
  br i1 %95, label %96, label %98

96:                                               ; preds = %70, %4, %94
  %97 = phi i64 [ %72, %94 ], [ -1, %4 ], [ -1, %70 ]
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.8, ptr noundef %2, i32 noundef %3) #16
  br label %98

98:                                               ; preds = %96, %94
  %99 = phi i64 [ %97, %96 ], [ %72, %94 ]
  %100 = load ptr, ptr %0, align 8
  %101 = getelementptr inbounds %struct.KorDictEntry, ptr %100, i64 %99
  %102 = getelementptr inbounds nuw i8, ptr %101, i64 8
  %103 = load i64, ptr %102, align 8
  ret i64 %103
}

; Function Attrs: nounwind
define dso_local range(i32 0, 2) i32 @kor_dict_has(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 uwtable {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %96, label %6

6:                                                ; preds = %2
  %7 = add i64 %4, -1
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %9 = load i64, ptr %8, align 8
  %10 = icmp sgt i64 %9, 0
  br i1 %10, label %11, label %65

11:                                               ; preds = %6
  %12 = load ptr, ptr %1, align 8
  %13 = and i64 %9, 3
  %14 = icmp ult i64 %9, 4
  br i1 %14, label %49, label %15

15:                                               ; preds = %11
  %16 = and i64 %9, 9223372036854775804
  br label %17

17:                                               ; preds = %17, %15
  %18 = phi i64 [ 0, %15 ], [ %44, %17 ]
  %19 = phi i64 [ 1469598103934665603, %15 ], [ %43, %17 ]
  %20 = phi i64 [ 0, %15 ], [ %45, %17 ]
  %21 = getelementptr inbounds nuw i8, ptr %12, i64 %18
  %22 = load i8, ptr %21, align 1
  %23 = zext i8 %22 to i64
  %24 = xor i64 %19, %23
  %25 = mul i64 %24, 1099511628211
  %26 = getelementptr inbounds nuw i8, ptr %12, i64 %18
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 1
  %28 = load i8, ptr %27, align 1
  %29 = zext i8 %28 to i64
  %30 = xor i64 %25, %29
  %31 = mul i64 %30, 1099511628211
  %32 = getelementptr inbounds nuw i8, ptr %12, i64 %18
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 2
  %34 = load i8, ptr %33, align 1
  %35 = zext i8 %34 to i64
  %36 = xor i64 %31, %35
  %37 = mul i64 %36, 1099511628211
  %38 = getelementptr inbounds nuw i8, ptr %12, i64 %18
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 3
  %40 = load i8, ptr %39, align 1
  %41 = zext i8 %40 to i64
  %42 = xor i64 %37, %41
  %43 = mul i64 %42, 1099511628211
  %44 = add nuw nsw i64 %18, 4
  %45 = add i64 %20, 4
  %46 = icmp eq i64 %45, %16
  br i1 %46, label %47, label %17

47:                                               ; preds = %17
  %48 = icmp eq i64 %13, 0
  br i1 %48, label %65, label %49

49:                                               ; preds = %47, %11
  %50 = phi i64 [ 0, %11 ], [ %44, %47 ]
  %51 = phi i64 [ 1469598103934665603, %11 ], [ %43, %47 ]
  %52 = icmp ne i64 %13, 0
  tail call void @llvm.assume(i1 %52)
  br label %53

53:                                               ; preds = %53, %49
  %54 = phi i64 [ %50, %49 ], [ %62, %53 ]
  %55 = phi i64 [ %51, %49 ], [ %61, %53 ]
  %56 = phi i64 [ 0, %49 ], [ %63, %53 ]
  %57 = getelementptr inbounds nuw i8, ptr %12, i64 %54
  %58 = load i8, ptr %57, align 1
  %59 = zext i8 %58 to i64
  %60 = xor i64 %55, %59
  %61 = mul i64 %60, 1099511628211
  %62 = add nuw nsw i64 %54, 1
  %63 = add i64 %56, 1
  %64 = icmp eq i64 %63, %13
  br i1 %64, label %65, label %53

65:                                               ; preds = %47, %53, %6
  %66 = phi i64 [ 1469598103934665603, %6 ], [ %43, %47 ], [ %61, %53 ]
  %67 = trunc i64 %66 to i32
  br label %68

68:                                               ; preds = %90, %65
  %69 = phi i64 [ %66, %65 ], [ %91, %90 ]
  %70 = and i64 %69, %7
  %71 = load ptr, ptr %0, align 8
  %72 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %71, i64 %70
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 20
  %74 = load i32, ptr %73, align 4
  switch i32 %74, label %90 [
    i32 0, label %92
    i32 1, label %75
  ]

75:                                               ; preds = %68
  %76 = getelementptr inbounds nuw i8, ptr %72, i64 16
  %77 = load i32, ptr %76, align 8
  %78 = icmp eq i32 %77, %67
  br i1 %78, label %79, label %90

79:                                               ; preds = %75
  %80 = load ptr, ptr %72, align 8
  %81 = getelementptr inbounds nuw i8, ptr %80, i64 8
  %82 = load i64, ptr %81, align 8
  %83 = load i64, ptr %8, align 8
  %84 = icmp eq i64 %82, %83
  br i1 %84, label %85, label %90

85:                                               ; preds = %79
  %86 = load ptr, ptr %80, align 8
  %87 = load ptr, ptr %1, align 8
  %88 = tail call i32 @memcmp(ptr noundef %86, ptr noundef %87, i64 noundef %82) #15
  %89 = icmp eq i32 %88, 0
  br i1 %89, label %92, label %90

90:                                               ; preds = %85, %79, %75, %68
  %91 = add nuw i64 %70, 1
  br label %68

92:                                               ; preds = %85, %68
  %93 = phi i64 [ -1, %68 ], [ %70, %85 ]
  %94 = icmp sgt i64 %93, -1
  %95 = zext i1 %94 to i32
  br label %96

96:                                               ; preds = %92, %2
  %97 = phi i32 [ 0, %2 ], [ %95, %92 ]
  ret i32 %97
}

; Function Attrs: nounwind
define dso_local void @kor_dict_remove(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #2 uwtable {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %96, label %8

8:                                                ; preds = %4
  %9 = add i64 %6, -1
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %11 = load i64, ptr %10, align 8
  %12 = icmp sgt i64 %11, 0
  br i1 %12, label %13, label %67

13:                                               ; preds = %8
  %14 = load ptr, ptr %1, align 8
  %15 = and i64 %11, 3
  %16 = icmp ult i64 %11, 4
  br i1 %16, label %51, label %17

17:                                               ; preds = %13
  %18 = and i64 %11, 9223372036854775804
  br label %19

19:                                               ; preds = %19, %17
  %20 = phi i64 [ 0, %17 ], [ %46, %19 ]
  %21 = phi i64 [ 1469598103934665603, %17 ], [ %45, %19 ]
  %22 = phi i64 [ 0, %17 ], [ %47, %19 ]
  %23 = getelementptr inbounds nuw i8, ptr %14, i64 %20
  %24 = load i8, ptr %23, align 1
  %25 = zext i8 %24 to i64
  %26 = xor i64 %21, %25
  %27 = mul i64 %26, 1099511628211
  %28 = getelementptr inbounds nuw i8, ptr %14, i64 %20
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 1
  %30 = load i8, ptr %29, align 1
  %31 = zext i8 %30 to i64
  %32 = xor i64 %27, %31
  %33 = mul i64 %32, 1099511628211
  %34 = getelementptr inbounds nuw i8, ptr %14, i64 %20
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 2
  %36 = load i8, ptr %35, align 1
  %37 = zext i8 %36 to i64
  %38 = xor i64 %33, %37
  %39 = mul i64 %38, 1099511628211
  %40 = getelementptr inbounds nuw i8, ptr %14, i64 %20
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 3
  %42 = load i8, ptr %41, align 1
  %43 = zext i8 %42 to i64
  %44 = xor i64 %39, %43
  %45 = mul i64 %44, 1099511628211
  %46 = add nuw nsw i64 %20, 4
  %47 = add i64 %22, 4
  %48 = icmp eq i64 %47, %18
  br i1 %48, label %49, label %19

49:                                               ; preds = %19
  %50 = icmp eq i64 %15, 0
  br i1 %50, label %67, label %51

51:                                               ; preds = %49, %13
  %52 = phi i64 [ 0, %13 ], [ %46, %49 ]
  %53 = phi i64 [ 1469598103934665603, %13 ], [ %45, %49 ]
  %54 = icmp ne i64 %15, 0
  tail call void @llvm.assume(i1 %54)
  br label %55

55:                                               ; preds = %55, %51
  %56 = phi i64 [ %52, %51 ], [ %64, %55 ]
  %57 = phi i64 [ %53, %51 ], [ %63, %55 ]
  %58 = phi i64 [ 0, %51 ], [ %65, %55 ]
  %59 = getelementptr inbounds nuw i8, ptr %14, i64 %56
  %60 = load i8, ptr %59, align 1
  %61 = zext i8 %60 to i64
  %62 = xor i64 %57, %61
  %63 = mul i64 %62, 1099511628211
  %64 = add nuw nsw i64 %56, 1
  %65 = add i64 %58, 1
  %66 = icmp eq i64 %65, %15
  br i1 %66, label %67, label %55

67:                                               ; preds = %49, %55, %8
  %68 = phi i64 [ 1469598103934665603, %8 ], [ %45, %49 ], [ %63, %55 ]
  %69 = trunc i64 %68 to i32
  br label %70

70:                                               ; preds = %92, %67
  %71 = phi i64 [ %68, %67 ], [ %93, %92 ]
  %72 = and i64 %71, %9
  %73 = load ptr, ptr %0, align 8
  %74 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %73, i64 %72
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 20
  %76 = load i32, ptr %75, align 4
  switch i32 %76, label %92 [
    i32 0, label %96
    i32 1, label %77
  ]

77:                                               ; preds = %70
  %78 = getelementptr inbounds nuw i8, ptr %74, i64 16
  %79 = load i32, ptr %78, align 8
  %80 = icmp eq i32 %79, %69
  br i1 %80, label %81, label %92

81:                                               ; preds = %77
  %82 = load ptr, ptr %74, align 8
  %83 = getelementptr inbounds nuw i8, ptr %82, i64 8
  %84 = load i64, ptr %83, align 8
  %85 = load i64, ptr %10, align 8
  %86 = icmp eq i64 %84, %85
  br i1 %86, label %87, label %92

87:                                               ; preds = %81
  %88 = load ptr, ptr %82, align 8
  %89 = load ptr, ptr %1, align 8
  %90 = tail call i32 @memcmp(ptr noundef %88, ptr noundef %89, i64 noundef %84) #15
  %91 = icmp eq i32 %90, 0
  br i1 %91, label %94, label %92

92:                                               ; preds = %87, %81, %77, %70
  %93 = add nuw i64 %72, 1
  br label %70

94:                                               ; preds = %87
  %95 = icmp slt i64 %72, 0
  br i1 %95, label %96, label %98

96:                                               ; preds = %70, %4, %94
  %97 = phi i64 [ %72, %94 ], [ -1, %4 ], [ -1, %70 ]
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.8, ptr noundef %2, i32 noundef %3) #16
  br label %98

98:                                               ; preds = %96, %94
  %99 = phi i64 [ %97, %96 ], [ %72, %94 ]
  %100 = load ptr, ptr %0, align 8
  %101 = getelementptr inbounds %struct.KorDictEntry, ptr %100, i64 %99
  %102 = load ptr, ptr %101, align 8
  tail call void @kor_str_release(ptr noundef %102) #15
  %103 = getelementptr inbounds nuw i8, ptr %101, i64 8
  %104 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %105 = load i64, ptr %104, align 8
  %106 = icmp eq i64 %105, 2
  br i1 %106, label %107, label %110

107:                                              ; preds = %98
  %108 = load i64, ptr %103, align 8
  %109 = inttoptr i64 %108 to ptr
  tail call void @kor_str_release(ptr noundef %109) #15
  br label %110

110:                                              ; preds = %98, %107
  %111 = getelementptr inbounds nuw i8, ptr %101, i64 20
  store i32 2, ptr %111, align 4
  store ptr null, ptr %101, align 8
  store i64 0, ptr %103, align 8
  %112 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %113 = load i64, ptr %112, align 8
  %114 = add nsw i64 %113, -1
  store i64 %114, ptr %112, align 8
  ret void
}

; Function Attrs: nounwind
define dso_local ptr @kor_dict_keys(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 uwtable {
  %2 = tail call ptr @malloc(i64 noundef 48) #15
  %3 = icmp eq ptr %2, null
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef nonnull @.kor.containers.str.1, i32 noundef 0) #16
  br label %5

5:                                                ; preds = %1, %4
  store ptr null, ptr %2, align 8
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 8
  store i64 0, ptr %6, align 8
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 16
  store i64 0, ptr %7, align 8
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 24
  store i64 1, ptr %8, align 8
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 32
  store i64 2, ptr %9, align 8
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 40
  store i64 0, ptr %10, align 8
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %12 = load i64, ptr %11, align 8
  %13 = icmp sgt i64 %12, 0
  br i1 %13, label %15, label %14

14:                                               ; preds = %64, %5
  ret ptr %2

15:                                               ; preds = %5, %64
  %16 = phi ptr [ %65, %64 ], [ null, %5 ]
  %17 = phi i64 [ %66, %64 ], [ 2, %5 ]
  %18 = phi ptr [ %67, %64 ], [ null, %5 ]
  %19 = phi i64 [ %68, %64 ], [ 0, %5 ]
  %20 = phi i64 [ %69, %64 ], [ 0, %5 ]
  %21 = load ptr, ptr %0, align 8
  %22 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %21, i64 %20
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 20
  %24 = load i32, ptr %23, align 4
  %25 = icmp eq i32 %24, 1
  br i1 %25, label %26, label %64

26:                                               ; preds = %15
  %27 = load ptr, ptr %22, align 8
  %28 = ptrtoint ptr %27 to i64
  %29 = load i64, ptr %7, align 8
  %30 = icmp eq i64 %19, %29
  br i1 %30, label %31, label %45

31:                                               ; preds = %26
  %32 = icmp eq i64 %19, 0
  %33 = select i1 %32, i64 8, i64 %19
  br label %34

34:                                               ; preds = %34, %31
  %35 = phi i64 [ %33, %31 ], [ %37, %34 ]
  %36 = icmp sgt i64 %35, %19
  %37 = shl nsw i64 %35, 1
  br i1 %36, label %38, label %34

38:                                               ; preds = %34
  %39 = shl i64 %35, 3
  %40 = tail call ptr @realloc(ptr noundef %18, i64 noundef %39) #15
  %41 = icmp eq ptr %40, null
  br i1 %41, label %42, label %43

42:                                               ; preds = %38
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef nonnull @.kor.containers.str.1, i32 noundef 0) #16
  br label %43

43:                                               ; preds = %38, %42
  store ptr %40, ptr %2, align 8
  store i64 %35, ptr %7, align 8
  %44 = load i64, ptr %9, align 8
  br label %45

45:                                               ; preds = %43, %26
  %46 = phi ptr [ %40, %43 ], [ %16, %26 ]
  %47 = phi i64 [ %44, %43 ], [ %17, %26 ]
  %48 = icmp eq i64 %47, 2
  br i1 %48, label %49, label %51

49:                                               ; preds = %45
  tail call void @kor_str_retain(ptr noundef %27) #15
  %50 = load ptr, ptr %2, align 8
  br label %51

51:                                               ; preds = %45, %49
  %52 = phi ptr [ %46, %45 ], [ %50, %49 ]
  %53 = load i64, ptr %6, align 8
  %54 = getelementptr inbounds i64, ptr %52, i64 %53
  store i64 %28, ptr %54, align 8
  %55 = load i64, ptr %6, align 8
  %56 = add nsw i64 %55, 1
  store i64 %56, ptr %6, align 8
  %57 = load i64, ptr %9, align 8
  %58 = icmp eq i64 %57, 2
  br i1 %58, label %59, label %64

59:                                               ; preds = %51
  %60 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %61 = load i64, ptr %60, align 8
  %62 = load i64, ptr %10, align 8
  %63 = add nsw i64 %62, %61
  store i64 %63, ptr %10, align 8
  br label %64

64:                                               ; preds = %59, %51, %15
  %65 = phi ptr [ %52, %59 ], [ %52, %51 ], [ %16, %15 ]
  %66 = phi i64 [ 2, %59 ], [ %57, %51 ], [ %17, %15 ]
  %67 = phi ptr [ %52, %59 ], [ %52, %51 ], [ %18, %15 ]
  %68 = phi i64 [ %56, %59 ], [ %56, %51 ], [ %19, %15 ]
  %69 = add nuw nsw i64 %20, 1
  %70 = load i64, ptr %11, align 8
  %71 = icmp slt i64 %69, %70
  br i1 %71, label %15, label %14
}

; Function Attrs: alwaysinline nounwind
define dso_local i64 @kor_str_find(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 uwtable {
  %3 = load ptr, ptr %0, align 8
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8
  %6 = load ptr, ptr %1, align 8
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %8 = load i64, ptr %7, align 8
  %9 = tail call fastcc i64 @kor_find_bytes(ptr noundef %3, i64 noundef %5, ptr noundef %6, i64 noundef %8, i64 noundef 0) #16
  ret i64 %9
}

; Function Attrs: nounwind
define internal fastcc i64 @kor_find_bytes(ptr noundef %0, i64 noundef %1, ptr noundef %2, i64 noundef %3, i64 noundef %4) unnamed_addr #2 uwtable {
  %6 = tail call i64 @llvm.smax.i64(i64 %4, i64 0)
  %7 = icmp eq i64 %3, 0
  %8 = icmp sgt i64 %6, %1
  br i1 %7, label %9, label %11

9:                                                ; preds = %5
  %10 = select i1 %8, i64 -1, i64 %6
  br label %71

11:                                               ; preds = %5
  %12 = sub nsw i64 %1, %6
  %13 = icmp sgt i64 %3, %12
  %14 = select i1 %8, i1 true, i1 %13
  br i1 %14, label %71, label %15

15:                                               ; preds = %11
  %16 = sub nsw i64 %1, %3
  %17 = load i8, ptr %2, align 1
  %18 = zext i8 %17 to i32
  %19 = add i64 %16, 1
  %20 = ptrtoint ptr %0 to i64
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 1
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 2
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 3
  %24 = icmp sgt i64 %6, %16
  br i1 %24, label %71, label %25

25:                                               ; preds = %15, %68
  %26 = phi i64 [ %69, %68 ], [ %6, %15 ]
  %27 = getelementptr inbounds i8, ptr %0, i64 %26
  %28 = sub i64 %19, %26
  %29 = tail call ptr @memchr(ptr noundef %27, i32 noundef %18, i64 noundef %28) #15
  %30 = icmp eq ptr %29, null
  br i1 %30, label %71, label %31

31:                                               ; preds = %25
  %32 = ptrtoint ptr %29 to i64
  %33 = sub i64 %32, %20
  %34 = getelementptr inbounds i8, ptr %0, i64 %33
  switch i64 %3, label %65 [
    i64 1, label %71
    i64 2, label %35
    i64 3, label %40
    i64 4, label %50
  ]

35:                                               ; preds = %31
  %36 = getelementptr inbounds nuw i8, ptr %34, i64 1
  %37 = load i8, ptr %36, align 1
  %38 = load i8, ptr %21, align 1
  %39 = icmp eq i8 %37, %38
  br i1 %39, label %71, label %68

40:                                               ; preds = %31
  %41 = getelementptr inbounds nuw i8, ptr %34, i64 1
  %42 = load i8, ptr %41, align 1
  %43 = load i8, ptr %21, align 1
  %44 = icmp eq i8 %42, %43
  br i1 %44, label %45, label %68

45:                                               ; preds = %40
  %46 = getelementptr inbounds nuw i8, ptr %34, i64 2
  %47 = load i8, ptr %46, align 1
  %48 = load i8, ptr %22, align 1
  %49 = icmp eq i8 %47, %48
  br i1 %49, label %71, label %68

50:                                               ; preds = %31
  %51 = getelementptr inbounds nuw i8, ptr %34, i64 1
  %52 = load i8, ptr %51, align 1
  %53 = load i8, ptr %21, align 1
  %54 = icmp eq i8 %52, %53
  br i1 %54, label %55, label %68

55:                                               ; preds = %50
  %56 = getelementptr inbounds nuw i8, ptr %34, i64 2
  %57 = load i8, ptr %56, align 1
  %58 = load i8, ptr %22, align 1
  %59 = icmp eq i8 %57, %58
  br i1 %59, label %60, label %68

60:                                               ; preds = %55
  %61 = getelementptr inbounds nuw i8, ptr %34, i64 3
  %62 = load i8, ptr %61, align 1
  %63 = load i8, ptr %23, align 1
  %64 = icmp eq i8 %62, %63
  br i1 %64, label %71, label %68

65:                                               ; preds = %31
  %66 = tail call i32 @memcmp(ptr noundef %34, ptr noundef nonnull %2, i64 noundef %3) #15
  %67 = icmp eq i32 %66, 0
  br i1 %67, label %71, label %68

68:                                               ; preds = %50, %55, %40, %65, %35, %60, %45
  %69 = add nsw i64 %33, 1
  %70 = icmp slt i64 %33, %16
  br i1 %70, label %25, label %71

71:                                               ; preds = %45, %60, %35, %65, %68, %25, %31, %15, %11, %9
  %72 = phi i64 [ %10, %9 ], [ -1, %11 ], [ -1, %15 ], [ %33, %31 ], [ %33, %45 ], [ %33, %60 ], [ %33, %35 ], [ -1, %25 ], [ -1, %68 ], [ %33, %65 ]
  ret i64 %72
}

; Function Attrs: nounwind
define dso_local ptr @kor_str_append_repeated(ptr noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #2 uwtable {
  %4 = icmp slt i64 %2, 1
  br i1 %4, label %11, label %5

5:                                                ; preds = %3
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i64, ptr %6, align 8
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %9 = load i64, ptr %8, align 8
  %10 = icmp eq i64 %9, 1
  br i1 %10, label %12, label %53

11:                                               ; preds = %3
  tail call void @kor_str_retain(ptr noundef %0) #15
  br label %63

12:                                               ; preds = %53, %5
  %13 = phi ptr [ %0, %5 ], [ %57, %53 ]
  %14 = phi i64 [ %7, %5 ], [ %59, %53 ]
  %15 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %16 = add nsw i64 %14, %2
  %17 = getelementptr inbounds nuw i8, ptr %13, i64 16
  %18 = load i64, ptr %17, align 8
  %19 = icmp slt i64 %16, %18
  %20 = load ptr, ptr %13, align 8
  br i1 %19, label %44, label %21

21:                                               ; preds = %12
  %22 = add nsw i64 %16, 1
  %23 = shl nsw i64 %18, 1
  %24 = tail call i64 @llvm.smax.i64(i64 %23, i64 %22)
  %25 = getelementptr inbounds nuw i8, ptr %13, i64 32
  %26 = icmp eq ptr %20, %25
  br i1 %26, label %27, label %36

27:                                               ; preds = %21
  %28 = tail call ptr @malloc(i64 noundef %24) #15
  %29 = icmp eq ptr %28, null
  br i1 %29, label %30, label %32

30:                                               ; preds = %27
  %31 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str, i64 noundef 0) #15
  br label %63

32:                                               ; preds = %27
  %33 = load ptr, ptr %13, align 8
  %34 = load i64, ptr %15, align 8
  %35 = tail call ptr @memcpy(ptr noundef nonnull %28, ptr noundef %33, i64 noundef %34) #15
  br label %41

36:                                               ; preds = %21
  %37 = tail call ptr @realloc(ptr noundef %20, i64 noundef %24) #15
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %41

39:                                               ; preds = %36
  %40 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str, i64 noundef 0) #15
  br label %63

41:                                               ; preds = %36, %32
  %42 = phi ptr [ %28, %32 ], [ %37, %36 ]
  store ptr %42, ptr %13, align 8
  store i64 %24, ptr %17, align 8
  %43 = load i64, ptr %15, align 8
  br label %44

44:                                               ; preds = %41, %12
  %45 = phi i64 [ %43, %41 ], [ %14, %12 ]
  %46 = phi ptr [ %42, %41 ], [ %20, %12 ]
  %47 = getelementptr inbounds i8, ptr %46, i64 %45
  %48 = trunc i64 %1 to i32
  %49 = and i32 %48, 255
  %50 = tail call ptr @memset(ptr noundef %47, i32 noundef %49, i64 noundef %2) #15
  store i64 %16, ptr %15, align 8
  %51 = load ptr, ptr %13, align 8
  %52 = getelementptr inbounds i8, ptr %51, i64 %16
  store i8 0, ptr %52, align 1
  br label %63

53:                                               ; preds = %5, %53
  %54 = phi i64 [ %59, %53 ], [ %7, %5 ]
  %55 = phi ptr [ %57, %53 ], [ %0, %5 ]
  %56 = load ptr, ptr %55, align 8
  %57 = tail call ptr @kor_str_new(ptr noundef %56, i64 noundef %54) #15
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 8
  %59 = load i64, ptr %58, align 8
  %60 = getelementptr inbounds nuw i8, ptr %57, i64 24
  %61 = load i64, ptr %60, align 8
  %62 = icmp eq i64 %61, 1
  br i1 %62, label %12, label %53

63:                                               ; preds = %39, %30, %44, %11
  %64 = phi ptr [ %0, %11 ], [ %13, %44 ], [ %31, %30 ], [ %40, %39 ]
  ret ptr %64
}



; Function Attrs: alwaysinline nounwind
define dso_local ptr @kor_str_append_byte(ptr noundef %0, i64 noundef %1) local_unnamed_addr #6 uwtable {
  %3 = icmp slt i64 %1, 0
  br i1 %3, label %59, label %4

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %8 = load i64, ptr %7, align 8
  %9 = icmp eq i64 %8, 1
  br i1 %9, label %10, label %49

10:                                               ; preds = %49, %4
  %11 = phi ptr [ %0, %4 ], [ %53, %49 ]
  %12 = phi i64 [ %6, %4 ], [ %55, %49 ]
  %13 = getelementptr inbounds nuw i8, ptr %11, i64 8
  %14 = add nsw i64 %12, 1
  %15 = add nsw i64 %12, 2
  %16 = getelementptr inbounds nuw i8, ptr %11, i64 16
  %17 = load i64, ptr %16, align 8
  %18 = icmp sgt i64 %15, %17
  %19 = load ptr, ptr %11, align 8
  br i1 %18, label %20, label %42

20:                                               ; preds = %10
  %21 = shl nsw i64 %17, 1
  %22 = tail call i64 @llvm.smax.i64(i64 %21, i64 %15)
  %23 = getelementptr inbounds nuw i8, ptr %11, i64 32
  %24 = icmp eq ptr %19, %23
  br i1 %24, label %25, label %34

25:                                               ; preds = %20
  %26 = tail call ptr @malloc(i64 noundef %22) #15
  %27 = icmp eq ptr %26, null
  br i1 %27, label %28, label %30

28:                                               ; preds = %25
  %29 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str, i64 noundef 0) #15
  br label %59

30:                                               ; preds = %25
  %31 = load ptr, ptr %11, align 8
  %32 = load i64, ptr %13, align 8
  %33 = tail call ptr @memcpy(ptr noundef nonnull %26, ptr noundef %31, i64 noundef %32) #15
  br label %39

34:                                               ; preds = %20
  %35 = tail call ptr @realloc(ptr noundef %19, i64 noundef %22) #15
  %36 = icmp eq ptr %35, null
  br i1 %36, label %37, label %39

37:                                               ; preds = %34
  %38 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str, i64 noundef 0) #15
  br label %59

39:                                               ; preds = %34, %30
  %40 = phi ptr [ %26, %30 ], [ %35, %34 ]
  store ptr %40, ptr %11, align 8
  store i64 %22, ptr %16, align 8
  %41 = load i64, ptr %13, align 8
  br label %42

42:                                               ; preds = %39, %10
  %43 = phi i64 [ %41, %39 ], [ %12, %10 ]
  %44 = phi ptr [ %40, %39 ], [ %19, %10 ]
  %45 = trunc i64 %1 to i8
  %46 = getelementptr inbounds i8, ptr %44, i64 %43
  store i8 %45, ptr %46, align 1
  store i64 %14, ptr %13, align 8
  %47 = load ptr, ptr %11, align 8
  %48 = getelementptr inbounds i8, ptr %47, i64 %14
  store i8 0, ptr %48, align 1
  br label %59

49:                                               ; preds = %4, %49
  %50 = phi i64 [ %55, %49 ], [ %6, %4 ]
  %51 = phi ptr [ %53, %49 ], [ %0, %4 ]
  %52 = load ptr, ptr %51, align 8
  %53 = tail call ptr @kor_str_new(ptr noundef %52, i64 noundef %50) #15
  tail call void @kor_str_release(ptr noundef nonnull %51) #15
  %54 = getelementptr inbounds nuw i8, ptr %53, i64 8
  %55 = load i64, ptr %54, align 8
  %56 = getelementptr inbounds nuw i8, ptr %53, i64 24
  %57 = load i64, ptr %56, align 8
  %58 = icmp eq i64 %57, 1
  br i1 %58, label %10, label %49

59:                                               ; preds = %2, %37, %28, %42
  %60 = phi ptr [ %38, %37 ], [ %11, %42 ], [ %29, %28 ], [ %0, %2 ]
  ret ptr %60
}

; Function Attrs: alwaysinline nounwind
define dso_local ptr @kor_str_char(ptr noundef readonly captures(none) %0, i64 noundef %1) local_unnamed_addr #6 uwtable {
  %3 = icmp slt i64 %1, 0
  br i1 %3, label %8, label %4

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = icmp slt i64 %1, %6
  br i1 %7, label %10, label %8

8:                                                ; preds = %4, %2
  %9 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str, i64 noundef 0) #15
  br label %14

10:                                               ; preds = %4
  %11 = load ptr, ptr %0, align 8
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 %1
  %13 = tail call ptr @kor_str_new(ptr noundef %12, i64 noundef 1) #15
  br label %14

14:                                               ; preds = %10, %8
  %15 = phi ptr [ %9, %8 ], [ %13, %10 ]
  ret ptr %15
}

; Function Attrs: alwaysinline nounwind
define dso_local ptr @kor_str_slice(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #6 uwtable {
  %4 = tail call i64 @llvm.smax.i64(i64 %1, i64 0)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = tail call i64 @llvm.smin.i64(i64 %4, i64 %6)
  %8 = tail call i64 @llvm.smax.i64(i64 %2, i64 %7)
  %9 = tail call i64 @llvm.smin.i64(i64 %8, i64 %6)
  %10 = load ptr, ptr %0, align 8
  %11 = getelementptr inbounds i8, ptr %10, i64 %7
  %12 = sub nsw i64 %9, %7
  %13 = tail call ptr @kor_str_new(ptr noundef %11, i64 noundef %12) #15
  ret ptr %13
}

; Function Attrs: nounwind
define dso_local ptr @kor_pool_alloc(i64 noundef %0) local_unnamed_addr #2 uwtable {
  %2 = tail call i32 @kor_runtime_threaded() #15
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %14, label %4

4:                                                ; preds = %1
  %5 = atomicrmw xchg ptr @kor_pool_lock, i32 1 seq_cst, align 4
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %14, label %7

7:                                                ; preds = %4, %10
  %8 = load volatile i32, ptr @kor_pool_lock, align 4
  %9 = icmp eq i32 %8, 0
  br i1 %9, label %11, label %10

10:                                               ; preds = %7, %11
  br label %7

11:                                               ; preds = %7
  %12 = atomicrmw xchg ptr @kor_pool_lock, i32 1 seq_cst, align 4
  %13 = icmp eq i32 %12, 0
  br i1 %13, label %14, label %10

14:                                               ; preds = %11, %1, %4
  %15 = icmp sgt i64 %0, 128
  br i1 %15, label %16, label %26

16:                                               ; preds = %14
  %17 = add nuw i64 %0, 16
  %18 = tail call ptr @malloc(i64 noundef %17) #15
  %19 = tail call i32 @kor_runtime_threaded() #15
  %20 = icmp eq i32 %19, 0
  br i1 %20, label %22, label %21

21:                                               ; preds = %16
  store atomic i32 0, ptr @kor_pool_lock release, align 4
  br label %22

22:                                               ; preds = %16, %21
  %23 = icmp eq ptr %18, null
  br i1 %23, label %61, label %24

24:                                               ; preds = %22
  store i64 0, ptr %18, align 8
  %25 = getelementptr inbounds nuw i8, ptr %18, i64 16
  br label %61

26:                                               ; preds = %14
  %27 = add nsw i64 %0, 15
  %28 = sdiv i64 %27, 16
  %29 = getelementptr inbounds ptr, ptr @kor_pool_free_list, i64 %28
  %30 = load ptr, ptr %29, align 8
  %31 = icmp eq ptr %30, null
  br i1 %31, label %37, label %32

32:                                               ; preds = %26
  %33 = load ptr, ptr %30, align 8
  store ptr %33, ptr %29, align 8
  %34 = tail call i32 @kor_runtime_threaded() #15
  %35 = icmp eq i32 %34, 0
  br i1 %35, label %61, label %36

36:                                               ; preds = %32
  store atomic i32 0, ptr @kor_pool_lock release, align 4
  br label %61

37:                                               ; preds = %26
  %38 = shl nsw i64 %28, 4
  %39 = add nsw i64 %38, 16
  %40 = load i64, ptr @kor_pool_left, align 8
  %41 = icmp slt i64 %40, %39
  br i1 %41, label %44, label %42

42:                                               ; preds = %37
  %43 = load ptr, ptr @kor_pool_slab, align 8
  br label %51

44:                                               ; preds = %37
  %45 = tail call ptr @malloc(i64 noundef 65536) #15
  %46 = icmp eq ptr %45, null
  br i1 %46, label %47, label %51

47:                                               ; preds = %44
  %48 = tail call i32 @kor_runtime_threaded() #15
  %49 = icmp eq i32 %48, 0
  br i1 %49, label %61, label %50

50:                                               ; preds = %47
  store atomic i32 0, ptr @kor_pool_lock release, align 4
  br label %61

51:                                               ; preds = %44, %42
  %52 = phi i64 [ %40, %42 ], [ 65536, %44 ]
  %53 = phi ptr [ %43, %42 ], [ %45, %44 ]
  %54 = getelementptr inbounds i8, ptr %53, i64 %39
  store ptr %54, ptr @kor_pool_slab, align 8
  %55 = sub nsw i64 %52, %39
  store i64 %55, ptr @kor_pool_left, align 8
  %56 = tail call i32 @kor_runtime_threaded() #15
  %57 = icmp eq i32 %56, 0
  br i1 %57, label %59, label %58

58:                                               ; preds = %51
  store atomic i32 0, ptr @kor_pool_lock release, align 4
  br label %59

59:                                               ; preds = %51, %58
  store i64 %28, ptr %53, align 8
  %60 = getelementptr inbounds nuw i8, ptr %53, i64 16
  br label %61

61:                                               ; preds = %47, %50, %36, %32, %59, %24, %22
  %62 = phi ptr [ null, %22 ], [ %25, %24 ], [ %30, %36 ], [ %60, %59 ], [ %30, %32 ], [ null, %50 ], [ null, %47 ]
  ret ptr %62
}

; Function Attrs: alwaysinline nounwind
define dso_local ptr @kor_str_concat_fast(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #6 uwtable {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = add nsw i64 %6, %4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %9 = load i64, ptr %8, align 8
  %10 = icmp eq i64 %9, 1
  %11 = icmp eq i64 %6, 1
  %12 = select i1 %10, i1 %11, i1 false
  br i1 %12, label %13, label %49

13:                                               ; preds = %2
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %15 = load i64, ptr %14, align 8
  %16 = icmp slt i64 %7, %15
  %17 = load ptr, ptr %0, align 8
  br i1 %16, label %41, label %18

18:                                               ; preds = %13
  %19 = add nsw i64 %7, 1
  %20 = shl nsw i64 %15, 1
  %21 = tail call i64 @llvm.smax.i64(i64 %20, i64 %19)
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %23 = icmp eq ptr %17, %22
  br i1 %23, label %24, label %33

24:                                               ; preds = %18
  %25 = tail call ptr @malloc(i64 noundef %21) #15
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %29

27:                                               ; preds = %24
  %28 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str, i64 noundef 0) #15
  br label %102

29:                                               ; preds = %24
  %30 = load ptr, ptr %0, align 8
  %31 = load i64, ptr %3, align 8
  %32 = tail call ptr @memcpy(ptr noundef nonnull %25, ptr noundef %30, i64 noundef %31) #15
  br label %38

33:                                               ; preds = %18
  %34 = tail call ptr @realloc(ptr noundef %17, i64 noundef %21) #15
  %35 = icmp eq ptr %34, null
  br i1 %35, label %36, label %38

36:                                               ; preds = %33
  %37 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str, i64 noundef 0) #15
  br label %102

38:                                               ; preds = %33, %29
  %39 = phi ptr [ %25, %29 ], [ %34, %33 ]
  store ptr %39, ptr %0, align 8
  store i64 %21, ptr %14, align 8
  %40 = load i64, ptr %3, align 8
  br label %41

41:                                               ; preds = %38, %13
  %42 = phi i64 [ %40, %38 ], [ %4, %13 ]
  %43 = phi ptr [ %39, %38 ], [ %17, %13 ]
  %44 = load ptr, ptr %1, align 8
  %45 = load i8, ptr %44, align 1
  %46 = getelementptr inbounds i8, ptr %43, i64 %42
  store i8 %45, ptr %46, align 1
  store i64 %7, ptr %3, align 8
  %47 = load ptr, ptr %0, align 8
  %48 = getelementptr inbounds i8, ptr %47, i64 %7
  store i8 0, ptr %48, align 1
  br label %102

49:                                               ; preds = %2
  %50 = add i64 %7, 1
  br i1 %10, label %51, label %87

51:                                               ; preds = %49
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %53 = load i64, ptr %52, align 8
  %54 = icmp slt i64 %7, %53
  %55 = load ptr, ptr %0, align 8
  br i1 %54, label %78, label %56

56:                                               ; preds = %51
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %58 = icmp eq ptr %55, %57
  br i1 %58, label %59, label %68

59:                                               ; preds = %56
  %60 = tail call ptr @malloc(i64 noundef %50) #15
  %61 = icmp eq ptr %60, null
  br i1 %61, label %62, label %64

62:                                               ; preds = %59
  %63 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str, i64 noundef 0) #15
  br label %102

64:                                               ; preds = %59
  %65 = load ptr, ptr %0, align 8
  %66 = load i64, ptr %3, align 8
  %67 = tail call ptr @memcpy(ptr noundef nonnull %60, ptr noundef %65, i64 noundef %66) #15
  br label %75

68:                                               ; preds = %56
  %69 = shl nsw i64 %53, 1
  %70 = tail call i64 @llvm.smax.i64(i64 %69, i64 %50)
  %71 = tail call ptr @realloc(ptr noundef %55, i64 noundef %70) #15
  %72 = icmp eq ptr %71, null
  br i1 %72, label %73, label %75

73:                                               ; preds = %68
  %74 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str, i64 noundef 0) #15
  br label %102

75:                                               ; preds = %68, %64
  %76 = phi ptr [ %60, %64 ], [ %71, %68 ]
  %77 = phi i64 [ %50, %64 ], [ %70, %68 ]
  store ptr %76, ptr %0, align 8
  store i64 %77, ptr %52, align 8
  br label %78

78:                                               ; preds = %75, %51
  %79 = phi ptr [ %55, %51 ], [ %76, %75 ]
  %80 = load i64, ptr %3, align 8
  %81 = getelementptr inbounds i8, ptr %79, i64 %80
  %82 = load ptr, ptr %1, align 8
  %83 = load i64, ptr %5, align 8
  %84 = tail call ptr @memcpy(ptr noundef %81, ptr noundef %82, i64 noundef %83) #15
  store i64 %7, ptr %3, align 8
  %85 = load ptr, ptr %0, align 8
  %86 = getelementptr inbounds i8, ptr %85, i64 %7
  store i8 0, ptr %86, align 1
  br label %102

87:                                               ; preds = %49
  %88 = tail call ptr @malloc(i64 noundef %50) #15
  %89 = icmp eq ptr %88, null
  br i1 %89, label %90, label %92

90:                                               ; preds = %87
  %91 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str, i64 noundef 0) #15
  br label %102

92:                                               ; preds = %87
  %93 = load ptr, ptr %0, align 8
  %94 = load i64, ptr %3, align 8
  %95 = tail call ptr @memcpy(ptr noundef nonnull %88, ptr noundef %93, i64 noundef %94) #15
  %96 = load i64, ptr %3, align 8
  %97 = getelementptr inbounds i8, ptr %88, i64 %96
  %98 = load ptr, ptr %1, align 8
  %99 = load i64, ptr %5, align 8
  %100 = tail call ptr @memcpy(ptr noundef nonnull %97, ptr noundef %98, i64 noundef %99) #15
  %101 = tail call ptr @kor_str_new(ptr noundef nonnull %88, i64 noundef %7) #15
  tail call void @free(ptr noundef nonnull %88) #15
  tail call void @kor_str_release(ptr noundef nonnull %0) #15
  br label %102

102:                                              ; preds = %36, %27, %62, %73, %90, %92, %78, %41
  %103 = phi ptr [ %0, %41 ], [ %63, %62 ], [ %0, %78 ], [ %101, %92 ], [ %91, %90 ], [ %74, %73 ], [ %37, %36 ], [ %28, %27 ]
  ret ptr %103
}

; Function Attrs: nounwind
define dso_local ptr @kor_json_quote(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 uwtable {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8
  %4 = shl nsw i64 %3, 1
  %5 = add nsw i64 %4, 8
  %6 = tail call ptr @malloc(i64 noundef %5) #15
  %7 = icmp eq ptr %6, null
  br i1 %7, label %8, label %9

8:                                                ; preds = %1
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef nonnull @.kor.containers.str.2, i32 noundef 0) #16
  br label %9

9:                                                ; preds = %1, %8
  store i8 34, ptr %6, align 1
  %10 = load i64, ptr %2, align 8
  %11 = icmp sgt i64 %10, 0
  br i1 %11, label %26, label %12

12:                                               ; preds = %54, %9
  %13 = phi i64 [ 1, %9 ], [ %55, %54 ]
  %14 = getelementptr inbounds i8, ptr %6, i64 %13
  store i8 34, ptr %14, align 1
  %15 = tail call ptr @kor_pool_alloc(i64 noundef 32) #16
  %16 = icmp eq ptr %15, null
  br i1 %16, label %17, label %19

17:                                               ; preds = %12
  tail call void @free(ptr noundef nonnull %6) #15
  %18 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str, i64 noundef 0) #15
  br label %24

19:                                               ; preds = %12
  %20 = add nsw i64 %13, 1
  store ptr %6, ptr %15, align 8
  %21 = getelementptr inbounds nuw i8, ptr %15, i64 8
  store i64 %20, ptr %21, align 8
  %22 = getelementptr inbounds nuw i8, ptr %15, i64 16
  store i64 %5, ptr %22, align 8
  %23 = getelementptr inbounds nuw i8, ptr %15, i64 24
  store i64 1, ptr %23, align 8
  br label %24

24:                                               ; preds = %17, %19
  %25 = phi ptr [ %18, %17 ], [ %15, %19 ]
  ret ptr %25

26:                                               ; preds = %9, %54
  %27 = phi i64 [ %55, %54 ], [ 1, %9 ]
  %28 = phi i64 [ %56, %54 ], [ 0, %9 ]
  %29 = load ptr, ptr %0, align 8
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 %28
  %31 = load i8, ptr %30, align 1
  switch i8 %31, label %48 [
    i8 92, label %32
    i8 34, label %32
    i8 10, label %36
    i8 13, label %40
    i8 9, label %44
  ]

32:                                               ; preds = %26, %26
  %33 = getelementptr inbounds i8, ptr %6, i64 %27
  store i8 92, ptr %33, align 1
  %34 = add nsw i64 %27, 2
  %35 = getelementptr i8, ptr %33, i64 1
  store i8 %31, ptr %35, align 1
  br label %54

36:                                               ; preds = %26
  %37 = getelementptr inbounds i8, ptr %6, i64 %27
  store i8 92, ptr %37, align 1
  %38 = add nsw i64 %27, 2
  %39 = getelementptr i8, ptr %37, i64 1
  store i8 110, ptr %39, align 1
  br label %54

40:                                               ; preds = %26
  %41 = getelementptr inbounds i8, ptr %6, i64 %27
  store i8 92, ptr %41, align 1
  %42 = add nsw i64 %27, 2
  %43 = getelementptr i8, ptr %41, i64 1
  store i8 114, ptr %43, align 1
  br label %54

44:                                               ; preds = %26
  %45 = getelementptr inbounds i8, ptr %6, i64 %27
  store i8 92, ptr %45, align 1
  %46 = add nsw i64 %27, 2
  %47 = getelementptr i8, ptr %45, i64 1
  store i8 116, ptr %47, align 1
  br label %54

48:                                               ; preds = %26
  %49 = icmp ult i8 %31, 32
  %50 = add nsw i64 %27, 1
  %51 = getelementptr inbounds i8, ptr %6, i64 %27
  br i1 %49, label %52, label %53

52:                                               ; preds = %48
  store i8 63, ptr %51, align 1
  br label %54

53:                                               ; preds = %48
  store i8 %31, ptr %51, align 1
  br label %54

54:                                               ; preds = %36, %44, %53, %52, %40, %32
  %55 = phi i64 [ %34, %32 ], [ %38, %36 ], [ %42, %40 ], [ %46, %44 ], [ %50, %52 ], [ %50, %53 ]
  %56 = add nuw nsw i64 %28, 1
  %57 = load i64, ptr %2, align 8
  %58 = icmp slt i64 %56, %57
  br i1 %58, label %26, label %12
}

; Function Attrs: nounwind
define dso_local ptr @kor_str_adopt(ptr noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #2 uwtable {
  %4 = tail call ptr @kor_pool_alloc(i64 noundef 32) #16
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %8

6:                                                ; preds = %3
  tail call void @free(ptr noundef %0) #15
  %7 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str, i64 noundef 0) #15
  br label %12

8:                                                ; preds = %3
  store ptr %0, ptr %4, align 8
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 %1, ptr %9, align 8
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store i64 %2, ptr %10, align 8
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store i64 1, ptr %11, align 8
  br label %12

12:                                               ; preds = %8, %6
  %13 = phi ptr [ %7, %6 ], [ %4, %8 ]
  ret ptr %13
}

; Function Attrs: alwaysinline nounwind
define dso_local ptr @kor_int_to_str(i64 noundef %0) local_unnamed_addr #6 uwtable {
  %2 = alloca [24 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #17
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 24
  %4 = tail call i64 @llvm.abs.i64(i64 %0, i1 false)
  br label %5

5:                                                ; preds = %5, %1
  %6 = phi ptr [ %3, %1 ], [ %8, %5 ]
  %7 = phi i64 [ %4, %1 ], [ %12, %5 ]
  %8 = getelementptr inbounds i8, ptr %6, i64 -1
  %9 = urem i64 %7, 10
  %10 = trunc nuw nsw i64 %9 to i8
  %11 = or disjoint i8 %10, 48
  store i8 %11, ptr %8, align 1
  %12 = udiv i64 %7, 10
  %13 = icmp ult i64 %7, 10
  br i1 %13, label %14, label %5

14:                                               ; preds = %5
  %15 = icmp slt i64 %0, 0
  br i1 %15, label %16, label %18

16:                                               ; preds = %14
  %17 = getelementptr inbounds i8, ptr %6, i64 -2
  store i8 45, ptr %17, align 1
  br label %18

18:                                               ; preds = %16, %14
  %19 = phi ptr [ %17, %16 ], [ %8, %14 ]
  %20 = ptrtoint ptr %3 to i64
  %21 = ptrtoint ptr %19 to i64
  %22 = sub i64 %20, %21
  %23 = call ptr @kor_str_new(ptr noundef nonnull %19, i64 noundef %22) #15
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #17
  ret ptr %23
}

; Function Attrs: alwaysinline nounwind
define dso_local ptr @kor_uint_to_str(i64 noundef %0) local_unnamed_addr #6 uwtable {
  %2 = alloca [24 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #17
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 24
  br label %4

4:                                                ; preds = %4, %1
  %5 = phi ptr [ %3, %1 ], [ %7, %4 ]
  %6 = phi i64 [ %0, %1 ], [ %11, %4 ]
  %7 = getelementptr inbounds i8, ptr %5, i64 -1
  %8 = urem i64 %6, 10
  %9 = trunc nuw nsw i64 %8 to i8
  %10 = or disjoint i8 %9, 48
  store i8 %10, ptr %7, align 1
  %11 = udiv i64 %6, 10
  %12 = icmp ult i64 %6, 10
  br i1 %12, label %13, label %4

13:                                               ; preds = %4
  %14 = ptrtoint ptr %3 to i64
  %15 = ptrtoint ptr %7 to i64
  %16 = sub i64 %14, %15
  %17 = call ptr @kor_str_new(ptr noundef nonnull %7, i64 noundef %16) #15
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #17
  ret ptr %17
}

; Function Attrs: nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none)
define dso_local i64 @kor_str_trim_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #10 uwtable {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8
  %4 = icmp sgt i64 %3, 0
  br i1 %4, label %5, label %25

5:                                                ; preds = %1
  %6 = load ptr, ptr %0, align 8
  br label %7

7:                                                ; preds = %5, %11
  %8 = phi i64 [ 0, %5 ], [ %12, %11 ]
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 %8
  %10 = load i8, ptr %9, align 1
  switch i8 %10, label %14 [
    i8 32, label %11
    i8 13, label %11
    i8 10, label %11
    i8 9, label %11
  ]

11:                                               ; preds = %7, %7, %7, %7
  %12 = add nuw nsw i64 %8, 1
  %13 = icmp eq i64 %12, %3
  br i1 %13, label %25, label %7

14:                                               ; preds = %7
  %15 = icmp sgt i64 %3, %8
  br i1 %15, label %16, label %25

16:                                               ; preds = %14
  %17 = load ptr, ptr %0, align 8
  br label %18

18:                                               ; preds = %16, %23
  %19 = phi i64 [ %3, %16 ], [ %20, %23 ]
  %20 = add nsw i64 %19, -1
  %21 = getelementptr inbounds i8, ptr %17, i64 %20
  %22 = load i8, ptr %21, align 1
  switch i8 %22, label %25 [
    i8 32, label %23
    i8 13, label %23
    i8 10, label %23
    i8 9, label %23
  ]

23:                                               ; preds = %18, %18, %18, %18
  %24 = icmp sgt i64 %20, %8
  br i1 %24, label %18, label %25

25:                                               ; preds = %11, %23, %18, %1, %14
  %26 = phi i64 [ %8, %14 ], [ %8, %23 ], [ 0, %1 ], [ %8, %18 ], [ %3, %11 ]
  %27 = phi i64 [ %3, %14 ], [ %8, %23 ], [ %3, %1 ], [ %19, %18 ], [ %3, %11 ]
  %28 = sub nsw i64 %27, %26
  ret i64 %28
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define dso_local i64 @kor_str_join_len(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #9 uwtable {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %4 = load i64, ptr %3, align 8
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = icmp sgt i64 %6, 1
  br i1 %7, label %8, label %14

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %10 = load i64, ptr %9, align 8
  %11 = add nsw i64 %6, -1
  %12 = mul nsw i64 %10, %11
  %13 = add nsw i64 %12, %4
  br label %14

14:                                               ; preds = %8, %2
  %15 = phi i64 [ %13, %8 ], [ %4, %2 ]
  ret i64 %15
}

; Function Attrs: nounwind
define dso_local ptr @kor_str_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #2 uwtable {
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i64, align 8
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %9 = load i64, ptr %8, align 8
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %11 = load i64, ptr %10, align 8
  %12 = icmp sgt i64 %11, 1
  br i1 %12, label %13, label %19

13:                                               ; preds = %4
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %15 = load i64, ptr %14, align 8
  %16 = add nsw i64 %11, -1
  %17 = mul nsw i64 %15, %16
  %18 = add nsw i64 %17, %9
  br label %19

19:                                               ; preds = %13, %4
  %20 = phi i64 [ %18, %13 ], [ %9, %4 ]
  %21 = add i64 %20, 8
  %22 = tail call ptr @malloc(i64 noundef %21) #15
  %23 = icmp eq ptr %22, null
  br i1 %23, label %24, label %25

24:                                               ; preds = %19
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef %2, i32 noundef %3) #16
  br label %25

25:                                               ; preds = %19, %24
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %27 = load i64, ptr %26, align 8
  %28 = icmp sgt i64 %27, 0
  br i1 %28, label %29, label %33

29:                                               ; preds = %25
  %30 = load ptr, ptr %1, align 8
  %31 = load i8, ptr %30, align 1
  %32 = zext i8 %31 to i64
  br label %33

33:                                               ; preds = %25, %29
  %34 = phi i64 [ %32, %29 ], [ 0, %25 ]
  %35 = load i64, ptr %10, align 8
  %36 = icmp sgt i64 %35, 0
  br i1 %36, label %37, label %58

37:                                               ; preds = %33
  %38 = load ptr, ptr %0, align 8
  %39 = load i64, ptr %38, align 8
  %40 = inttoptr i64 %39 to ptr
  %41 = icmp eq i64 %39, 0
  br i1 %41, label %54, label %42

42:                                               ; preds = %37
  %43 = getelementptr inbounds nuw i8, ptr %40, i64 8
  %44 = load i64, ptr %43, align 8
  %45 = icmp eq i64 %44, 4
  br i1 %45, label %46, label %50

46:                                               ; preds = %42
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #17
  store i32 0, ptr %5, align 4
  %47 = load ptr, ptr %40, align 8
  %48 = call ptr @memcpy(ptr noundef nonnull %5, ptr noundef %47, i64 noundef 4) #15
  %49 = call ptr @memcpy(ptr noundef %22, ptr noundef nonnull %5, i64 noundef 4) #15
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #17
  br label %54

50:                                               ; preds = %42
  %51 = load ptr, ptr %40, align 8
  %52 = tail call ptr @memcpy(ptr noundef %22, ptr noundef %51, i64 noundef %44) #15
  %53 = load i64, ptr %43, align 8
  br label %54

54:                                               ; preds = %46, %50, %37
  %55 = phi i64 [ 0, %37 ], [ %53, %50 ], [ 4, %46 ]
  %56 = load i64, ptr %10, align 8
  %57 = icmp sgt i64 %56, 1
  br i1 %57, label %70, label %58

58:                                               ; preds = %106, %33, %54
  %59 = getelementptr inbounds i8, ptr %22, i64 %20
  store i8 0, ptr %59, align 1
  %60 = call ptr @kor_pool_alloc(i64 noundef 32) #16
  %61 = icmp eq ptr %60, null
  br i1 %61, label %62, label %64

62:                                               ; preds = %58
  call void @free(ptr noundef nonnull %22) #15
  %63 = call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str, i64 noundef 0) #15
  br label %68

64:                                               ; preds = %58
  store ptr %22, ptr %60, align 8
  %65 = getelementptr inbounds nuw i8, ptr %60, i64 8
  store i64 %20, ptr %65, align 8
  %66 = getelementptr inbounds nuw i8, ptr %60, i64 16
  store i64 %21, ptr %66, align 8
  %67 = getelementptr inbounds nuw i8, ptr %60, i64 24
  store i64 1, ptr %67, align 8
  br label %68

68:                                               ; preds = %62, %64
  %69 = phi ptr [ %63, %62 ], [ %60, %64 ]
  ret ptr %69

70:                                               ; preds = %54, %106
  %71 = phi i64 [ %108, %106 ], [ 1, %54 ]
  %72 = phi i64 [ %107, %106 ], [ %55, %54 ]
  %73 = load ptr, ptr %0, align 8
  %74 = getelementptr inbounds nuw i64, ptr %73, i64 %71
  %75 = load i64, ptr %74, align 8
  %76 = inttoptr i64 %75 to ptr
  %77 = load i64, ptr %26, align 8
  %78 = icmp eq i64 %77, 1
  br i1 %78, label %79, label %93

79:                                               ; preds = %70
  %80 = getelementptr inbounds nuw i8, ptr %76, i64 8
  %81 = load i64, ptr %80, align 8
  %82 = icmp eq i64 %81, 4
  br i1 %82, label %83, label %93

83:                                               ; preds = %79
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #17
  store i32 0, ptr %6, align 4
  %84 = load ptr, ptr %76, align 8
  %85 = call ptr @memcpy(ptr noundef nonnull %6, ptr noundef %84, i64 noundef 4) #15
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #17
  %86 = load i32, ptr %6, align 4
  %87 = zext i32 %86 to i64
  %88 = shl nuw nsw i64 %87, 8
  %89 = or disjoint i64 %88, %34
  store i64 %89, ptr %7, align 8
  %90 = getelementptr inbounds i8, ptr %22, i64 %72
  %91 = call ptr @memcpy(ptr noundef %90, ptr noundef nonnull %7, i64 noundef 8) #15
  %92 = add nsw i64 %72, 5
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #17
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #17
  br label %106

93:                                               ; preds = %79, %70
  %94 = getelementptr inbounds i8, ptr %22, i64 %72
  %95 = load ptr, ptr %1, align 8
  %96 = call ptr @memcpy(ptr noundef %94, ptr noundef %95, i64 noundef %77) #15
  %97 = load i64, ptr %26, align 8
  %98 = add nsw i64 %97, %72
  %99 = getelementptr inbounds i8, ptr %22, i64 %98
  %100 = load ptr, ptr %76, align 8
  %101 = getelementptr inbounds nuw i8, ptr %76, i64 8
  %102 = load i64, ptr %101, align 8
  %103 = call ptr @memcpy(ptr noundef %99, ptr noundef %100, i64 noundef %102) #15
  %104 = load i64, ptr %101, align 8
  %105 = add nsw i64 %104, %98
  br label %106

106:                                              ; preds = %93, %83
  %107 = phi i64 [ %92, %83 ], [ %105, %93 ]
  %108 = add nuw nsw i64 %71, 1
  %109 = load i64, ptr %10, align 8
  %110 = icmp slt i64 %108, %109
  br i1 %110, label %70, label %58
}

; Function Attrs: alwaysinline nounwind
define dso_local ptr @kor_str_repeat(ptr noundef %0, i64 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #6 uwtable {
  %5 = alloca [129 x i8], align 16
  %6 = icmp eq i64 %1, 1
  br i1 %6, label %7, label %8

7:                                                ; preds = %4
  tail call void @kor_str_retain(ptr noundef %0) #15
  br label %52

8:                                                ; preds = %4
  %9 = tail call i64 @llvm.smax.i64(i64 %1, i64 0)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %11 = load i64, ptr %10, align 8
  %12 = mul nsw i64 %11, %9
  %13 = icmp slt i64 %12, 129
  br i1 %13, label %14, label %27

14:                                               ; preds = %8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #17
  %15 = icmp sgt i64 %1, 0
  br i1 %15, label %18, label %16

16:                                               ; preds = %18, %14
  %17 = call ptr @kor_str_new(ptr noundef nonnull %5, i64 noundef %12) #15
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #17
  br label %52

18:                                               ; preds = %14, %18
  %19 = phi i64 [ %25, %18 ], [ 0, %14 ]
  %20 = load i64, ptr %10, align 8
  %21 = mul nsw i64 %20, %19
  %22 = getelementptr inbounds i8, ptr %5, i64 %21
  %23 = load ptr, ptr %0, align 8
  %24 = call ptr @memcpy(ptr noundef nonnull %22, ptr noundef %23, i64 noundef %20) #15
  %25 = add nuw nsw i64 %19, 1
  %26 = icmp eq i64 %25, %1
  br i1 %26, label %16, label %18

27:                                               ; preds = %8
  %28 = add nuw i64 %12, 1
  %29 = tail call ptr @malloc(i64 noundef %28) #15
  %30 = icmp eq ptr %29, null
  br i1 %30, label %31, label %32

31:                                               ; preds = %27
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef %2, i32 noundef %3) #16
  br label %32

32:                                               ; preds = %27, %31
  %33 = icmp sgt i64 %1, 0
  br i1 %33, label %43, label %34

34:                                               ; preds = %43, %32
  %35 = tail call ptr @kor_pool_alloc(i64 noundef 32) #16
  %36 = icmp eq ptr %35, null
  br i1 %36, label %37, label %39

37:                                               ; preds = %34
  tail call void @free(ptr noundef %29) #15
  %38 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str, i64 noundef 0) #15
  br label %52

39:                                               ; preds = %34
  store ptr %29, ptr %35, align 8
  %40 = getelementptr inbounds nuw i8, ptr %35, i64 8
  store i64 %12, ptr %40, align 8
  %41 = getelementptr inbounds nuw i8, ptr %35, i64 16
  store i64 %12, ptr %41, align 8
  %42 = getelementptr inbounds nuw i8, ptr %35, i64 24
  store i64 1, ptr %42, align 8
  br label %52

43:                                               ; preds = %32, %43
  %44 = phi i64 [ %50, %43 ], [ 0, %32 ]
  %45 = load i64, ptr %10, align 8
  %46 = mul nsw i64 %45, %44
  %47 = getelementptr inbounds i8, ptr %29, i64 %46
  %48 = load ptr, ptr %0, align 8
  %49 = tail call ptr @memcpy(ptr noundef %47, ptr noundef %48, i64 noundef %45) #15
  %50 = add nuw nsw i64 %44, 1
  %51 = icmp eq i64 %50, %1
  br i1 %51, label %34, label %43

52:                                               ; preds = %39, %37, %16, %7
  %53 = phi ptr [ %0, %7 ], [ %17, %16 ], [ %38, %37 ], [ %35, %39 ]
  ret ptr %53
}

; Function Attrs: nounwind
define dso_local ptr @kor_str_split(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readnone captures(none) %2, i32 noundef %3) local_unnamed_addr #2 uwtable {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %8 = load i64, ptr %7, align 8
  %9 = tail call i64 @llvm.smax.i64(i64 %8, i64 1)
  %10 = sdiv i64 %6, %9
  %11 = add nsw i64 %10, 1
  %12 = tail call ptr @malloc(i64 noundef 48) #15
  %13 = icmp eq ptr %12, null
  br i1 %13, label %14, label %15

14:                                               ; preds = %4
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef nonnull @.kor.containers.str.1, i32 noundef 0) #16
  br label %15

15:                                               ; preds = %14, %4
  store ptr null, ptr %12, align 8
  %16 = getelementptr inbounds nuw i8, ptr %12, i64 8
  store i64 0, ptr %16, align 8
  %17 = getelementptr inbounds nuw i8, ptr %12, i64 16
  store i64 0, ptr %17, align 8
  %18 = getelementptr inbounds nuw i8, ptr %12, i64 24
  store i64 1, ptr %18, align 8
  %19 = getelementptr inbounds nuw i8, ptr %12, i64 32
  store i64 2, ptr %19, align 8
  %20 = getelementptr inbounds nuw i8, ptr %12, i64 40
  store i64 0, ptr %20, align 8
  %21 = icmp sgt i64 %10, -1
  br i1 %21, label %22, label %28

22:                                               ; preds = %15
  %23 = shl i64 %11, 3
  %24 = tail call ptr @malloc(i64 noundef %23) #15
  %25 = icmp eq ptr %24, null
  br i1 %25, label %26, label %27

26:                                               ; preds = %22
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef nonnull @.kor.containers.str.1, i32 noundef 0) #16
  br label %27

27:                                               ; preds = %26, %22
  store ptr %24, ptr %12, align 8
  store i64 %11, ptr %17, align 8
  br label %28

28:                                               ; preds = %15, %27
  %29 = load i64, ptr %7, align 8
  switch i64 %29, label %30 [
    i64 0, label %33
    i64 1, label %43
  ]

30:                                               ; preds = %28
  %31 = load i64, ptr %5, align 8
  %32 = icmp sgt i64 %29, %31
  br i1 %32, label %203, label %142

33:                                               ; preds = %28
  tail call void @kor_str_release(ptr noundef nonnull %12) #15
  %34 = tail call ptr @malloc(i64 noundef 48) #15
  %35 = icmp eq ptr %34, null
  br i1 %35, label %36, label %37

36:                                               ; preds = %33
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef nonnull @.kor.containers.str.1, i32 noundef 0) #16
  br label %37

37:                                               ; preds = %33, %36
  store ptr null, ptr %34, align 8
  %38 = getelementptr inbounds nuw i8, ptr %34, i64 8
  store i64 0, ptr %38, align 8
  %39 = getelementptr inbounds nuw i8, ptr %34, i64 16
  store i64 0, ptr %39, align 8
  %40 = getelementptr inbounds nuw i8, ptr %34, i64 24
  store i64 1, ptr %40, align 8
  %41 = getelementptr inbounds nuw i8, ptr %34, i64 32
  store i64 2, ptr %41, align 8
  %42 = getelementptr inbounds nuw i8, ptr %34, i64 40
  store i64 0, ptr %42, align 8
  br label %244

43:                                               ; preds = %28
  %44 = load ptr, ptr %1, align 8
  %45 = load i8, ptr %44, align 1
  %46 = load ptr, ptr %0, align 8
  %47 = load i64, ptr %5, align 8
  %48 = icmp sgt i64 %47, 0
  br i1 %48, label %52, label %49

49:                                               ; preds = %100, %43
  %50 = phi i64 [ 0, %43 ], [ %102, %100 ]
  %51 = icmp sgt i64 %50, %47
  br i1 %51, label %244, label %104

52:                                               ; preds = %43, %100
  %53 = phi i64 [ %101, %100 ], [ 0, %43 ]
  %54 = phi i64 [ %102, %100 ], [ 0, %43 ]
  %55 = getelementptr inbounds nuw i8, ptr %46, i64 %53
  %56 = load i8, ptr %55, align 1
  %57 = icmp eq i8 %56, %45
  br i1 %57, label %60, label %58

58:                                               ; preds = %52
  %59 = add nuw nsw i64 %53, 1
  br label %100

60:                                               ; preds = %52
  %61 = getelementptr inbounds i8, ptr %46, i64 %54
  %62 = sub nsw i64 %53, %54
  %63 = tail call ptr @kor_str_new(ptr noundef %61, i64 noundef %62) #15
  %64 = load i64, ptr %16, align 8
  %65 = load i64, ptr %17, align 8
  %66 = icmp eq i64 %64, %65
  br i1 %66, label %69, label %67

67:                                               ; preds = %60
  %68 = load ptr, ptr %12, align 8
  br label %84

69:                                               ; preds = %60
  %70 = icmp eq i64 %64, 0
  %71 = select i1 %70, i64 8, i64 %64
  br label %72

72:                                               ; preds = %72, %69
  %73 = phi i64 [ %71, %69 ], [ %75, %72 ]
  %74 = icmp sgt i64 %73, %64
  %75 = shl nsw i64 %73, 1
  br i1 %74, label %76, label %72

76:                                               ; preds = %72
  %77 = load ptr, ptr %12, align 8
  %78 = shl i64 %73, 3
  %79 = tail call ptr @realloc(ptr noundef %77, i64 noundef %78) #15
  %80 = icmp eq ptr %79, null
  br i1 %80, label %81, label %82

81:                                               ; preds = %76
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef nonnull @.kor.containers.str.2, i32 noundef 0) #16
  br label %82

82:                                               ; preds = %81, %76
  store ptr %79, ptr %12, align 8
  store i64 %73, ptr %17, align 8
  %83 = load i64, ptr %16, align 8
  br label %84

84:                                               ; preds = %82, %67
  %85 = phi i64 [ %64, %67 ], [ %83, %82 ]
  %86 = phi ptr [ %68, %67 ], [ %79, %82 ]
  %87 = ptrtoint ptr %63 to i64
  %88 = getelementptr inbounds i64, ptr %86, i64 %85
  store i64 %87, ptr %88, align 8
  %89 = load i64, ptr %16, align 8
  %90 = add nsw i64 %89, 1
  store i64 %90, ptr %16, align 8
  %91 = load i64, ptr %19, align 8
  %92 = icmp eq i64 %91, 2
  br i1 %92, label %93, label %98

93:                                               ; preds = %84
  %94 = getelementptr inbounds nuw i8, ptr %63, i64 8
  %95 = load i64, ptr %94, align 8
  %96 = load i64, ptr %20, align 8
  %97 = add nsw i64 %96, %95
  store i64 %97, ptr %20, align 8
  br label %98

98:                                               ; preds = %84, %93
  %99 = add nuw nsw i64 %53, 1
  br label %100

100:                                              ; preds = %58, %98
  %101 = phi i64 [ %59, %58 ], [ %99, %98 ]
  %102 = phi i64 [ %54, %58 ], [ %99, %98 ]
  %103 = icmp eq i64 %101, %47
  br i1 %103, label %49, label %52

104:                                              ; preds = %49
  %105 = getelementptr inbounds i8, ptr %46, i64 %50
  %106 = sub nsw i64 %47, %50
  %107 = tail call ptr @kor_str_new(ptr noundef %105, i64 noundef %106) #15
  %108 = load i64, ptr %16, align 8
  %109 = load i64, ptr %17, align 8
  %110 = icmp eq i64 %108, %109
  br i1 %110, label %113, label %111

111:                                              ; preds = %104
  %112 = load ptr, ptr %12, align 8
  br label %128

113:                                              ; preds = %104
  %114 = icmp eq i64 %108, 0
  %115 = select i1 %114, i64 8, i64 %108
  br label %116

116:                                              ; preds = %116, %113
  %117 = phi i64 [ %115, %113 ], [ %119, %116 ]
  %118 = icmp sgt i64 %117, %108
  %119 = shl nsw i64 %117, 1
  br i1 %118, label %120, label %116

120:                                              ; preds = %116
  %121 = load ptr, ptr %12, align 8
  %122 = shl i64 %117, 3
  %123 = tail call ptr @realloc(ptr noundef %121, i64 noundef %122) #15
  %124 = icmp eq ptr %123, null
  br i1 %124, label %125, label %126

125:                                              ; preds = %120
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef nonnull @.kor.containers.str.2, i32 noundef 0) #16
  br label %126

126:                                              ; preds = %125, %120
  store ptr %123, ptr %12, align 8
  store i64 %117, ptr %17, align 8
  %127 = load i64, ptr %16, align 8
  br label %128

128:                                              ; preds = %126, %111
  %129 = phi i64 [ %108, %111 ], [ %127, %126 ]
  %130 = phi ptr [ %112, %111 ], [ %123, %126 ]
  %131 = ptrtoint ptr %107 to i64
  %132 = getelementptr inbounds i64, ptr %130, i64 %129
  store i64 %131, ptr %132, align 8
  %133 = load i64, ptr %16, align 8
  %134 = add nsw i64 %133, 1
  store i64 %134, ptr %16, align 8
  %135 = load i64, ptr %19, align 8
  %136 = icmp eq i64 %135, 2
  br i1 %136, label %137, label %244

137:                                              ; preds = %128
  %138 = getelementptr inbounds nuw i8, ptr %107, i64 8
  %139 = load i64, ptr %138, align 8
  %140 = load i64, ptr %20, align 8
  %141 = add nsw i64 %140, %139
  store i64 %141, ptr %20, align 8
  br label %244

142:                                              ; preds = %30, %196
  %143 = phi i64 [ %197, %196 ], [ %29, %30 ]
  %144 = phi i64 [ %199, %196 ], [ 0, %30 ]
  %145 = phi i64 [ %198, %196 ], [ 0, %30 ]
  %146 = load ptr, ptr %0, align 8
  %147 = getelementptr inbounds i8, ptr %146, i64 %145
  %148 = load ptr, ptr %1, align 8
  %149 = tail call i32 @memcmp(ptr noundef %147, ptr noundef %148, i64 noundef %143) #15
  %150 = icmp eq i32 %149, 0
  br i1 %150, label %151, label %193

151:                                              ; preds = %142
  %152 = load ptr, ptr %0, align 8
  %153 = getelementptr inbounds i8, ptr %152, i64 %144
  %154 = sub nsw i64 %145, %144
  %155 = tail call ptr @kor_str_new(ptr noundef %153, i64 noundef %154) #15
  %156 = load i64, ptr %16, align 8
  %157 = load i64, ptr %17, align 8
  %158 = icmp eq i64 %156, %157
  br i1 %158, label %161, label %159

159:                                              ; preds = %151
  %160 = load ptr, ptr %12, align 8
  br label %176

161:                                              ; preds = %151
  %162 = icmp eq i64 %156, 0
  %163 = select i1 %162, i64 8, i64 %156
  br label %164

164:                                              ; preds = %164, %161
  %165 = phi i64 [ %163, %161 ], [ %167, %164 ]
  %166 = icmp sgt i64 %165, %156
  %167 = shl nsw i64 %165, 1
  br i1 %166, label %168, label %164

168:                                              ; preds = %164
  %169 = load ptr, ptr %12, align 8
  %170 = shl i64 %165, 3
  %171 = tail call ptr @realloc(ptr noundef %169, i64 noundef %170) #15
  %172 = icmp eq ptr %171, null
  br i1 %172, label %173, label %174

173:                                              ; preds = %168
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef nonnull @.kor.containers.str.2, i32 noundef 0) #16
  br label %174

174:                                              ; preds = %173, %168
  store ptr %171, ptr %12, align 8
  store i64 %165, ptr %17, align 8
  %175 = load i64, ptr %16, align 8
  br label %176

176:                                              ; preds = %174, %159
  %177 = phi i64 [ %156, %159 ], [ %175, %174 ]
  %178 = phi ptr [ %160, %159 ], [ %171, %174 ]
  %179 = ptrtoint ptr %155 to i64
  %180 = getelementptr inbounds i64, ptr %178, i64 %177
  store i64 %179, ptr %180, align 8
  %181 = load i64, ptr %16, align 8
  %182 = add nsw i64 %181, 1
  store i64 %182, ptr %16, align 8
  %183 = load i64, ptr %19, align 8
  %184 = icmp eq i64 %183, 2
  br i1 %184, label %185, label %190

185:                                              ; preds = %176
  %186 = getelementptr inbounds nuw i8, ptr %155, i64 8
  %187 = load i64, ptr %186, align 8
  %188 = load i64, ptr %20, align 8
  %189 = add nsw i64 %188, %187
  store i64 %189, ptr %20, align 8
  br label %190

190:                                              ; preds = %176, %185
  %191 = load i64, ptr %7, align 8
  %192 = add nsw i64 %191, %145
  br label %196

193:                                              ; preds = %142
  %194 = add nsw i64 %145, 1
  %195 = load i64, ptr %7, align 8
  br label %196

196:                                              ; preds = %193, %190
  %197 = phi i64 [ %191, %190 ], [ %195, %193 ]
  %198 = phi i64 [ %192, %190 ], [ %194, %193 ]
  %199 = phi i64 [ %192, %190 ], [ %144, %193 ]
  %200 = add nsw i64 %197, %198
  %201 = load i64, ptr %5, align 8
  %202 = icmp sgt i64 %200, %201
  br i1 %202, label %203, label %142

203:                                              ; preds = %196, %30
  %204 = phi i64 [ 0, %30 ], [ %199, %196 ]
  %205 = phi i64 [ %31, %30 ], [ %201, %196 ]
  %206 = load ptr, ptr %0, align 8
  %207 = getelementptr inbounds i8, ptr %206, i64 %204
  %208 = sub nsw i64 %205, %204
  %209 = tail call ptr @kor_str_new(ptr noundef %207, i64 noundef %208) #15
  %210 = load i64, ptr %16, align 8
  %211 = load i64, ptr %17, align 8
  %212 = icmp eq i64 %210, %211
  br i1 %212, label %215, label %213

213:                                              ; preds = %203
  %214 = load ptr, ptr %12, align 8
  br label %230

215:                                              ; preds = %203
  %216 = icmp eq i64 %210, 0
  %217 = select i1 %216, i64 8, i64 %210
  br label %218

218:                                              ; preds = %218, %215
  %219 = phi i64 [ %217, %215 ], [ %221, %218 ]
  %220 = icmp sgt i64 %219, %210
  %221 = shl nsw i64 %219, 1
  br i1 %220, label %222, label %218

222:                                              ; preds = %218
  %223 = load ptr, ptr %12, align 8
  %224 = shl i64 %219, 3
  %225 = tail call ptr @realloc(ptr noundef %223, i64 noundef %224) #15
  %226 = icmp eq ptr %225, null
  br i1 %226, label %227, label %228

227:                                              ; preds = %222
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef nonnull @.kor.containers.str.2, i32 noundef 0) #16
  br label %228

228:                                              ; preds = %227, %222
  store ptr %225, ptr %12, align 8
  store i64 %219, ptr %17, align 8
  %229 = load i64, ptr %16, align 8
  br label %230

230:                                              ; preds = %228, %213
  %231 = phi i64 [ %210, %213 ], [ %229, %228 ]
  %232 = phi ptr [ %214, %213 ], [ %225, %228 ]
  %233 = ptrtoint ptr %209 to i64
  %234 = getelementptr inbounds i64, ptr %232, i64 %231
  store i64 %233, ptr %234, align 8
  %235 = load i64, ptr %16, align 8
  %236 = add nsw i64 %235, 1
  store i64 %236, ptr %16, align 8
  %237 = load i64, ptr %19, align 8
  %238 = icmp eq i64 %237, 2
  br i1 %238, label %239, label %244

239:                                              ; preds = %230
  %240 = getelementptr inbounds nuw i8, ptr %209, i64 8
  %241 = load i64, ptr %240, align 8
  %242 = load i64, ptr %20, align 8
  %243 = add nsw i64 %242, %241
  store i64 %243, ptr %20, align 8
  br label %244

244:                                              ; preds = %239, %230, %137, %128, %49, %37
  %245 = phi ptr [ %34, %37 ], [ %12, %49 ], [ %12, %137 ], [ %12, %128 ], [ %12, %230 ], [ %12, %239 ]
  ret ptr %245
}


; Function Attrs: nounwind
define dso_local i64 @kor_str_split_count(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 uwtable {
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %4 = load i64, ptr %3, align 8
  %5 = icmp slt i64 %4, 1
  br i1 %5, label %75, label %6

6:                                                ; preds = %2
  %7 = icmp eq i64 %4, 1
  br i1 %7, label %12, label %8

8:                                                ; preds = %6
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %10 = load i64, ptr %9, align 8
  %11 = icmp sgt i64 %4, %10
  br i1 %11, label %75, label %58

12:                                               ; preds = %6
  %13 = load ptr, ptr %1, align 8
  %14 = load i8, ptr %13, align 1
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %16 = load i64, ptr %15, align 8
  %17 = icmp sgt i64 %16, 0
  br i1 %17, label %18, label %75

18:                                               ; preds = %12
  %19 = load ptr, ptr %0, align 8
  %20 = icmp ult i64 %16, 4
  br i1 %20, label %45, label %21

21:                                               ; preds = %18
  %22 = and i64 %16, 9223372036854775804
  %23 = insertelement <2 x i8> poison, i8 %14, i64 0
  %24 = shufflevector <2 x i8> %23, <2 x i8> poison, <2 x i32> zeroinitializer
  br label %25

25:                                               ; preds = %25, %21
  %26 = phi i64 [ 0, %21 ], [ %39, %25 ]
  %27 = phi <2 x i64> [ <i64 1, i64 0>, %21 ], [ %37, %25 ]
  %28 = phi <2 x i64> [ zeroinitializer, %21 ], [ %38, %25 ]
  %29 = getelementptr inbounds nuw i8, ptr %19, i64 %26
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 2
  %31 = load <2 x i8>, ptr %29, align 1
  %32 = load <2 x i8>, ptr %30, align 1
  %33 = icmp eq <2 x i8> %31, %24
  %34 = icmp eq <2 x i8> %32, %24
  %35 = zext <2 x i1> %33 to <2 x i64>
  %36 = zext <2 x i1> %34 to <2 x i64>
  %37 = add <2 x i64> %27, %35
  %38 = add <2 x i64> %28, %36
  %39 = add nuw i64 %26, 4
  %40 = icmp eq i64 %39, %22
  br i1 %40, label %41, label %25

41:                                               ; preds = %25
  %42 = add <2 x i64> %38, %37
  %43 = tail call i64 @llvm.vector.reduce.add.v2i64(<2 x i64> %42)
  %44 = icmp eq i64 %16, %22
  br i1 %44, label %75, label %45

45:                                               ; preds = %18, %41
  %46 = phi i64 [ 0, %18 ], [ %22, %41 ]
  %47 = phi i64 [ 1, %18 ], [ %43, %41 ]
  br label %48

48:                                               ; preds = %45, %48
  %49 = phi i64 [ %56, %48 ], [ %46, %45 ]
  %50 = phi i64 [ %55, %48 ], [ %47, %45 ]
  %51 = getelementptr inbounds nuw i8, ptr %19, i64 %49
  %52 = load i8, ptr %51, align 1
  %53 = icmp eq i8 %52, %14
  %54 = zext i1 %53 to i64
  %55 = add nuw nsw i64 %50, %54
  %56 = add nuw nsw i64 %49, 1
  %57 = icmp eq i64 %56, %16
  br i1 %57, label %75, label %48

58:                                               ; preds = %8, %58
  %59 = phi i64 [ %67, %58 ], [ %4, %8 ]
  %60 = phi i64 [ %71, %58 ], [ 0, %8 ]
  %61 = phi i64 [ %69, %58 ], [ 1, %8 ]
  %62 = load ptr, ptr %0, align 8
  %63 = getelementptr inbounds i8, ptr %62, i64 %60
  %64 = load ptr, ptr %1, align 8
  %65 = tail call i32 @memcmp(ptr noundef %63, ptr noundef %64, i64 noundef %59) #15
  %66 = icmp eq i32 %65, 0
  %67 = load i64, ptr %3, align 8
  %68 = zext i1 %66 to i64
  %69 = add nuw nsw i64 %61, %68
  %70 = select i1 %66, i64 %67, i64 1
  %71 = add nsw i64 %70, %60
  %72 = add nsw i64 %67, %71
  %73 = load i64, ptr %9, align 8
  %74 = icmp sgt i64 %72, %73
  br i1 %74, label %75, label %58

75:                                               ; preds = %58, %48, %41, %8, %12, %2
  %76 = phi i64 [ 0, %2 ], [ %55, %48 ], [ 1, %12 ], [ 1, %8 ], [ %43, %41 ], [ %69, %58 ]
  ret i64 %76
}

; Function Attrs: alwaysinline nounwind
define dso_local i64 @kor_str_find_from(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) local_unnamed_addr #6 uwtable {
  %4 = load ptr, ptr %0, align 8
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = load ptr, ptr %1, align 8
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %9 = load i64, ptr %8, align 8
  %10 = tail call fastcc i64 @kor_find_bytes(ptr noundef %4, i64 noundef %6, ptr noundef %7, i64 noundef %9, i64 noundef %2) #16
  ret i64 %10
}

; Function Attrs: nounwind
define dso_local ptr @kor_str_lower(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 uwtable {
  %2 = load ptr, ptr %0, align 8
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8
  %5 = tail call ptr @kor_str_new(ptr noundef %2, i64 noundef %4) #15
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %7 = load i64, ptr %6, align 8
  %8 = icmp sgt i64 %7, 0
  br i1 %8, label %10, label %9

9:                                                ; preds = %21, %1
  ret ptr %5

10:                                               ; preds = %1, %21
  %11 = phi i64 [ %22, %21 ], [ %7, %1 ]
  %12 = phi i64 [ %23, %21 ], [ 0, %1 ]
  %13 = load ptr, ptr %5, align 8
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 %12
  %15 = load i8, ptr %14, align 1
  %16 = add i8 %15, -65
  %17 = icmp ult i8 %16, 26
  br i1 %17, label %18, label %21

18:                                               ; preds = %10
  %19 = or disjoint i8 %15, 32
  store i8 %19, ptr %14, align 1
  %20 = load i64, ptr %6, align 8
  br label %21

21:                                               ; preds = %18, %10
  %22 = phi i64 [ %20, %18 ], [ %11, %10 ]
  %23 = add nuw nsw i64 %12, 1
  %24 = icmp slt i64 %23, %22
  br i1 %24, label %10, label %9
}

; Function Attrs: nounwind
define dso_local ptr @kor_str_trim(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 uwtable {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8
  %4 = icmp sgt i64 %3, 0
  %5 = load ptr, ptr %0, align 8
  br i1 %4, label %6, label %22

6:                                                ; preds = %1, %10
  %7 = phi i64 [ %11, %10 ], [ 0, %1 ]
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 %7
  %9 = load i8, ptr %8, align 1
  switch i8 %9, label %13 [
    i8 32, label %10
    i8 13, label %10
    i8 10, label %10
    i8 9, label %10
  ]

10:                                               ; preds = %6, %6, %6, %6
  %11 = add nuw nsw i64 %7, 1
  %12 = icmp eq i64 %11, %3
  br i1 %12, label %22, label %6

13:                                               ; preds = %6
  %14 = icmp sgt i64 %3, %7
  br i1 %14, label %15, label %22

15:                                               ; preds = %13, %20
  %16 = phi i64 [ %17, %20 ], [ %3, %13 ]
  %17 = add nsw i64 %16, -1
  %18 = getelementptr inbounds i8, ptr %5, i64 %17
  %19 = load i8, ptr %18, align 1
  switch i8 %19, label %22 [
    i8 32, label %20
    i8 13, label %20
    i8 10, label %20
    i8 9, label %20
  ]

20:                                               ; preds = %15, %15, %15, %15
  %21 = icmp sgt i64 %17, %7
  br i1 %21, label %15, label %22

22:                                               ; preds = %10, %20, %15, %1, %13
  %23 = phi i64 [ %7, %13 ], [ %7, %20 ], [ 0, %1 ], [ %7, %15 ], [ %3, %10 ]
  %24 = phi i64 [ %3, %13 ], [ %7, %20 ], [ %3, %1 ], [ %16, %15 ], [ %3, %10 ]
  %25 = getelementptr inbounds nuw i8, ptr %5, i64 %23
  %26 = sub nsw i64 %24, %23
  %27 = tail call ptr @kor_str_new(ptr noundef %25, i64 noundef %26) #15
  ret ptr %27
}

; Function Attrs: nounwind
define dso_local ptr @kor_file_read(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #2 uwtable {
  %4 = load ptr, ptr %0, align 8
  %5 = tail call ptr @fopen(ptr noundef %4, ptr noundef nonnull @.kor.containers.str.9) #15
  %6 = icmp eq ptr %5, null
  br i1 %6, label %7, label %9

7:                                                ; preds = %3
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.10, ptr noundef %1, i32 noundef %2) #16
  %8 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str, i64 noundef 0) #15
  br label %39

9:                                                ; preds = %3
  %10 = tail call ptr @malloc(i64 noundef 4097) #15
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %9
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef %1, i32 noundef %2) #16
  br label %13

13:                                               ; preds = %9, %12
  br label %14

14:                                               ; preds = %13, %27
  %15 = phi ptr [ %28, %27 ], [ %10, %13 ]
  %16 = phi i64 [ %34, %27 ], [ 0, %13 ]
  %17 = phi i64 [ %29, %27 ], [ 4096, %13 ]
  %18 = icmp eq i64 %16, %17
  br i1 %18, label %19, label %27

19:                                               ; preds = %14
  %20 = shl nsw i64 %16, 1
  %21 = or disjoint i64 %20, 1
  %22 = tail call ptr @malloc(i64 noundef %21) #15
  %23 = icmp eq ptr %22, null
  br i1 %23, label %24, label %25

24:                                               ; preds = %19
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef %1, i32 noundef %2) #16
  br label %25

25:                                               ; preds = %19, %24
  %26 = tail call ptr @memcpy(ptr noundef %22, ptr noundef %15, i64 noundef %16) #15
  tail call void @free(ptr noundef %15) #15
  br label %27

27:                                               ; preds = %25, %14
  %28 = phi ptr [ %22, %25 ], [ %15, %14 ]
  %29 = phi i64 [ %20, %25 ], [ %17, %14 ]
  %30 = getelementptr inbounds i8, ptr %28, i64 %16
  %31 = sub nsw i64 %29, %16
  %32 = tail call i64 @fread(ptr noundef %30, i64 noundef 1, i64 noundef %31, ptr noundef nonnull %5) #15
  %33 = icmp eq i64 %32, 0
  %34 = add nsw i64 %32, %16
  br i1 %33, label %35, label %14

35:                                               ; preds = %27
  %36 = tail call i32 @fclose(ptr noundef nonnull %5) #15
  %37 = getelementptr inbounds i8, ptr %28, i64 %34
  store i8 0, ptr %37, align 1
  %38 = tail call ptr @kor_str_new(ptr noundef %28, i64 noundef %34) #15
  tail call void @free(ptr noundef %28) #15
  br label %39

39:                                               ; preds = %35, %7
  %40 = phi ptr [ %8, %7 ], [ %38, %35 ]
  ret ptr %40
}




; Function Attrs: nounwind
define dso_local void @kor_file_write(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, ptr noundef %3, i32 noundef %4) local_unnamed_addr #2 uwtable {
  %6 = load ptr, ptr %0, align 8
  %7 = icmp eq i64 %2, 0
  %8 = select i1 %7, ptr @.kor.containers.str.12, ptr @.kor.containers.str.11
  %9 = tail call ptr @fopen(ptr noundef %6, ptr noundef nonnull %8) #15
  %10 = icmp eq ptr %9, null
  br i1 %10, label %21, label %11

11:                                               ; preds = %5
  %12 = load ptr, ptr %1, align 8
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %14 = load i64, ptr %13, align 8
  %15 = tail call i64 @fwrite(ptr noundef %12, i64 noundef 1, i64 noundef %14, ptr noundef nonnull %9) #15
  %16 = tail call i32 @fclose(ptr noundef nonnull %9) #15
  %17 = load i64, ptr %13, align 8
  %18 = icmp ne i64 %15, %17
  %19 = icmp ne i32 %16, 0
  %20 = select i1 %18, i1 true, i1 %19
  br i1 %20, label %21, label %23

21:                                               ; preds = %11, %5
  %22 = phi ptr [ @.kor.containers.str.13, %5 ], [ @.kor.containers.str.14, %11 ]
  tail call fastcc void @kor_fail(ptr noundef nonnull %22, ptr noundef %3, i32 noundef %4) #16
  br label %23

23:                                               ; preds = %21, %11
  ret void
}


; Function Attrs: nounwind
define dso_local i64 @kor_file_size(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #2 uwtable {
  %4 = alloca [4096 x i8], align 16
  %5 = load ptr, ptr %0, align 8
  %6 = tail call ptr @fopen(ptr noundef %5, ptr noundef nonnull @.kor.containers.str.9) #15
  %7 = icmp eq ptr %6, null
  br i1 %7, label %8, label %9

8:                                                ; preds = %3
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.10, ptr noundef %1, i32 noundef %2) #16
  br label %17

9:                                                ; preds = %3
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #17
  br label %10

10:                                               ; preds = %10, %9
  %11 = phi i64 [ 0, %9 ], [ %14, %10 ]
  %12 = call i64 @fread(ptr noundef nonnull %4, i64 noundef 1, i64 noundef 4096, ptr noundef nonnull %6) #15
  %13 = icmp eq i64 %12, 0
  %14 = add nsw i64 %12, %11
  br i1 %13, label %15, label %10

15:                                               ; preds = %10
  %16 = call i32 @fclose(ptr noundef nonnull %6) #15
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #17
  br label %17

17:                                               ; preds = %15, %8
  %18 = phi i64 [ 0, %8 ], [ %14, %15 ]
  ret i64 %18
}

; Function Attrs: nounwind
define dso_local range(i64 0, 2) i64 @kor_file_remove(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 uwtable {
  %2 = load ptr, ptr %0, align 8
  %3 = tail call i32 @remove(ptr noundef %2) #15
  %4 = icmp eq i32 %3, 0
  %5 = zext i1 %4 to i64
  ret i64 %5
}


; Function Attrs: nounwind
define dso_local range(i64 0, 2) i64 @kor_file_rename(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 uwtable {
  %3 = load ptr, ptr %0, align 8
  %4 = load ptr, ptr %1, align 8
  %5 = tail call i32 @rename(ptr noundef %3, ptr noundef %4) #15
  %6 = icmp eq i32 %5, 0
  %7 = zext i1 %6 to i64
  ret i64 %7
}


; Function Attrs: nounwind
define dso_local ptr @kor_file_read_lines(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #2 uwtable {
  %4 = load ptr, ptr %0, align 8
  %5 = tail call ptr @fopen(ptr noundef %4, ptr noundef nonnull @.kor.containers.str.9) #15
  %6 = icmp eq ptr %5, null
  br i1 %6, label %7, label %9

7:                                                ; preds = %3
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.10, ptr noundef %1, i32 noundef %2) #16
  %8 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str, i64 noundef 0) #15
  br label %153

9:                                                ; preds = %3
  %10 = tail call ptr @malloc(i64 noundef 4097) #15
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %9
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef %1, i32 noundef %2) #16
  br label %13

13:                                               ; preds = %9, %12
  br label %14

14:                                               ; preds = %13, %27
  %15 = phi ptr [ %28, %27 ], [ %10, %13 ]
  %16 = phi i64 [ %34, %27 ], [ 0, %13 ]
  %17 = phi i64 [ %29, %27 ], [ 4096, %13 ]
  %18 = icmp eq i64 %16, %17
  br i1 %18, label %19, label %27

19:                                               ; preds = %14
  %20 = shl nsw i64 %16, 1
  %21 = or disjoint i64 %20, 1
  %22 = tail call ptr @malloc(i64 noundef %21) #15
  %23 = icmp eq ptr %22, null
  br i1 %23, label %24, label %25

24:                                               ; preds = %19
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef %1, i32 noundef %2) #16
  br label %25

25:                                               ; preds = %19, %24
  %26 = tail call ptr @memcpy(ptr noundef %22, ptr noundef %15, i64 noundef %16) #15
  tail call void @free(ptr noundef %15) #15
  br label %27

27:                                               ; preds = %25, %14
  %28 = phi ptr [ %22, %25 ], [ %15, %14 ]
  %29 = phi i64 [ %20, %25 ], [ %17, %14 ]
  %30 = getelementptr inbounds i8, ptr %28, i64 %16
  %31 = sub nsw i64 %29, %16
  %32 = tail call i64 @fread(ptr noundef %30, i64 noundef 1, i64 noundef %31, ptr noundef nonnull %5) #15
  %33 = icmp eq i64 %32, 0
  %34 = add i64 %32, %16
  br i1 %33, label %35, label %14

35:                                               ; preds = %27
  %36 = tail call i32 @fclose(ptr noundef nonnull %5) #15
  %37 = tail call ptr @malloc(i64 noundef 48) #15
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %40

39:                                               ; preds = %35
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef nonnull @.kor.containers.str.1, i32 noundef 0) #16
  br label %40

40:                                               ; preds = %35, %39
  store ptr null, ptr %37, align 8
  %41 = getelementptr inbounds nuw i8, ptr %37, i64 8
  store i64 0, ptr %41, align 8
  %42 = getelementptr inbounds nuw i8, ptr %37, i64 16
  store i64 0, ptr %42, align 8
  %43 = getelementptr inbounds nuw i8, ptr %37, i64 24
  store i64 1, ptr %43, align 8
  %44 = getelementptr inbounds nuw i8, ptr %37, i64 32
  store i64 2, ptr %44, align 8
  %45 = getelementptr inbounds nuw i8, ptr %37, i64 40
  store i64 0, ptr %45, align 8
  %46 = icmp sgt i64 %34, 0
  br i1 %46, label %50, label %47

47:                                               ; preds = %108, %40
  %48 = phi i64 [ 0, %40 ], [ %110, %108 ]
  %49 = icmp slt i64 %48, %34
  br i1 %49, label %112, label %152

50:                                               ; preds = %40, %108
  %51 = phi i64 [ %109, %108 ], [ 0, %40 ]
  %52 = phi i64 [ %110, %108 ], [ 0, %40 ]
  %53 = getelementptr inbounds nuw i8, ptr %28, i64 %51
  %54 = load i8, ptr %53, align 1
  %55 = icmp eq i8 %54, 10
  br i1 %55, label %58, label %56

56:                                               ; preds = %50
  %57 = add nuw nsw i64 %51, 1
  br label %108

58:                                               ; preds = %50
  %59 = icmp sgt i64 %51, %52
  br i1 %59, label %60, label %66

60:                                               ; preds = %58
  %61 = add nsw i64 %51, -1
  %62 = getelementptr inbounds i8, ptr %28, i64 %61
  %63 = load i8, ptr %62, align 1
  %64 = icmp eq i8 %63, 13
  %65 = select i1 %64, i64 %61, i64 %51
  br label %66

66:                                               ; preds = %60, %58
  %67 = phi i64 [ %51, %58 ], [ %65, %60 ]
  %68 = getelementptr inbounds i8, ptr %28, i64 %52
  %69 = sub nsw i64 %67, %52
  %70 = tail call ptr @kor_str_new(ptr noundef %68, i64 noundef %69) #15
  %71 = ptrtoint ptr %70 to i64
  %72 = load i64, ptr %41, align 8
  %73 = load i64, ptr %42, align 8
  %74 = icmp eq i64 %72, %73
  br i1 %74, label %75, label %89

75:                                               ; preds = %66
  %76 = icmp eq i64 %72, 0
  %77 = select i1 %76, i64 8, i64 %72
  br label %78

78:                                               ; preds = %78, %75
  %79 = phi i64 [ %77, %75 ], [ %81, %78 ]
  %80 = icmp sgt i64 %79, %72
  %81 = shl nsw i64 %79, 1
  br i1 %80, label %82, label %78

82:                                               ; preds = %78
  %83 = load ptr, ptr %37, align 8
  %84 = shl i64 %79, 3
  %85 = tail call ptr @realloc(ptr noundef %83, i64 noundef %84) #15
  %86 = icmp eq ptr %85, null
  br i1 %86, label %87, label %88

87:                                               ; preds = %82
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef %1, i32 noundef %2) #16
  br label %88

88:                                               ; preds = %82, %87
  store ptr %85, ptr %37, align 8
  store i64 %79, ptr %42, align 8
  br label %89

89:                                               ; preds = %88, %66
  %90 = load i64, ptr %44, align 8
  %91 = icmp eq i64 %90, 2
  br i1 %91, label %92, label %93

92:                                               ; preds = %89
  tail call void @kor_str_retain(ptr noundef %70) #15
  br label %93

93:                                               ; preds = %89, %92
  %94 = load ptr, ptr %37, align 8
  %95 = load i64, ptr %41, align 8
  %96 = getelementptr inbounds i64, ptr %94, i64 %95
  store i64 %71, ptr %96, align 8
  %97 = load i64, ptr %41, align 8
  %98 = add nsw i64 %97, 1
  store i64 %98, ptr %41, align 8
  %99 = load i64, ptr %44, align 8
  %100 = icmp eq i64 %99, 2
  br i1 %100, label %101, label %106

101:                                              ; preds = %93
  %102 = getelementptr inbounds nuw i8, ptr %70, i64 8
  %103 = load i64, ptr %102, align 8
  %104 = load i64, ptr %45, align 8
  %105 = add nsw i64 %104, %103
  store i64 %105, ptr %45, align 8
  br label %106

106:                                              ; preds = %93, %101
  tail call void @kor_str_release(ptr noundef %70) #15
  %107 = add nuw nsw i64 %51, 1
  br label %108

108:                                              ; preds = %56, %106
  %109 = phi i64 [ %57, %56 ], [ %107, %106 ]
  %110 = phi i64 [ %52, %56 ], [ %107, %106 ]
  %111 = icmp eq i64 %109, %34
  br i1 %111, label %47, label %50

112:                                              ; preds = %47
  %113 = getelementptr inbounds i8, ptr %28, i64 %48
  %114 = sub nsw i64 %34, %48
  %115 = tail call ptr @kor_str_new(ptr noundef %113, i64 noundef %114) #15
  %116 = ptrtoint ptr %115 to i64
  %117 = load i64, ptr %41, align 8
  %118 = load i64, ptr %42, align 8
  %119 = icmp eq i64 %117, %118
  br i1 %119, label %120, label %134

120:                                              ; preds = %112
  %121 = icmp eq i64 %117, 0
  %122 = select i1 %121, i64 8, i64 %117
  br label %123

123:                                              ; preds = %123, %120
  %124 = phi i64 [ %122, %120 ], [ %126, %123 ]
  %125 = icmp sgt i64 %124, %117
  %126 = shl nsw i64 %124, 1
  br i1 %125, label %127, label %123

127:                                              ; preds = %123
  %128 = load ptr, ptr %37, align 8
  %129 = shl i64 %124, 3
  %130 = tail call ptr @realloc(ptr noundef %128, i64 noundef %129) #15
  %131 = icmp eq ptr %130, null
  br i1 %131, label %132, label %133

132:                                              ; preds = %127
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef %1, i32 noundef %2) #16
  br label %133

133:                                              ; preds = %127, %132
  store ptr %130, ptr %37, align 8
  store i64 %124, ptr %42, align 8
  br label %134

134:                                              ; preds = %133, %112
  %135 = load i64, ptr %44, align 8
  %136 = icmp eq i64 %135, 2
  br i1 %136, label %137, label %138

137:                                              ; preds = %134
  tail call void @kor_str_retain(ptr noundef %115) #15
  br label %138

138:                                              ; preds = %134, %137
  %139 = load ptr, ptr %37, align 8
  %140 = load i64, ptr %41, align 8
  %141 = getelementptr inbounds i64, ptr %139, i64 %140
  store i64 %116, ptr %141, align 8
  %142 = load i64, ptr %41, align 8
  %143 = add nsw i64 %142, 1
  store i64 %143, ptr %41, align 8
  %144 = load i64, ptr %44, align 8
  %145 = icmp eq i64 %144, 2
  br i1 %145, label %146, label %151

146:                                              ; preds = %138
  %147 = getelementptr inbounds nuw i8, ptr %115, i64 8
  %148 = load i64, ptr %147, align 8
  %149 = load i64, ptr %45, align 8
  %150 = add nsw i64 %149, %148
  store i64 %150, ptr %45, align 8
  br label %151

151:                                              ; preds = %138, %146
  tail call void @kor_str_release(ptr noundef %115) #15
  br label %152

152:                                              ; preds = %151, %47
  tail call void @free(ptr noundef %28) #15
  br label %153

153:                                              ; preds = %152, %7
  %154 = phi ptr [ %8, %7 ], [ %37, %152 ]
  ret ptr %154
}

; Function Attrs: nounwind
define dso_local range(i64 0, 2) i64 @kor_file_exists(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 uwtable {
  %2 = load ptr, ptr %0, align 8
  %3 = tail call ptr @fopen(ptr noundef %2, ptr noundef nonnull @.kor.containers.str.9) #15
  %4 = icmp eq ptr %3, null
  br i1 %4, label %7, label %5

5:                                                ; preds = %1
  %6 = tail call i32 @fclose(ptr noundef nonnull %3) #15
  br label %7

7:                                                ; preds = %1, %5
  %8 = phi i64 [ 1, %5 ], [ 0, %1 ]
  ret i64 %8
}

; Function Attrs: nounwind
define dso_local void @kor_dict_print(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 uwtable {
  %2 = tail call ptr @kor_stdout() #15
  %3 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.15, ptr noundef %2) #15
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8
  %6 = icmp sgt i64 %5, 0
  br i1 %6, label %7, label %9

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 32
  br label %11

9:                                                ; preds = %37, %1
  %10 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.17, ptr noundef %2) #15
  ret void

11:                                               ; preds = %7, %37
  %12 = phi i64 [ %5, %7 ], [ %38, %37 ]
  %13 = phi i64 [ 0, %7 ], [ %40, %37 ]
  %14 = phi i64 [ 0, %7 ], [ %39, %37 ]
  %15 = load ptr, ptr %0, align 8
  %16 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %15, i64 %13
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 20
  %18 = load i32, ptr %17, align 4
  %19 = icmp eq i32 %18, 1
  br i1 %19, label %20, label %37

20:                                               ; preds = %11
  %21 = icmp sgt i64 %14, 0
  br i1 %21, label %22, label %25

22:                                               ; preds = %20
  %23 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.6, ptr noundef %2) #15
  %24 = load ptr, ptr %0, align 8
  br label %25

25:                                               ; preds = %22, %20
  %26 = phi ptr [ %24, %22 ], [ %15, %20 ]
  %27 = add nsw i64 %14, 1
  %28 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %26, i64 %13
  %29 = load ptr, ptr %28, align 8
  tail call void @kor_print_str(ptr noundef %29) #15
  %30 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.16, ptr noundef %2) #15
  %31 = load ptr, ptr %0, align 8
  %32 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %31, i64 %13
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 8
  %34 = load i64, ptr %33, align 8
  %35 = load i64, ptr %8, align 8
  tail call fastcc void @kor_print_word(i64 noundef %34, i64 noundef %35) #16
  %36 = load i64, ptr %4, align 8
  br label %37

37:                                               ; preds = %11, %25
  %38 = phi i64 [ %12, %11 ], [ %36, %25 ]
  %39 = phi i64 [ %14, %11 ], [ %27, %25 ]
  %40 = add nuw nsw i64 %13, 1
  %41 = icmp slt i64 %40, %38
  br i1 %41, label %11, label %9
}


; Function Attrs: nounwind
define dso_local ptr @kor_json_parse_native(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #2 uwtable {
  %4 = tail call ptr @kor_pool_alloc(i64 noundef 88) #16
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef nonnull @.kor.containers.str.1, i32 noundef 0) #16
  br label %7

7:                                                ; preds = %3, %6
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 40
  store ptr %8, ptr %4, align 8
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 2, ptr %9, align 8
  %10 = tail call ptr @memset(ptr noundef nonnull %8, i32 noundef 0, i64 noundef 48) #15
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store i64 0, ptr %11, align 8
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store i64 1, ptr %12, align 8
  %13 = getelementptr inbounds nuw i8, ptr %4, i64 32
  store i64 2, ptr %13, align 8
  %14 = load ptr, ptr %0, align 8
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %16 = load i64, ptr %15, align 8
  %17 = icmp sgt i64 %16, 0
  br i1 %17, label %18, label %222

18:                                               ; preds = %7, %24
  %19 = phi i64 [ %23, %24 ], [ 0, %7 ]
  %20 = getelementptr inbounds nuw i8, ptr %14, i64 %19
  %21 = load i8, ptr %20, align 1
  %22 = icmp eq i8 %21, 123
  %23 = add nuw nsw i64 %19, 1
  br i1 %22, label %26, label %24

24:                                               ; preds = %18
  %25 = icmp eq i64 %23, %16
  br i1 %25, label %222, label %18

26:                                               ; preds = %18
  %27 = icmp slt i64 %23, %16
  br i1 %27, label %28, label %222

28:                                               ; preds = %26, %35
  %29 = phi i64 [ %36, %35 ], [ %23, %26 ]
  %30 = getelementptr inbounds i8, ptr %14, i64 %29
  %31 = load i8, ptr %30, align 1
  switch i8 %31, label %222 [
    i8 32, label %32
    i8 44, label %32
    i8 10, label %32
    i8 13, label %32
    i8 9, label %32
    i8 34, label %37
  ]

32:                                               ; preds = %28, %28, %28, %28, %28
  %33 = add nsw i64 %29, 1
  %34 = icmp slt i64 %33, %16
  br i1 %34, label %35, label %222

35:                                               ; preds = %32, %213
  %36 = phi i64 [ %33, %32 ], [ %123, %213 ]
  br label %28

37:                                               ; preds = %28
  %38 = add nsw i64 %29, 1
  %39 = icmp slt i64 %38, %16
  br i1 %39, label %40, label %48

40:                                               ; preds = %37, %45
  %41 = phi i64 [ %46, %45 ], [ %38, %37 ]
  %42 = getelementptr inbounds i8, ptr %14, i64 %41
  %43 = load i8, ptr %42, align 1
  %44 = icmp eq i8 %43, 34
  br i1 %44, label %48, label %45

45:                                               ; preds = %40
  %46 = add nsw i64 %41, 1
  %47 = icmp slt i64 %46, %16
  br i1 %47, label %40, label %48

48:                                               ; preds = %40, %45, %37
  %49 = phi i64 [ %38, %37 ], [ %16, %45 ], [ %41, %40 ]
  %50 = phi i64 [ 0, %37 ], [ 0, %45 ], [ 1, %40 ]
  %51 = getelementptr inbounds i8, ptr %14, i64 %38
  %52 = sub nsw i64 %49, %38
  %53 = tail call ptr @kor_str_new(ptr noundef %51, i64 noundef %52) #15
  %54 = add nsw i64 %50, %49
  %55 = icmp slt i64 %54, %16
  br i1 %55, label %56, label %64

56:                                               ; preds = %48, %61
  %57 = phi i64 [ %62, %61 ], [ %54, %48 ]
  %58 = getelementptr inbounds i8, ptr %14, i64 %57
  %59 = load i8, ptr %58, align 1
  %60 = icmp eq i8 %59, 58
  br i1 %60, label %64, label %61

61:                                               ; preds = %56
  %62 = add nsw i64 %57, 1
  %63 = icmp slt i64 %62, %16
  br i1 %63, label %56, label %64

64:                                               ; preds = %56, %61, %48
  %65 = phi i64 [ %54, %48 ], [ %16, %61 ], [ %57, %56 ]
  %66 = add nsw i64 %65, 1
  %67 = icmp slt i64 %66, %16
  br i1 %67, label %68, label %94

68:                                               ; preds = %64, %73
  %69 = phi i64 [ %74, %73 ], [ %66, %64 ]
  %70 = phi i64 [ %69, %73 ], [ %65, %64 ]
  %71 = getelementptr inbounds i8, ptr %14, i64 %69
  %72 = load i8, ptr %71, align 1
  switch i8 %72, label %94 [
    i8 32, label %73
    i8 9, label %73
    i8 34, label %76
  ]

73:                                               ; preds = %68, %68
  %74 = add i64 %69, 1
  %75 = icmp eq i64 %74, %16
  br i1 %75, label %114, label %68

76:                                               ; preds = %68
  %77 = add nsw i64 %70, 2
  %78 = icmp slt i64 %77, %16
  br i1 %78, label %79, label %87

79:                                               ; preds = %76, %84
  %80 = phi i64 [ %85, %84 ], [ %77, %76 ]
  %81 = getelementptr inbounds i8, ptr %14, i64 %80
  %82 = load i8, ptr %81, align 1
  %83 = icmp eq i8 %82, 34
  br i1 %83, label %87, label %84

84:                                               ; preds = %79
  %85 = add nsw i64 %80, 1
  %86 = icmp slt i64 %85, %16
  br i1 %86, label %79, label %87

87:                                               ; preds = %79, %84, %76
  %88 = phi i64 [ %77, %76 ], [ %16, %84 ], [ %80, %79 ]
  %89 = phi i64 [ 0, %76 ], [ 0, %84 ], [ 1, %79 ]
  %90 = getelementptr inbounds i8, ptr %14, i64 %77
  %91 = sub nsw i64 %88, %77
  %92 = tail call ptr @kor_str_new(ptr noundef %90, i64 noundef %91) #15
  %93 = add nsw i64 %89, %88
  br label %121

94:                                               ; preds = %68, %64
  %95 = phi i64 [ %66, %64 ], [ %69, %68 ]
  %96 = icmp slt i64 %95, %16
  br i1 %96, label %97, label %114

97:                                               ; preds = %94, %101
  %98 = phi i64 [ %102, %101 ], [ %95, %94 ]
  %99 = getelementptr inbounds i8, ptr %14, i64 %98
  %100 = load i8, ptr %99, align 1
  switch i8 %100, label %101 [
    i8 44, label %104
    i8 125, label %104
  ]

101:                                              ; preds = %97
  %102 = add i64 %98, 1
  %103 = icmp eq i64 %102, %16
  br i1 %103, label %104, label %97

104:                                              ; preds = %101, %97, %97
  %105 = phi i64 [ %98, %97 ], [ %98, %97 ], [ %16, %101 ]
  %106 = icmp sgt i64 %105, %95
  br i1 %106, label %107, label %114

107:                                              ; preds = %104, %112
  %108 = phi i64 [ %109, %112 ], [ %105, %104 ]
  %109 = add nsw i64 %108, -1
  %110 = getelementptr inbounds i8, ptr %14, i64 %109
  %111 = load i8, ptr %110, align 1
  switch i8 %111, label %114 [
    i8 32, label %112
    i8 9, label %112
  ]

112:                                              ; preds = %107, %107
  %113 = icmp sgt i64 %109, %95
  br i1 %113, label %107, label %114

114:                                              ; preds = %73, %112, %107, %94, %104
  %115 = phi i64 [ %105, %104 ], [ %95, %94 ], [ %105, %112 ], [ %105, %107 ], [ %16, %73 ]
  %116 = phi i64 [ %95, %104 ], [ %95, %94 ], [ %95, %112 ], [ %95, %107 ], [ %16, %73 ]
  %117 = phi i64 [ %105, %104 ], [ %95, %94 ], [ %95, %112 ], [ %108, %107 ], [ %16, %73 ]
  %118 = getelementptr inbounds i8, ptr %14, i64 %116
  %119 = sub nsw i64 %117, %116
  %120 = tail call ptr @kor_str_new(ptr noundef %118, i64 noundef %119) #15
  br label %121

121:                                              ; preds = %114, %87
  %122 = phi ptr [ %92, %87 ], [ %120, %114 ]
  %123 = phi i64 [ %93, %87 ], [ %115, %114 ]
  %124 = ptrtoint ptr %122 to i64
  %125 = load i64, ptr %9, align 8
  %126 = icmp eq i64 %125, 0
  br i1 %126, label %133, label %127

127:                                              ; preds = %121
  %128 = load i64, ptr %11, align 8
  %129 = shl i64 %128, 2
  %130 = add i64 %129, 4
  %131 = mul nsw i64 %125, 3
  %132 = icmp slt i64 %130, %131
  br i1 %132, label %136, label %133

133:                                              ; preds = %127, %121
  %134 = shl nsw i64 %125, 1
  %135 = select i1 %126, i64 4, i64 %134
  tail call fastcc void @kor_dict_resize(ptr noundef nonnull %4, i64 noundef %135, ptr noundef %1, i32 noundef %2) #16
  br label %136

136:                                              ; preds = %133, %127
  %137 = getelementptr inbounds nuw i8, ptr %53, i64 8
  %138 = load i64, ptr %137, align 8
  %139 = icmp sgt i64 %138, 0
  br i1 %139, label %140, label %194

140:                                              ; preds = %136
  %141 = load ptr, ptr %53, align 8
  %142 = and i64 %138, 3
  %143 = icmp ult i64 %138, 4
  br i1 %143, label %178, label %144

144:                                              ; preds = %140
  %145 = and i64 %138, 9223372036854775804
  br label %146

146:                                              ; preds = %146, %144
  %147 = phi i64 [ 0, %144 ], [ %173, %146 ]
  %148 = phi i64 [ 1469598103934665603, %144 ], [ %172, %146 ]
  %149 = phi i64 [ 0, %144 ], [ %174, %146 ]
  %150 = getelementptr inbounds nuw i8, ptr %141, i64 %147
  %151 = load i8, ptr %150, align 1
  %152 = zext i8 %151 to i64
  %153 = xor i64 %148, %152
  %154 = mul i64 %153, 1099511628211
  %155 = getelementptr inbounds nuw i8, ptr %141, i64 %147
  %156 = getelementptr inbounds nuw i8, ptr %155, i64 1
  %157 = load i8, ptr %156, align 1
  %158 = zext i8 %157 to i64
  %159 = xor i64 %154, %158
  %160 = mul i64 %159, 1099511628211
  %161 = getelementptr inbounds nuw i8, ptr %141, i64 %147
  %162 = getelementptr inbounds nuw i8, ptr %161, i64 2
  %163 = load i8, ptr %162, align 1
  %164 = zext i8 %163 to i64
  %165 = xor i64 %160, %164
  %166 = mul i64 %165, 1099511628211
  %167 = getelementptr inbounds nuw i8, ptr %141, i64 %147
  %168 = getelementptr inbounds nuw i8, ptr %167, i64 3
  %169 = load i8, ptr %168, align 1
  %170 = zext i8 %169 to i64
  %171 = xor i64 %166, %170
  %172 = mul i64 %171, 1099511628211
  %173 = add nuw nsw i64 %147, 4
  %174 = add i64 %149, 4
  %175 = icmp eq i64 %174, %145
  br i1 %175, label %176, label %146

176:                                              ; preds = %146
  %177 = icmp eq i64 %142, 0
  br i1 %177, label %194, label %178

178:                                              ; preds = %176, %140
  %179 = phi i64 [ 0, %140 ], [ %173, %176 ]
  %180 = phi i64 [ 1469598103934665603, %140 ], [ %172, %176 ]
  %181 = icmp ne i64 %142, 0
  tail call void @llvm.assume(i1 %181)
  br label %182

182:                                              ; preds = %182, %178
  %183 = phi i64 [ %179, %178 ], [ %191, %182 ]
  %184 = phi i64 [ %180, %178 ], [ %190, %182 ]
  %185 = phi i64 [ 0, %178 ], [ %192, %182 ]
  %186 = getelementptr inbounds nuw i8, ptr %141, i64 %183
  %187 = load i8, ptr %186, align 1
  %188 = zext i8 %187 to i64
  %189 = xor i64 %184, %188
  %190 = mul i64 %189, 1099511628211
  %191 = add nuw nsw i64 %183, 1
  %192 = add i64 %185, 1
  %193 = icmp eq i64 %192, %142
  br i1 %193, label %194, label %182

194:                                              ; preds = %176, %182, %136
  %195 = phi i64 [ 1469598103934665603, %136 ], [ %172, %176 ], [ %190, %182 ]
  %196 = load i64, ptr %9, align 8
  %197 = add i64 %196, -1
  %198 = and i64 %195, 4294967295
  %199 = and i64 %198, %197
  %200 = load ptr, ptr %4, align 8
  %201 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %200, i64 %199
  %202 = getelementptr inbounds nuw i8, ptr %201, i64 20
  %203 = load i32, ptr %202, align 4
  %204 = icmp eq i32 %203, 1
  br i1 %204, label %205, label %213

205:                                              ; preds = %194, %205
  %206 = phi i64 [ %208, %205 ], [ %199, %194 ]
  %207 = add i64 %206, 1
  %208 = and i64 %207, %197
  %209 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %200, i64 %208
  %210 = getelementptr inbounds nuw i8, ptr %209, i64 20
  %211 = load i32, ptr %210, align 4
  %212 = icmp eq i32 %211, 1
  br i1 %212, label %205, label %213

213:                                              ; preds = %205, %194
  %214 = phi ptr [ %201, %194 ], [ %209, %205 ]
  %215 = trunc i64 %195 to i32
  store ptr %53, ptr %214, align 8
  %216 = getelementptr inbounds nuw i8, ptr %214, i64 8
  store i64 %124, ptr %216, align 8
  %217 = getelementptr inbounds nuw i8, ptr %214, i64 16
  store i32 %215, ptr %217, align 8
  %218 = getelementptr inbounds nuw i8, ptr %214, i64 20
  store i32 1, ptr %218, align 4
  %219 = load i64, ptr %11, align 8
  %220 = add nsw i64 %219, 1
  store i64 %220, ptr %11, align 8
  %221 = icmp slt i64 %123, %16
  br i1 %221, label %35, label %222

222:                                              ; preds = %24, %213, %28, %32, %7, %26
  ret ptr %4
}

; Function Attrs: nounwind
define dso_local ptr @kor_json_build_native(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #2 uwtable {
  %4 = alloca [256 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #17
  store i8 123, ptr %4, align 16
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = icmp sgt i64 %6, 0
  br i1 %7, label %14, label %8

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 1
  store i8 125, ptr %9, align 1
  br label %138

10:                                               ; preds = %129
  %11 = icmp eq i32 %135, 0
  %12 = add nsw i64 %131, 1
  %13 = getelementptr inbounds i8, ptr %133, i64 %131
  store i8 125, ptr %13, align 1
  br i1 %11, label %138, label %142

14:                                               ; preds = %3, %129
  %15 = phi i64 [ %130, %129 ], [ %6, %3 ]
  %16 = phi i32 [ %135, %129 ], [ 0, %3 ]
  %17 = phi i64 [ %134, %129 ], [ 256, %3 ]
  %18 = phi ptr [ %133, %129 ], [ %4, %3 ]
  %19 = phi i32 [ %132, %129 ], [ 1, %3 ]
  %20 = phi i64 [ %136, %129 ], [ 0, %3 ]
  %21 = phi i64 [ %131, %129 ], [ 1, %3 ]
  %22 = load ptr, ptr %0, align 8
  %23 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %22, i64 %20
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 20
  %25 = load i32, ptr %24, align 4
  %26 = icmp eq i32 %25, 1
  br i1 %26, label %27, label %129

27:                                               ; preds = %14
  %28 = load ptr, ptr %23, align 8
  %29 = getelementptr inbounds nuw i8, ptr %23, i64 8
  %30 = load i64, ptr %29, align 8
  %31 = inttoptr i64 %30 to ptr
  %32 = getelementptr inbounds nuw i8, ptr %28, i64 8
  %33 = load i64, ptr %32, align 8
  %34 = getelementptr inbounds nuw i8, ptr %31, i64 8
  %35 = load i64, ptr %34, align 8
  %36 = add nsw i64 %35, %33
  %37 = shl nsw i64 %36, 1
  %38 = add i64 %21, 8
  %39 = add i64 %38, %37
  %40 = icmp sgt i64 %39, %17
  br i1 %40, label %41, label %62

41:                                               ; preds = %27
  %42 = shl nuw nsw i64 %17, 1
  %43 = call ptr @malloc(i64 noundef %42) #15
  %44 = icmp eq ptr %43, null
  br i1 %44, label %45, label %46

45:                                               ; preds = %41
  call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef %1, i32 noundef %2) #16
  br label %46

46:                                               ; preds = %45, %41
  %47 = call ptr @memcpy(ptr noundef %43, ptr noundef %18, i64 noundef %21) #15
  %48 = icmp eq i32 %16, 0
  br i1 %48, label %50, label %49

49:                                               ; preds = %46
  call void @free(ptr noundef %18) #15
  br label %50

50:                                               ; preds = %49, %46
  %51 = icmp sgt i64 %39, %42
  br i1 %51, label %52, label %62

52:                                               ; preds = %50, %59
  %53 = phi i64 [ %55, %59 ], [ %42, %50 ]
  %54 = phi ptr [ %56, %59 ], [ %43, %50 ]
  %55 = shl nsw i64 %53, 1
  %56 = call ptr @malloc(i64 noundef %55) #15
  %57 = icmp eq ptr %56, null
  br i1 %57, label %58, label %59

58:                                               ; preds = %52
  call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.19, ptr noundef %1, i32 noundef %2) #16
  br label %59

59:                                               ; preds = %52, %58
  %60 = call ptr @memcpy(ptr noundef %56, ptr noundef %54, i64 noundef %21) #15
  call void @free(ptr noundef %54) #15
  %61 = icmp sgt i64 %39, %55
  br i1 %61, label %52, label %62

62:                                               ; preds = %59, %50, %27
  %63 = phi ptr [ %18, %27 ], [ %43, %50 ], [ %56, %59 ]
  %64 = phi i64 [ %17, %27 ], [ %42, %50 ], [ %55, %59 ]
  %65 = phi i32 [ %16, %27 ], [ 1, %50 ], [ 1, %59 ]
  %66 = icmp eq i32 %19, 0
  br i1 %66, label %67, label %70

67:                                               ; preds = %62
  %68 = add nsw i64 %21, 1
  %69 = getelementptr inbounds i8, ptr %63, i64 %21
  store i8 44, ptr %69, align 1
  br label %70

70:                                               ; preds = %67, %62
  %71 = phi i64 [ %68, %67 ], [ %21, %62 ]
  %72 = add nsw i64 %71, 1
  %73 = getelementptr inbounds i8, ptr %63, i64 %71
  store i8 34, ptr %73, align 1
  %74 = load i64, ptr %32, align 8
  %75 = icmp sgt i64 %74, 0
  br i1 %75, label %76, label %96

76:                                               ; preds = %70, %91
  %77 = phi i64 [ %92, %91 ], [ %72, %70 ]
  %78 = phi i64 [ %93, %91 ], [ 0, %70 ]
  %79 = load ptr, ptr %28, align 8
  %80 = getelementptr inbounds nuw i8, ptr %79, i64 %78
  %81 = load i8, ptr %80, align 1
  %82 = add nsw i64 %77, 1
  %83 = getelementptr inbounds i8, ptr %63, i64 %77
  switch i8 %81, label %90 [
    i8 92, label %84
    i8 34, label %84
    i8 10, label %87
  ]

84:                                               ; preds = %76, %76
  store i8 92, ptr %83, align 1
  %85 = add nsw i64 %77, 2
  %86 = getelementptr inbounds i8, ptr %63, i64 %82
  store i8 %81, ptr %86, align 1
  br label %91

87:                                               ; preds = %76
  store i8 92, ptr %83, align 1
  %88 = add nsw i64 %77, 2
  %89 = getelementptr inbounds i8, ptr %63, i64 %82
  store i8 110, ptr %89, align 1
  br label %91

90:                                               ; preds = %76
  store i8 %81, ptr %83, align 1
  br label %91

91:                                               ; preds = %90, %87, %84
  %92 = phi i64 [ %82, %90 ], [ %85, %84 ], [ %88, %87 ]
  %93 = add nuw nsw i64 %78, 1
  %94 = load i64, ptr %32, align 8
  %95 = icmp slt i64 %93, %94
  br i1 %95, label %76, label %96

96:                                               ; preds = %91, %70
  %97 = phi i64 [ %72, %70 ], [ %92, %91 ]
  %98 = getelementptr i8, ptr %63, i64 %97
  store i8 34, ptr %98, align 1
  %99 = getelementptr i8, ptr %98, i64 1
  store i8 58, ptr %99, align 1
  %100 = add nsw i64 %97, 3
  %101 = getelementptr i8, ptr %98, i64 2
  store i8 34, ptr %101, align 1
  %102 = load i64, ptr %34, align 8
  %103 = icmp sgt i64 %102, 0
  br i1 %103, label %104, label %124

104:                                              ; preds = %96, %119
  %105 = phi i64 [ %120, %119 ], [ %100, %96 ]
  %106 = phi i64 [ %121, %119 ], [ 0, %96 ]
  %107 = load ptr, ptr %31, align 8
  %108 = getelementptr inbounds nuw i8, ptr %107, i64 %106
  %109 = load i8, ptr %108, align 1
  %110 = add nsw i64 %105, 1
  %111 = getelementptr inbounds i8, ptr %63, i64 %105
  switch i8 %109, label %118 [
    i8 92, label %112
    i8 34, label %112
    i8 10, label %115
  ]

112:                                              ; preds = %104, %104
  store i8 92, ptr %111, align 1
  %113 = add nsw i64 %105, 2
  %114 = getelementptr inbounds i8, ptr %63, i64 %110
  store i8 %109, ptr %114, align 1
  br label %119

115:                                              ; preds = %104
  store i8 92, ptr %111, align 1
  %116 = add nsw i64 %105, 2
  %117 = getelementptr inbounds i8, ptr %63, i64 %110
  store i8 110, ptr %117, align 1
  br label %119

118:                                              ; preds = %104
  store i8 %109, ptr %111, align 1
  br label %119

119:                                              ; preds = %118, %115, %112
  %120 = phi i64 [ %110, %118 ], [ %113, %112 ], [ %116, %115 ]
  %121 = add nuw nsw i64 %106, 1
  %122 = load i64, ptr %34, align 8
  %123 = icmp slt i64 %121, %122
  br i1 %123, label %104, label %124

124:                                              ; preds = %119, %96
  %125 = phi i64 [ %100, %96 ], [ %120, %119 ]
  %126 = add nsw i64 %125, 1
  %127 = getelementptr inbounds i8, ptr %63, i64 %125
  store i8 34, ptr %127, align 1
  %128 = load i64, ptr %5, align 8
  br label %129

129:                                              ; preds = %14, %124
  %130 = phi i64 [ %128, %124 ], [ %15, %14 ]
  %131 = phi i64 [ %126, %124 ], [ %21, %14 ]
  %132 = phi i32 [ 0, %124 ], [ %19, %14 ]
  %133 = phi ptr [ %63, %124 ], [ %18, %14 ]
  %134 = phi i64 [ %64, %124 ], [ %17, %14 ]
  %135 = phi i32 [ %65, %124 ], [ %16, %14 ]
  %136 = add nuw nsw i64 %20, 1
  %137 = icmp slt i64 %136, %130
  br i1 %137, label %14, label %10

138:                                              ; preds = %8, %10
  %139 = phi i64 [ 2, %8 ], [ %12, %10 ]
  %140 = phi ptr [ %4, %8 ], [ %133, %10 ]
  %141 = call ptr @kor_str_new(ptr noundef nonnull %140, i64 noundef %139) #15
  br label %151

142:                                              ; preds = %10
  %143 = call ptr @kor_pool_alloc(i64 noundef 32) #16
  %144 = icmp eq ptr %143, null
  br i1 %144, label %145, label %147

145:                                              ; preds = %142
  call void @free(ptr noundef nonnull %133) #15
  %146 = call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str, i64 noundef 0) #15
  br label %151

147:                                              ; preds = %142
  store ptr %133, ptr %143, align 8
  %148 = getelementptr inbounds nuw i8, ptr %143, i64 8
  store i64 %12, ptr %148, align 8
  %149 = getelementptr inbounds nuw i8, ptr %143, i64 16
  store i64 %134, ptr %149, align 8
  %150 = getelementptr inbounds nuw i8, ptr %143, i64 24
  store i64 1, ptr %150, align 8
  br label %151

151:                                              ; preds = %147, %145, %138
  %152 = phi ptr [ %141, %138 ], [ %146, %145 ], [ %143, %147 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #17
  ret ptr %152
}

; Function Attrs: nounwind
define dso_local ptr @kor_alloc(i64 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #2 uwtable {
  %4 = icmp slt i64 %0, 0
  br i1 %4, label %5, label %6

5:                                                ; preds = %3
  tail call fastcc void @kor_mem_error(ptr noundef nonnull @.kor.containers.str.18, ptr noundef %1, i32 noundef %2) #16
  br label %6

6:                                                ; preds = %5, %3
  %7 = tail call ptr @calloc(i64 noundef %0, i64 noundef 1) #15
  %8 = icmp eq ptr %7, null
  br i1 %8, label %9, label %10

9:                                                ; preds = %6
  tail call fastcc void @kor_mem_error(ptr noundef nonnull @.kor.containers.str.19, ptr noundef %1, i32 noundef %2) #16
  br label %10

10:                                               ; preds = %9, %6
  %11 = load i64, ptr @kor_mem_capacity, align 8
  %12 = icmp eq i64 %11, 0
  br i1 %12, label %20, label %13

13:                                               ; preds = %10
  %14 = load i64, ptr @kor_mem_used, align 8
  %15 = mul nsw i64 %14, 10
  %16 = mul nsw i64 %11, 7
  %17 = icmp slt i64 %15, %16
  br i1 %17, label %18, label %20

18:                                               ; preds = %13
  %19 = load ptr, ptr @kor_mem_slots, align 8
  br label %58

20:                                               ; preds = %13, %10
  %21 = shl nsw i64 %11, 1
  %22 = select i1 %12, i64 256, i64 %21
  %23 = tail call ptr @calloc(i64 noundef %22, i64 noundef 24) #15
  %24 = icmp eq ptr %23, null
  br i1 %24, label %25, label %26

25:                                               ; preds = %20
  tail call fastcc void @kor_mem_error(ptr noundef nonnull @.kor.containers.str.19, ptr noundef nonnull @.kor.containers.str.2, i32 noundef 0) #16
  br label %26

26:                                               ; preds = %25, %20
  %27 = load i64, ptr @kor_mem_capacity, align 8
  %28 = icmp sgt i64 %27, 0
  %29 = load ptr, ptr @kor_mem_slots, align 8
  br i1 %28, label %30, label %54

30:                                               ; preds = %26
  %31 = add nsw i64 %22, -1
  br label %32

32:                                               ; preds = %51, %30
  %33 = phi i64 [ 0, %30 ], [ %52, %51 ]
  %34 = getelementptr inbounds nuw %struct.KorMemEntry, ptr %29, i64 %33
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 20
  %36 = load i32, ptr %35, align 4
  %37 = icmp eq i32 %36, 0
  br i1 %37, label %51, label %38

38:                                               ; preds = %32
  %39 = load ptr, ptr %34, align 8
  %40 = ptrtoint ptr %39 to i64
  %41 = lshr i64 %40, 4
  br label %42

42:                                               ; preds = %42, %38
  %43 = phi i64 [ %41, %38 ], [ %49, %42 ]
  %44 = and i64 %43, %31
  %45 = getelementptr inbounds %struct.KorMemEntry, ptr %23, i64 %44
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 20
  %47 = load i32, ptr %46, align 4
  %48 = icmp eq i32 %47, 0
  %49 = add nsw i64 %44, 1
  br i1 %48, label %50, label %42

50:                                               ; preds = %42
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %45, ptr noundef nonnull align 8 dereferenceable(24) %34, i64 24, i1 false)
  br label %51

51:                                               ; preds = %50, %32
  %52 = add nuw nsw i64 %33, 1
  %53 = icmp eq i64 %52, %27
  br i1 %53, label %56, label %32

54:                                               ; preds = %26
  %55 = icmp eq ptr %29, null
  br i1 %55, label %57, label %56

56:                                               ; preds = %51, %54
  tail call void @free(ptr noundef nonnull %29) #15
  br label %57

57:                                               ; preds = %56, %54
  store ptr %23, ptr @kor_mem_slots, align 8
  store i64 %22, ptr @kor_mem_capacity, align 8
  br label %58

58:                                               ; preds = %57, %18
  %59 = phi ptr [ %23, %57 ], [ %19, %18 ]
  %60 = phi i64 [ %22, %57 ], [ %11, %18 ]
  %61 = add nsw i64 %60, -1
  %62 = ptrtoint ptr %7 to i64
  %63 = lshr i64 %62, 4
  %64 = and i64 %61, %63
  %65 = getelementptr inbounds nuw %struct.KorMemEntry, ptr %59, i64 %64
  %66 = getelementptr inbounds nuw i8, ptr %65, i64 20
  %67 = load i32, ptr %66, align 4
  %68 = icmp eq i32 %67, 0
  br i1 %68, label %81, label %76

69:                                               ; preds = %76
  %70 = add nsw i64 %78, 1
  %71 = and i64 %70, %61
  %72 = getelementptr inbounds %struct.KorMemEntry, ptr %59, i64 %71
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 20
  %74 = load i32, ptr %73, align 4
  %75 = icmp eq i32 %74, 0
  br i1 %75, label %81, label %76

76:                                               ; preds = %58, %69
  %77 = phi ptr [ %72, %69 ], [ %65, %58 ]
  %78 = phi i64 [ %71, %69 ], [ %64, %58 ]
  %79 = load ptr, ptr %77, align 8
  %80 = icmp eq ptr %79, %7
  br i1 %80, label %85, label %69

81:                                               ; preds = %69, %58
  %82 = phi ptr [ %65, %58 ], [ %72, %69 ]
  %83 = load i64, ptr @kor_mem_used, align 8
  %84 = add nsw i64 %83, 1
  store i64 %84, ptr @kor_mem_used, align 8
  br label %85

85:                                               ; preds = %76, %81
  %86 = phi ptr [ %82, %81 ], [ %77, %76 ]
  %87 = getelementptr inbounds nuw i8, ptr %86, i64 20
  store ptr %7, ptr %86, align 8
  %88 = getelementptr inbounds nuw i8, ptr %86, i64 8
  store i64 %0, ptr %88, align 8
  %89 = getelementptr inbounds nuw i8, ptr %86, i64 16
  store i32 %2, ptr %89, align 8
  store i32 1, ptr %87, align 4
  ret ptr %7
}

; Function Attrs: nounwind
define internal fastcc void @kor_mem_error(ptr noundef %0, ptr noundef %1, i32 noundef %2) unnamed_addr #2 uwtable {
  %4 = alloca [24 x i8], align 16
  %5 = tail call ptr @kor_stderr() #15
  %6 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.27, ptr noundef %5) #15
  %7 = tail call i32 @fputs(ptr noundef %1, ptr noundef %5) #15
  %8 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.24, ptr noundef %5) #15
  %9 = sext i32 %2 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #17
  %10 = icmp slt i32 %2, 0
  br i1 %10, label %11, label %14

11:                                               ; preds = %3
  %12 = tail call i32 @fputc(i32 noundef 45, ptr noundef %5) #15
  %13 = sub nsw i64 0, %9
  br label %14

14:                                               ; preds = %11, %3
  %15 = phi i64 [ %9, %3 ], [ %13, %11 ]
  br label %16

16:                                               ; preds = %14, %16
  %17 = phi i64 [ %27, %16 ], [ 1, %14 ]
  %18 = phi i64 [ %25, %16 ], [ 0, %14 ]
  %19 = phi i64 [ %24, %16 ], [ %15, %14 ]
  %20 = urem i64 %19, 10
  %21 = trunc nuw nsw i64 %20 to i8
  %22 = or disjoint i8 %21, 48
  %23 = getelementptr inbounds nuw i8, ptr %4, i64 %18
  store i8 %22, ptr %23, align 1
  %24 = udiv i64 %19, 10
  %25 = add nuw nsw i64 %18, 1
  %26 = icmp samesign ult i64 %19, 10
  %27 = add nuw i64 %17, 1
  br i1 %26, label %28, label %16

28:                                               ; preds = %16, %28
  %29 = phi i64 [ %30, %28 ], [ %17, %16 ]
  %30 = add nsw i64 %29, -1
  %31 = getelementptr inbounds nuw i8, ptr %4, i64 %30
  %32 = load i8, ptr %31, align 1
  %33 = sext i8 %32 to i32
  %34 = tail call i32 @fputc(i32 noundef %33, ptr noundef %5) #15
  %35 = trunc nuw i64 %29 to i32
  %36 = icmp sgt i32 %35, 1
  br i1 %36, label %28, label %37

37:                                               ; preds = %28
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #17
  %38 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.28, ptr noundef %5) #15
  %39 = tail call i32 @fputs(ptr noundef %0, ptr noundef %5) #15
  %40 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.29, ptr noundef %5) #15
  tail call void @exit(i32 noundef 1) #15
  ret void
}


; Function Attrs: nounwind
define dso_local void @kor_free(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #2 uwtable {
  %4 = load i64, ptr @kor_mem_capacity, align 8
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %30, label %6

6:                                                ; preds = %3
  %7 = add nsw i64 %4, -1
  %8 = ptrtoint ptr %0 to i64
  %9 = lshr i64 %8, 4
  %10 = load ptr, ptr @kor_mem_slots, align 8
  %11 = and i64 %7, %9
  %12 = getelementptr inbounds nuw %struct.KorMemEntry, ptr %10, i64 %11
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 20
  %14 = load i32, ptr %13, align 4
  %15 = icmp eq i32 %14, 0
  br i1 %15, label %30, label %16

16:                                               ; preds = %6, %21
  %17 = phi ptr [ %24, %21 ], [ %12, %6 ]
  %18 = phi i64 [ %23, %21 ], [ %11, %6 ]
  %19 = load ptr, ptr %17, align 8
  %20 = icmp eq ptr %19, %0
  br i1 %20, label %28, label %21

21:                                               ; preds = %16
  %22 = add nsw i64 %18, 1
  %23 = and i64 %22, %7
  %24 = getelementptr inbounds %struct.KorMemEntry, ptr %10, i64 %23
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 20
  %26 = load i32, ptr %25, align 4
  %27 = icmp eq i32 %26, 0
  br i1 %27, label %30, label %16

28:                                               ; preds = %16
  %29 = icmp slt i64 %18, 0
  br i1 %29, label %30, label %33

30:                                               ; preds = %21, %6, %3, %28
  %31 = phi i64 [ %18, %28 ], [ -1, %3 ], [ -1, %6 ], [ -1, %21 ]
  tail call fastcc void @kor_mem_error(ptr noundef nonnull @.kor.containers.str.20, ptr noundef %1, i32 noundef %2) #16
  %32 = load ptr, ptr @kor_mem_slots, align 8
  br label %33

33:                                               ; preds = %30, %28
  %34 = phi ptr [ %32, %30 ], [ %10, %28 ]
  %35 = phi i64 [ %31, %30 ], [ %18, %28 ]
  %36 = getelementptr inbounds %struct.KorMemEntry, ptr %34, i64 %35
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 20
  %38 = load i32, ptr %37, align 4
  %39 = icmp eq i32 %38, 2
  br i1 %39, label %40, label %42

40:                                               ; preds = %33
  tail call fastcc void @kor_mem_error(ptr noundef nonnull @.kor.containers.str.21, ptr noundef %1, i32 noundef %2) #16
  %41 = load ptr, ptr @kor_mem_slots, align 8
  br label %42

42:                                               ; preds = %40, %33
  %43 = phi ptr [ %41, %40 ], [ %34, %33 ]
  %44 = getelementptr inbounds %struct.KorMemEntry, ptr %43, i64 %35
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 20
  store i32 2, ptr %45, align 4
  tail call void @free(ptr noundef %0) #15
  ret void
}

; Function Attrs: nounwind
define dso_local range(i64 0, 256) i64 @kor_ptr_load(ptr noundef %0, i64 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #2 uwtable {
  %5 = load i64, ptr @kor_mem_capacity, align 8
  %6 = icmp eq i64 %5, 0
  br i1 %6, label %31, label %7

7:                                                ; preds = %4
  %8 = add nsw i64 %5, -1
  %9 = ptrtoint ptr %0 to i64
  %10 = lshr i64 %9, 4
  %11 = load ptr, ptr @kor_mem_slots, align 8
  %12 = and i64 %8, %10
  %13 = getelementptr inbounds nuw %struct.KorMemEntry, ptr %11, i64 %12
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 20
  %15 = load i32, ptr %14, align 4
  %16 = icmp eq i32 %15, 0
  br i1 %16, label %31, label %17

17:                                               ; preds = %7, %22
  %18 = phi ptr [ %25, %22 ], [ %13, %7 ]
  %19 = phi i64 [ %24, %22 ], [ %12, %7 ]
  %20 = load ptr, ptr %18, align 8
  %21 = icmp eq ptr %20, %0
  br i1 %21, label %29, label %22

22:                                               ; preds = %17
  %23 = add nsw i64 %19, 1
  %24 = and i64 %23, %8
  %25 = getelementptr inbounds %struct.KorMemEntry, ptr %11, i64 %24
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 20
  %27 = load i32, ptr %26, align 4
  %28 = icmp eq i32 %27, 0
  br i1 %28, label %31, label %17

29:                                               ; preds = %17
  %30 = icmp slt i64 %19, 0
  br i1 %30, label %31, label %34

31:                                               ; preds = %22, %29, %7, %4
  %32 = phi i64 [ %19, %29 ], [ -1, %4 ], [ -1, %7 ], [ -1, %22 ]
  tail call fastcc void @kor_mem_error(ptr noundef nonnull @.kor.containers.str.20, ptr noundef %2, i32 noundef %3) #16
  %33 = load ptr, ptr @kor_mem_slots, align 8
  br label %34

34:                                               ; preds = %31, %29
  %35 = phi ptr [ %33, %31 ], [ %11, %29 ]
  %36 = phi i64 [ %32, %31 ], [ %19, %29 ]
  %37 = getelementptr inbounds %struct.KorMemEntry, ptr %35, i64 %36
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 20
  %39 = load i32, ptr %38, align 4
  %40 = icmp eq i32 %39, 2
  br i1 %40, label %41, label %43

41:                                               ; preds = %34
  tail call fastcc void @kor_mem_error(ptr noundef nonnull @.kor.containers.str.33, ptr noundef %2, i32 noundef %3) #16
  %42 = load ptr, ptr @kor_mem_slots, align 8
  br label %43

43:                                               ; preds = %34, %41
  %44 = phi ptr [ %42, %41 ], [ %35, %34 ]
  %45 = icmp slt i64 %1, 0
  br i1 %45, label %51, label %46

46:                                               ; preds = %43
  %47 = getelementptr inbounds %struct.KorMemEntry, ptr %44, i64 %36
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 8
  %49 = load i64, ptr %48, align 8
  %50 = icmp slt i64 %1, %49
  br i1 %50, label %52, label %51

51:                                               ; preds = %46, %43
  tail call fastcc void @kor_mem_error(ptr noundef nonnull @.kor.containers.str.18, ptr noundef %2, i32 noundef %3) #16
  br label %52

52:                                               ; preds = %51, %46
  %53 = getelementptr inbounds i8, ptr %0, i64 %1
  %54 = load i8, ptr %53, align 1
  %55 = zext i8 %54 to i64
  ret i64 %55
}

; Function Attrs: nounwind
define dso_local void @kor_ptr_store(ptr noundef %0, i64 noundef %1, i64 noundef %2, ptr noundef %3, i32 noundef %4) local_unnamed_addr #2 uwtable {
  %6 = load i64, ptr @kor_mem_capacity, align 8
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %32, label %8

8:                                                ; preds = %5
  %9 = add nsw i64 %6, -1
  %10 = ptrtoint ptr %0 to i64
  %11 = lshr i64 %10, 4
  %12 = load ptr, ptr @kor_mem_slots, align 8
  %13 = and i64 %9, %11
  %14 = getelementptr inbounds nuw %struct.KorMemEntry, ptr %12, i64 %13
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 20
  %16 = load i32, ptr %15, align 4
  %17 = icmp eq i32 %16, 0
  br i1 %17, label %32, label %18

18:                                               ; preds = %8, %23
  %19 = phi ptr [ %26, %23 ], [ %14, %8 ]
  %20 = phi i64 [ %25, %23 ], [ %13, %8 ]
  %21 = load ptr, ptr %19, align 8
  %22 = icmp eq ptr %21, %0
  br i1 %22, label %30, label %23

23:                                               ; preds = %18
  %24 = add nsw i64 %20, 1
  %25 = and i64 %24, %9
  %26 = getelementptr inbounds %struct.KorMemEntry, ptr %12, i64 %25
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 20
  %28 = load i32, ptr %27, align 4
  %29 = icmp eq i32 %28, 0
  br i1 %29, label %32, label %18

30:                                               ; preds = %18
  %31 = icmp slt i64 %20, 0
  br i1 %31, label %32, label %35

32:                                               ; preds = %23, %30, %8, %5
  %33 = phi i64 [ %20, %30 ], [ -1, %5 ], [ -1, %8 ], [ -1, %23 ]
  tail call fastcc void @kor_mem_error(ptr noundef nonnull @.kor.containers.str.20, ptr noundef %3, i32 noundef %4) #16
  %34 = load ptr, ptr @kor_mem_slots, align 8
  br label %35

35:                                               ; preds = %32, %30
  %36 = phi ptr [ %34, %32 ], [ %12, %30 ]
  %37 = phi i64 [ %33, %32 ], [ %20, %30 ]
  %38 = getelementptr inbounds %struct.KorMemEntry, ptr %36, i64 %37
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 20
  %40 = load i32, ptr %39, align 4
  %41 = icmp eq i32 %40, 2
  br i1 %41, label %42, label %44

42:                                               ; preds = %35
  tail call fastcc void @kor_mem_error(ptr noundef nonnull @.kor.containers.str.33, ptr noundef %3, i32 noundef %4) #16
  %43 = load ptr, ptr @kor_mem_slots, align 8
  br label %44

44:                                               ; preds = %35, %42
  %45 = phi ptr [ %43, %42 ], [ %36, %35 ]
  %46 = icmp slt i64 %1, 0
  br i1 %46, label %52, label %47

47:                                               ; preds = %44
  %48 = getelementptr inbounds %struct.KorMemEntry, ptr %45, i64 %37
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 8
  %50 = load i64, ptr %49, align 8
  %51 = icmp slt i64 %1, %50
  br i1 %51, label %53, label %52

52:                                               ; preds = %47, %44
  tail call fastcc void @kor_mem_error(ptr noundef nonnull @.kor.containers.str.18, ptr noundef %3, i32 noundef %4) #16
  br label %53

53:                                               ; preds = %52, %47
  %54 = icmp ugt i64 %2, 255
  br i1 %54, label %55, label %56

55:                                               ; preds = %53
  tail call fastcc void @kor_mem_error(ptr noundef nonnull @.kor.containers.str.22, ptr noundef %3, i32 noundef %4) #16
  br label %56

56:                                               ; preds = %53, %55
  %57 = trunc i64 %2 to i8
  %58 = getelementptr inbounds i8, ptr %0, i64 %1
  store i8 %57, ptr %58, align 1
  ret void
}

; Function Attrs: nounwind
define dso_local void @kor_report_leaks(ptr noundef %0) local_unnamed_addr #2 uwtable {
  %2 = alloca [24 x i8], align 16
  %3 = alloca [24 x i8], align 16
  %4 = load i64, ptr @kor_mem_capacity, align 8
  %5 = icmp sgt i64 %4, 0
  br i1 %5, label %6, label %95

6:                                                ; preds = %1
  %7 = load ptr, ptr @kor_mem_slots, align 8
  br label %8

8:                                                ; preds = %6, %90
  %9 = phi i64 [ %91, %90 ], [ %4, %6 ]
  %10 = phi ptr [ %92, %90 ], [ %7, %6 ]
  %11 = phi i64 [ %93, %90 ], [ 0, %6 ]
  %12 = getelementptr inbounds nuw %struct.KorMemEntry, ptr %10, i64 %11
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 20
  %14 = load i32, ptr %13, align 4
  %15 = icmp eq i32 %14, 1
  br i1 %15, label %16, label %90

16:                                               ; preds = %8
  %17 = tail call ptr @kor_stderr() #15
  %18 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.23, ptr noundef %17) #15
  %19 = tail call i32 @fputs(ptr noundef %0, ptr noundef %17) #15
  %20 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.24, ptr noundef %17) #15
  %21 = load ptr, ptr @kor_mem_slots, align 8
  %22 = getelementptr inbounds nuw %struct.KorMemEntry, ptr %21, i64 %11
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 16
  %24 = load i32, ptr %23, align 8
  %25 = sext i32 %24 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #17
  %26 = icmp slt i32 %24, 0
  br i1 %26, label %27, label %30

27:                                               ; preds = %16
  %28 = tail call i32 @fputc(i32 noundef 45, ptr noundef %17) #15
  %29 = sub nsw i64 0, %25
  br label %30

30:                                               ; preds = %27, %16
  %31 = phi i64 [ %25, %16 ], [ %29, %27 ]
  br label %32

32:                                               ; preds = %30, %32
  %33 = phi i64 [ %43, %32 ], [ 1, %30 ]
  %34 = phi i64 [ %41, %32 ], [ 0, %30 ]
  %35 = phi i64 [ %40, %32 ], [ %31, %30 ]
  %36 = urem i64 %35, 10
  %37 = trunc nuw nsw i64 %36 to i8
  %38 = or disjoint i8 %37, 48
  %39 = getelementptr inbounds nuw i8, ptr %3, i64 %34
  store i8 %38, ptr %39, align 1
  %40 = udiv i64 %35, 10
  %41 = add nuw nsw i64 %34, 1
  %42 = icmp samesign ult i64 %35, 10
  %43 = add nuw i64 %33, 1
  br i1 %42, label %44, label %32

44:                                               ; preds = %32, %44
  %45 = phi i64 [ %46, %44 ], [ %33, %32 ]
  %46 = add nsw i64 %45, -1
  %47 = getelementptr inbounds nuw i8, ptr %3, i64 %46
  %48 = load i8, ptr %47, align 1
  %49 = sext i8 %48 to i32
  %50 = tail call i32 @fputc(i32 noundef %49, ptr noundef %17) #15
  %51 = trunc nuw i64 %45 to i32
  %52 = icmp sgt i32 %51, 1
  br i1 %52, label %44, label %53

53:                                               ; preds = %44
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #17
  %54 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.25, ptr noundef %17) #15
  %55 = load ptr, ptr @kor_mem_slots, align 8
  %56 = getelementptr inbounds nuw %struct.KorMemEntry, ptr %55, i64 %11
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 8
  %58 = load i64, ptr %57, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #17
  %59 = icmp slt i64 %58, 0
  br i1 %59, label %60, label %63

60:                                               ; preds = %53
  %61 = tail call i32 @fputc(i32 noundef 45, ptr noundef %17) #15
  %62 = sub nsw i64 0, %58
  br label %63

63:                                               ; preds = %60, %53
  %64 = phi i64 [ %58, %53 ], [ %62, %60 ]
  br label %65

65:                                               ; preds = %63, %65
  %66 = phi i64 [ %76, %65 ], [ 1, %63 ]
  %67 = phi i64 [ %74, %65 ], [ 0, %63 ]
  %68 = phi i64 [ %73, %65 ], [ %64, %63 ]
  %69 = urem i64 %68, 10
  %70 = trunc nuw nsw i64 %69 to i8
  %71 = or disjoint i8 %70, 48
  %72 = getelementptr inbounds nuw i8, ptr %2, i64 %67
  store i8 %71, ptr %72, align 1
  %73 = udiv i64 %68, 10
  %74 = add nuw nsw i64 %67, 1
  %75 = icmp samesign ult i64 %68, 10
  %76 = add nuw i64 %66, 1
  br i1 %75, label %77, label %65

77:                                               ; preds = %65, %77
  %78 = phi i64 [ %79, %77 ], [ %66, %65 ]
  %79 = add nsw i64 %78, -1
  %80 = getelementptr inbounds nuw i8, ptr %2, i64 %79
  %81 = load i8, ptr %80, align 1
  %82 = sext i8 %81 to i32
  %83 = tail call i32 @fputc(i32 noundef %82, ptr noundef %17) #15
  %84 = trunc nuw i64 %78 to i32
  %85 = icmp sgt i32 %84, 1
  br i1 %85, label %77, label %86

86:                                               ; preds = %77
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #17
  %87 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.26, ptr noundef %17) #15
  %88 = load ptr, ptr @kor_mem_slots, align 8
  %89 = load i64, ptr @kor_mem_capacity, align 8
  br label %90

90:                                               ; preds = %86, %8
  %91 = phi i64 [ %89, %86 ], [ %9, %8 ]
  %92 = phi ptr [ %88, %86 ], [ %10, %8 ]
  %93 = add nuw nsw i64 %11, 1
  %94 = icmp slt i64 %93, %91
  br i1 %94, label %8, label %95

95:                                               ; preds = %90, %1
  ret void
}





; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #11




; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #12

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #12

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.abs.i64(i64, i1 immarg) #13

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #14

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v2i64(<2 x i64>) #13

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nounwind "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { alwaysinline mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { alwaysinline nounwind "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { alwaysinline mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { nofree norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #11 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #12 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #13 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #14 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #15 = { nobuiltin nounwind "no-builtins" }
attributes #16 = { nobuiltin "no-builtins" }
attributes #17 = { nounwind }


