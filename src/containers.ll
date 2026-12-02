; ===== Рантайм контейнеров KOR: list<T> и dict<T> =====
; Сгенерировано из tools/containers.c командой tools/gen-containers.ps1.
; Править нужно containers.c, а этот файл — пересобрать.


%struct.KorDictEntry = type { ptr, i64, i64, i64 }

@kor_try_depth = dso_local local_unnamed_addr global i32 0, align 4
@kor_err_flag = dso_local local_unnamed_addr global i32 0, align 4
@.kor.containers.str = private unnamed_addr constant [2 x i8] c"?\00", align 1
@.kor.containers.str.1 = private unnamed_addr constant [29 x i8] c"List index is out of bounds.\00", align 1
@.kor.containers.str.2 = private unnamed_addr constant [31 x i8] c"Cannot pop from an empty list.\00", align 1
@.kor.containers.str.3 = private unnamed_addr constant [2 x i8] c"[\00", align 1
@.kor.containers.str.4 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.kor.containers.str.5 = private unnamed_addr constant [2 x i8] c"]\00", align 1
@.kor.containers.str.6 = private unnamed_addr constant [33 x i8] c"Key not found in the dictionary.\00", align 1
@kor_pool_free_list = internal unnamed_addr global [5 x ptr] zeroinitializer, align 16
@kor_pool_left = internal unnamed_addr global i64 0, align 8
@kor_pool_slab = internal unnamed_addr global ptr null, align 8
@.kor.containers.str.7 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1
@.kor.containers.str.8 = private unnamed_addr constant [12 x i8] c"kor_runtime\00", align 1
@.kor.containers.str.9 = private unnamed_addr constant [3 x i8] c"rb\00", align 1
@.kor.containers.str.10 = private unnamed_addr constant [30 x i8] c"Cannot open file for reading.\00", align 1
@.kor.containers.str.11 = private unnamed_addr constant [3 x i8] c"ab\00", align 1
@.kor.containers.str.12 = private unnamed_addr constant [3 x i8] c"wb\00", align 1
@.kor.containers.str.13 = private unnamed_addr constant [30 x i8] c"Cannot open file for writing.\00", align 1
@.kor.containers.str.14 = private unnamed_addr constant [19 x i8] c"Cannot write file.\00", align 1
@.kor.containers.str.15 = private unnamed_addr constant [2 x i8] c"{\00", align 1
@.kor.containers.str.16 = private unnamed_addr constant [3 x i8] c": \00", align 1
@.kor.containers.str.17 = private unnamed_addr constant [2 x i8] c"}\00", align 1
@.kor.containers.str.18 = private unnamed_addr constant [15 x i8] c"Out of memory.\00", align 1
@.kor.containers.str.19 = private unnamed_addr constant [18 x i8] c"KOR ERROR\0A\0AFile: \00", align 1
@.kor.containers.str.20 = private unnamed_addr constant [8 x i8] c"\0ALine: \00", align 1
@.kor.containers.str.21 = private unnamed_addr constant [3 x i8] c"\0A\0A\00", align 1
@.kor.containers.str.22 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.kor.containers.str.23 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.kor.containers.str.24 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.kor.containers.str.25 = private unnamed_addr constant [5 x i8] c"none\00", align 1
@kor_pool_lock = internal global i32 0, align 4

; Function Attrs: nounwind
define dso_local ptr @kor_list_new(i64 noundef %0, i64 noundef %1) local_unnamed_addr #0 {
  %3 = tail call ptr @malloc(i64 noundef 48) #12
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %6

5:                                                ; preds = %2
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef nonnull @.kor.containers.str, i32 noundef 0) #13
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
  %15 = tail call ptr @malloc(i64 noundef %14) #12
  %16 = icmp eq ptr %15, null
  br i1 %16, label %17, label %18

17:                                               ; preds = %13
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef nonnull @.kor.containers.str, i32 noundef 0) #13
  br label %18

18:                                               ; preds = %13, %17
  store ptr %15, ptr %3, align 8
  store i64 %1, ptr %8, align 8
  br label %19

19:                                               ; preds = %18, %6
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local void @kor_list_retain(ptr noundef captures(address_is_null) %0) local_unnamed_addr #2 {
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

; Function Attrs: alwaysinline nounwind
define dso_local void @kor_list_release(ptr noundef %0) local_unnamed_addr #3 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %31, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8
  %6 = add nsw i64 %5, -1
  store i64 %6, ptr %4, align 8
  %7 = icmp sgt i64 %5, 1
  br i1 %7, label %31, label %8

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %10 = load i64, ptr %9, align 8
  %11 = icmp sgt i64 %10, 0
  br i1 %11, label %12, label %14

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 32
  br label %16

14:                                               ; preds = %27, %8
  %15 = load ptr, ptr %0, align 8
  tail call void @free(ptr noundef %15) #12
  tail call void @free(ptr noundef nonnull %0) #12
  br label %31

16:                                               ; preds = %12, %27
  %17 = phi i64 [ %10, %12 ], [ %28, %27 ]
  %18 = phi i64 [ 0, %12 ], [ %29, %27 ]
  %19 = load i64, ptr %13, align 8
  %20 = icmp eq i64 %19, 2
  br i1 %20, label %21, label %27

21:                                               ; preds = %16
  %22 = load ptr, ptr %0, align 8
  %23 = getelementptr inbounds nuw i64, ptr %22, i64 %18
  %24 = load i64, ptr %23, align 8
  %25 = inttoptr i64 %24 to ptr
  tail call void @kor_str_release(ptr noundef %25) #12
  %26 = load i64, ptr %9, align 8
  br label %27

27:                                               ; preds = %16, %21
  %28 = phi i64 [ %17, %16 ], [ %26, %21 ]
  %29 = add nuw nsw i64 %18, 1
  %30 = icmp slt i64 %29, %28
  br i1 %30, label %16, label %14

31:                                               ; preds = %3, %1, %14
  ret void
}


; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define dso_local i64 @kor_list_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #5 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8
  ret i64 %3
}

; Function Attrs: alwaysinline nounwind
define dso_local void @kor_list_append_num(ptr noundef captures(none) %0, i64 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #3 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load i64, ptr %7, align 8
  %9 = icmp eq i64 %6, %8
  br i1 %9, label %12, label %10

10:                                               ; preds = %4
  %11 = load ptr, ptr %0, align 8
  br label %34

12:                                               ; preds = %4
  %13 = icmp eq i64 %6, 0
  %14 = select i1 %13, i64 4, i64 %6
  br label %15

15:                                               ; preds = %15, %12
  %16 = phi i64 [ %14, %12 ], [ %18, %15 ]
  %17 = icmp sgt i64 %16, %6
  %18 = shl nsw i64 %16, 1
  br i1 %17, label %19, label %15

19:                                               ; preds = %15
  %20 = shl i64 %16, 3
  %21 = tail call ptr @malloc(i64 noundef %20) #12
  %22 = icmp eq ptr %21, null
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef %2, i32 noundef %3) #13
  br label %24

24:                                               ; preds = %23, %19
  %25 = load ptr, ptr %0, align 8
  %26 = icmp eq ptr %25, null
  br i1 %26, label %32, label %27

27:                                               ; preds = %24
  %28 = load i64, ptr %5, align 8
  %29 = shl i64 %28, 3
  %30 = tail call ptr @memcpy(ptr noundef %21, ptr noundef nonnull %25, i64 noundef %29) #12
  %31 = load ptr, ptr %0, align 8
  tail call void @free(ptr noundef %31) #12
  br label %32

32:                                               ; preds = %24, %27
  store ptr %21, ptr %0, align 8
  store i64 %16, ptr %7, align 8
  %33 = load i64, ptr %5, align 8
  br label %34

34:                                               ; preds = %10, %32
  %35 = phi i64 [ %6, %10 ], [ %33, %32 ]
  %36 = phi ptr [ %11, %10 ], [ %21, %32 ]
  %37 = getelementptr inbounds i64, ptr %36, i64 %35
  store i64 %1, ptr %37, align 8
  %38 = load i64, ptr %5, align 8
  %39 = add nsw i64 %38, 1
  store i64 %39, ptr %5, align 8
  ret void
}

; Function Attrs: alwaysinline nounwind
define dso_local i64 @kor_list_get_num(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #3 {
  %5 = icmp slt i64 %1, 0
  br i1 %5, label %10, label %6

6:                                                ; preds = %4
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i64, ptr %7, align 8
  %9 = icmp slt i64 %1, %8
  br i1 %9, label %11, label %10

10:                                               ; preds = %6, %4
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.1, ptr noundef %2, i32 noundef %3) #13
  br label %11

11:                                               ; preds = %10, %6
  %12 = load ptr, ptr %0, align 8
  %13 = getelementptr inbounds i64, ptr %12, i64 %1
  %14 = load i64, ptr %13, align 8
  ret i64 %14
}

; Function Attrs: nounwind
define internal fastcc void @kor_fail(ptr noundef %0, ptr noundef %1, i32 noundef %2) unnamed_addr #0 {
  %4 = alloca [24 x i8], align 16
  %5 = load i32, ptr @kor_try_depth, align 4
  %6 = icmp sgt i32 %5, 0
  br i1 %6, label %7, label %8

7:                                                ; preds = %3
  store i32 1, ptr @kor_err_flag, align 4
  br label %45

8:                                                ; preds = %3
  %9 = tail call ptr @kor_stderr() #12
  %10 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.19, ptr noundef %9) #12
  %11 = tail call i32 @fputs(ptr noundef %1, ptr noundef %9) #12
  %12 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.20, ptr noundef %9) #12
  %13 = sext i32 %2 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #14
  %14 = icmp slt i32 %2, 0
  br i1 %14, label %15, label %18

15:                                               ; preds = %8
  %16 = tail call i32 @fputc(i32 noundef 45, ptr noundef %9) #12
  %17 = sub nsw i64 0, %13
  br label %18

18:                                               ; preds = %15, %8
  %19 = phi i64 [ %13, %8 ], [ %17, %15 ]
  br label %20

20:                                               ; preds = %18, %20
  %21 = phi i64 [ %31, %20 ], [ 1, %18 ]
  %22 = phi i64 [ %29, %20 ], [ 0, %18 ]
  %23 = phi i64 [ %28, %20 ], [ %19, %18 ]
  %24 = urem i64 %23, 10
  %25 = trunc nuw nsw i64 %24 to i8
  %26 = or disjoint i8 %25, 48
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 %22
  store i8 %26, ptr %27, align 1
  %28 = udiv i64 %23, 10
  %29 = add nuw nsw i64 %22, 1
  %30 = icmp samesign ult i64 %23, 10
  %31 = add nuw i64 %21, 1
  br i1 %30, label %32, label %20

32:                                               ; preds = %20, %32
  %33 = phi i64 [ %34, %32 ], [ %21, %20 ]
  %34 = add nsw i64 %33, -1
  %35 = getelementptr inbounds nuw i8, ptr %4, i64 %34
  %36 = load i8, ptr %35, align 1
  %37 = sext i8 %36 to i32
  %38 = tail call i32 @fputc(i32 noundef %37, ptr noundef %9) #12
  %39 = trunc nuw i64 %33 to i32
  %40 = icmp sgt i32 %39, 1
  br i1 %40, label %32, label %41

41:                                               ; preds = %32
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #14
  %42 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.21, ptr noundef %9) #12
  %43 = tail call i32 @fputs(ptr noundef %0, ptr noundef %9) #12
  %44 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.22, ptr noundef %9) #12
  tail call void @exit(i32 noundef 1) #12
  br label %45

45:                                               ; preds = %41, %7
  ret void
}

; Function Attrs: alwaysinline nounwind
define dso_local void @kor_list_set_num(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, ptr noundef %3, i32 noundef %4) local_unnamed_addr #3 {
  %6 = icmp slt i64 %1, 0
  br i1 %6, label %11, label %7

7:                                                ; preds = %5
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i64, ptr %8, align 8
  %10 = icmp slt i64 %1, %9
  br i1 %10, label %12, label %11

11:                                               ; preds = %7, %5
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.1, ptr noundef %3, i32 noundef %4) #13
  br label %12

12:                                               ; preds = %11, %7
  %13 = load ptr, ptr %0, align 8
  %14 = getelementptr inbounds i64, ptr %13, i64 %1
  store i64 %2, ptr %14, align 8
  ret void
}

; Function Attrs: alwaysinline nounwind
define dso_local i64 @kor_list_pop_num(ptr noundef captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #3 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8
  %6 = icmp eq i64 %5, 0
  br i1 %6, label %7, label %9

7:                                                ; preds = %3
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.2, ptr noundef %1, i32 noundef %2) #13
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
define dso_local void @kor_list_append(ptr noundef captures(none) %0, i64 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #3 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %8 = load i64, ptr %7, align 8
  %9 = icmp eq i64 %6, %8
  br i1 %9, label %10, label %31

10:                                               ; preds = %4
  %11 = icmp eq i64 %6, 0
  %12 = select i1 %11, i64 4, i64 %6
  br label %13

13:                                               ; preds = %13, %10
  %14 = phi i64 [ %12, %10 ], [ %16, %13 ]
  %15 = icmp sgt i64 %14, %6
  %16 = shl nsw i64 %14, 1
  br i1 %15, label %17, label %13

17:                                               ; preds = %13
  %18 = shl i64 %14, 3
  %19 = tail call ptr @malloc(i64 noundef %18) #12
  %20 = icmp eq ptr %19, null
  br i1 %20, label %21, label %22

21:                                               ; preds = %17
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef %2, i32 noundef %3) #13
  br label %22

22:                                               ; preds = %21, %17
  %23 = load ptr, ptr %0, align 8
  %24 = icmp eq ptr %23, null
  br i1 %24, label %30, label %25

25:                                               ; preds = %22
  %26 = load i64, ptr %5, align 8
  %27 = shl i64 %26, 3
  %28 = tail call ptr @memcpy(ptr noundef %19, ptr noundef nonnull %23, i64 noundef %27) #12
  %29 = load ptr, ptr %0, align 8
  tail call void @free(ptr noundef %29) #12
  br label %30

30:                                               ; preds = %22, %25
  store ptr %19, ptr %0, align 8
  store i64 %14, ptr %7, align 8
  br label %31

31:                                               ; preds = %30, %4
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %33 = load i64, ptr %32, align 8
  %34 = icmp eq i64 %33, 2
  br i1 %34, label %35, label %37

35:                                               ; preds = %31
  %36 = inttoptr i64 %1 to ptr
  tail call void @kor_str_retain(ptr noundef %36) #12
  br label %37

37:                                               ; preds = %31, %35
  %38 = load ptr, ptr %0, align 8
  %39 = load i64, ptr %5, align 8
  %40 = getelementptr inbounds i64, ptr %38, i64 %39
  store i64 %1, ptr %40, align 8
  %41 = load i64, ptr %5, align 8
  %42 = add nsw i64 %41, 1
  store i64 %42, ptr %5, align 8
  %43 = load i64, ptr %32, align 8
  %44 = icmp eq i64 %43, 2
  br i1 %44, label %45, label %52

45:                                               ; preds = %37
  %46 = inttoptr i64 %1 to ptr
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 8
  %48 = load i64, ptr %47, align 8
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %50 = load i64, ptr %49, align 8
  %51 = add nsw i64 %50, %48
  store i64 %51, ptr %49, align 8
  br label %52

52:                                               ; preds = %45, %37
  ret void
}

; Function Attrs: alwaysinline nounwind
define dso_local i64 @kor_list_get(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #3 {
  %5 = icmp slt i64 %1, 0
  br i1 %5, label %10, label %6

6:                                                ; preds = %4
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i64, ptr %7, align 8
  %9 = icmp slt i64 %1, %8
  br i1 %9, label %11, label %10

10:                                               ; preds = %6, %4
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.1, ptr noundef %2, i32 noundef %3) #13
  br label %11

11:                                               ; preds = %6, %10
  %12 = load ptr, ptr %0, align 8
  %13 = getelementptr inbounds i64, ptr %12, i64 %1
  %14 = load i64, ptr %13, align 8
  ret i64 %14
}

; Function Attrs: alwaysinline nounwind
define dso_local void @kor_list_set(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2, ptr noundef %3, i32 noundef %4) local_unnamed_addr #3 {
  %6 = icmp slt i64 %1, 0
  br i1 %6, label %11, label %7

7:                                                ; preds = %5
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i64, ptr %8, align 8
  %10 = icmp slt i64 %1, %9
  br i1 %10, label %12, label %11

11:                                               ; preds = %7, %5
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.1, ptr noundef %3, i32 noundef %4) #13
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
  tail call void @kor_str_release(ptr noundef %27) #12
  %28 = load i64, ptr %13, align 8
  %29 = icmp eq i64 %28, 2
  br i1 %29, label %30, label %32

30:                                               ; preds = %16
  %31 = inttoptr i64 %2 to ptr
  tail call void @kor_str_retain(ptr noundef %31) #12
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
define dso_local void @kor_list_insert(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2, ptr noundef %3, i32 noundef %4) local_unnamed_addr #3 {
  %6 = icmp slt i64 %1, 0
  br i1 %6, label %11, label %7

7:                                                ; preds = %5
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i64, ptr %8, align 8
  %10 = icmp sgt i64 %1, %9
  br i1 %10, label %11, label %14

11:                                               ; preds = %7, %5
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.1, ptr noundef %3, i32 noundef %4) #13
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %13 = load i64, ptr %12, align 8
  br label %14

14:                                               ; preds = %11, %7
  %15 = phi i64 [ %13, %11 ], [ %9, %7 ]
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %18 = load i64, ptr %17, align 8
  %19 = icmp eq i64 %15, %18
  br i1 %19, label %20, label %41

20:                                               ; preds = %14
  %21 = icmp eq i64 %15, 0
  %22 = select i1 %21, i64 4, i64 %15
  br label %23

23:                                               ; preds = %23, %20
  %24 = phi i64 [ %22, %20 ], [ %26, %23 ]
  %25 = icmp sgt i64 %24, %15
  %26 = shl nsw i64 %24, 1
  br i1 %25, label %27, label %23

27:                                               ; preds = %23
  %28 = shl i64 %24, 3
  %29 = tail call ptr @malloc(i64 noundef %28) #12
  %30 = icmp eq ptr %29, null
  br i1 %30, label %31, label %32

31:                                               ; preds = %27
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef %3, i32 noundef %4) #13
  br label %32

32:                                               ; preds = %31, %27
  %33 = load ptr, ptr %0, align 8
  %34 = icmp eq ptr %33, null
  br i1 %34, label %40, label %35

35:                                               ; preds = %32
  %36 = load i64, ptr %16, align 8
  %37 = shl i64 %36, 3
  %38 = tail call ptr @memcpy(ptr noundef %29, ptr noundef nonnull %33, i64 noundef %37) #12
  %39 = load ptr, ptr %0, align 8
  tail call void @free(ptr noundef %39) #12
  br label %40

40:                                               ; preds = %32, %35
  store ptr %29, ptr %0, align 8
  store i64 %24, ptr %17, align 8
  br label %41

41:                                               ; preds = %40, %14
  %42 = load i64, ptr %16, align 8
  %43 = icmp slt i64 %1, %42
  br i1 %43, label %44, label %51

44:                                               ; preds = %41
  %45 = load ptr, ptr %0, align 8
  %46 = getelementptr inbounds i64, ptr %45, i64 %1
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 8
  %48 = sub nsw i64 %42, %1
  %49 = shl i64 %48, 3
  %50 = tail call ptr @memmove(ptr noundef nonnull %47, ptr noundef %46, i64 noundef %49) #12
  br label %51

51:                                               ; preds = %44, %41
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %53 = load i64, ptr %52, align 8
  %54 = icmp eq i64 %53, 2
  br i1 %54, label %55, label %57

55:                                               ; preds = %51
  %56 = inttoptr i64 %2 to ptr
  tail call void @kor_str_retain(ptr noundef %56) #12
  br label %57

57:                                               ; preds = %51, %55
  %58 = load ptr, ptr %0, align 8
  %59 = getelementptr inbounds i64, ptr %58, i64 %1
  store i64 %2, ptr %59, align 8
  %60 = load i64, ptr %16, align 8
  %61 = add nsw i64 %60, 1
  store i64 %61, ptr %16, align 8
  %62 = load i64, ptr %52, align 8
  %63 = icmp eq i64 %62, 2
  br i1 %63, label %64, label %71

64:                                               ; preds = %57
  %65 = inttoptr i64 %2 to ptr
  %66 = getelementptr inbounds nuw i8, ptr %65, i64 8
  %67 = load i64, ptr %66, align 8
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %69 = load i64, ptr %68, align 8
  %70 = add nsw i64 %69, %67
  store i64 %70, ptr %68, align 8
  br label %71

71:                                               ; preds = %64, %57
  ret void
}


; Function Attrs: alwaysinline nounwind
define dso_local void @kor_list_remove(ptr noundef captures(none) %0, i64 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #3 {
  %5 = icmp slt i64 %1, 0
  br i1 %5, label %10, label %6

6:                                                ; preds = %4
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i64, ptr %7, align 8
  %9 = icmp slt i64 %1, %8
  br i1 %9, label %11, label %10

10:                                               ; preds = %6, %4
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.1, ptr noundef %2, i32 noundef %3) #13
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
  tail call void @kor_str_release(ptr noundef %26) #12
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
  %39 = tail call ptr @memmove(ptr noundef %34, ptr noundef nonnull %35, i64 noundef %38) #12
  %40 = load i64, ptr %29, align 8
  br label %41

41:                                               ; preds = %32, %27
  %42 = phi i64 [ %40, %32 ], [ %30, %27 ]
  %43 = add nsw i64 %42, -1
  store i64 %43, ptr %29, align 8
  ret void
}

; Function Attrs: alwaysinline nounwind
define dso_local i64 @kor_list_pop(ptr noundef captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #3 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8
  %6 = icmp eq i64 %5, 0
  br i1 %6, label %7, label %9

7:                                                ; preds = %3
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.2, ptr noundef %1, i32 noundef %2) #13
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
define dso_local void @kor_list_clear(ptr noundef captures(none) %0) local_unnamed_addr #3 {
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
  tail call void @kor_str_release(ptr noundef %18) #12
  %19 = load i64, ptr %2, align 8
  br label %20

20:                                               ; preds = %9, %14
  %21 = phi i64 [ %10, %9 ], [ %19, %14 ]
  %22 = add nuw nsw i64 %11, 1
  %23 = icmp slt i64 %22, %21
  br i1 %23, label %9, label %7
}

; Function Attrs: nounwind
define dso_local void @kor_list_print(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 {
  %2 = tail call ptr @kor_stdout() #12
  %3 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.3, ptr noundef %2) #12
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8
  %6 = icmp sgt i64 %5, 0
  br i1 %6, label %7, label %14

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %9 = load i64, ptr %8, align 8
  %10 = load ptr, ptr %0, align 8
  %11 = load i64, ptr %10, align 8
  tail call fastcc void @kor_print_word(i64 noundef %11, i64 noundef %9) #13
  %12 = load i64, ptr %4, align 8
  %13 = icmp sgt i64 %12, 1
  br i1 %13, label %16, label %14

14:                                               ; preds = %16, %7, %1
  %15 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.5, ptr noundef %2) #12
  ret void

16:                                               ; preds = %7, %16
  %17 = phi i64 [ %23, %16 ], [ 1, %7 ]
  %18 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.4, ptr noundef %2) #12
  %19 = load ptr, ptr %0, align 8
  %20 = getelementptr inbounds nuw i64, ptr %19, i64 %17
  %21 = load i64, ptr %20, align 8
  %22 = load i64, ptr %8, align 8
  tail call fastcc void @kor_print_word(i64 noundef %21, i64 noundef %22) #13
  %23 = add nuw nsw i64 %17, 1
  %24 = load i64, ptr %4, align 8
  %25 = icmp slt i64 %23, %24
  br i1 %25, label %16, label %14
}



; Function Attrs: nounwind
define internal fastcc void @kor_print_word(i64 noundef %0, i64 noundef %1) unnamed_addr #0 {
  %3 = alloca i64, align 8
  %4 = alloca double, align 8
  store i64 %0, ptr %3, align 8
  %5 = tail call ptr @kor_stdout() #12
  switch i64 %1, label %16 [
    i64 0, label %6
    i64 1, label %7
    i64 2, label %10
    i64 3, label %12
  ]

6:                                                ; preds = %2
  tail call void @kor_print_int(i64 noundef %0) #12
  br label %18

7:                                                ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #14
  store double 0.000000e+00, ptr %4, align 8
  %8 = call ptr @memcpy(ptr noundef nonnull %4, ptr noundef nonnull %3, i64 noundef 8) #12
  %9 = load double, ptr %4, align 8
  call void @kor_print_float(double noundef %9) #12
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #14
  br label %18

10:                                               ; preds = %2
  %11 = inttoptr i64 %0 to ptr
  tail call void @kor_print_str(ptr noundef %11) #12
  br label %18

12:                                               ; preds = %2
  %13 = icmp eq i64 %0, 0
  %14 = select i1 %13, ptr @.kor.containers.str.24, ptr @.kor.containers.str.23
  %15 = tail call i32 @fputs(ptr noundef nonnull %14, ptr noundef %5) #12
  br label %18

16:                                               ; preds = %2
  %17 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.25, ptr noundef %5) #12
  br label %18

18:                                               ; preds = %16, %12, %10, %7, %6
  ret void
}

; Function Attrs: nounwind
define dso_local void @kor_list_sort(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 {
  %2 = alloca [256 x i64], align 16
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8
  %5 = icmp sgt i64 %4, 1
  br i1 %5, label %6, label %289

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 32
  br label %12

8:                                                ; preds = %12
  %9 = add nuw nsw i64 %13, 1
  %10 = load i64, ptr %3, align 8
  %11 = icmp slt i64 %9, %10
  br i1 %11, label %12, label %289

12:                                               ; preds = %6, %8
  %13 = phi i64 [ 1, %6 ], [ %9, %8 ]
  %14 = load ptr, ptr %0, align 8
  %15 = getelementptr i64, ptr %14, i64 %13
  %16 = getelementptr i8, ptr %15, i64 -8
  %17 = load i64, ptr %16, align 8
  %18 = load i64, ptr %15, align 8
  %19 = load i64, ptr %7, align 8
  %20 = tail call fastcc i32 @kor_word_compare(i64 noundef %17, i64 noundef %18, i64 noundef %19) #13
  %21 = icmp sgt i32 %20, 0
  br i1 %21, label %22, label %8

22:                                               ; preds = %12
  %23 = load i64, ptr %7, align 8
  %24 = icmp eq i64 %23, 0
  br i1 %24, label %25, label %231

25:                                               ; preds = %22
  %26 = load i64, ptr %3, align 8
  %27 = icmp sgt i64 %26, 1
  br i1 %27, label %28, label %289

28:                                               ; preds = %25
  %29 = shl i64 %26, 3
  %30 = tail call ptr @malloc(i64 noundef %29) #12
  %31 = icmp eq ptr %30, null
  br i1 %31, label %229, label %32

32:                                               ; preds = %28
  %33 = load ptr, ptr %0, align 8
  %34 = ptrtoint ptr %33 to i64
  %35 = load i64, ptr %3, align 8
  %36 = icmp sgt i64 %35, 0
  %37 = add i64 %35, -1
  %38 = and i64 %35, 1
  %39 = icmp eq i64 %37, 0
  %40 = and i64 %35, 9223372036854775806
  %41 = icmp eq i64 %38, 0
  %42 = icmp ne i64 %38, 0
  %43 = and i64 %35, 1
  %44 = icmp eq i64 %37, 0
  %45 = and i64 %35, 9223372036854775806
  %46 = icmp eq i64 %43, 0
  %47 = icmp ne i64 %43, 0
  br label %88

48:                                               ; preds = %180
  %49 = ptrtoint ptr %91 to i64
  %50 = icmp ne ptr %91, %33
  %51 = and i1 %36, %50
  br i1 %51, label %52, label %287

52:                                               ; preds = %48
  %53 = icmp ult i64 %35, 6
  %54 = sub i64 %34, %49
  %55 = icmp ult i64 %54, 32
  %56 = select i1 %53, i1 true, i1 %55
  br i1 %56, label %71, label %57

57:                                               ; preds = %52
  %58 = and i64 %35, 9223372036854775804
  br label %59

59:                                               ; preds = %59, %57
  %60 = phi i64 [ 0, %57 ], [ %67, %59 ]
  %61 = getelementptr inbounds nuw i64, ptr %91, i64 %60
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 16
  %63 = load <2 x i64>, ptr %61, align 8
  %64 = load <2 x i64>, ptr %62, align 8
  %65 = getelementptr inbounds nuw i64, ptr %33, i64 %60
  %66 = getelementptr inbounds nuw i8, ptr %65, i64 16
  store <2 x i64> %63, ptr %65, align 8
  store <2 x i64> %64, ptr %66, align 8
  %67 = add nuw i64 %60, 4
  %68 = icmp eq i64 %67, %58
  br i1 %68, label %69, label %59

69:                                               ; preds = %59
  %70 = icmp eq i64 %35, %58
  br i1 %70, label %287, label %71

71:                                               ; preds = %52, %69
  %72 = phi i64 [ 0, %52 ], [ %58, %69 ]
  %73 = and i64 %35, 3
  %74 = icmp eq i64 %73, 0
  br i1 %74, label %84, label %75

75:                                               ; preds = %71, %75
  %76 = phi i64 [ %81, %75 ], [ %72, %71 ]
  %77 = phi i64 [ %82, %75 ], [ 0, %71 ]
  %78 = getelementptr inbounds nuw i64, ptr %91, i64 %76
  %79 = load i64, ptr %78, align 8
  %80 = getelementptr inbounds nuw i64, ptr %33, i64 %76
  store i64 %79, ptr %80, align 8
  %81 = add nuw nsw i64 %76, 1
  %82 = add i64 %77, 1
  %83 = icmp eq i64 %82, %73
  br i1 %83, label %84, label %75

84:                                               ; preds = %75, %71
  %85 = phi i64 [ %72, %71 ], [ %81, %75 ]
  %86 = sub nsw i64 %72, %35
  %87 = icmp ugt i64 %86, -4
  br i1 %87, label %287, label %210

88:                                               ; preds = %180, %32
  %89 = phi i64 [ 0, %32 ], [ %181, %180 ]
  %90 = phi ptr [ %33, %32 ], [ %91, %180 ]
  %91 = phi ptr [ %30, %32 ], [ %90, %180 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14
  br label %92

92:                                               ; preds = %92, %88
  %93 = phi i64 [ 0, %88 ], [ %105, %92 ]
  %94 = getelementptr inbounds nuw i64, ptr %2, i64 %93
  %95 = getelementptr inbounds nuw i8, ptr %94, i64 16
  store <2 x i64> zeroinitializer, ptr %94, align 16
  store <2 x i64> zeroinitializer, ptr %95, align 16
  %96 = getelementptr inbounds nuw i64, ptr %2, i64 %93
  %97 = getelementptr inbounds nuw i8, ptr %96, i64 32
  %98 = getelementptr inbounds nuw i8, ptr %96, i64 48
  store <2 x i64> zeroinitializer, ptr %97, align 16
  store <2 x i64> zeroinitializer, ptr %98, align 16
  %99 = getelementptr inbounds nuw i64, ptr %2, i64 %93
  %100 = getelementptr inbounds nuw i8, ptr %99, i64 64
  %101 = getelementptr inbounds nuw i8, ptr %99, i64 80
  store <2 x i64> zeroinitializer, ptr %100, align 16
  store <2 x i64> zeroinitializer, ptr %101, align 16
  %102 = getelementptr inbounds nuw i64, ptr %2, i64 %93
  %103 = getelementptr inbounds nuw i8, ptr %102, i64 96
  %104 = getelementptr inbounds nuw i8, ptr %102, i64 112
  store <2 x i64> zeroinitializer, ptr %103, align 16
  store <2 x i64> zeroinitializer, ptr %104, align 16
  %105 = add nuw nsw i64 %93, 16
  %106 = icmp eq i64 %105, 256
  br i1 %106, label %107, label %92

107:                                              ; preds = %92
  %108 = shl nuw nsw i64 %89, 3
  br i1 %36, label %109, label %121

109:                                              ; preds = %107
  br i1 %39, label %111, label %122

110:                                              ; preds = %122
  br i1 %41, label %121, label %111

111:                                              ; preds = %110, %109
  %112 = phi i64 [ 0, %109 ], [ %142, %110 ]
  tail call void @llvm.assume(i1 %42)
  %113 = getelementptr inbounds nuw i64, ptr %90, i64 %112
  %114 = load i64, ptr %113, align 8
  %115 = xor i64 %114, -9223372036854775808
  %116 = lshr i64 %115, %108
  %117 = and i64 %116, 255
  %118 = getelementptr inbounds nuw i64, ptr %2, i64 %117
  %119 = load i64, ptr %118, align 8
  %120 = add nsw i64 %119, 1
  store i64 %120, ptr %118, align 8
  br label %121

121:                                              ; preds = %111, %110, %107
  br label %147

122:                                              ; preds = %109, %122
  %123 = phi i64 [ %142, %122 ], [ 0, %109 ]
  %124 = phi i64 [ %143, %122 ], [ 0, %109 ]
  %125 = getelementptr inbounds nuw i64, ptr %90, i64 %123
  %126 = load i64, ptr %125, align 8
  %127 = xor i64 %126, -9223372036854775808
  %128 = lshr i64 %127, %108
  %129 = and i64 %128, 255
  %130 = getelementptr inbounds nuw i64, ptr %2, i64 %129
  %131 = load i64, ptr %130, align 8
  %132 = add nsw i64 %131, 1
  store i64 %132, ptr %130, align 8
  %133 = getelementptr inbounds nuw i64, ptr %90, i64 %123
  %134 = getelementptr inbounds nuw i8, ptr %133, i64 8
  %135 = load i64, ptr %134, align 8
  %136 = xor i64 %135, -9223372036854775808
  %137 = lshr i64 %136, %108
  %138 = and i64 %137, 255
  %139 = getelementptr inbounds nuw i64, ptr %2, i64 %138
  %140 = load i64, ptr %139, align 8
  %141 = add nsw i64 %140, 1
  store i64 %141, ptr %139, align 8
  %142 = add nuw nsw i64 %123, 2
  %143 = add i64 %124, 2
  %144 = icmp eq i64 %143, %40
  br i1 %144, label %110, label %122

145:                                              ; preds = %147
  br i1 %36, label %146, label %180

146:                                              ; preds = %145
  br i1 %44, label %168, label %183

147:                                              ; preds = %147, %121
  %148 = phi i64 [ 0, %121 ], [ %165, %147 ]
  %149 = phi i64 [ 0, %121 ], [ %164, %147 ]
  %150 = getelementptr inbounds nuw i64, ptr %2, i64 %148
  %151 = load i64, ptr %150, align 16
  store i64 %149, ptr %150, align 16
  %152 = add nsw i64 %151, %149
  %153 = getelementptr inbounds nuw i64, ptr %2, i64 %148
  %154 = getelementptr inbounds nuw i8, ptr %153, i64 8
  %155 = load i64, ptr %154, align 8
  store i64 %152, ptr %154, align 8
  %156 = add nsw i64 %155, %152
  %157 = getelementptr inbounds nuw i64, ptr %2, i64 %148
  %158 = getelementptr inbounds nuw i8, ptr %157, i64 16
  %159 = load i64, ptr %158, align 16
  store i64 %156, ptr %158, align 16
  %160 = add nsw i64 %159, %156
  %161 = getelementptr inbounds nuw i64, ptr %2, i64 %148
  %162 = getelementptr inbounds nuw i8, ptr %161, i64 24
  %163 = load i64, ptr %162, align 8
  store i64 %160, ptr %162, align 8
  %164 = add nsw i64 %163, %160
  %165 = add nuw nsw i64 %148, 4
  %166 = icmp eq i64 %165, 256
  br i1 %166, label %145, label %147

167:                                              ; preds = %183
  br i1 %46, label %180, label %168

168:                                              ; preds = %167, %146
  %169 = phi i64 [ 0, %146 ], [ %207, %167 ]
  tail call void @llvm.assume(i1 %47)
  %170 = getelementptr inbounds nuw i64, ptr %90, i64 %169
  %171 = load i64, ptr %170, align 8
  %172 = xor i64 %171, -9223372036854775808
  %173 = lshr i64 %172, %108
  %174 = and i64 %173, 255
  %175 = getelementptr inbounds nuw i64, ptr %2, i64 %174
  %176 = load i64, ptr %175, align 8
  %177 = getelementptr inbounds i64, ptr %91, i64 %176
  store i64 %171, ptr %177, align 8
  %178 = load i64, ptr %175, align 8
  %179 = add nsw i64 %178, 1
  store i64 %179, ptr %175, align 8
  br label %180

180:                                              ; preds = %168, %167, %145
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14
  %181 = add nuw nsw i64 %89, 1
  %182 = icmp eq i64 %181, 8
  br i1 %182, label %48, label %88

183:                                              ; preds = %146, %183
  %184 = phi i64 [ %207, %183 ], [ 0, %146 ]
  %185 = phi i64 [ %208, %183 ], [ 0, %146 ]
  %186 = getelementptr inbounds nuw i64, ptr %90, i64 %184
  %187 = load i64, ptr %186, align 8
  %188 = xor i64 %187, -9223372036854775808
  %189 = lshr i64 %188, %108
  %190 = and i64 %189, 255
  %191 = getelementptr inbounds nuw i64, ptr %2, i64 %190
  %192 = load i64, ptr %191, align 8
  %193 = getelementptr inbounds i64, ptr %91, i64 %192
  store i64 %187, ptr %193, align 8
  %194 = load i64, ptr %191, align 8
  %195 = add nsw i64 %194, 1
  store i64 %195, ptr %191, align 8
  %196 = getelementptr inbounds nuw i64, ptr %90, i64 %184
  %197 = getelementptr inbounds nuw i8, ptr %196, i64 8
  %198 = load i64, ptr %197, align 8
  %199 = xor i64 %198, -9223372036854775808
  %200 = lshr i64 %199, %108
  %201 = and i64 %200, 255
  %202 = getelementptr inbounds nuw i64, ptr %2, i64 %201
  %203 = load i64, ptr %202, align 8
  %204 = getelementptr inbounds i64, ptr %91, i64 %203
  store i64 %198, ptr %204, align 8
  %205 = load i64, ptr %202, align 8
  %206 = add nsw i64 %205, 1
  store i64 %206, ptr %202, align 8
  %207 = add nuw nsw i64 %184, 2
  %208 = add i64 %185, 2
  %209 = icmp eq i64 %208, %45
  br i1 %209, label %167, label %183

210:                                              ; preds = %84, %210
  %211 = phi i64 [ %227, %210 ], [ %85, %84 ]
  %212 = getelementptr inbounds nuw i64, ptr %91, i64 %211
  %213 = load i64, ptr %212, align 8
  %214 = getelementptr inbounds nuw i64, ptr %33, i64 %211
  store i64 %213, ptr %214, align 8
  %215 = add nuw nsw i64 %211, 1
  %216 = getelementptr inbounds nuw i64, ptr %91, i64 %215
  %217 = load i64, ptr %216, align 8
  %218 = getelementptr inbounds nuw i64, ptr %33, i64 %215
  store i64 %217, ptr %218, align 8
  %219 = add nuw nsw i64 %211, 2
  %220 = getelementptr inbounds nuw i64, ptr %91, i64 %219
  %221 = load i64, ptr %220, align 8
  %222 = getelementptr inbounds nuw i64, ptr %33, i64 %219
  store i64 %221, ptr %222, align 8
  %223 = add nuw nsw i64 %211, 3
  %224 = getelementptr inbounds nuw i64, ptr %91, i64 %223
  %225 = load i64, ptr %224, align 8
  %226 = getelementptr inbounds nuw i64, ptr %33, i64 %223
  store i64 %225, ptr %226, align 8
  %227 = add nuw nsw i64 %211, 4
  %228 = icmp eq i64 %227, %35
  br i1 %228, label %287, label %210

229:                                              ; preds = %28
  %230 = load i64, ptr %7, align 8
  br label %231

231:                                              ; preds = %229, %22
  %232 = phi i64 [ %230, %229 ], [ %23, %22 ]
  %233 = icmp eq i64 %232, 2
  %234 = load i64, ptr %3, align 8
  br i1 %233, label %235, label %244

235:                                              ; preds = %231
  %236 = icmp sgt i64 %234, 1
  br i1 %236, label %237, label %289

237:                                              ; preds = %235
  %238 = shl i64 %234, 3
  %239 = tail call ptr @malloc(i64 noundef %238) #12
  %240 = icmp eq ptr %239, null
  %241 = load i64, ptr %3, align 8
  br i1 %240, label %244, label %242

242:                                              ; preds = %237
  %243 = load ptr, ptr %0, align 8
  tail call fastcc void @kor_radix_str(ptr noundef %243, ptr noundef %239, i64 noundef 0, i64 noundef %241, i64 noundef 0) #13
  br label %287

244:                                              ; preds = %237, %231
  %245 = phi i64 [ %234, %231 ], [ %241, %237 ]
  %246 = icmp sgt i64 %245, 1
  br i1 %246, label %247, label %289

247:                                              ; preds = %244
  %248 = lshr i64 %245, 1
  br label %249

249:                                              ; preds = %247, %255
  %250 = phi i64 [ %256, %255 ], [ %245, %247 ]
  %251 = phi i64 [ %257, %255 ], [ %248, %247 ]
  %252 = icmp slt i64 %251, %250
  br i1 %252, label %253, label %255

253:                                              ; preds = %249
  %254 = load ptr, ptr %0, align 8
  br label %259

255:                                              ; preds = %280, %249
  %256 = phi i64 [ %250, %249 ], [ %285, %280 ]
  %257 = lshr i64 %251, 1
  %258 = icmp eq i64 %257, 0
  br i1 %258, label %289, label %249

259:                                              ; preds = %253, %280
  %260 = phi ptr [ %281, %280 ], [ %254, %253 ]
  %261 = phi i64 [ %284, %280 ], [ %251, %253 ]
  %262 = getelementptr inbounds nuw i64, ptr %260, i64 %261
  %263 = load i64, ptr %262, align 8
  %264 = icmp samesign ult i64 %261, %251
  br i1 %264, label %280, label %265

265:                                              ; preds = %259, %275
  %266 = phi ptr [ %274, %275 ], [ %260, %259 ]
  %267 = phi i64 [ %268, %275 ], [ %261, %259 ]
  %268 = sub nsw i64 %267, %251
  %269 = getelementptr inbounds nuw i64, ptr %266, i64 %268
  %270 = load i64, ptr %269, align 8
  %271 = load i64, ptr %7, align 8
  %272 = tail call fastcc i32 @kor_word_compare(i64 noundef %270, i64 noundef %263, i64 noundef %271) #13
  %273 = icmp sgt i32 %272, 0
  %274 = load ptr, ptr %0, align 8
  br i1 %273, label %275, label %280

275:                                              ; preds = %265
  %276 = getelementptr inbounds i64, ptr %274, i64 %268
  %277 = load i64, ptr %276, align 8
  %278 = getelementptr inbounds nuw i64, ptr %274, i64 %267
  store i64 %277, ptr %278, align 8
  %279 = icmp slt i64 %268, %251
  br i1 %279, label %280, label %265

280:                                              ; preds = %265, %275, %259
  %281 = phi ptr [ %260, %259 ], [ %274, %275 ], [ %274, %265 ]
  %282 = phi i64 [ %261, %259 ], [ %267, %265 ], [ %268, %275 ]
  %283 = getelementptr inbounds i64, ptr %281, i64 %282
  store i64 %263, ptr %283, align 8
  %284 = add nuw nsw i64 %261, 1
  %285 = load i64, ptr %3, align 8
  %286 = icmp slt i64 %284, %285
  br i1 %286, label %259, label %255

287:                                              ; preds = %84, %210, %69, %48, %242
  %288 = phi ptr [ %239, %242 ], [ %30, %48 ], [ %30, %69 ], [ %30, %210 ], [ %30, %84 ]
  tail call void @free(ptr noundef nonnull %288) #12
  br label %289

289:                                              ; preds = %8, %255, %287, %235, %25, %1, %244
  ret void
}

; Function Attrs: nounwind
define internal fastcc range(i32 -1, 2) i32 @kor_word_compare(i64 noundef %0, i64 noundef %1, i64 noundef %2) unnamed_addr #0 {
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
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #14
  store double 0.000000e+00, ptr %6, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #14
  store double 0.000000e+00, ptr %7, align 8
  %14 = call ptr @memcpy(ptr noundef nonnull %6, ptr noundef nonnull %4, i64 noundef 8) #12
  %15 = call ptr @memcpy(ptr noundef nonnull %7, ptr noundef nonnull %5, i64 noundef 8) #12
  %16 = load double, ptr %6, align 8
  %17 = load double, ptr %7, align 8
  %18 = fcmp olt double %16, %17
  %19 = fcmp ogt double %16, %17
  %20 = zext i1 %19 to i32
  %21 = select i1 %18, i32 -1, i32 %20
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #14
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #14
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
  %32 = tail call i32 @memcmp(ptr noundef %30, ptr noundef %31, i64 noundef %29) #12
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
define internal fastcc void @kor_radix_str(ptr noundef captures(none) %0, ptr noundef nonnull captures(none) %1, i64 noundef %2, i64 noundef %3, i64 noundef %4) unnamed_addr #0 {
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
  %29 = tail call i32 @strcmp(ptr noundef %27, ptr noundef %28) #12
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
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #14
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #14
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
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #14
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #14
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
  tail call fastcc void @kor_radix_str(ptr noundef %0, ptr noundef %1, i64 noundef %267, i64 noundef %275, i64 noundef %244) #13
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
define dso_local ptr @kor_dict_new(i64 noundef %0) local_unnamed_addr #0 {
  %2 = tail call ptr @malloc(i64 noundef 40) #12
  %3 = icmp eq ptr %2, null
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef nonnull @.kor.containers.str, i32 noundef 0) #13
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
  store i64 %0, ptr %9, align 8
  ret ptr %2
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local void @kor_dict_retain(ptr noundef captures(address_is_null) %0) local_unnamed_addr #6 {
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
define dso_local void @kor_dict_release(ptr noundef %0) local_unnamed_addr #0 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %37, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %5 = load i64, ptr %4, align 8
  %6 = add nsw i64 %5, -1
  store i64 %6, ptr %4, align 8
  %7 = icmp sgt i64 %5, 1
  br i1 %7, label %37, label %8

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %10 = load i64, ptr %9, align 8
  %11 = icmp sgt i64 %10, 0
  br i1 %11, label %12, label %14

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 32
  br label %16

14:                                               ; preds = %33, %8
  %15 = load ptr, ptr %0, align 8
  tail call void @free(ptr noundef %15) #12
  tail call void @free(ptr noundef nonnull %0) #12
  br label %37

16:                                               ; preds = %12, %33
  %17 = phi i64 [ 0, %12 ], [ %34, %33 ]
  %18 = load ptr, ptr %0, align 8
  %19 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %18, i64 %17
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 24
  %21 = load i64, ptr %20, align 8
  %22 = icmp eq i64 %21, 1
  br i1 %22, label %23, label %33

23:                                               ; preds = %16
  %24 = load ptr, ptr %19, align 8
  tail call void @kor_str_release(ptr noundef %24) #12
  %25 = load i64, ptr %13, align 8
  %26 = icmp eq i64 %25, 2
  br i1 %26, label %27, label %33

27:                                               ; preds = %23
  %28 = load ptr, ptr %0, align 8
  %29 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %28, i64 %17
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 16
  %31 = load i64, ptr %30, align 8
  %32 = inttoptr i64 %31 to ptr
  tail call void @kor_str_release(ptr noundef %32) #12
  br label %33

33:                                               ; preds = %27, %23, %16
  %34 = add nuw nsw i64 %17, 1
  %35 = load i64, ptr %9, align 8
  %36 = icmp slt i64 %34, %35
  br i1 %36, label %16, label %14

37:                                               ; preds = %3, %1, %14
  ret void
}


; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define dso_local i64 @kor_dict_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #7 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %3 = load i64, ptr %2, align 8
  ret i64 %3
}

; Function Attrs: nounwind
define dso_local void @kor_dict_set(ptr noundef captures(none) %0, ptr noundef %1, i64 noundef %2, ptr noundef %3, i32 noundef %4) local_unnamed_addr #0 {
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
  br i1 %15, label %57, label %16

16:                                               ; preds = %9, %5
  %17 = shl nsw i64 %7, 1
  %18 = select i1 %8, i64 8, i64 %17
  %19 = load ptr, ptr %0, align 8
  %20 = shl i64 %18, 5
  %21 = tail call ptr @malloc(i64 noundef %20) #12
  %22 = icmp eq ptr %21, null
  br i1 %22, label %23, label %24

23:                                               ; preds = %16
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef %3, i32 noundef %4) #13
  br label %24

24:                                               ; preds = %23, %16
  %25 = tail call ptr @memset(ptr noundef %21, i32 noundef 0, i64 noundef %20) #12
  store ptr %21, ptr %0, align 8
  store i64 %18, ptr %6, align 8
  %26 = icmp sgt i64 %7, 0
  br i1 %26, label %27, label %54

27:                                               ; preds = %24
  %28 = icmp eq ptr %19, null
  br label %29

29:                                               ; preds = %51, %27
  %30 = phi i64 [ 0, %27 ], [ %52, %51 ]
  br i1 %28, label %51, label %31

31:                                               ; preds = %29
  %32 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %19, i64 %30
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 24
  %34 = load i64, ptr %33, align 8
  %35 = icmp eq i64 %34, 1
  br i1 %35, label %36, label %51

36:                                               ; preds = %31
  %37 = load i64, ptr %6, align 8
  %38 = add i64 %37, -1
  %39 = getelementptr inbounds nuw i8, ptr %32, i64 8
  %40 = load i64, ptr %39, align 8
  %41 = load ptr, ptr %0, align 8
  br label %42

42:                                               ; preds = %42, %36
  %43 = phi i64 [ %40, %36 ], [ %49, %42 ]
  %44 = and i64 %43, %38
  %45 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %41, i64 %44
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 24
  %47 = load i64, ptr %46, align 8
  %48 = icmp eq i64 %47, 1
  %49 = add i64 %44, 1
  br i1 %48, label %42, label %50

50:                                               ; preds = %42
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %45, ptr noundef nonnull readonly align 8 dereferenceable(32) %32, i64 32, i1 false)
  br label %51

51:                                               ; preds = %50, %31, %29
  %52 = add nuw nsw i64 %30, 1
  %53 = icmp eq i64 %52, %7
  br i1 %53, label %54, label %29

54:                                               ; preds = %51, %24
  tail call void @free(ptr noundef %19) #12
  %55 = load i64, ptr %6, align 8
  %56 = icmp eq i64 %55, 0
  br i1 %56, label %163, label %57

57:                                               ; preds = %9, %54
  %58 = phi i64 [ %55, %54 ], [ %7, %9 ]
  %59 = add i64 %58, -1
  %60 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %61 = load i64, ptr %60, align 8
  %62 = icmp sgt i64 %61, 0
  br i1 %62, label %63, label %117

63:                                               ; preds = %57
  %64 = load ptr, ptr %1, align 8
  %65 = and i64 %61, 3
  %66 = icmp ult i64 %61, 4
  br i1 %66, label %101, label %67

67:                                               ; preds = %63
  %68 = and i64 %61, 9223372036854775804
  br label %69

69:                                               ; preds = %69, %67
  %70 = phi i64 [ 0, %67 ], [ %96, %69 ]
  %71 = phi i64 [ 1469598103934665603, %67 ], [ %95, %69 ]
  %72 = phi i64 [ 0, %67 ], [ %97, %69 ]
  %73 = getelementptr inbounds nuw i8, ptr %64, i64 %70
  %74 = load i8, ptr %73, align 1
  %75 = zext i8 %74 to i64
  %76 = xor i64 %71, %75
  %77 = mul i64 %76, 1099511628211
  %78 = getelementptr inbounds nuw i8, ptr %64, i64 %70
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 1
  %80 = load i8, ptr %79, align 1
  %81 = zext i8 %80 to i64
  %82 = xor i64 %77, %81
  %83 = mul i64 %82, 1099511628211
  %84 = getelementptr inbounds nuw i8, ptr %64, i64 %70
  %85 = getelementptr inbounds nuw i8, ptr %84, i64 2
  %86 = load i8, ptr %85, align 1
  %87 = zext i8 %86 to i64
  %88 = xor i64 %83, %87
  %89 = mul i64 %88, 1099511628211
  %90 = getelementptr inbounds nuw i8, ptr %64, i64 %70
  %91 = getelementptr inbounds nuw i8, ptr %90, i64 3
  %92 = load i8, ptr %91, align 1
  %93 = zext i8 %92 to i64
  %94 = xor i64 %89, %93
  %95 = mul i64 %94, 1099511628211
  %96 = add nuw nsw i64 %70, 4
  %97 = add i64 %72, 4
  %98 = icmp eq i64 %97, %68
  br i1 %98, label %99, label %69

99:                                               ; preds = %69
  %100 = icmp eq i64 %65, 0
  br i1 %100, label %117, label %101

101:                                              ; preds = %99, %63
  %102 = phi i64 [ 0, %63 ], [ %96, %99 ]
  %103 = phi i64 [ 1469598103934665603, %63 ], [ %95, %99 ]
  %104 = icmp ne i64 %65, 0
  tail call void @llvm.assume(i1 %104)
  br label %105

105:                                              ; preds = %105, %101
  %106 = phi i64 [ %102, %101 ], [ %114, %105 ]
  %107 = phi i64 [ %103, %101 ], [ %113, %105 ]
  %108 = phi i64 [ 0, %101 ], [ %115, %105 ]
  %109 = getelementptr inbounds nuw i8, ptr %64, i64 %106
  %110 = load i8, ptr %109, align 1
  %111 = zext i8 %110 to i64
  %112 = xor i64 %107, %111
  %113 = mul i64 %112, 1099511628211
  %114 = add nuw nsw i64 %106, 1
  %115 = add i64 %108, 1
  %116 = icmp eq i64 %115, %65
  br i1 %116, label %117, label %105

117:                                              ; preds = %99, %105, %57
  %118 = phi i64 [ 1469598103934665603, %57 ], [ %95, %99 ], [ %113, %105 ]
  br label %119

119:                                              ; preds = %141, %117
  %120 = phi i64 [ %118, %117 ], [ %142, %141 ]
  %121 = and i64 %120, %59
  %122 = load ptr, ptr %0, align 8
  %123 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %122, i64 %121
  %124 = getelementptr inbounds nuw i8, ptr %123, i64 24
  %125 = load i64, ptr %124, align 8
  switch i64 %125, label %141 [
    i64 0, label %163
    i64 1, label %126
  ]

126:                                              ; preds = %119
  %127 = getelementptr inbounds nuw i8, ptr %123, i64 8
  %128 = load i64, ptr %127, align 8
  %129 = icmp eq i64 %128, %118
  br i1 %129, label %130, label %141

130:                                              ; preds = %126
  %131 = load ptr, ptr %123, align 8
  %132 = getelementptr inbounds nuw i8, ptr %131, i64 8
  %133 = load i64, ptr %132, align 8
  %134 = load i64, ptr %60, align 8
  %135 = icmp eq i64 %133, %134
  br i1 %135, label %136, label %141

136:                                              ; preds = %130
  %137 = load ptr, ptr %131, align 8
  %138 = load ptr, ptr %1, align 8
  %139 = tail call i32 @memcmp(ptr noundef %137, ptr noundef %138, i64 noundef %133) #12
  %140 = icmp eq i32 %139, 0
  br i1 %140, label %143, label %141

141:                                              ; preds = %136, %130, %126, %119
  %142 = add nuw i64 %121, 1
  br label %119

143:                                              ; preds = %136
  %144 = icmp sgt i64 %121, -1
  br i1 %144, label %145, label %163

145:                                              ; preds = %143
  %146 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %147 = load i64, ptr %146, align 8
  %148 = icmp eq i64 %147, 2
  br i1 %148, label %149, label %159

149:                                              ; preds = %145
  %150 = load ptr, ptr %0, align 8
  %151 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %150, i64 %121
  %152 = getelementptr inbounds nuw i8, ptr %151, i64 16
  %153 = load i64, ptr %152, align 8
  %154 = inttoptr i64 %153 to ptr
  tail call void @kor_str_release(ptr noundef %154) #12
  %155 = load i64, ptr %146, align 8
  %156 = icmp eq i64 %155, 2
  br i1 %156, label %157, label %159

157:                                              ; preds = %149
  %158 = inttoptr i64 %2 to ptr
  tail call void @kor_str_retain(ptr noundef %158) #12
  br label %159

159:                                              ; preds = %145, %149, %157
  %160 = load ptr, ptr %0, align 8
  %161 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %160, i64 %121
  %162 = getelementptr inbounds nuw i8, ptr %161, i64 16
  store i64 %2, ptr %162, align 8
  br label %247

163:                                              ; preds = %119, %54, %143
  %164 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %165 = load i64, ptr %164, align 8
  %166 = icmp sgt i64 %165, 0
  br i1 %166, label %167, label %221

167:                                              ; preds = %163
  %168 = load ptr, ptr %1, align 8
  %169 = and i64 %165, 3
  %170 = icmp ult i64 %165, 4
  br i1 %170, label %205, label %171

171:                                              ; preds = %167
  %172 = and i64 %165, 9223372036854775804
  br label %173

173:                                              ; preds = %173, %171
  %174 = phi i64 [ 0, %171 ], [ %200, %173 ]
  %175 = phi i64 [ 1469598103934665603, %171 ], [ %199, %173 ]
  %176 = phi i64 [ 0, %171 ], [ %201, %173 ]
  %177 = getelementptr inbounds nuw i8, ptr %168, i64 %174
  %178 = load i8, ptr %177, align 1
  %179 = zext i8 %178 to i64
  %180 = xor i64 %175, %179
  %181 = mul i64 %180, 1099511628211
  %182 = getelementptr inbounds nuw i8, ptr %168, i64 %174
  %183 = getelementptr inbounds nuw i8, ptr %182, i64 1
  %184 = load i8, ptr %183, align 1
  %185 = zext i8 %184 to i64
  %186 = xor i64 %181, %185
  %187 = mul i64 %186, 1099511628211
  %188 = getelementptr inbounds nuw i8, ptr %168, i64 %174
  %189 = getelementptr inbounds nuw i8, ptr %188, i64 2
  %190 = load i8, ptr %189, align 1
  %191 = zext i8 %190 to i64
  %192 = xor i64 %187, %191
  %193 = mul i64 %192, 1099511628211
  %194 = getelementptr inbounds nuw i8, ptr %168, i64 %174
  %195 = getelementptr inbounds nuw i8, ptr %194, i64 3
  %196 = load i8, ptr %195, align 1
  %197 = zext i8 %196 to i64
  %198 = xor i64 %193, %197
  %199 = mul i64 %198, 1099511628211
  %200 = add nuw nsw i64 %174, 4
  %201 = add i64 %176, 4
  %202 = icmp eq i64 %201, %172
  br i1 %202, label %203, label %173

203:                                              ; preds = %173
  %204 = icmp eq i64 %169, 0
  br i1 %204, label %221, label %205

205:                                              ; preds = %203, %167
  %206 = phi i64 [ 0, %167 ], [ %200, %203 ]
  %207 = phi i64 [ 1469598103934665603, %167 ], [ %199, %203 ]
  %208 = icmp ne i64 %169, 0
  tail call void @llvm.assume(i1 %208)
  br label %209

209:                                              ; preds = %209, %205
  %210 = phi i64 [ %206, %205 ], [ %218, %209 ]
  %211 = phi i64 [ %207, %205 ], [ %217, %209 ]
  %212 = phi i64 [ 0, %205 ], [ %219, %209 ]
  %213 = getelementptr inbounds nuw i8, ptr %168, i64 %210
  %214 = load i8, ptr %213, align 1
  %215 = zext i8 %214 to i64
  %216 = xor i64 %211, %215
  %217 = mul i64 %216, 1099511628211
  %218 = add nuw nsw i64 %210, 1
  %219 = add i64 %212, 1
  %220 = icmp eq i64 %219, %169
  br i1 %220, label %221, label %209

221:                                              ; preds = %203, %209, %163
  %222 = phi i64 [ 1469598103934665603, %163 ], [ %199, %203 ], [ %217, %209 ]
  tail call void @kor_str_retain(ptr noundef nonnull %1) #12
  %223 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %224 = load i64, ptr %223, align 8
  %225 = icmp eq i64 %224, 2
  br i1 %225, label %226, label %228

226:                                              ; preds = %221
  %227 = inttoptr i64 %2 to ptr
  tail call void @kor_str_retain(ptr noundef %227) #12
  br label %228

228:                                              ; preds = %221, %226
  %229 = load i64, ptr %6, align 8
  %230 = add i64 %229, -1
  %231 = load ptr, ptr %0, align 8
  br label %232

232:                                              ; preds = %232, %228
  %233 = phi i64 [ %222, %228 ], [ %239, %232 ]
  %234 = and i64 %233, %230
  %235 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %231, i64 %234
  %236 = getelementptr inbounds nuw i8, ptr %235, i64 24
  %237 = load i64, ptr %236, align 8
  %238 = icmp eq i64 %237, 1
  %239 = add i64 %234, 1
  br i1 %238, label %232, label %240

240:                                              ; preds = %232
  %241 = getelementptr inbounds nuw i8, ptr %235, i64 24
  store ptr %1, ptr %235, align 8
  %242 = getelementptr inbounds nuw i8, ptr %235, i64 8
  store i64 %222, ptr %242, align 8
  %243 = getelementptr inbounds nuw i8, ptr %235, i64 16
  store i64 %2, ptr %243, align 8
  store i64 1, ptr %241, align 8
  %244 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %245 = load i64, ptr %244, align 8
  %246 = add nsw i64 %245, 1
  store i64 %246, ptr %244, align 8
  br label %247

247:                                              ; preds = %240, %159
  ret void
}


; Function Attrs: nounwind
define dso_local i64 @kor_dict_get(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %95, label %8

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
  br label %69

69:                                               ; preds = %91, %67
  %70 = phi i64 [ %68, %67 ], [ %92, %91 ]
  %71 = and i64 %70, %9
  %72 = load ptr, ptr %0, align 8
  %73 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %72, i64 %71
  %74 = getelementptr inbounds nuw i8, ptr %73, i64 24
  %75 = load i64, ptr %74, align 8
  switch i64 %75, label %91 [
    i64 0, label %95
    i64 1, label %76
  ]

76:                                               ; preds = %69
  %77 = getelementptr inbounds nuw i8, ptr %73, i64 8
  %78 = load i64, ptr %77, align 8
  %79 = icmp eq i64 %78, %68
  br i1 %79, label %80, label %91

80:                                               ; preds = %76
  %81 = load ptr, ptr %73, align 8
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 8
  %83 = load i64, ptr %82, align 8
  %84 = load i64, ptr %10, align 8
  %85 = icmp eq i64 %83, %84
  br i1 %85, label %86, label %91

86:                                               ; preds = %80
  %87 = load ptr, ptr %81, align 8
  %88 = load ptr, ptr %1, align 8
  %89 = tail call i32 @memcmp(ptr noundef %87, ptr noundef %88, i64 noundef %83) #12
  %90 = icmp eq i32 %89, 0
  br i1 %90, label %93, label %91

91:                                               ; preds = %86, %80, %76, %69
  %92 = add nuw i64 %71, 1
  br label %69

93:                                               ; preds = %86
  %94 = icmp slt i64 %71, 0
  br i1 %94, label %95, label %97

95:                                               ; preds = %69, %4, %93
  %96 = phi i64 [ %71, %93 ], [ -1, %4 ], [ -1, %69 ]
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.6, ptr noundef %2, i32 noundef %3) #13
  br label %97

97:                                               ; preds = %95, %93
  %98 = phi i64 [ %96, %95 ], [ %71, %93 ]
  %99 = load ptr, ptr %0, align 8
  %100 = getelementptr inbounds %struct.KorDictEntry, ptr %99, i64 %98
  %101 = getelementptr inbounds nuw i8, ptr %100, i64 16
  %102 = load i64, ptr %101, align 8
  ret i64 %102
}

; Function Attrs: nounwind
define dso_local range(i32 0, 2) i32 @kor_dict_has(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %95, label %6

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
  br label %67

67:                                               ; preds = %89, %65
  %68 = phi i64 [ %66, %65 ], [ %90, %89 ]
  %69 = and i64 %68, %7
  %70 = load ptr, ptr %0, align 8
  %71 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %70, i64 %69
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 24
  %73 = load i64, ptr %72, align 8
  switch i64 %73, label %89 [
    i64 0, label %91
    i64 1, label %74
  ]

74:                                               ; preds = %67
  %75 = getelementptr inbounds nuw i8, ptr %71, i64 8
  %76 = load i64, ptr %75, align 8
  %77 = icmp eq i64 %76, %66
  br i1 %77, label %78, label %89

78:                                               ; preds = %74
  %79 = load ptr, ptr %71, align 8
  %80 = getelementptr inbounds nuw i8, ptr %79, i64 8
  %81 = load i64, ptr %80, align 8
  %82 = load i64, ptr %8, align 8
  %83 = icmp eq i64 %81, %82
  br i1 %83, label %84, label %89

84:                                               ; preds = %78
  %85 = load ptr, ptr %79, align 8
  %86 = load ptr, ptr %1, align 8
  %87 = tail call i32 @memcmp(ptr noundef %85, ptr noundef %86, i64 noundef %81) #12
  %88 = icmp eq i32 %87, 0
  br i1 %88, label %91, label %89

89:                                               ; preds = %84, %78, %74, %67
  %90 = add nuw i64 %69, 1
  br label %67

91:                                               ; preds = %84, %67
  %92 = phi i64 [ -1, %67 ], [ %69, %84 ]
  %93 = icmp sgt i64 %92, -1
  %94 = zext i1 %93 to i32
  br label %95

95:                                               ; preds = %91, %2
  %96 = phi i32 [ 0, %2 ], [ %94, %91 ]
  ret i32 %96
}

; Function Attrs: nounwind
define dso_local void @kor_dict_remove(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = icmp eq i64 %6, 0
  br i1 %7, label %95, label %8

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
  br label %69

69:                                               ; preds = %91, %67
  %70 = phi i64 [ %68, %67 ], [ %92, %91 ]
  %71 = and i64 %70, %9
  %72 = load ptr, ptr %0, align 8
  %73 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %72, i64 %71
  %74 = getelementptr inbounds nuw i8, ptr %73, i64 24
  %75 = load i64, ptr %74, align 8
  switch i64 %75, label %91 [
    i64 0, label %95
    i64 1, label %76
  ]

76:                                               ; preds = %69
  %77 = getelementptr inbounds nuw i8, ptr %73, i64 8
  %78 = load i64, ptr %77, align 8
  %79 = icmp eq i64 %78, %68
  br i1 %79, label %80, label %91

80:                                               ; preds = %76
  %81 = load ptr, ptr %73, align 8
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 8
  %83 = load i64, ptr %82, align 8
  %84 = load i64, ptr %10, align 8
  %85 = icmp eq i64 %83, %84
  br i1 %85, label %86, label %91

86:                                               ; preds = %80
  %87 = load ptr, ptr %81, align 8
  %88 = load ptr, ptr %1, align 8
  %89 = tail call i32 @memcmp(ptr noundef %87, ptr noundef %88, i64 noundef %83) #12
  %90 = icmp eq i32 %89, 0
  br i1 %90, label %93, label %91

91:                                               ; preds = %86, %80, %76, %69
  %92 = add nuw i64 %71, 1
  br label %69

93:                                               ; preds = %86
  %94 = icmp slt i64 %71, 0
  br i1 %94, label %95, label %97

95:                                               ; preds = %69, %4, %93
  %96 = phi i64 [ %71, %93 ], [ -1, %4 ], [ -1, %69 ]
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.6, ptr noundef %2, i32 noundef %3) #13
  br label %97

97:                                               ; preds = %95, %93
  %98 = phi i64 [ %96, %95 ], [ %71, %93 ]
  %99 = load ptr, ptr %0, align 8
  %100 = getelementptr inbounds %struct.KorDictEntry, ptr %99, i64 %98
  %101 = load ptr, ptr %100, align 8
  tail call void @kor_str_release(ptr noundef %101) #12
  %102 = getelementptr inbounds nuw i8, ptr %100, i64 16
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %104 = load i64, ptr %103, align 8
  %105 = icmp eq i64 %104, 2
  br i1 %105, label %106, label %109

106:                                              ; preds = %97
  %107 = load i64, ptr %102, align 8
  %108 = inttoptr i64 %107 to ptr
  tail call void @kor_str_release(ptr noundef %108) #12
  br label %109

109:                                              ; preds = %97, %106
  %110 = getelementptr inbounds nuw i8, ptr %100, i64 24
  store i64 2, ptr %110, align 8
  store ptr null, ptr %100, align 8
  store i64 0, ptr %102, align 8
  %111 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %112 = load i64, ptr %111, align 8
  %113 = add nsw i64 %112, -1
  store i64 %113, ptr %111, align 8
  ret void
}

; Function Attrs: nounwind
define dso_local ptr @kor_dict_keys(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 {
  %2 = tail call ptr @malloc(i64 noundef 48) #12
  %3 = icmp eq ptr %2, null
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef nonnull @.kor.containers.str, i32 noundef 0) #13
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

14:                                               ; preds = %71, %5
  ret ptr %2

15:                                               ; preds = %5, %71
  %16 = phi ptr [ %72, %71 ], [ null, %5 ]
  %17 = phi i64 [ %73, %71 ], [ 2, %5 ]
  %18 = phi i64 [ %74, %71 ], [ 0, %5 ]
  %19 = phi i64 [ %75, %71 ], [ 0, %5 ]
  %20 = load ptr, ptr %0, align 8
  %21 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %20, i64 %19
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 24
  %23 = load i64, ptr %22, align 8
  %24 = icmp eq i64 %23, 1
  br i1 %24, label %25, label %71

25:                                               ; preds = %15
  %26 = load ptr, ptr %21, align 8
  %27 = ptrtoint ptr %26 to i64
  %28 = load i64, ptr %7, align 8
  %29 = icmp eq i64 %18, %28
  br i1 %29, label %30, label %52

30:                                               ; preds = %25
  %31 = icmp eq i64 %18, 0
  %32 = select i1 %31, i64 4, i64 %18
  br label %33

33:                                               ; preds = %33, %30
  %34 = phi i64 [ %32, %30 ], [ %36, %33 ]
  %35 = icmp sgt i64 %34, %18
  %36 = shl nsw i64 %34, 1
  br i1 %35, label %37, label %33

37:                                               ; preds = %33
  %38 = shl i64 %34, 3
  %39 = tail call ptr @malloc(i64 noundef %38) #12
  %40 = icmp eq ptr %39, null
  br i1 %40, label %41, label %42

41:                                               ; preds = %37
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef nonnull @.kor.containers.str, i32 noundef 0) #13
  br label %42

42:                                               ; preds = %41, %37
  %43 = load ptr, ptr %2, align 8
  %44 = icmp eq ptr %43, null
  br i1 %44, label %50, label %45

45:                                               ; preds = %42
  %46 = load i64, ptr %6, align 8
  %47 = shl i64 %46, 3
  %48 = tail call ptr @memcpy(ptr noundef %39, ptr noundef nonnull %43, i64 noundef %47) #12
  %49 = load ptr, ptr %2, align 8
  tail call void @free(ptr noundef %49) #12
  br label %50

50:                                               ; preds = %42, %45
  store ptr %39, ptr %2, align 8
  store i64 %34, ptr %7, align 8
  %51 = load i64, ptr %9, align 8
  br label %52

52:                                               ; preds = %50, %25
  %53 = phi ptr [ %39, %50 ], [ %16, %25 ]
  %54 = phi i64 [ %51, %50 ], [ %17, %25 ]
  %55 = icmp eq i64 %54, 2
  br i1 %55, label %56, label %58

56:                                               ; preds = %52
  tail call void @kor_str_retain(ptr noundef %26) #12
  %57 = load ptr, ptr %2, align 8
  br label %58

58:                                               ; preds = %52, %56
  %59 = phi ptr [ %53, %52 ], [ %57, %56 ]
  %60 = load i64, ptr %6, align 8
  %61 = getelementptr inbounds i64, ptr %59, i64 %60
  store i64 %27, ptr %61, align 8
  %62 = load i64, ptr %6, align 8
  %63 = add nsw i64 %62, 1
  store i64 %63, ptr %6, align 8
  %64 = load i64, ptr %9, align 8
  %65 = icmp eq i64 %64, 2
  br i1 %65, label %66, label %71

66:                                               ; preds = %58
  %67 = getelementptr inbounds nuw i8, ptr %26, i64 8
  %68 = load i64, ptr %67, align 8
  %69 = load i64, ptr %10, align 8
  %70 = add nsw i64 %69, %68
  store i64 %70, ptr %10, align 8
  br label %71

71:                                               ; preds = %66, %58, %15
  %72 = phi ptr [ %59, %66 ], [ %59, %58 ], [ %16, %15 ]
  %73 = phi i64 [ 2, %66 ], [ %64, %58 ], [ %17, %15 ]
  %74 = phi i64 [ %63, %66 ], [ %63, %58 ], [ %18, %15 ]
  %75 = add nuw nsw i64 %19, 1
  %76 = load i64, ptr %11, align 8
  %77 = icmp slt i64 %75, %76
  br i1 %77, label %15, label %14
}

; Function Attrs: alwaysinline nounwind
define dso_local i64 @kor_str_find(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #3 {
  %3 = load ptr, ptr %0, align 8
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8
  %6 = load ptr, ptr %1, align 8
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %8 = load i64, ptr %7, align 8
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %10, label %12

10:                                               ; preds = %2
  %11 = ashr i64 %5, 63
  br label %37

12:                                               ; preds = %2
  %13 = icmp slt i64 %5, 0
  %14 = icmp sgt i64 %8, %5
  %15 = or i1 %13, %14
  br i1 %15, label %37, label %16

16:                                               ; preds = %12
  %17 = sub nsw i64 %5, %8
  %18 = load i8, ptr %6, align 1
  %19 = zext i8 %18 to i32
  %20 = add nuw i64 %17, 1
  %21 = ptrtoint ptr %3 to i64
  br label %22

22:                                               ; preds = %34, %16
  %23 = phi i64 [ 0, %16 ], [ %35, %34 ]
  %24 = getelementptr inbounds i8, ptr %3, i64 %23
  %25 = sub i64 %20, %23
  %26 = tail call ptr @memchr(ptr noundef %24, i32 noundef %19, i64 noundef %25) #12
  %27 = icmp eq ptr %26, null
  br i1 %27, label %37, label %28

28:                                               ; preds = %22
  %29 = ptrtoint ptr %26 to i64
  %30 = sub i64 %29, %21
  %31 = getelementptr inbounds i8, ptr %3, i64 %30
  %32 = tail call i32 @memcmp(ptr noundef %31, ptr noundef nonnull %6, i64 noundef %8) #12
  %33 = icmp eq i32 %32, 0
  br i1 %33, label %37, label %34

34:                                               ; preds = %28
  %35 = add nsw i64 %30, 1
  %36 = icmp slt i64 %30, %17
  br i1 %36, label %22, label %37

37:                                               ; preds = %22, %28, %34, %10, %12
  %38 = phi i64 [ %11, %10 ], [ -1, %12 ], [ -1, %22 ], [ -1, %34 ], [ %30, %28 ]
  ret i64 %38
}

; Function Attrs: alwaysinline nounwind
define dso_local ptr @kor_str_slice(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #3 {
  %4 = tail call i64 @llvm.smax.i64(i64 %1, i64 0)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = tail call i64 @llvm.smin.i64(i64 %4, i64 %6)
  %8 = tail call i64 @llvm.smax.i64(i64 %2, i64 %7)
  %9 = tail call i64 @llvm.smin.i64(i64 %8, i64 %6)
  %10 = load ptr, ptr %0, align 8
  %11 = getelementptr inbounds i8, ptr %10, i64 %7
  %12 = sub nsw i64 %9, %7
  %13 = tail call ptr @kor_str_new(ptr noundef %11, i64 noundef %12) #12
  ret ptr %13
}


; Function Attrs: nounwind
define dso_local ptr @kor_pool_alloc(i64 noundef %0) local_unnamed_addr #0 {
  %2 = tail call i32 @kor_runtime_threaded() #12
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
  %15 = icmp sgt i64 %0, 64
  br i1 %15, label %16, label %26

16:                                               ; preds = %14
  %17 = add nuw i64 %0, 16
  %18 = tail call ptr @malloc(i64 noundef %17) #12
  %19 = tail call i32 @kor_runtime_threaded() #12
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
  %34 = tail call i32 @kor_runtime_threaded() #12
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
  %45 = tail call ptr @malloc(i64 noundef 65536) #12
  %46 = icmp eq ptr %45, null
  br i1 %46, label %47, label %51

47:                                               ; preds = %44
  %48 = tail call i32 @kor_runtime_threaded() #12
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
  %56 = tail call i32 @kor_runtime_threaded() #12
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
define dso_local void @kor_pool_free(ptr noundef %0) local_unnamed_addr #3 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %28, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -16
  %5 = load i64, ptr %4, align 8
  %6 = add i64 %5, -5
  %7 = icmp ult i64 %6, -4
  br i1 %7, label %8, label %9

8:                                                ; preds = %3
  tail call void @free(ptr noundef nonnull %4) #12
  br label %28

9:                                                ; preds = %3
  %10 = tail call i32 @kor_runtime_threaded() #12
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
  %25 = tail call i32 @kor_runtime_threaded() #12
  %26 = icmp eq i32 %25, 0
  br i1 %26, label %28, label %27

27:                                               ; preds = %22
  store atomic i32 0, ptr @kor_pool_lock release, align 4
  br label %28

28:                                               ; preds = %27, %22, %8, %1
  ret void
}

; Function Attrs: alwaysinline nounwind
define dso_local ptr @kor_str_concat_fast(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #3 {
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
  %25 = tail call ptr @malloc(i64 noundef %21) #12
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %29

27:                                               ; preds = %24
  %28 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str.7, i64 noundef 0) #12
  br label %102

29:                                               ; preds = %24
  %30 = load ptr, ptr %0, align 8
  %31 = load i64, ptr %3, align 8
  %32 = tail call ptr @memcpy(ptr noundef nonnull %25, ptr noundef %30, i64 noundef %31) #12
  br label %38

33:                                               ; preds = %18
  %34 = tail call ptr @realloc(ptr noundef %17, i64 noundef %21) #12
  %35 = icmp eq ptr %34, null
  br i1 %35, label %36, label %38

36:                                               ; preds = %33
  %37 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str.7, i64 noundef 0) #12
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
  %60 = tail call ptr @malloc(i64 noundef %50) #12
  %61 = icmp eq ptr %60, null
  br i1 %61, label %62, label %64

62:                                               ; preds = %59
  %63 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str.7, i64 noundef 0) #12
  br label %102

64:                                               ; preds = %59
  %65 = load ptr, ptr %0, align 8
  %66 = load i64, ptr %3, align 8
  %67 = tail call ptr @memcpy(ptr noundef nonnull %60, ptr noundef %65, i64 noundef %66) #12
  br label %75

68:                                               ; preds = %56
  %69 = shl nsw i64 %53, 1
  %70 = tail call i64 @llvm.smax.i64(i64 %69, i64 %50)
  %71 = tail call ptr @realloc(ptr noundef %55, i64 noundef %70) #12
  %72 = icmp eq ptr %71, null
  br i1 %72, label %73, label %75

73:                                               ; preds = %68
  %74 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str.7, i64 noundef 0) #12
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
  %84 = tail call ptr @memcpy(ptr noundef %81, ptr noundef %82, i64 noundef %83) #12
  store i64 %7, ptr %3, align 8
  %85 = load ptr, ptr %0, align 8
  %86 = getelementptr inbounds i8, ptr %85, i64 %7
  store i8 0, ptr %86, align 1
  br label %102

87:                                               ; preds = %49
  %88 = tail call ptr @malloc(i64 noundef %50) #12
  %89 = icmp eq ptr %88, null
  br i1 %89, label %90, label %92

90:                                               ; preds = %87
  %91 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str.7, i64 noundef 0) #12
  br label %102

92:                                               ; preds = %87
  %93 = load ptr, ptr %0, align 8
  %94 = load i64, ptr %3, align 8
  %95 = tail call ptr @memcpy(ptr noundef nonnull %88, ptr noundef %93, i64 noundef %94) #12
  %96 = load i64, ptr %3, align 8
  %97 = getelementptr inbounds i8, ptr %88, i64 %96
  %98 = load ptr, ptr %1, align 8
  %99 = load i64, ptr %5, align 8
  %100 = tail call ptr @memcpy(ptr noundef nonnull %97, ptr noundef %98, i64 noundef %99) #12
  %101 = tail call ptr @kor_str_new(ptr noundef nonnull %88, i64 noundef %7) #12
  tail call void @free(ptr noundef nonnull %88) #12
  tail call void @kor_str_release(ptr noundef nonnull %0) #12
  br label %102

102:                                              ; preds = %36, %27, %62, %73, %90, %92, %78, %41
  %103 = phi ptr [ %0, %41 ], [ %63, %62 ], [ %0, %78 ], [ %101, %92 ], [ %91, %90 ], [ %74, %73 ], [ %37, %36 ], [ %28, %27 ]
  ret ptr %103
}



; Function Attrs: nounwind
define dso_local ptr @kor_json_quote(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8
  %4 = shl nsw i64 %3, 1
  %5 = add nsw i64 %4, 8
  %6 = tail call ptr @malloc(i64 noundef %5) #12
  %7 = icmp eq ptr %6, null
  br i1 %7, label %8, label %9

8:                                                ; preds = %1
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef nonnull @.kor.containers.str.8, i32 noundef 0) #13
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
  %15 = tail call ptr @kor_pool_alloc(i64 noundef 32) #13
  %16 = icmp eq ptr %15, null
  br i1 %16, label %17, label %19

17:                                               ; preds = %12
  tail call void @free(ptr noundef nonnull %6) #12
  %18 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str.7, i64 noundef 0) #12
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
define dso_local ptr @kor_str_adopt(ptr noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #0 {
  %4 = tail call ptr @kor_pool_alloc(i64 noundef 32) #13
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %8

6:                                                ; preds = %3
  tail call void @free(ptr noundef %0) #12
  %7 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str.7, i64 noundef 0) #12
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
define dso_local ptr @kor_int_to_str(i64 noundef %0) local_unnamed_addr #3 {
  %2 = alloca [24 x i8], align 16
  %3 = alloca [24 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14
  %4 = icmp slt i64 %0, 0
  %5 = icmp eq i64 %0, 0
  br i1 %5, label %8, label %6

6:                                                ; preds = %1
  %7 = tail call i64 @llvm.abs.i64(i64 %0, i1 false)
  br label %9

8:                                                ; preds = %1
  store i8 48, ptr %2, align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14
  br label %30

9:                                                ; preds = %6, %9
  %10 = phi i64 [ %16, %9 ], [ 0, %6 ]
  %11 = phi i64 [ %17, %9 ], [ %7, %6 ]
  %12 = urem i64 %11, 10
  %13 = trunc nuw nsw i64 %12 to i8
  %14 = or disjoint i8 %13, 48
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 %10
  store i8 %14, ptr %15, align 1
  %16 = add nuw nsw i64 %10, 1
  %17 = udiv i64 %11, 10
  %18 = icmp ult i64 %11, 10
  br i1 %18, label %19, label %9

19:                                               ; preds = %9
  %20 = trunc nuw i64 %16 to i32
  br i1 %4, label %21, label %25

21:                                               ; preds = %19
  %22 = and i64 %16, 4294967295
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 %22
  store i8 45, ptr %23, align 1
  %24 = add nuw nsw i32 %20, 1
  br label %25

25:                                               ; preds = %21, %19
  %26 = phi i32 [ %24, %21 ], [ %20, %19 ]
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14
  %27 = icmp sgt i32 %26, 0
  br i1 %27, label %30, label %28

28:                                               ; preds = %25
  %29 = sext i32 %26 to i64
  br label %76

30:                                               ; preds = %8, %25
  %31 = phi i32 [ 1, %8 ], [ %26, %25 ]
  %32 = zext nneg i32 %31 to i64
  %33 = zext nneg i32 %31 to i64
  %34 = getelementptr i8, ptr %2, i64 %32
  %35 = icmp samesign ult i32 %31, 8
  br i1 %35, label %74, label %36

36:                                               ; preds = %30
  %37 = icmp samesign ult i32 %31, 32
  br i1 %37, label %59, label %38

38:                                               ; preds = %36
  %39 = and i64 %33, 24
  %40 = and i64 %33, 2147483616
  br label %41

41:                                               ; preds = %41, %38
  %42 = phi i64 [ 0, %38 ], [ %53, %41 ]
  %43 = xor i64 %42, -1
  %44 = getelementptr i8, ptr %34, i64 %43
  %45 = getelementptr i8, ptr %44, i64 -15
  %46 = getelementptr i8, ptr %44, i64 -31
  %47 = load <16 x i8>, ptr %45, align 1
  %48 = load <16 x i8>, ptr %46, align 1
  %49 = shufflevector <16 x i8> %47, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %50 = shufflevector <16 x i8> %48, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %51 = getelementptr inbounds nuw i8, ptr %3, i64 %42
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 16
  store <16 x i8> %49, ptr %51, align 16
  store <16 x i8> %50, ptr %52, align 16
  %53 = add nuw i64 %42, 32
  %54 = icmp eq i64 %53, %40
  br i1 %54, label %55, label %41

55:                                               ; preds = %41
  %56 = icmp eq i64 %40, %33
  br i1 %56, label %76, label %57

57:                                               ; preds = %55
  %58 = icmp eq i64 %39, 0
  br i1 %58, label %74, label %59

59:                                               ; preds = %36, %57
  %60 = phi i64 [ %40, %57 ], [ 0, %36 ]
  %61 = and i64 %33, 2147483640
  br label %62

62:                                               ; preds = %62, %59
  %63 = phi i64 [ %60, %59 ], [ %70, %62 ]
  %64 = xor i64 %63, -1
  %65 = getelementptr i8, ptr %34, i64 %64
  %66 = getelementptr i8, ptr %65, i64 -7
  %67 = load <8 x i8>, ptr %66, align 1
  %68 = shufflevector <8 x i8> %67, <8 x i8> poison, <8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %69 = getelementptr inbounds nuw i8, ptr %3, i64 %63
  store <8 x i8> %68, ptr %69, align 8
  %70 = add nuw i64 %63, 8
  %71 = icmp eq i64 %70, %61
  br i1 %71, label %72, label %62

72:                                               ; preds = %62
  %73 = icmp eq i64 %61, %33
  br i1 %73, label %76, label %74

74:                                               ; preds = %30, %57, %72
  %75 = phi i64 [ 0, %30 ], [ %40, %57 ], [ %61, %72 ]
  br label %79

76:                                               ; preds = %79, %55, %72, %28
  %77 = phi i64 [ %29, %28 ], [ %32, %55 ], [ %32, %72 ], [ %32, %79 ]
  %78 = call ptr @kor_str_new(ptr noundef nonnull %3, i64 noundef %77) #12
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14
  ret ptr %78

79:                                               ; preds = %74, %79
  %80 = phi i64 [ %85, %79 ], [ %75, %74 ]
  %81 = xor i64 %80, -1
  %82 = getelementptr i8, ptr %34, i64 %81
  %83 = load i8, ptr %82, align 1
  %84 = getelementptr inbounds nuw i8, ptr %3, i64 %80
  store i8 %83, ptr %84, align 1
  %85 = add nuw nsw i64 %80, 1
  %86 = icmp eq i64 %85, %33
  br i1 %86, label %76, label %79
}

; Function Attrs: nounwind
define dso_local ptr @kor_str_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 {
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
  %22 = tail call ptr @malloc(i64 noundef %21) #12
  %23 = icmp eq ptr %22, null
  br i1 %23, label %24, label %25

24:                                               ; preds = %19
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef %2, i32 noundef %3) #13
  br label %25

25:                                               ; preds = %19, %24
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %27 = load i64, ptr %26, align 8
  %28 = icmp sgt i64 %27, 0
  br i1 %28, label %29, label %34

29:                                               ; preds = %25
  %30 = load ptr, ptr %1, align 8
  %31 = load i8, ptr %30, align 1
  %32 = zext i8 %31 to i64
  %33 = shl nuw nsw i64 %32, 32
  br label %34

34:                                               ; preds = %25, %29
  %35 = phi i64 [ %33, %29 ], [ 0, %25 ]
  %36 = load i64, ptr %10, align 8
  %37 = icmp sgt i64 %36, 0
  br i1 %37, label %38, label %59

38:                                               ; preds = %34
  %39 = load ptr, ptr %0, align 8
  %40 = load i64, ptr %39, align 8
  %41 = inttoptr i64 %40 to ptr
  %42 = icmp eq i64 %40, 0
  br i1 %42, label %55, label %43

43:                                               ; preds = %38
  %44 = getelementptr inbounds nuw i8, ptr %41, i64 8
  %45 = load i64, ptr %44, align 8
  %46 = icmp eq i64 %45, 4
  br i1 %46, label %47, label %51

47:                                               ; preds = %43
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #14
  store i32 0, ptr %5, align 4
  %48 = load ptr, ptr %41, align 8
  %49 = call ptr @memcpy(ptr noundef nonnull %5, ptr noundef %48, i64 noundef 4) #12
  %50 = call ptr @memcpy(ptr noundef %22, ptr noundef nonnull %5, i64 noundef 4) #12
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #14
  br label %55

51:                                               ; preds = %43
  %52 = load ptr, ptr %41, align 8
  %53 = tail call ptr @memcpy(ptr noundef %22, ptr noundef %52, i64 noundef %45) #12
  %54 = load i64, ptr %44, align 8
  br label %55

55:                                               ; preds = %47, %51, %38
  %56 = phi i64 [ 0, %38 ], [ %54, %51 ], [ 4, %47 ]
  %57 = load i64, ptr %10, align 8
  %58 = icmp sgt i64 %57, 1
  br i1 %58, label %71, label %59

59:                                               ; preds = %106, %34, %55
  %60 = getelementptr inbounds i8, ptr %22, i64 %20
  store i8 0, ptr %60, align 1
  %61 = call ptr @kor_pool_alloc(i64 noundef 32) #13
  %62 = icmp eq ptr %61, null
  br i1 %62, label %63, label %65

63:                                               ; preds = %59
  call void @free(ptr noundef nonnull %22) #12
  %64 = call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str.7, i64 noundef 0) #12
  br label %69

65:                                               ; preds = %59
  store ptr %22, ptr %61, align 8
  %66 = getelementptr inbounds nuw i8, ptr %61, i64 8
  store i64 %20, ptr %66, align 8
  %67 = getelementptr inbounds nuw i8, ptr %61, i64 16
  store i64 %21, ptr %67, align 8
  %68 = getelementptr inbounds nuw i8, ptr %61, i64 24
  store i64 1, ptr %68, align 8
  br label %69

69:                                               ; preds = %63, %65
  %70 = phi ptr [ %64, %63 ], [ %61, %65 ]
  ret ptr %70

71:                                               ; preds = %55, %106
  %72 = phi i64 [ %108, %106 ], [ 1, %55 ]
  %73 = phi i64 [ %107, %106 ], [ %56, %55 ]
  %74 = load ptr, ptr %0, align 8
  %75 = getelementptr inbounds nuw i64, ptr %74, i64 %72
  %76 = load i64, ptr %75, align 8
  %77 = inttoptr i64 %76 to ptr
  %78 = load i64, ptr %26, align 8
  %79 = icmp eq i64 %78, 1
  br i1 %79, label %80, label %93

80:                                               ; preds = %71
  %81 = getelementptr inbounds nuw i8, ptr %77, i64 8
  %82 = load i64, ptr %81, align 8
  %83 = icmp eq i64 %82, 4
  br i1 %83, label %84, label %93

84:                                               ; preds = %80
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #14
  store i32 0, ptr %6, align 4
  %85 = load ptr, ptr %77, align 8
  %86 = call ptr @memcpy(ptr noundef nonnull %6, ptr noundef %85, i64 noundef 4) #12
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #14
  %87 = load i32, ptr %6, align 4
  %88 = zext i32 %87 to i64
  %89 = or disjoint i64 %35, %88
  store i64 %89, ptr %7, align 8
  %90 = getelementptr inbounds i8, ptr %22, i64 %73
  %91 = call ptr @memcpy(ptr noundef %90, ptr noundef nonnull %7, i64 noundef 8) #12
  %92 = add nsw i64 %73, 5
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #14
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #14
  br label %106

93:                                               ; preds = %80, %71
  %94 = getelementptr inbounds i8, ptr %22, i64 %73
  %95 = load ptr, ptr %1, align 8
  %96 = call ptr @memcpy(ptr noundef %94, ptr noundef %95, i64 noundef %78) #12
  %97 = load i64, ptr %26, align 8
  %98 = add nsw i64 %97, %73
  %99 = getelementptr inbounds i8, ptr %22, i64 %98
  %100 = load ptr, ptr %77, align 8
  %101 = getelementptr inbounds nuw i8, ptr %77, i64 8
  %102 = load i64, ptr %101, align 8
  %103 = call ptr @memcpy(ptr noundef %99, ptr noundef %100, i64 noundef %102) #12
  %104 = load i64, ptr %101, align 8
  %105 = add nsw i64 %104, %98
  br label %106

106:                                              ; preds = %93, %84
  %107 = phi i64 [ %92, %84 ], [ %105, %93 ]
  %108 = add nuw nsw i64 %72, 1
  %109 = load i64, ptr %10, align 8
  %110 = icmp slt i64 %108, %109
  br i1 %110, label %71, label %59
}

; Function Attrs: alwaysinline nounwind
define dso_local ptr @kor_str_repeat(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #3 {
  %5 = tail call i64 @llvm.smax.i64(i64 %1, i64 0)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i64, ptr %6, align 8
  %8 = mul nsw i64 %7, %5
  %9 = add i64 %8, 1
  %10 = tail call ptr @malloc(i64 noundef %9) #12
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %4
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef %2, i32 noundef %3) #13
  br label %13

13:                                               ; preds = %4, %12
  %14 = icmp sgt i64 %1, 0
  br i1 %14, label %26, label %15

15:                                               ; preds = %26, %13
  %16 = tail call ptr @kor_pool_alloc(i64 noundef 32) #13
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %20

18:                                               ; preds = %15
  tail call void @free(ptr noundef %10) #12
  %19 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str.7, i64 noundef 0) #12
  br label %24

20:                                               ; preds = %15
  store ptr %10, ptr %16, align 8
  %21 = getelementptr inbounds nuw i8, ptr %16, i64 8
  store i64 %8, ptr %21, align 8
  %22 = getelementptr inbounds nuw i8, ptr %16, i64 16
  store i64 %8, ptr %22, align 8
  %23 = getelementptr inbounds nuw i8, ptr %16, i64 24
  store i64 1, ptr %23, align 8
  br label %24

24:                                               ; preds = %18, %20
  %25 = phi ptr [ %19, %18 ], [ %16, %20 ]
  ret ptr %25

26:                                               ; preds = %13, %26
  %27 = phi i64 [ %33, %26 ], [ 0, %13 ]
  %28 = load i64, ptr %6, align 8
  %29 = mul nsw i64 %28, %27
  %30 = getelementptr inbounds i8, ptr %10, i64 %29
  %31 = load ptr, ptr %0, align 8
  %32 = tail call ptr @memcpy(ptr noundef %30, ptr noundef %31, i64 noundef %28) #12
  %33 = add nuw nsw i64 %27, 1
  %34 = icmp eq i64 %33, %1
  br i1 %34, label %15, label %26
}

; Function Attrs: nounwind
define dso_local ptr @kor_str_split(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readnone captures(none) %2, i32 noundef %3) local_unnamed_addr #0 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %8 = load i64, ptr %7, align 8
  %9 = tail call i64 @llvm.smax.i64(i64 %8, i64 1)
  %10 = sdiv i64 %6, %9
  %11 = add nsw i64 %10, 1
  %12 = tail call ptr @malloc(i64 noundef 48) #12
  %13 = icmp eq ptr %12, null
  br i1 %13, label %14, label %15

14:                                               ; preds = %4
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef nonnull @.kor.containers.str, i32 noundef 0) #13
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
  %24 = tail call ptr @malloc(i64 noundef %23) #12
  %25 = icmp eq ptr %24, null
  br i1 %25, label %26, label %27

26:                                               ; preds = %22
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef nonnull @.kor.containers.str, i32 noundef 0) #13
  br label %27

27:                                               ; preds = %26, %22
  store ptr %24, ptr %12, align 8
  store i64 %11, ptr %17, align 8
  br label %28

28:                                               ; preds = %15, %27
  %29 = load i64, ptr %7, align 8
  switch i64 %29, label %33 [
    i64 0, label %36
    i64 1, label %30
  ]

30:                                               ; preds = %28
  %31 = load i64, ptr %5, align 8
  %32 = icmp sgt i64 %31, 0
  br i1 %32, label %46, label %70

33:                                               ; preds = %28
  %34 = load i64, ptr %5, align 8
  %35 = icmp sgt i64 %29, %34
  br i1 %35, label %103, label %77

36:                                               ; preds = %28
  tail call void @kor_str_release(ptr noundef nonnull %12) #12
  %37 = tail call ptr @malloc(i64 noundef 48) #12
  %38 = icmp eq ptr %37, null
  br i1 %38, label %39, label %40

39:                                               ; preds = %36
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef nonnull @.kor.containers.str, i32 noundef 0) #13
  br label %40

40:                                               ; preds = %36, %39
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
  br label %110

46:                                               ; preds = %30, %59
  %47 = phi i64 [ %68, %59 ], [ %31, %30 ]
  %48 = phi i64 [ %67, %59 ], [ 0, %30 ]
  %49 = load ptr, ptr %0, align 8
  %50 = getelementptr inbounds i8, ptr %49, i64 %48
  %51 = load ptr, ptr %1, align 8
  %52 = load i8, ptr %51, align 1
  %53 = sext i8 %52 to i32
  %54 = sub nsw i64 %47, %48
  %55 = tail call ptr @memchr(ptr noundef %50, i32 noundef %53, i64 noundef %54) #12
  %56 = icmp eq ptr %55, null
  br i1 %56, label %57, label %59

57:                                               ; preds = %46
  %58 = load i64, ptr %5, align 8
  br label %70

59:                                               ; preds = %46
  %60 = load ptr, ptr %0, align 8
  %61 = ptrtoint ptr %55 to i64
  %62 = ptrtoint ptr %60 to i64
  %63 = sub i64 %61, %62
  %64 = getelementptr inbounds i8, ptr %60, i64 %48
  %65 = sub nsw i64 %63, %48
  %66 = tail call ptr @kor_str_new(ptr noundef %64, i64 noundef %65) #12
  tail call fastcc void @kor_list_push_owned(ptr noundef nonnull %12, ptr noundef %66) #13
  %67 = add nsw i64 %63, 1
  %68 = load i64, ptr %5, align 8
  %69 = icmp slt i64 %67, %68
  br i1 %69, label %46, label %70

70:                                               ; preds = %59, %57, %30
  %71 = phi i64 [ %31, %30 ], [ %58, %57 ], [ %68, %59 ]
  %72 = phi i64 [ 0, %30 ], [ %48, %57 ], [ %67, %59 ]
  %73 = load ptr, ptr %0, align 8
  %74 = getelementptr inbounds i8, ptr %73, i64 %72
  %75 = sub nsw i64 %71, %72
  %76 = tail call ptr @kor_str_new(ptr noundef %74, i64 noundef %75) #12
  tail call fastcc void @kor_list_push_owned(ptr noundef nonnull %12, ptr noundef %76) #13
  br label %110

77:                                               ; preds = %33, %96
  %78 = phi i64 [ %97, %96 ], [ %29, %33 ]
  %79 = phi i64 [ %99, %96 ], [ 0, %33 ]
  %80 = phi i64 [ %98, %96 ], [ 0, %33 ]
  %81 = load ptr, ptr %0, align 8
  %82 = getelementptr inbounds i8, ptr %81, i64 %80
  %83 = load ptr, ptr %1, align 8
  %84 = tail call i32 @memcmp(ptr noundef %82, ptr noundef %83, i64 noundef %78) #12
  %85 = icmp eq i32 %84, 0
  br i1 %85, label %86, label %93

86:                                               ; preds = %77
  %87 = load ptr, ptr %0, align 8
  %88 = getelementptr inbounds i8, ptr %87, i64 %79
  %89 = sub nsw i64 %80, %79
  %90 = tail call ptr @kor_str_new(ptr noundef %88, i64 noundef %89) #12
  tail call fastcc void @kor_list_push_owned(ptr noundef nonnull %12, ptr noundef %90) #13
  %91 = load i64, ptr %7, align 8
  %92 = add nsw i64 %91, %80
  br label %96

93:                                               ; preds = %77
  %94 = add nsw i64 %80, 1
  %95 = load i64, ptr %7, align 8
  br label %96

96:                                               ; preds = %93, %86
  %97 = phi i64 [ %91, %86 ], [ %95, %93 ]
  %98 = phi i64 [ %92, %86 ], [ %94, %93 ]
  %99 = phi i64 [ %92, %86 ], [ %79, %93 ]
  %100 = add nsw i64 %97, %98
  %101 = load i64, ptr %5, align 8
  %102 = icmp sgt i64 %100, %101
  br i1 %102, label %103, label %77

103:                                              ; preds = %96, %33
  %104 = phi i64 [ 0, %33 ], [ %99, %96 ]
  %105 = phi i64 [ %34, %33 ], [ %101, %96 ]
  %106 = load ptr, ptr %0, align 8
  %107 = getelementptr inbounds i8, ptr %106, i64 %104
  %108 = sub nsw i64 %105, %104
  %109 = tail call ptr @kor_str_new(ptr noundef %107, i64 noundef %108) #12
  tail call fastcc void @kor_list_push_owned(ptr noundef nonnull %12, ptr noundef %109) #13
  br label %110

110:                                              ; preds = %70, %103, %40
  %111 = phi ptr [ %37, %40 ], [ %12, %103 ], [ %12, %70 ]
  ret ptr %111
}


; Function Attrs: nounwind
define internal fastcc void @kor_list_push_owned(ptr noundef captures(none) %0, ptr noundef %1) unnamed_addr #0 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %6 = load i64, ptr %5, align 8
  %7 = icmp eq i64 %4, %6
  br i1 %7, label %10, label %8

8:                                                ; preds = %2
  %9 = load ptr, ptr %0, align 8
  br label %32

10:                                               ; preds = %2
  %11 = icmp eq i64 %4, 0
  %12 = select i1 %11, i64 4, i64 %4
  br label %13

13:                                               ; preds = %13, %10
  %14 = phi i64 [ %12, %10 ], [ %16, %13 ]
  %15 = icmp sgt i64 %14, %4
  %16 = shl nsw i64 %14, 1
  br i1 %15, label %17, label %13

17:                                               ; preds = %13
  %18 = shl i64 %14, 3
  %19 = tail call ptr @malloc(i64 noundef %18) #12
  %20 = icmp eq ptr %19, null
  br i1 %20, label %21, label %22

21:                                               ; preds = %17
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef nonnull @.kor.containers.str.8, i32 noundef 0) #13
  br label %22

22:                                               ; preds = %21, %17
  %23 = load ptr, ptr %0, align 8
  %24 = icmp eq ptr %23, null
  br i1 %24, label %30, label %25

25:                                               ; preds = %22
  %26 = load i64, ptr %3, align 8
  %27 = shl i64 %26, 3
  %28 = tail call ptr @memcpy(ptr noundef %19, ptr noundef nonnull %23, i64 noundef %27) #12
  %29 = load ptr, ptr %0, align 8
  tail call void @free(ptr noundef %29) #12
  br label %30

30:                                               ; preds = %22, %25
  store ptr %19, ptr %0, align 8
  store i64 %14, ptr %5, align 8
  %31 = load i64, ptr %3, align 8
  br label %32

32:                                               ; preds = %8, %30
  %33 = phi i64 [ %4, %8 ], [ %31, %30 ]
  %34 = phi ptr [ %9, %8 ], [ %19, %30 ]
  %35 = ptrtoint ptr %1 to i64
  %36 = getelementptr inbounds i64, ptr %34, i64 %33
  store i64 %35, ptr %36, align 8
  %37 = load i64, ptr %3, align 8
  %38 = add nsw i64 %37, 1
  store i64 %38, ptr %3, align 8
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %40 = load i64, ptr %39, align 8
  %41 = icmp eq i64 %40, 2
  br i1 %41, label %42, label %48

42:                                               ; preds = %32
  %43 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %44 = load i64, ptr %43, align 8
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %46 = load i64, ptr %45, align 8
  %47 = add nsw i64 %46, %44
  store i64 %47, ptr %45, align 8
  br label %48

48:                                               ; preds = %42, %32
  ret void
}


; Function Attrs: alwaysinline nounwind
define dso_local i64 @kor_str_find_from(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) local_unnamed_addr #3 {
  %4 = load ptr, ptr %0, align 8
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = load ptr, ptr %1, align 8
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %9 = load i64, ptr %8, align 8
  %10 = tail call i64 @llvm.smax.i64(i64 %2, i64 0)
  %11 = icmp eq i64 %9, 0
  %12 = icmp sgt i64 %10, %6
  br i1 %11, label %13, label %15

13:                                               ; preds = %3
  %14 = select i1 %12, i64 -1, i64 %10
  br label %40

15:                                               ; preds = %3
  %16 = sub nsw i64 %6, %10
  %17 = icmp sgt i64 %9, %16
  %18 = select i1 %12, i1 true, i1 %17
  br i1 %18, label %40, label %19

19:                                               ; preds = %15
  %20 = sub nsw i64 %6, %9
  %21 = load i8, ptr %7, align 1
  %22 = zext i8 %21 to i32
  %23 = add nuw i64 %20, 1
  %24 = ptrtoint ptr %4 to i64
  br label %25

25:                                               ; preds = %37, %19
  %26 = phi i64 [ %10, %19 ], [ %38, %37 ]
  %27 = getelementptr inbounds i8, ptr %4, i64 %26
  %28 = sub i64 %23, %26
  %29 = tail call ptr @memchr(ptr noundef %27, i32 noundef %22, i64 noundef %28) #12
  %30 = icmp eq ptr %29, null
  br i1 %30, label %40, label %31

31:                                               ; preds = %25
  %32 = ptrtoint ptr %29 to i64
  %33 = sub i64 %32, %24
  %34 = getelementptr inbounds i8, ptr %4, i64 %33
  %35 = tail call i32 @memcmp(ptr noundef %34, ptr noundef nonnull %7, i64 noundef %9) #12
  %36 = icmp eq i32 %35, 0
  br i1 %36, label %40, label %37

37:                                               ; preds = %31
  %38 = add nsw i64 %33, 1
  %39 = icmp slt i64 %33, %20
  br i1 %39, label %25, label %40

40:                                               ; preds = %25, %31, %37, %13, %15
  %41 = phi i64 [ %14, %13 ], [ -1, %15 ], [ %33, %31 ], [ -1, %25 ], [ -1, %37 ]
  ret i64 %41
}

; Function Attrs: nounwind
define dso_local ptr @kor_str_lower(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 {
  %2 = load ptr, ptr %0, align 8
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8
  %5 = tail call ptr @kor_str_new(ptr noundef %2, i64 noundef %4) #12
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
define dso_local ptr @kor_str_trim(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 {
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
  %27 = tail call ptr @kor_str_new(ptr noundef %25, i64 noundef %26) #12
  ret ptr %27
}

; Function Attrs: nounwind
define dso_local ptr @kor_file_read(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = load ptr, ptr %0, align 8
  %5 = tail call ptr @fopen(ptr noundef %4, ptr noundef nonnull @.kor.containers.str.9) #12
  %6 = icmp eq ptr %5, null
  br i1 %6, label %7, label %12

7:                                                ; preds = %3
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.10, ptr noundef %1, i32 noundef %2) #13
  %8 = load i32, ptr @kor_err_flag, align 4
  %9 = icmp eq i32 %8, 0
  br i1 %9, label %12, label %10

10:                                               ; preds = %7
  %11 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str.7, i64 noundef 0) #12
  br label %42

12:                                               ; preds = %7, %3
  %13 = tail call ptr @malloc(i64 noundef 4097) #12
  %14 = icmp eq ptr %13, null
  br i1 %14, label %15, label %16

15:                                               ; preds = %12
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef %1, i32 noundef %2) #13
  br label %16

16:                                               ; preds = %12, %15
  br label %17

17:                                               ; preds = %16, %30
  %18 = phi ptr [ %31, %30 ], [ %13, %16 ]
  %19 = phi i64 [ %37, %30 ], [ 0, %16 ]
  %20 = phi i64 [ %32, %30 ], [ 4096, %16 ]
  %21 = icmp eq i64 %19, %20
  br i1 %21, label %22, label %30

22:                                               ; preds = %17
  %23 = shl nsw i64 %19, 1
  %24 = or disjoint i64 %23, 1
  %25 = tail call ptr @malloc(i64 noundef %24) #12
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %22
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef %1, i32 noundef %2) #13
  br label %28

28:                                               ; preds = %22, %27
  %29 = tail call ptr @memcpy(ptr noundef %25, ptr noundef %18, i64 noundef %19) #12
  tail call void @free(ptr noundef %18) #12
  br label %30

30:                                               ; preds = %28, %17
  %31 = phi ptr [ %25, %28 ], [ %18, %17 ]
  %32 = phi i64 [ %23, %28 ], [ %20, %17 ]
  %33 = getelementptr inbounds i8, ptr %31, i64 %19
  %34 = sub nsw i64 %32, %19
  %35 = tail call i64 @fread(ptr noundef %33, i64 noundef 1, i64 noundef %34, ptr noundef %5) #12
  %36 = icmp eq i64 %35, 0
  %37 = add nsw i64 %35, %19
  br i1 %36, label %38, label %17

38:                                               ; preds = %30
  %39 = tail call i32 @fclose(ptr noundef %5) #12
  %40 = getelementptr inbounds i8, ptr %31, i64 %37
  store i8 0, ptr %40, align 1
  %41 = tail call ptr @kor_str_new(ptr noundef %31, i64 noundef %37) #12
  tail call void @free(ptr noundef %31) #12
  br label %42

42:                                               ; preds = %38, %10
  %43 = phi ptr [ %11, %10 ], [ %41, %38 ]
  ret ptr %43
}




; Function Attrs: nounwind
define dso_local void @kor_file_write(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, ptr noundef %3, i32 noundef %4) local_unnamed_addr #0 {
  %6 = load ptr, ptr %0, align 8
  %7 = icmp eq i64 %2, 0
  %8 = select i1 %7, ptr @.kor.containers.str.12, ptr @.kor.containers.str.11
  %9 = tail call ptr @fopen(ptr noundef %6, ptr noundef nonnull %8) #12
  %10 = icmp eq ptr %9, null
  br i1 %10, label %11, label %14

11:                                               ; preds = %5
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.13, ptr noundef %3, i32 noundef %4) #13
  %12 = load i32, ptr @kor_err_flag, align 4
  %13 = icmp eq i32 %12, 0
  br i1 %13, label %14, label %25

14:                                               ; preds = %11, %5
  %15 = load ptr, ptr %1, align 8
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %17 = load i64, ptr %16, align 8
  %18 = tail call i64 @fwrite(ptr noundef %15, i64 noundef 1, i64 noundef %17, ptr noundef %9) #12
  %19 = tail call i32 @fclose(ptr noundef %9) #12
  %20 = load i64, ptr %16, align 8
  %21 = icmp ne i64 %18, %20
  %22 = icmp ne i32 %19, 0
  %23 = select i1 %21, i1 true, i1 %22
  br i1 %23, label %24, label %25

24:                                               ; preds = %14
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.14, ptr noundef %3, i32 noundef %4) #13
  br label %25

25:                                               ; preds = %24, %14, %11
  ret void
}


; Function Attrs: nounwind
define dso_local i64 @kor_file_size(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = alloca [4096 x i8], align 16
  %5 = load ptr, ptr %0, align 8
  %6 = tail call ptr @fopen(ptr noundef %5, ptr noundef nonnull @.kor.containers.str.9) #12
  %7 = icmp eq ptr %6, null
  br i1 %7, label %8, label %11

8:                                                ; preds = %3
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.10, ptr noundef %1, i32 noundef %2) #13
  %9 = load i32, ptr @kor_err_flag, align 4
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %11, label %19

11:                                               ; preds = %8, %3
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #14
  br label %12

12:                                               ; preds = %12, %11
  %13 = phi i64 [ 0, %11 ], [ %16, %12 ]
  %14 = call i64 @fread(ptr noundef nonnull %4, i64 noundef 1, i64 noundef 4096, ptr noundef %6) #12
  %15 = icmp eq i64 %14, 0
  %16 = add nsw i64 %14, %13
  br i1 %15, label %17, label %12

17:                                               ; preds = %12
  %18 = call i32 @fclose(ptr noundef %6) #12
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #14
  br label %19

19:                                               ; preds = %8, %17
  %20 = phi i64 [ %16, %17 ], [ 0, %8 ]
  ret i64 %20
}

; Function Attrs: nounwind
define dso_local range(i64 0, 2) i64 @kor_file_remove(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 {
  %2 = load ptr, ptr %0, align 8
  %3 = tail call i32 @remove(ptr noundef %2) #12
  %4 = icmp eq i32 %3, 0
  %5 = zext i1 %4 to i64
  ret i64 %5
}


; Function Attrs: nounwind
define dso_local range(i64 0, 2) i64 @kor_file_rename(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 {
  %3 = load ptr, ptr %0, align 8
  %4 = load ptr, ptr %1, align 8
  %5 = tail call i32 @rename(ptr noundef %3, ptr noundef %4) #12
  %6 = icmp eq i32 %5, 0
  %7 = zext i1 %6 to i64
  ret i64 %7
}


; Function Attrs: nounwind
define dso_local ptr @kor_file_read_lines(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = load ptr, ptr %0, align 8
  %5 = tail call ptr @fopen(ptr noundef %4, ptr noundef nonnull @.kor.containers.str.9) #12
  %6 = icmp eq ptr %5, null
  br i1 %6, label %7, label %12

7:                                                ; preds = %3
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.10, ptr noundef %1, i32 noundef %2) #13
  %8 = load i32, ptr @kor_err_flag, align 4
  %9 = icmp eq i32 %8, 0
  br i1 %9, label %12, label %10

10:                                               ; preds = %7
  %11 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str.7, i64 noundef 0) #12
  br label %170

12:                                               ; preds = %7, %3
  %13 = tail call ptr @malloc(i64 noundef 4097) #12
  %14 = icmp eq ptr %13, null
  br i1 %14, label %15, label %16

15:                                               ; preds = %12
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef %1, i32 noundef %2) #13
  br label %16

16:                                               ; preds = %12, %15
  br label %17

17:                                               ; preds = %16, %30
  %18 = phi ptr [ %31, %30 ], [ %13, %16 ]
  %19 = phi i64 [ %37, %30 ], [ 0, %16 ]
  %20 = phi i64 [ %32, %30 ], [ 4096, %16 ]
  %21 = icmp eq i64 %19, %20
  br i1 %21, label %22, label %30

22:                                               ; preds = %17
  %23 = shl nsw i64 %19, 1
  %24 = or disjoint i64 %23, 1
  %25 = tail call ptr @malloc(i64 noundef %24) #12
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %22
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef %1, i32 noundef %2) #13
  br label %28

28:                                               ; preds = %22, %27
  %29 = tail call ptr @memcpy(ptr noundef %25, ptr noundef %18, i64 noundef %19) #12
  tail call void @free(ptr noundef %18) #12
  br label %30

30:                                               ; preds = %28, %17
  %31 = phi ptr [ %25, %28 ], [ %18, %17 ]
  %32 = phi i64 [ %23, %28 ], [ %20, %17 ]
  %33 = getelementptr inbounds i8, ptr %31, i64 %19
  %34 = sub nsw i64 %32, %19
  %35 = tail call i64 @fread(ptr noundef %33, i64 noundef 1, i64 noundef %34, ptr noundef %5) #12
  %36 = icmp eq i64 %35, 0
  %37 = add i64 %35, %19
  br i1 %36, label %38, label %17

38:                                               ; preds = %30
  %39 = tail call i32 @fclose(ptr noundef %5) #12
  %40 = tail call ptr @malloc(i64 noundef 48) #12
  %41 = icmp eq ptr %40, null
  br i1 %41, label %42, label %43

42:                                               ; preds = %38
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef nonnull @.kor.containers.str, i32 noundef 0) #13
  br label %43

43:                                               ; preds = %38, %42
  store ptr null, ptr %40, align 8
  %44 = getelementptr inbounds nuw i8, ptr %40, i64 8
  store i64 0, ptr %44, align 8
  %45 = getelementptr inbounds nuw i8, ptr %40, i64 16
  store i64 0, ptr %45, align 8
  %46 = getelementptr inbounds nuw i8, ptr %40, i64 24
  store i64 1, ptr %46, align 8
  %47 = getelementptr inbounds nuw i8, ptr %40, i64 32
  store i64 2, ptr %47, align 8
  %48 = getelementptr inbounds nuw i8, ptr %40, i64 40
  store i64 0, ptr %48, align 8
  %49 = icmp sgt i64 %37, 0
  br i1 %49, label %53, label %50

50:                                               ; preds = %118, %43
  %51 = phi i64 [ 0, %43 ], [ %120, %118 ]
  %52 = icmp slt i64 %51, %37
  br i1 %52, label %122, label %169

53:                                               ; preds = %43, %118
  %54 = phi i64 [ %119, %118 ], [ 0, %43 ]
  %55 = phi i64 [ %120, %118 ], [ 0, %43 ]
  %56 = getelementptr inbounds nuw i8, ptr %31, i64 %54
  %57 = load i8, ptr %56, align 1
  %58 = icmp eq i8 %57, 10
  br i1 %58, label %61, label %59

59:                                               ; preds = %53
  %60 = add nuw nsw i64 %54, 1
  br label %118

61:                                               ; preds = %53
  %62 = icmp sgt i64 %54, %55
  br i1 %62, label %63, label %69

63:                                               ; preds = %61
  %64 = add nsw i64 %54, -1
  %65 = getelementptr inbounds i8, ptr %31, i64 %64
  %66 = load i8, ptr %65, align 1
  %67 = icmp eq i8 %66, 13
  %68 = select i1 %67, i64 %64, i64 %54
  br label %69

69:                                               ; preds = %63, %61
  %70 = phi i64 [ %54, %61 ], [ %68, %63 ]
  %71 = getelementptr inbounds i8, ptr %31, i64 %55
  %72 = sub nsw i64 %70, %55
  %73 = tail call ptr @kor_str_new(ptr noundef %71, i64 noundef %72) #12
  %74 = ptrtoint ptr %73 to i64
  %75 = load i64, ptr %44, align 8
  %76 = load i64, ptr %45, align 8
  %77 = icmp eq i64 %75, %76
  br i1 %77, label %78, label %99

78:                                               ; preds = %69
  %79 = icmp eq i64 %75, 0
  %80 = select i1 %79, i64 4, i64 %75
  br label %81

81:                                               ; preds = %81, %78
  %82 = phi i64 [ %80, %78 ], [ %84, %81 ]
  %83 = icmp sgt i64 %82, %75
  %84 = shl nsw i64 %82, 1
  br i1 %83, label %85, label %81

85:                                               ; preds = %81
  %86 = shl i64 %82, 3
  %87 = tail call ptr @malloc(i64 noundef %86) #12
  %88 = icmp eq ptr %87, null
  br i1 %88, label %89, label %90

89:                                               ; preds = %85
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef %1, i32 noundef %2) #13
  br label %90

90:                                               ; preds = %89, %85
  %91 = load ptr, ptr %40, align 8
  %92 = icmp eq ptr %91, null
  br i1 %92, label %98, label %93

93:                                               ; preds = %90
  %94 = load i64, ptr %44, align 8
  %95 = shl i64 %94, 3
  %96 = tail call ptr @memcpy(ptr noundef %87, ptr noundef nonnull %91, i64 noundef %95) #12
  %97 = load ptr, ptr %40, align 8
  tail call void @free(ptr noundef %97) #12
  br label %98

98:                                               ; preds = %90, %93
  store ptr %87, ptr %40, align 8
  store i64 %82, ptr %45, align 8
  br label %99

99:                                               ; preds = %98, %69
  %100 = load i64, ptr %47, align 8
  %101 = icmp eq i64 %100, 2
  br i1 %101, label %102, label %103

102:                                              ; preds = %99
  tail call void @kor_str_retain(ptr noundef %73) #12
  br label %103

103:                                              ; preds = %99, %102
  %104 = load ptr, ptr %40, align 8
  %105 = load i64, ptr %44, align 8
  %106 = getelementptr inbounds i64, ptr %104, i64 %105
  store i64 %74, ptr %106, align 8
  %107 = load i64, ptr %44, align 8
  %108 = add nsw i64 %107, 1
  store i64 %108, ptr %44, align 8
  %109 = load i64, ptr %47, align 8
  %110 = icmp eq i64 %109, 2
  br i1 %110, label %111, label %116

111:                                              ; preds = %103
  %112 = getelementptr inbounds nuw i8, ptr %73, i64 8
  %113 = load i64, ptr %112, align 8
  %114 = load i64, ptr %48, align 8
  %115 = add nsw i64 %114, %113
  store i64 %115, ptr %48, align 8
  br label %116

116:                                              ; preds = %103, %111
  tail call void @kor_str_release(ptr noundef %73) #12
  %117 = add nuw nsw i64 %54, 1
  br label %118

118:                                              ; preds = %59, %116
  %119 = phi i64 [ %60, %59 ], [ %117, %116 ]
  %120 = phi i64 [ %55, %59 ], [ %117, %116 ]
  %121 = icmp eq i64 %119, %37
  br i1 %121, label %50, label %53

122:                                              ; preds = %50
  %123 = getelementptr inbounds i8, ptr %31, i64 %51
  %124 = sub nsw i64 %37, %51
  %125 = tail call ptr @kor_str_new(ptr noundef %123, i64 noundef %124) #12
  %126 = ptrtoint ptr %125 to i64
  %127 = load i64, ptr %44, align 8
  %128 = load i64, ptr %45, align 8
  %129 = icmp eq i64 %127, %128
  br i1 %129, label %130, label %151

130:                                              ; preds = %122
  %131 = icmp eq i64 %127, 0
  %132 = select i1 %131, i64 4, i64 %127
  br label %133

133:                                              ; preds = %133, %130
  %134 = phi i64 [ %132, %130 ], [ %136, %133 ]
  %135 = icmp sgt i64 %134, %127
  %136 = shl nsw i64 %134, 1
  br i1 %135, label %137, label %133

137:                                              ; preds = %133
  %138 = shl i64 %134, 3
  %139 = tail call ptr @malloc(i64 noundef %138) #12
  %140 = icmp eq ptr %139, null
  br i1 %140, label %141, label %142

141:                                              ; preds = %137
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef %1, i32 noundef %2) #13
  br label %142

142:                                              ; preds = %141, %137
  %143 = load ptr, ptr %40, align 8
  %144 = icmp eq ptr %143, null
  br i1 %144, label %150, label %145

145:                                              ; preds = %142
  %146 = load i64, ptr %44, align 8
  %147 = shl i64 %146, 3
  %148 = tail call ptr @memcpy(ptr noundef %139, ptr noundef nonnull %143, i64 noundef %147) #12
  %149 = load ptr, ptr %40, align 8
  tail call void @free(ptr noundef %149) #12
  br label %150

150:                                              ; preds = %142, %145
  store ptr %139, ptr %40, align 8
  store i64 %134, ptr %45, align 8
  br label %151

151:                                              ; preds = %150, %122
  %152 = load i64, ptr %47, align 8
  %153 = icmp eq i64 %152, 2
  br i1 %153, label %154, label %155

154:                                              ; preds = %151
  tail call void @kor_str_retain(ptr noundef %125) #12
  br label %155

155:                                              ; preds = %151, %154
  %156 = load ptr, ptr %40, align 8
  %157 = load i64, ptr %44, align 8
  %158 = getelementptr inbounds i64, ptr %156, i64 %157
  store i64 %126, ptr %158, align 8
  %159 = load i64, ptr %44, align 8
  %160 = add nsw i64 %159, 1
  store i64 %160, ptr %44, align 8
  %161 = load i64, ptr %47, align 8
  %162 = icmp eq i64 %161, 2
  br i1 %162, label %163, label %168

163:                                              ; preds = %155
  %164 = getelementptr inbounds nuw i8, ptr %125, i64 8
  %165 = load i64, ptr %164, align 8
  %166 = load i64, ptr %48, align 8
  %167 = add nsw i64 %166, %165
  store i64 %167, ptr %48, align 8
  br label %168

168:                                              ; preds = %155, %163
  tail call void @kor_str_release(ptr noundef %125) #12
  br label %169

169:                                              ; preds = %168, %50
  tail call void @free(ptr noundef %31) #12
  br label %170

170:                                              ; preds = %169, %10
  %171 = phi ptr [ %11, %10 ], [ %40, %169 ]
  ret ptr %171
}

; Function Attrs: nounwind
define dso_local range(i64 0, 2) i64 @kor_file_exists(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 {
  %2 = load ptr, ptr %0, align 8
  %3 = tail call ptr @fopen(ptr noundef %2, ptr noundef nonnull @.kor.containers.str.9) #12
  %4 = icmp eq ptr %3, null
  br i1 %4, label %7, label %5

5:                                                ; preds = %1
  %6 = tail call i32 @fclose(ptr noundef nonnull %3) #12
  br label %7

7:                                                ; preds = %1, %5
  %8 = phi i64 [ 1, %5 ], [ 0, %1 ]
  ret i64 %8
}

; Function Attrs: nounwind
define dso_local void @kor_dict_print(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 {
  %2 = tail call ptr @kor_stdout() #12
  %3 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.15, ptr noundef %2) #12
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8
  %6 = icmp sgt i64 %5, 0
  br i1 %6, label %7, label %9

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 32
  br label %11

9:                                                ; preds = %37, %1
  %10 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.17, ptr noundef %2) #12
  ret void

11:                                               ; preds = %7, %37
  %12 = phi i64 [ %5, %7 ], [ %38, %37 ]
  %13 = phi i64 [ 0, %7 ], [ %40, %37 ]
  %14 = phi i64 [ 0, %7 ], [ %39, %37 ]
  %15 = load ptr, ptr %0, align 8
  %16 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %15, i64 %13
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 24
  %18 = load i64, ptr %17, align 8
  %19 = icmp eq i64 %18, 1
  br i1 %19, label %20, label %37

20:                                               ; preds = %11
  %21 = icmp sgt i64 %14, 0
  br i1 %21, label %22, label %25

22:                                               ; preds = %20
  %23 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.4, ptr noundef %2) #12
  %24 = load ptr, ptr %0, align 8
  br label %25

25:                                               ; preds = %22, %20
  %26 = phi ptr [ %24, %22 ], [ %15, %20 ]
  %27 = add nsw i64 %14, 1
  %28 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %26, i64 %13
  %29 = load ptr, ptr %28, align 8
  tail call void @kor_print_str(ptr noundef %29) #12
  %30 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.16, ptr noundef %2) #12
  %31 = load ptr, ptr %0, align 8
  %32 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %31, i64 %13
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 16
  %34 = load i64, ptr %33, align 8
  %35 = load i64, ptr %8, align 8
  tail call fastcc void @kor_print_word(i64 noundef %34, i64 noundef %35) #13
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
define dso_local ptr @kor_json_parse_native(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = tail call ptr @malloc(i64 noundef 40) #12
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef nonnull @.kor.containers.str, i32 noundef 0) #13
  br label %7

7:                                                ; preds = %3, %6
  store ptr null, ptr %4, align 8
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 8
  store i64 0, ptr %8, align 8
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 16
  store i64 0, ptr %9, align 8
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 24
  store i64 1, ptr %10, align 8
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 32
  store i64 2, ptr %11, align 8
  %12 = load ptr, ptr %0, align 8
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = load i64, ptr %13, align 8
  %15 = icmp sgt i64 %14, 0
  br i1 %15, label %16, label %124

16:                                               ; preds = %7, %22
  %17 = phi i64 [ %21, %22 ], [ 0, %7 ]
  %18 = getelementptr inbounds nuw i8, ptr %12, i64 %17
  %19 = load i8, ptr %18, align 1
  %20 = icmp eq i8 %19, 123
  %21 = add nuw nsw i64 %17, 1
  br i1 %20, label %24, label %22

22:                                               ; preds = %16
  %23 = icmp eq i64 %21, %14
  br i1 %23, label %124, label %16

24:                                               ; preds = %16
  %25 = icmp slt i64 %21, %14
  br i1 %25, label %26, label %124

26:                                               ; preds = %24, %33
  %27 = phi i64 [ %34, %33 ], [ %21, %24 ]
  %28 = getelementptr inbounds i8, ptr %12, i64 %27
  %29 = load i8, ptr %28, align 1
  switch i8 %29, label %124 [
    i8 32, label %30
    i8 44, label %30
    i8 10, label %30
    i8 13, label %30
    i8 9, label %30
    i8 34, label %35
  ]

30:                                               ; preds = %26, %26, %26, %26, %26
  %31 = add nsw i64 %27, 1
  %32 = icmp slt i64 %31, %14
  br i1 %32, label %33, label %124

33:                                               ; preds = %30, %119
  %34 = phi i64 [ %31, %30 ], [ %121, %119 ]
  br label %26

35:                                               ; preds = %26
  %36 = add nsw i64 %27, 1
  %37 = icmp slt i64 %36, %14
  br i1 %37, label %38, label %46

38:                                               ; preds = %35, %43
  %39 = phi i64 [ %44, %43 ], [ %36, %35 ]
  %40 = getelementptr inbounds i8, ptr %12, i64 %39
  %41 = load i8, ptr %40, align 1
  %42 = icmp eq i8 %41, 34
  br i1 %42, label %46, label %43

43:                                               ; preds = %38
  %44 = add nsw i64 %39, 1
  %45 = icmp slt i64 %44, %14
  br i1 %45, label %38, label %46

46:                                               ; preds = %38, %43, %35
  %47 = phi i64 [ %36, %35 ], [ %14, %43 ], [ %39, %38 ]
  %48 = phi i64 [ 0, %35 ], [ 0, %43 ], [ 1, %38 ]
  %49 = getelementptr inbounds i8, ptr %12, i64 %36
  %50 = sub nsw i64 %47, %36
  %51 = tail call ptr @kor_str_new(ptr noundef %49, i64 noundef %50) #12
  %52 = add nsw i64 %48, %47
  %53 = icmp slt i64 %52, %14
  br i1 %53, label %54, label %62

54:                                               ; preds = %46, %59
  %55 = phi i64 [ %60, %59 ], [ %52, %46 ]
  %56 = getelementptr inbounds i8, ptr %12, i64 %55
  %57 = load i8, ptr %56, align 1
  %58 = icmp eq i8 %57, 58
  br i1 %58, label %62, label %59

59:                                               ; preds = %54
  %60 = add nsw i64 %55, 1
  %61 = icmp slt i64 %60, %14
  br i1 %61, label %54, label %62

62:                                               ; preds = %54, %59, %46
  %63 = phi i64 [ %52, %46 ], [ %14, %59 ], [ %55, %54 ]
  %64 = add nsw i64 %63, 1
  %65 = icmp slt i64 %64, %14
  br i1 %65, label %66, label %92

66:                                               ; preds = %62, %71
  %67 = phi i64 [ %72, %71 ], [ %64, %62 ]
  %68 = phi i64 [ %67, %71 ], [ %63, %62 ]
  %69 = getelementptr inbounds i8, ptr %12, i64 %67
  %70 = load i8, ptr %69, align 1
  switch i8 %70, label %92 [
    i8 32, label %71
    i8 9, label %71
    i8 34, label %74
  ]

71:                                               ; preds = %66, %66
  %72 = add i64 %67, 1
  %73 = icmp eq i64 %72, %14
  br i1 %73, label %112, label %66

74:                                               ; preds = %66
  %75 = add nsw i64 %68, 2
  %76 = icmp slt i64 %75, %14
  br i1 %76, label %77, label %85

77:                                               ; preds = %74, %82
  %78 = phi i64 [ %83, %82 ], [ %75, %74 ]
  %79 = getelementptr inbounds i8, ptr %12, i64 %78
  %80 = load i8, ptr %79, align 1
  %81 = icmp eq i8 %80, 34
  br i1 %81, label %85, label %82

82:                                               ; preds = %77
  %83 = add nsw i64 %78, 1
  %84 = icmp slt i64 %83, %14
  br i1 %84, label %77, label %85

85:                                               ; preds = %77, %82, %74
  %86 = phi i64 [ %75, %74 ], [ %14, %82 ], [ %78, %77 ]
  %87 = phi i64 [ 0, %74 ], [ 0, %82 ], [ 1, %77 ]
  %88 = getelementptr inbounds i8, ptr %12, i64 %75
  %89 = sub nsw i64 %86, %75
  %90 = tail call ptr @kor_str_new(ptr noundef %88, i64 noundef %89) #12
  %91 = add nsw i64 %87, %86
  br label %119

92:                                               ; preds = %66, %62
  %93 = phi i64 [ %64, %62 ], [ %67, %66 ]
  %94 = icmp slt i64 %93, %14
  br i1 %94, label %95, label %112

95:                                               ; preds = %92, %99
  %96 = phi i64 [ %100, %99 ], [ %93, %92 ]
  %97 = getelementptr inbounds i8, ptr %12, i64 %96
  %98 = load i8, ptr %97, align 1
  switch i8 %98, label %99 [
    i8 44, label %102
    i8 125, label %102
  ]

99:                                               ; preds = %95
  %100 = add i64 %96, 1
  %101 = icmp eq i64 %100, %14
  br i1 %101, label %102, label %95

102:                                              ; preds = %99, %95, %95
  %103 = phi i64 [ %96, %95 ], [ %96, %95 ], [ %14, %99 ]
  %104 = icmp sgt i64 %103, %93
  br i1 %104, label %105, label %112

105:                                              ; preds = %102, %110
  %106 = phi i64 [ %107, %110 ], [ %103, %102 ]
  %107 = add nsw i64 %106, -1
  %108 = getelementptr inbounds i8, ptr %12, i64 %107
  %109 = load i8, ptr %108, align 1
  switch i8 %109, label %112 [
    i8 32, label %110
    i8 9, label %110
  ]

110:                                              ; preds = %105, %105
  %111 = icmp sgt i64 %107, %93
  br i1 %111, label %105, label %112

112:                                              ; preds = %71, %110, %105, %92, %102
  %113 = phi i64 [ %103, %102 ], [ %93, %92 ], [ %103, %110 ], [ %103, %105 ], [ %14, %71 ]
  %114 = phi i64 [ %93, %102 ], [ %93, %92 ], [ %93, %110 ], [ %93, %105 ], [ %14, %71 ]
  %115 = phi i64 [ %103, %102 ], [ %93, %92 ], [ %93, %110 ], [ %106, %105 ], [ %14, %71 ]
  %116 = getelementptr inbounds i8, ptr %12, i64 %114
  %117 = sub nsw i64 %115, %114
  %118 = tail call ptr @kor_str_new(ptr noundef %116, i64 noundef %117) #12
  br label %119

119:                                              ; preds = %112, %85
  %120 = phi ptr [ %90, %85 ], [ %118, %112 ]
  %121 = phi i64 [ %91, %85 ], [ %113, %112 ]
  %122 = ptrtoint ptr %120 to i64
  tail call void @kor_dict_set(ptr noundef nonnull %4, ptr noundef %51, i64 noundef %122, ptr noundef %1, i32 noundef %2) #13
  tail call void @kor_str_release(ptr noundef %51) #12
  tail call void @kor_str_release(ptr noundef %120) #12
  %123 = icmp slt i64 %121, %14
  br i1 %123, label %33, label %124

124:                                              ; preds = %22, %119, %26, %30, %7, %24
  ret ptr %4
}

; Function Attrs: nounwind
define dso_local ptr @kor_json_build_native(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = tail call ptr @malloc(i64 noundef 64) #12
  %5 = icmp eq ptr %4, null
  br i1 %5, label %6, label %7

6:                                                ; preds = %3
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef %1, i32 noundef %2) #13
  br label %7

7:                                                ; preds = %3, %6
  store i8 123, ptr %4, align 1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i64, ptr %8, align 8
  %10 = icmp sgt i64 %9, 0
  br i1 %10, label %27, label %11

11:                                               ; preds = %129, %7
  %12 = phi i64 [ 1, %7 ], [ %131, %129 ]
  %13 = phi ptr [ %4, %7 ], [ %133, %129 ]
  %14 = phi i64 [ 64, %7 ], [ %134, %129 ]
  %15 = getelementptr inbounds i8, ptr %13, i64 %12
  store i8 125, ptr %15, align 1
  %16 = tail call ptr @kor_pool_alloc(i64 noundef 32) #13
  %17 = icmp eq ptr %16, null
  br i1 %17, label %18, label %20

18:                                               ; preds = %11
  tail call void @free(ptr noundef nonnull %13) #12
  %19 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str.7, i64 noundef 0) #12
  br label %25

20:                                               ; preds = %11
  %21 = add nsw i64 %12, 1
  store ptr %13, ptr %16, align 8
  %22 = getelementptr inbounds nuw i8, ptr %16, i64 8
  store i64 %21, ptr %22, align 8
  %23 = getelementptr inbounds nuw i8, ptr %16, i64 16
  store i64 %14, ptr %23, align 8
  %24 = getelementptr inbounds nuw i8, ptr %16, i64 24
  store i64 1, ptr %24, align 8
  br label %25

25:                                               ; preds = %18, %20
  %26 = phi ptr [ %19, %18 ], [ %16, %20 ]
  ret ptr %26

27:                                               ; preds = %7, %129
  %28 = phi i64 [ %130, %129 ], [ %9, %7 ]
  %29 = phi i64 [ %134, %129 ], [ 64, %7 ]
  %30 = phi ptr [ %133, %129 ], [ %4, %7 ]
  %31 = phi i32 [ %132, %129 ], [ 1, %7 ]
  %32 = phi i64 [ %135, %129 ], [ 0, %7 ]
  %33 = phi i64 [ %131, %129 ], [ 1, %7 ]
  %34 = load ptr, ptr %0, align 8
  %35 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %34, i64 %32
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 24
  %37 = load i64, ptr %36, align 8
  %38 = icmp eq i64 %37, 1
  br i1 %38, label %39, label %129

39:                                               ; preds = %27
  %40 = load ptr, ptr %35, align 8
  %41 = getelementptr inbounds nuw i8, ptr %35, i64 16
  %42 = load i64, ptr %41, align 8
  %43 = inttoptr i64 %42 to ptr
  %44 = getelementptr inbounds nuw i8, ptr %40, i64 8
  %45 = load i64, ptr %44, align 8
  %46 = getelementptr inbounds nuw i8, ptr %43, i64 8
  %47 = load i64, ptr %46, align 8
  %48 = add nsw i64 %47, %45
  %49 = shl nsw i64 %48, 1
  %50 = add i64 %33, 8
  %51 = add i64 %50, %49
  %52 = icmp sgt i64 %51, %29
  br i1 %52, label %53, label %63

53:                                               ; preds = %39, %60
  %54 = phi i64 [ %56, %60 ], [ %29, %39 ]
  %55 = phi ptr [ %57, %60 ], [ %30, %39 ]
  %56 = shl nsw i64 %54, 1
  %57 = tail call ptr @malloc(i64 noundef %56) #12
  %58 = icmp eq ptr %57, null
  br i1 %58, label %59, label %60

59:                                               ; preds = %53
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.18, ptr noundef %1, i32 noundef %2) #13
  br label %60

60:                                               ; preds = %53, %59
  %61 = tail call ptr @memcpy(ptr noundef %57, ptr noundef %55, i64 noundef %33) #12
  tail call void @free(ptr noundef %55) #12
  %62 = icmp sgt i64 %51, %56
  br i1 %62, label %53, label %63

63:                                               ; preds = %60, %39
  %64 = phi ptr [ %30, %39 ], [ %57, %60 ]
  %65 = phi i64 [ %29, %39 ], [ %56, %60 ]
  %66 = icmp eq i32 %31, 0
  br i1 %66, label %67, label %70

67:                                               ; preds = %63
  %68 = add nsw i64 %33, 1
  %69 = getelementptr inbounds i8, ptr %64, i64 %33
  store i8 44, ptr %69, align 1
  br label %70

70:                                               ; preds = %67, %63
  %71 = phi i64 [ %68, %67 ], [ %33, %63 ]
  %72 = add nsw i64 %71, 1
  %73 = getelementptr inbounds i8, ptr %64, i64 %71
  store i8 34, ptr %73, align 1
  %74 = load i64, ptr %44, align 8
  %75 = icmp sgt i64 %74, 0
  br i1 %75, label %76, label %96

76:                                               ; preds = %70, %91
  %77 = phi i64 [ %92, %91 ], [ %72, %70 ]
  %78 = phi i64 [ %93, %91 ], [ 0, %70 ]
  %79 = load ptr, ptr %40, align 8
  %80 = getelementptr inbounds nuw i8, ptr %79, i64 %78
  %81 = load i8, ptr %80, align 1
  %82 = add nsw i64 %77, 1
  %83 = getelementptr inbounds i8, ptr %64, i64 %77
  switch i8 %81, label %90 [
    i8 92, label %84
    i8 34, label %84
    i8 10, label %87
  ]

84:                                               ; preds = %76, %76
  store i8 92, ptr %83, align 1
  %85 = add nsw i64 %77, 2
  %86 = getelementptr inbounds i8, ptr %64, i64 %82
  store i8 %81, ptr %86, align 1
  br label %91

87:                                               ; preds = %76
  store i8 92, ptr %83, align 1
  %88 = add nsw i64 %77, 2
  %89 = getelementptr inbounds i8, ptr %64, i64 %82
  store i8 110, ptr %89, align 1
  br label %91

90:                                               ; preds = %76
  store i8 %81, ptr %83, align 1
  br label %91

91:                                               ; preds = %90, %87, %84
  %92 = phi i64 [ %82, %90 ], [ %85, %84 ], [ %88, %87 ]
  %93 = add nuw nsw i64 %78, 1
  %94 = load i64, ptr %44, align 8
  %95 = icmp slt i64 %93, %94
  br i1 %95, label %76, label %96

96:                                               ; preds = %91, %70
  %97 = phi i64 [ %72, %70 ], [ %92, %91 ]
  %98 = getelementptr i8, ptr %64, i64 %97
  store i8 34, ptr %98, align 1
  %99 = getelementptr i8, ptr %98, i64 1
  store i8 58, ptr %99, align 1
  %100 = add nsw i64 %97, 3
  %101 = getelementptr i8, ptr %98, i64 2
  store i8 34, ptr %101, align 1
  %102 = load i64, ptr %46, align 8
  %103 = icmp sgt i64 %102, 0
  br i1 %103, label %104, label %124

104:                                              ; preds = %96, %119
  %105 = phi i64 [ %120, %119 ], [ %100, %96 ]
  %106 = phi i64 [ %121, %119 ], [ 0, %96 ]
  %107 = load ptr, ptr %43, align 8
  %108 = getelementptr inbounds nuw i8, ptr %107, i64 %106
  %109 = load i8, ptr %108, align 1
  %110 = add nsw i64 %105, 1
  %111 = getelementptr inbounds i8, ptr %64, i64 %105
  switch i8 %109, label %118 [
    i8 92, label %112
    i8 34, label %112
    i8 10, label %115
  ]

112:                                              ; preds = %104, %104
  store i8 92, ptr %111, align 1
  %113 = add nsw i64 %105, 2
  %114 = getelementptr inbounds i8, ptr %64, i64 %110
  store i8 %109, ptr %114, align 1
  br label %119

115:                                              ; preds = %104
  store i8 92, ptr %111, align 1
  %116 = add nsw i64 %105, 2
  %117 = getelementptr inbounds i8, ptr %64, i64 %110
  store i8 110, ptr %117, align 1
  br label %119

118:                                              ; preds = %104
  store i8 %109, ptr %111, align 1
  br label %119

119:                                              ; preds = %118, %115, %112
  %120 = phi i64 [ %110, %118 ], [ %113, %112 ], [ %116, %115 ]
  %121 = add nuw nsw i64 %106, 1
  %122 = load i64, ptr %46, align 8
  %123 = icmp slt i64 %121, %122
  br i1 %123, label %104, label %124

124:                                              ; preds = %119, %96
  %125 = phi i64 [ %100, %96 ], [ %120, %119 ]
  %126 = add nsw i64 %125, 1
  %127 = getelementptr inbounds i8, ptr %64, i64 %125
  store i8 34, ptr %127, align 1
  %128 = load i64, ptr %8, align 8
  br label %129

129:                                              ; preds = %27, %124
  %130 = phi i64 [ %128, %124 ], [ %28, %27 ]
  %131 = phi i64 [ %126, %124 ], [ %33, %27 ]
  %132 = phi i32 [ 0, %124 ], [ %31, %27 ]
  %133 = phi ptr [ %64, %124 ], [ %30, %27 ]
  %134 = phi i64 [ %65, %124 ], [ %29, %27 ]
  %135 = add nuw nsw i64 %32, 1
  %136 = icmp slt i64 %135, %130
  br i1 %136, label %27, label %11
}








; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #8


; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #9

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #9

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.abs.i64(i64, i1 immarg) #10

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #11

attributes #0 = { nounwind "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { alwaysinline mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { alwaysinline nounwind "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { alwaysinline mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #9 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #12 = { nobuiltin nounwind "no-builtins" }
attributes #13 = { nobuiltin "no-builtins" }
attributes #14 = { nounwind }


