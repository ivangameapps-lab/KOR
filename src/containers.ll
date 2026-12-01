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
@.kor.containers.str.8 = private unnamed_addr constant [3 x i8] c"rb\00", align 1
@.kor.containers.str.9 = private unnamed_addr constant [30 x i8] c"Cannot open file for reading.\00", align 1
@.kor.containers.str.10 = private unnamed_addr constant [3 x i8] c"ab\00", align 1
@.kor.containers.str.11 = private unnamed_addr constant [3 x i8] c"wb\00", align 1
@.kor.containers.str.12 = private unnamed_addr constant [30 x i8] c"Cannot open file for writing.\00", align 1
@.kor.containers.str.13 = private unnamed_addr constant [19 x i8] c"Cannot write file.\00", align 1
@.kor.containers.str.14 = private unnamed_addr constant [2 x i8] c"{\00", align 1
@.kor.containers.str.15 = private unnamed_addr constant [3 x i8] c": \00", align 1
@.kor.containers.str.16 = private unnamed_addr constant [2 x i8] c"}\00", align 1
@.kor.containers.str.17 = private unnamed_addr constant [15 x i8] c"Out of memory.\00", align 1
@.kor.containers.str.18 = private unnamed_addr constant [18 x i8] c"KOR ERROR\0A\0AFile: \00", align 1
@.kor.containers.str.19 = private unnamed_addr constant [8 x i8] c"\0ALine: \00", align 1
@.kor.containers.str.20 = private unnamed_addr constant [3 x i8] c"\0A\0A\00", align 1
@.kor.containers.str.21 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.kor.containers.str.22 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.kor.containers.str.23 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.kor.containers.str.24 = private unnamed_addr constant [5 x i8] c"none\00", align 1
@kor_pool_lock = internal global i32 0, align 4
@.kor.containers.str.25 = private unnamed_addr constant [12 x i8] c"kor_runtime\00", align 1

; Function Attrs: nounwind
define dso_local ptr @kor_list_new(i64 noundef %0, i64 noundef %1) local_unnamed_addr #0 {
  %3 = tail call ptr @malloc(i64 noundef 40) #9
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %6

5:                                                ; preds = %2
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.17, ptr noundef nonnull @.kor.containers.str, i32 noundef 0) #10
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
  %11 = icmp sgt i64 %1, 0
  br i1 %11, label %12, label %18

12:                                               ; preds = %6
  %13 = shl i64 %1, 3
  %14 = tail call ptr @malloc(i64 noundef %13) #9
  %15 = icmp eq ptr %14, null
  br i1 %15, label %16, label %17

16:                                               ; preds = %12
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.17, ptr noundef nonnull @.kor.containers.str, i32 noundef 0) #10
  br label %17

17:                                               ; preds = %12, %16
  store ptr %14, ptr %3, align 8
  store i64 %1, ptr %8, align 8
  br label %18

18:                                               ; preds = %17, %6
  ret ptr %3
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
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

; Function Attrs: nounwind
define dso_local void @kor_list_release(ptr noundef %0) local_unnamed_addr #0 {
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
  tail call void @free(ptr noundef %15) #9
  tail call void @free(ptr noundef nonnull %0) #9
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
  tail call void @kor_str_release(ptr noundef %25) #9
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


; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define dso_local i64 @kor_list_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8
  ret i64 %3
}

; Function Attrs: nounwind
define dso_local void @kor_list_append(ptr noundef captures(none) %0, i64 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 {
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
  %19 = tail call ptr @malloc(i64 noundef %18) #9
  %20 = icmp eq ptr %19, null
  br i1 %20, label %21, label %22

21:                                               ; preds = %17
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.17, ptr noundef %2, i32 noundef %3) #10
  br label %22

22:                                               ; preds = %21, %17
  %23 = load ptr, ptr %0, align 8
  %24 = icmp eq ptr %23, null
  br i1 %24, label %30, label %25

25:                                               ; preds = %22
  %26 = load i64, ptr %5, align 8
  %27 = shl i64 %26, 3
  %28 = tail call ptr @memcpy(ptr noundef %19, ptr noundef nonnull %23, i64 noundef %27) #9
  %29 = load ptr, ptr %0, align 8
  tail call void @free(ptr noundef %29) #9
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
  tail call void @kor_str_retain(ptr noundef %36) #9
  br label %37

37:                                               ; preds = %31, %35
  %38 = load ptr, ptr %0, align 8
  %39 = load i64, ptr %5, align 8
  %40 = getelementptr inbounds i64, ptr %38, i64 %39
  store i64 %1, ptr %40, align 8
  %41 = load i64, ptr %5, align 8
  %42 = add nsw i64 %41, 1
  store i64 %42, ptr %5, align 8
  ret void
}

; Function Attrs: nounwind
define dso_local i64 @kor_list_get(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 {
  %5 = icmp slt i64 %1, 0
  br i1 %5, label %10, label %6

6:                                                ; preds = %4
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i64, ptr %7, align 8
  %9 = icmp slt i64 %1, %8
  br i1 %9, label %11, label %10

10:                                               ; preds = %6, %4
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.1, ptr noundef %2, i32 noundef %3) #10
  br label %11

11:                                               ; preds = %6, %10
  %12 = load ptr, ptr %0, align 8
  %13 = getelementptr inbounds i64, ptr %12, i64 %1
  %14 = load i64, ptr %13, align 8
  ret i64 %14
}

; Function Attrs: nounwind
define dso_local void @kor_list_set(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2, ptr noundef %3, i32 noundef %4) local_unnamed_addr #0 {
  %6 = icmp slt i64 %1, 0
  br i1 %6, label %11, label %7

7:                                                ; preds = %5
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i64, ptr %8, align 8
  %10 = icmp slt i64 %1, %9
  br i1 %10, label %12, label %11

11:                                               ; preds = %7, %5
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.1, ptr noundef %3, i32 noundef %4) #10
  br label %12

12:                                               ; preds = %7, %11
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %14 = load i64, ptr %13, align 8
  %15 = icmp eq i64 %14, 2
  br i1 %15, label %16, label %25

16:                                               ; preds = %12
  %17 = load ptr, ptr %0, align 8
  %18 = getelementptr inbounds i64, ptr %17, i64 %1
  %19 = load i64, ptr %18, align 8
  %20 = inttoptr i64 %19 to ptr
  tail call void @kor_str_release(ptr noundef %20) #9
  %21 = load i64, ptr %13, align 8
  %22 = icmp eq i64 %21, 2
  br i1 %22, label %23, label %25

23:                                               ; preds = %16
  %24 = inttoptr i64 %2 to ptr
  tail call void @kor_str_retain(ptr noundef %24) #9
  br label %25

25:                                               ; preds = %12, %16, %23
  %26 = load ptr, ptr %0, align 8
  %27 = getelementptr inbounds i64, ptr %26, i64 %1
  store i64 %2, ptr %27, align 8
  ret void
}

; Function Attrs: nounwind
define dso_local void @kor_list_insert(ptr noundef captures(none) %0, i64 noundef %1, i64 noundef %2, ptr noundef %3, i32 noundef %4) local_unnamed_addr #0 {
  %6 = icmp slt i64 %1, 0
  br i1 %6, label %11, label %7

7:                                                ; preds = %5
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = load i64, ptr %8, align 8
  %10 = icmp sgt i64 %1, %9
  br i1 %10, label %11, label %14

11:                                               ; preds = %7, %5
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.1, ptr noundef %3, i32 noundef %4) #10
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
  %29 = tail call ptr @malloc(i64 noundef %28) #9
  %30 = icmp eq ptr %29, null
  br i1 %30, label %31, label %32

31:                                               ; preds = %27
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.17, ptr noundef %3, i32 noundef %4) #10
  br label %32

32:                                               ; preds = %31, %27
  %33 = load ptr, ptr %0, align 8
  %34 = icmp eq ptr %33, null
  br i1 %34, label %40, label %35

35:                                               ; preds = %32
  %36 = load i64, ptr %16, align 8
  %37 = shl i64 %36, 3
  %38 = tail call ptr @memcpy(ptr noundef %29, ptr noundef nonnull %33, i64 noundef %37) #9
  %39 = load ptr, ptr %0, align 8
  tail call void @free(ptr noundef %39) #9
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
  %50 = tail call ptr @memmove(ptr noundef nonnull %47, ptr noundef %46, i64 noundef %49) #9
  br label %51

51:                                               ; preds = %44, %41
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %53 = load i64, ptr %52, align 8
  %54 = icmp eq i64 %53, 2
  br i1 %54, label %55, label %57

55:                                               ; preds = %51
  %56 = inttoptr i64 %2 to ptr
  tail call void @kor_str_retain(ptr noundef %56) #9
  br label %57

57:                                               ; preds = %51, %55
  %58 = load ptr, ptr %0, align 8
  %59 = getelementptr inbounds i64, ptr %58, i64 %1
  store i64 %2, ptr %59, align 8
  %60 = load i64, ptr %16, align 8
  %61 = add nsw i64 %60, 1
  store i64 %61, ptr %16, align 8
  ret void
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
  %9 = tail call ptr @kor_stderr() #9
  %10 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.18, ptr noundef %9) #9
  %11 = tail call i32 @fputs(ptr noundef %1, ptr noundef %9) #9
  %12 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.19, ptr noundef %9) #9
  %13 = sext i32 %2 to i64
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11
  %14 = icmp slt i32 %2, 0
  br i1 %14, label %15, label %18

15:                                               ; preds = %8
  %16 = tail call i32 @fputc(i32 noundef 45, ptr noundef %9) #9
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
  %38 = tail call i32 @fputc(i32 noundef %37, ptr noundef %9) #9
  %39 = trunc nuw i64 %33 to i32
  %40 = icmp sgt i32 %39, 1
  br i1 %40, label %32, label %41

41:                                               ; preds = %32
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11
  %42 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.20, ptr noundef %9) #9
  %43 = tail call i32 @fputs(ptr noundef %0, ptr noundef %9) #9
  %44 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.21, ptr noundef %9) #9
  tail call void @exit(i32 noundef 1) #9
  br label %45

45:                                               ; preds = %41, %7
  ret void
}


; Function Attrs: nounwind
define dso_local void @kor_list_remove(ptr noundef captures(none) %0, i64 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 {
  %5 = icmp slt i64 %1, 0
  br i1 %5, label %10, label %6

6:                                                ; preds = %4
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i64, ptr %7, align 8
  %9 = icmp slt i64 %1, %8
  br i1 %9, label %11, label %10

10:                                               ; preds = %6, %4
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.1, ptr noundef %2, i32 noundef %3) #10
  br label %11

11:                                               ; preds = %6, %10
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %13 = load i64, ptr %12, align 8
  %14 = icmp eq i64 %13, 2
  br i1 %14, label %15, label %20

15:                                               ; preds = %11
  %16 = load ptr, ptr %0, align 8
  %17 = getelementptr inbounds i64, ptr %16, i64 %1
  %18 = load i64, ptr %17, align 8
  %19 = inttoptr i64 %18 to ptr
  tail call void @kor_str_release(ptr noundef %19) #9
  br label %20

20:                                               ; preds = %11, %15
  %21 = add nsw i64 %1, 1
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %23 = load i64, ptr %22, align 8
  %24 = icmp slt i64 %21, %23
  br i1 %24, label %25, label %34

25:                                               ; preds = %20
  %26 = load ptr, ptr %0, align 8
  %27 = getelementptr inbounds i64, ptr %26, i64 %1
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 8
  %29 = xor i64 %1, -1
  %30 = add i64 %23, %29
  %31 = shl i64 %30, 3
  %32 = tail call ptr @memmove(ptr noundef %27, ptr noundef nonnull %28, i64 noundef %31) #9
  %33 = load i64, ptr %22, align 8
  br label %34

34:                                               ; preds = %25, %20
  %35 = phi i64 [ %33, %25 ], [ %23, %20 ]
  %36 = add nsw i64 %35, -1
  store i64 %36, ptr %22, align 8
  ret void
}

; Function Attrs: nounwind
define dso_local i64 @kor_list_pop(ptr noundef captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8
  %6 = icmp eq i64 %5, 0
  br i1 %6, label %7, label %9

7:                                                ; preds = %3
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.2, ptr noundef %1, i32 noundef %2) #10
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

; Function Attrs: nounwind
define dso_local void @kor_list_clear(ptr noundef captures(none) %0) local_unnamed_addr #0 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8
  %4 = icmp sgt i64 %3, 0
  br i1 %4, label %5, label %7

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 32
  br label %8

7:                                                ; preds = %19, %1
  store i64 0, ptr %2, align 8
  ret void

8:                                                ; preds = %5, %19
  %9 = phi i64 [ %3, %5 ], [ %20, %19 ]
  %10 = phi i64 [ 0, %5 ], [ %21, %19 ]
  %11 = load i64, ptr %6, align 8
  %12 = icmp eq i64 %11, 2
  br i1 %12, label %13, label %19

13:                                               ; preds = %8
  %14 = load ptr, ptr %0, align 8
  %15 = getelementptr inbounds nuw i64, ptr %14, i64 %10
  %16 = load i64, ptr %15, align 8
  %17 = inttoptr i64 %16 to ptr
  tail call void @kor_str_release(ptr noundef %17) #9
  %18 = load i64, ptr %2, align 8
  br label %19

19:                                               ; preds = %8, %13
  %20 = phi i64 [ %9, %8 ], [ %18, %13 ]
  %21 = add nuw nsw i64 %10, 1
  %22 = icmp slt i64 %21, %20
  br i1 %22, label %8, label %7
}

; Function Attrs: nounwind
define dso_local void @kor_list_print(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 {
  %2 = tail call ptr @kor_stdout() #9
  %3 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.3, ptr noundef %2) #9
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8
  %6 = icmp sgt i64 %5, 0
  br i1 %6, label %7, label %14

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %9 = load i64, ptr %8, align 8
  %10 = load ptr, ptr %0, align 8
  %11 = load i64, ptr %10, align 8
  tail call fastcc void @kor_print_word(i64 noundef %11, i64 noundef %9) #10
  %12 = load i64, ptr %4, align 8
  %13 = icmp sgt i64 %12, 1
  br i1 %13, label %16, label %14

14:                                               ; preds = %16, %7, %1
  %15 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.5, ptr noundef %2) #9
  ret void

16:                                               ; preds = %7, %16
  %17 = phi i64 [ %23, %16 ], [ 1, %7 ]
  %18 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.4, ptr noundef %2) #9
  %19 = load ptr, ptr %0, align 8
  %20 = getelementptr inbounds nuw i64, ptr %19, i64 %17
  %21 = load i64, ptr %20, align 8
  %22 = load i64, ptr %8, align 8
  tail call fastcc void @kor_print_word(i64 noundef %21, i64 noundef %22) #10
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
  %5 = tail call ptr @kor_stdout() #9
  switch i64 %1, label %16 [
    i64 0, label %6
    i64 1, label %7
    i64 2, label %10
    i64 3, label %12
  ]

6:                                                ; preds = %2
  tail call void @kor_print_int(i64 noundef %0) #9
  br label %18

7:                                                ; preds = %2
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11
  store double 0.000000e+00, ptr %4, align 8
  %8 = call ptr @memcpy(ptr noundef nonnull %4, ptr noundef nonnull %3, i64 noundef 8) #9
  %9 = load double, ptr %4, align 8
  call void @kor_print_float(double noundef %9) #9
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11
  br label %18

10:                                               ; preds = %2
  %11 = inttoptr i64 %0 to ptr
  tail call void @kor_print_str(ptr noundef %11) #9
  br label %18

12:                                               ; preds = %2
  %13 = icmp eq i64 %0, 0
  %14 = select i1 %13, ptr @.kor.containers.str.23, ptr @.kor.containers.str.22
  %15 = tail call i32 @fputs(ptr noundef nonnull %14, ptr noundef %5) #9
  br label %18

16:                                               ; preds = %2
  %17 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.24, ptr noundef %5) #9
  br label %18

18:                                               ; preds = %16, %12, %10, %7, %6
  ret void
}

; Function Attrs: nounwind
define dso_local void @kor_list_sort(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 {
  %2 = alloca i64, align 8
  %3 = alloca i64, align 8
  %4 = alloca double, align 8
  %5 = alloca double, align 8
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %7 = load i64, ptr %6, align 8
  switch i64 %7, label %25 [
    i64 0, label %8
    i64 2, label %14
  ]

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %10 = load i64, ptr %9, align 8
  %11 = icmp sgt i64 %10, 1
  br i1 %11, label %12, label %25

12:                                               ; preds = %8
  %13 = load ptr, ptr %0, align 8
  tail call void @qsort(ptr noundef %13, i64 noundef %10, i64 noundef 8, ptr noundef nonnull @kor_num_compare) #9
  br label %104

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %16 = load i64, ptr %15, align 8
  %17 = icmp sgt i64 %16, 1
  br i1 %17, label %18, label %25

18:                                               ; preds = %14
  %19 = shl i64 %16, 3
  %20 = tail call ptr @malloc(i64 noundef %19) #9
  %21 = icmp eq ptr %20, null
  br i1 %21, label %25, label %22

22:                                               ; preds = %18
  %23 = load ptr, ptr %0, align 8
  %24 = load i64, ptr %15, align 8
  tail call fastcc void @kor_merge_str(ptr noundef %23, ptr noundef %20, i64 noundef 0, i64 noundef %24) #10
  tail call void @free(ptr noundef nonnull %20) #9
  br label %104

25:                                               ; preds = %1, %8, %18, %14
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %27 = load i64, ptr %26, align 8
  %28 = icmp sgt i64 %27, 1
  br i1 %28, label %29, label %104

29:                                               ; preds = %25
  %30 = lshr i64 %27, 1
  br label %31

31:                                               ; preds = %29, %37
  %32 = phi i64 [ %38, %37 ], [ %27, %29 ]
  %33 = phi i64 [ %39, %37 ], [ %30, %29 ]
  %34 = icmp slt i64 %33, %32
  br i1 %34, label %35, label %37

35:                                               ; preds = %31
  %36 = load ptr, ptr %0, align 8
  br label %41

37:                                               ; preds = %97, %31
  %38 = phi i64 [ %32, %31 ], [ %102, %97 ]
  %39 = lshr i64 %33, 1
  %40 = icmp eq i64 %39, 0
  br i1 %40, label %104, label %31

41:                                               ; preds = %35, %97
  %42 = phi ptr [ %99, %97 ], [ %36, %35 ]
  %43 = phi i64 [ %101, %97 ], [ %33, %35 ]
  %44 = getelementptr inbounds nuw i64, ptr %42, i64 %43
  %45 = load i64, ptr %44, align 8
  %46 = icmp samesign ult i64 %43, %33
  br i1 %46, label %97, label %47

47:                                               ; preds = %41
  %48 = inttoptr i64 %45 to ptr
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 8
  br label %50

50:                                               ; preds = %47, %91
  %51 = phi ptr [ %42, %47 ], [ %92, %91 ]
  %52 = phi i64 [ %43, %47 ], [ %53, %91 ]
  %53 = sub nsw i64 %52, %33
  %54 = getelementptr inbounds nuw i64, ptr %51, i64 %53
  %55 = load i64, ptr %54, align 8
  %56 = load i64, ptr %6, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  call void @llvm.lifetime.start.p0(ptr nonnull %3)
  store i64 %55, ptr %2, align 8
  store i64 %45, ptr %3, align 8
  switch i64 %56, label %87 [
    i64 0, label %57
    i64 1, label %61
    i64 2, label %67
    i64 3, label %83
  ]

57:                                               ; preds = %50
  %58 = icmp slt i64 %55, %45
  br i1 %58, label %87, label %59

59:                                               ; preds = %57
  %60 = icmp sgt i64 %55, %45
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  br i1 %60, label %91, label %97

61:                                               ; preds = %50
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11
  store double 0.000000e+00, ptr %4, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #11
  store double 0.000000e+00, ptr %5, align 8
  %62 = call ptr @memcpy(ptr noundef nonnull %4, ptr noundef nonnull %2, i64 noundef 8) #9
  %63 = call ptr @memcpy(ptr noundef nonnull %5, ptr noundef nonnull %3, i64 noundef 8) #9
  %64 = load double, ptr %4, align 8
  %65 = load double, ptr %5, align 8
  %66 = fcmp olt double %64, %65
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #11
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11
  br i1 %66, label %87, label %89

67:                                               ; preds = %50
  %68 = inttoptr i64 %55 to ptr
  %69 = getelementptr inbounds nuw i8, ptr %68, i64 8
  %70 = load i64, ptr %69, align 8
  %71 = load i64, ptr %49, align 8
  %72 = call i64 @llvm.smin.i64(i64 %70, i64 %71)
  %73 = load ptr, ptr %68, align 8
  %74 = load ptr, ptr %48, align 8
  %75 = call i32 @memcmp(ptr noundef %73, ptr noundef %74, i64 noundef %72) #9
  %76 = icmp eq i32 %75, 0
  br i1 %76, label %79, label %77

77:                                               ; preds = %67
  %78 = icmp sgt i32 %75, -1
  br i1 %78, label %88, label %87

79:                                               ; preds = %67
  %80 = load i64, ptr %69, align 8
  %81 = load i64, ptr %49, align 8
  %82 = icmp sgt i64 %80, %81
  br i1 %82, label %88, label %87

83:                                               ; preds = %50
  %84 = icmp slt i64 %55, %45
  br i1 %84, label %87, label %85

85:                                               ; preds = %83
  %86 = icmp sgt i64 %55, %45
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  br i1 %86, label %91, label %97

87:                                               ; preds = %83, %57, %79, %77, %50, %61
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  br label %97

88:                                               ; preds = %79, %77
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  br label %91

89:                                               ; preds = %61
  %90 = fcmp ogt double %64, %65
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(ptr nonnull %3)
  br i1 %90, label %91, label %97

91:                                               ; preds = %59, %85, %88, %89
  %92 = load ptr, ptr %0, align 8
  %93 = getelementptr inbounds i64, ptr %92, i64 %53
  %94 = load i64, ptr %93, align 8
  %95 = getelementptr inbounds nuw i64, ptr %92, i64 %52
  store i64 %94, ptr %95, align 8
  %96 = icmp slt i64 %53, %33
  br i1 %96, label %97, label %50

97:                                               ; preds = %89, %91, %85, %59, %41, %87
  %98 = phi i64 [ %52, %87 ], [ %43, %41 ], [ %52, %59 ], [ %52, %85 ], [ %52, %89 ], [ %53, %91 ]
  %99 = load ptr, ptr %0, align 8
  %100 = getelementptr inbounds i64, ptr %99, i64 %98
  store i64 %45, ptr %100, align 8
  %101 = add nuw nsw i64 %43, 1
  %102 = load i64, ptr %26, align 8
  %103 = icmp slt i64 %101, %102
  br i1 %103, label %41, label %37

104:                                              ; preds = %37, %25, %22, %12
  ret void
}


; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define internal range(i32 -1, 2) i32 @kor_num_compare(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) #4 {
  %3 = load i64, ptr %0, align 8
  %4 = load i64, ptr %1, align 8
  %5 = tail call i32 @llvm.scmp.i32.i64(i64 %3, i64 %4)
  ret i32 %5
}


; Function Attrs: nounwind
define internal fastcc void @kor_merge_str(ptr noundef %0, ptr noundef nonnull %1, i64 noundef range(i64 -4611686018427387904, 4611686018427387904) %2, i64 noundef %3) unnamed_addr #0 {
  %5 = ptrtoint ptr %1 to i64
  %6 = ptrtoint ptr %0 to i64
  %7 = ptrtoint ptr %1 to i64
  %8 = ptrtoint ptr %0 to i64
  %9 = ptrtoint ptr %1 to i64
  %10 = sub nsw i64 %3, %2
  %11 = icmp slt i64 %10, 17
  br i1 %11, label %12, label %41

12:                                               ; preds = %4
  %13 = add nsw i64 %2, 1
  %14 = icmp slt i64 %13, %3
  br i1 %14, label %15, label %288

15:                                               ; preds = %12, %36
  %16 = phi i64 [ %39, %36 ], [ %13, %12 ]
  %17 = getelementptr inbounds i64, ptr %0, i64 %16
  %18 = load i64, ptr %17, align 8
  %19 = icmp sgt i64 %16, %2
  br i1 %19, label %20, label %36

20:                                               ; preds = %15
  %21 = inttoptr i64 %18 to ptr
  br label %22

22:                                               ; preds = %20, %32
  %23 = phi i64 [ %16, %20 ], [ %24, %32 ]
  %24 = add nsw i64 %23, -1
  %25 = getelementptr inbounds i64, ptr %0, i64 %24
  %26 = load i64, ptr %25, align 8
  %27 = inttoptr i64 %26 to ptr
  %28 = load ptr, ptr %27, align 8
  %29 = load ptr, ptr %21, align 8
  %30 = tail call i32 @strcmp(ptr noundef %28, ptr noundef %29) #9
  %31 = icmp slt i32 %30, 1
  br i1 %31, label %36, label %32

32:                                               ; preds = %22
  %33 = load i64, ptr %25, align 8
  %34 = getelementptr inbounds i64, ptr %0, i64 %23
  store i64 %33, ptr %34, align 8
  %35 = icmp sgt i64 %24, %2
  br i1 %35, label %22, label %36

36:                                               ; preds = %32, %22, %15
  %37 = phi i64 [ %16, %15 ], [ %23, %22 ], [ %2, %32 ]
  %38 = getelementptr inbounds i64, ptr %0, i64 %37
  store i64 %18, ptr %38, align 8
  %39 = add i64 %16, 1
  %40 = icmp eq i64 %39, %3
  br i1 %40, label %288, label %15

41:                                               ; preds = %4
  %42 = add nsw i64 %3, %2
  %43 = sdiv i64 %42, 2
  tail call fastcc void @kor_merge_str(ptr noundef %0, ptr noundef %1, i64 noundef %2, i64 noundef %43) #10
  tail call fastcc void @kor_merge_str(ptr noundef %0, ptr noundef %1, i64 noundef %43, i64 noundef %3) #10
  %44 = icmp slt i64 %2, %43
  %45 = icmp slt i64 %43, %3
  %46 = and i1 %44, %45
  br i1 %46, label %103, label %47

47:                                               ; preds = %103, %41
  %48 = phi i64 [ %2, %41 ], [ %119, %103 ]
  %49 = phi i64 [ %43, %41 ], [ %122, %103 ]
  %50 = phi i64 [ %2, %41 ], [ %125, %103 ]
  %51 = icmp slt i64 %48, %43
  br i1 %51, label %52, label %129

52:                                               ; preds = %47
  %53 = sub i64 %43, %48
  %54 = icmp ult i64 %53, 12
  br i1 %54, label %80, label %55

55:                                               ; preds = %52
  %56 = shl i64 %50, 3
  %57 = add i64 %56, %9
  %58 = shl i64 %48, 3
  %59 = add i64 %58, %8
  %60 = sub i64 %57, %59
  %61 = icmp ult i64 %60, 32
  br i1 %61, label %80, label %62

62:                                               ; preds = %55
  %63 = and i64 %53, -4
  %64 = add i64 %50, %63
  %65 = add i64 %48, %63
  %66 = getelementptr i64, ptr %0, i64 %48
  %67 = getelementptr i64, ptr %1, i64 %50
  br label %68

68:                                               ; preds = %68, %62
  %69 = phi i64 [ 0, %62 ], [ %76, %68 ]
  %70 = getelementptr i64, ptr %66, i64 %69
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 16
  %72 = load <2 x i64>, ptr %70, align 8
  %73 = load <2 x i64>, ptr %71, align 8
  %74 = getelementptr i64, ptr %67, i64 %69
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 16
  store <2 x i64> %72, ptr %74, align 8
  store <2 x i64> %73, ptr %75, align 8
  %76 = add nuw i64 %69, 4
  %77 = icmp eq i64 %76, %63
  br i1 %77, label %78, label %68

78:                                               ; preds = %68
  %79 = icmp eq i64 %53, %63
  br i1 %79, label %129, label %80

80:                                               ; preds = %55, %52, %78
  %81 = phi i64 [ %50, %55 ], [ %50, %52 ], [ %64, %78 ]
  %82 = phi i64 [ %48, %55 ], [ %48, %52 ], [ %65, %78 ]
  %83 = sub i64 %43, %82
  %84 = and i64 %83, 3
  %85 = icmp eq i64 %84, 0
  br i1 %85, label %97, label %86

86:                                               ; preds = %80, %86
  %87 = phi i64 [ %94, %86 ], [ %81, %80 ]
  %88 = phi i64 [ %93, %86 ], [ %82, %80 ]
  %89 = phi i64 [ %95, %86 ], [ 0, %80 ]
  %90 = getelementptr inbounds i64, ptr %0, i64 %88
  %91 = load i64, ptr %90, align 8
  %92 = getelementptr inbounds i64, ptr %1, i64 %87
  store i64 %91, ptr %92, align 8
  %93 = add nsw i64 %88, 1
  %94 = add nsw i64 %87, 1
  %95 = add i64 %89, 1
  %96 = icmp eq i64 %95, %84
  br i1 %96, label %97, label %86

97:                                               ; preds = %86, %80
  %98 = phi i64 [ poison, %80 ], [ %94, %86 ]
  %99 = phi i64 [ %81, %80 ], [ %94, %86 ]
  %100 = phi i64 [ %82, %80 ], [ %93, %86 ]
  %101 = sub i64 %82, %43
  %102 = icmp ugt i64 %101, -4
  br i1 %102, label %129, label %182

103:                                              ; preds = %41, %103
  %104 = phi i64 [ %125, %103 ], [ %2, %41 ]
  %105 = phi i64 [ %122, %103 ], [ %43, %41 ]
  %106 = phi i64 [ %119, %103 ], [ %2, %41 ]
  %107 = getelementptr inbounds i64, ptr %0, i64 %106
  %108 = load i64, ptr %107, align 8
  %109 = inttoptr i64 %108 to ptr
  %110 = getelementptr inbounds i64, ptr %0, i64 %105
  %111 = load i64, ptr %110, align 8
  %112 = inttoptr i64 %111 to ptr
  %113 = load ptr, ptr %109, align 8
  %114 = load ptr, ptr %112, align 8
  %115 = tail call i32 @strcmp(ptr noundef %113, ptr noundef %114) #9
  %116 = icmp slt i32 %115, 1
  %117 = select i1 %116, ptr %107, ptr %110
  %118 = zext i1 %116 to i64
  %119 = add nsw i64 %106, %118
  %120 = xor i1 %116, true
  %121 = zext i1 %120 to i64
  %122 = add nsw i64 %105, %121
  %123 = load i64, ptr %117, align 8
  %124 = getelementptr inbounds i64, ptr %1, i64 %104
  store i64 %123, ptr %124, align 8
  %125 = add nsw i64 %104, 1
  %126 = icmp slt i64 %119, %43
  %127 = icmp slt i64 %122, %3
  %128 = select i1 %126, i1 %127, i1 false
  br i1 %128, label %103, label %47

129:                                              ; preds = %97, %182, %78, %47
  %130 = phi i64 [ %50, %47 ], [ %64, %78 ], [ %98, %97 ], [ %204, %182 ]
  %131 = icmp slt i64 %49, %3
  br i1 %131, label %132, label %206

132:                                              ; preds = %129
  %133 = sub i64 %3, %49
  %134 = icmp ult i64 %133, 12
  br i1 %134, label %160, label %135

135:                                              ; preds = %132
  %136 = shl i64 %130, 3
  %137 = add i64 %136, %7
  %138 = shl i64 %49, 3
  %139 = add i64 %138, %6
  %140 = sub i64 %137, %139
  %141 = icmp ult i64 %140, 32
  br i1 %141, label %160, label %142

142:                                              ; preds = %135
  %143 = and i64 %133, -4
  %144 = add i64 %130, %143
  %145 = add i64 %49, %143
  %146 = getelementptr i64, ptr %0, i64 %49
  %147 = getelementptr i64, ptr %1, i64 %130
  br label %148

148:                                              ; preds = %148, %142
  %149 = phi i64 [ 0, %142 ], [ %156, %148 ]
  %150 = getelementptr i64, ptr %146, i64 %149
  %151 = getelementptr inbounds nuw i8, ptr %150, i64 16
  %152 = load <2 x i64>, ptr %150, align 8
  %153 = load <2 x i64>, ptr %151, align 8
  %154 = getelementptr i64, ptr %147, i64 %149
  %155 = getelementptr inbounds nuw i8, ptr %154, i64 16
  store <2 x i64> %152, ptr %154, align 8
  store <2 x i64> %153, ptr %155, align 8
  %156 = add nuw i64 %149, 4
  %157 = icmp eq i64 %156, %143
  br i1 %157, label %158, label %148

158:                                              ; preds = %148
  %159 = icmp eq i64 %133, %143
  br i1 %159, label %206, label %160

160:                                              ; preds = %135, %132, %158
  %161 = phi i64 [ %130, %135 ], [ %130, %132 ], [ %144, %158 ]
  %162 = phi i64 [ %49, %135 ], [ %49, %132 ], [ %145, %158 ]
  %163 = sub i64 %3, %162
  %164 = and i64 %163, 3
  %165 = icmp eq i64 %164, 0
  br i1 %165, label %177, label %166

166:                                              ; preds = %160, %166
  %167 = phi i64 [ %174, %166 ], [ %161, %160 ]
  %168 = phi i64 [ %173, %166 ], [ %162, %160 ]
  %169 = phi i64 [ %175, %166 ], [ 0, %160 ]
  %170 = getelementptr inbounds i64, ptr %0, i64 %168
  %171 = load i64, ptr %170, align 8
  %172 = getelementptr inbounds i64, ptr %1, i64 %167
  store i64 %171, ptr %172, align 8
  %173 = add nsw i64 %168, 1
  %174 = add nsw i64 %167, 1
  %175 = add i64 %169, 1
  %176 = icmp eq i64 %175, %164
  br i1 %176, label %177, label %166

177:                                              ; preds = %166, %160
  %178 = phi i64 [ %161, %160 ], [ %174, %166 ]
  %179 = phi i64 [ %162, %160 ], [ %173, %166 ]
  %180 = sub i64 %162, %3
  %181 = icmp ugt i64 %180, -4
  br i1 %181, label %206, label %245

182:                                              ; preds = %97, %182
  %183 = phi i64 [ %204, %182 ], [ %99, %97 ]
  %184 = phi i64 [ %203, %182 ], [ %100, %97 ]
  %185 = getelementptr inbounds i64, ptr %0, i64 %184
  %186 = load i64, ptr %185, align 8
  %187 = getelementptr inbounds i64, ptr %1, i64 %183
  store i64 %186, ptr %187, align 8
  %188 = getelementptr i64, ptr %0, i64 %184
  %189 = getelementptr i8, ptr %188, i64 8
  %190 = load i64, ptr %189, align 8
  %191 = getelementptr i64, ptr %1, i64 %183
  %192 = getelementptr i8, ptr %191, i64 8
  store i64 %190, ptr %192, align 8
  %193 = getelementptr i64, ptr %0, i64 %184
  %194 = getelementptr i8, ptr %193, i64 16
  %195 = load i64, ptr %194, align 8
  %196 = getelementptr i64, ptr %1, i64 %183
  %197 = getelementptr i8, ptr %196, i64 16
  store i64 %195, ptr %197, align 8
  %198 = getelementptr i64, ptr %0, i64 %184
  %199 = getelementptr i8, ptr %198, i64 24
  %200 = load i64, ptr %199, align 8
  %201 = getelementptr i64, ptr %1, i64 %183
  %202 = getelementptr i8, ptr %201, i64 24
  store i64 %200, ptr %202, align 8
  %203 = add nsw i64 %184, 4
  %204 = add nsw i64 %183, 4
  %205 = icmp eq i64 %203, %43
  br i1 %205, label %129, label %182

206:                                              ; preds = %177, %245, %158, %129
  %207 = icmp slt i64 %2, %3
  br i1 %207, label %208, label %288

208:                                              ; preds = %206
  %209 = sub i64 %6, %5
  %210 = icmp ult i64 %209, 32
  br i1 %210, label %227, label %211

211:                                              ; preds = %208
  %212 = and i64 %10, 9223372036854775804
  %213 = add i64 %2, %212
  br label %214

214:                                              ; preds = %214, %211
  %215 = phi i64 [ 0, %211 ], [ %223, %214 ]
  %216 = add i64 %2, %215
  %217 = getelementptr inbounds i64, ptr %1, i64 %216
  %218 = getelementptr inbounds nuw i8, ptr %217, i64 16
  %219 = load <2 x i64>, ptr %217, align 8
  %220 = load <2 x i64>, ptr %218, align 8
  %221 = getelementptr inbounds i64, ptr %0, i64 %216
  %222 = getelementptr inbounds nuw i8, ptr %221, i64 16
  store <2 x i64> %219, ptr %221, align 8
  store <2 x i64> %220, ptr %222, align 8
  %223 = add nuw i64 %215, 4
  %224 = icmp eq i64 %223, %212
  br i1 %224, label %225, label %214

225:                                              ; preds = %214
  %226 = icmp eq i64 %10, %212
  br i1 %226, label %288, label %227

227:                                              ; preds = %208, %225
  %228 = phi i64 [ %2, %208 ], [ %213, %225 ]
  %229 = sub i64 %3, %228
  %230 = and i64 %229, 3
  %231 = icmp eq i64 %230, 0
  br i1 %231, label %241, label %232

232:                                              ; preds = %227, %232
  %233 = phi i64 [ %238, %232 ], [ %228, %227 ]
  %234 = phi i64 [ %239, %232 ], [ 0, %227 ]
  %235 = getelementptr inbounds i64, ptr %1, i64 %233
  %236 = load i64, ptr %235, align 8
  %237 = getelementptr inbounds i64, ptr %0, i64 %233
  store i64 %236, ptr %237, align 8
  %238 = add nsw i64 %233, 1
  %239 = add i64 %234, 1
  %240 = icmp eq i64 %239, %230
  br i1 %240, label %241, label %232

241:                                              ; preds = %232, %227
  %242 = phi i64 [ %228, %227 ], [ %238, %232 ]
  %243 = sub i64 %228, %3
  %244 = icmp ugt i64 %243, -4
  br i1 %244, label %288, label %269

245:                                              ; preds = %177, %245
  %246 = phi i64 [ %267, %245 ], [ %178, %177 ]
  %247 = phi i64 [ %266, %245 ], [ %179, %177 ]
  %248 = getelementptr inbounds i64, ptr %0, i64 %247
  %249 = load i64, ptr %248, align 8
  %250 = getelementptr inbounds i64, ptr %1, i64 %246
  store i64 %249, ptr %250, align 8
  %251 = getelementptr i64, ptr %0, i64 %247
  %252 = getelementptr i8, ptr %251, i64 8
  %253 = load i64, ptr %252, align 8
  %254 = getelementptr i64, ptr %1, i64 %246
  %255 = getelementptr i8, ptr %254, i64 8
  store i64 %253, ptr %255, align 8
  %256 = getelementptr i64, ptr %0, i64 %247
  %257 = getelementptr i8, ptr %256, i64 16
  %258 = load i64, ptr %257, align 8
  %259 = getelementptr i64, ptr %1, i64 %246
  %260 = getelementptr i8, ptr %259, i64 16
  store i64 %258, ptr %260, align 8
  %261 = getelementptr i64, ptr %0, i64 %247
  %262 = getelementptr i8, ptr %261, i64 24
  %263 = load i64, ptr %262, align 8
  %264 = getelementptr i64, ptr %1, i64 %246
  %265 = getelementptr i8, ptr %264, i64 24
  store i64 %263, ptr %265, align 8
  %266 = add nsw i64 %247, 4
  %267 = add nsw i64 %246, 4
  %268 = icmp eq i64 %266, %3
  br i1 %268, label %206, label %245

269:                                              ; preds = %241, %269
  %270 = phi i64 [ %286, %269 ], [ %242, %241 ]
  %271 = getelementptr inbounds i64, ptr %1, i64 %270
  %272 = load i64, ptr %271, align 8
  %273 = getelementptr inbounds i64, ptr %0, i64 %270
  store i64 %272, ptr %273, align 8
  %274 = add nsw i64 %270, 1
  %275 = getelementptr inbounds i64, ptr %1, i64 %274
  %276 = load i64, ptr %275, align 8
  %277 = getelementptr inbounds i64, ptr %0, i64 %274
  store i64 %276, ptr %277, align 8
  %278 = add nsw i64 %270, 2
  %279 = getelementptr inbounds i64, ptr %1, i64 %278
  %280 = load i64, ptr %279, align 8
  %281 = getelementptr inbounds i64, ptr %0, i64 %278
  store i64 %280, ptr %281, align 8
  %282 = add nsw i64 %270, 3
  %283 = getelementptr inbounds i64, ptr %1, i64 %282
  %284 = load i64, ptr %283, align 8
  %285 = getelementptr inbounds i64, ptr %0, i64 %282
  store i64 %284, ptr %285, align 8
  %286 = add nsw i64 %270, 4
  %287 = icmp eq i64 %286, %3
  br i1 %287, label %288, label %269

288:                                              ; preds = %241, %269, %36, %225, %206, %12
  ret void
}

; Function Attrs: nounwind
define dso_local ptr @kor_dict_new(i64 noundef %0) local_unnamed_addr #0 {
  %2 = tail call ptr @malloc(i64 noundef 40) #9
  %3 = icmp eq ptr %2, null
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.17, ptr noundef nonnull @.kor.containers.str, i32 noundef 0) #10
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
define dso_local void @kor_dict_retain(ptr noundef captures(address_is_null) %0) local_unnamed_addr #2 {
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
  tail call void @free(ptr noundef %15) #9
  tail call void @free(ptr noundef nonnull %0) #9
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
  tail call void @kor_str_release(ptr noundef %24) #9
  %25 = load i64, ptr %13, align 8
  %26 = icmp eq i64 %25, 2
  br i1 %26, label %27, label %33

27:                                               ; preds = %23
  %28 = load ptr, ptr %0, align 8
  %29 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %28, i64 %17
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 16
  %31 = load i64, ptr %30, align 8
  %32 = inttoptr i64 %31 to ptr
  tail call void @kor_str_release(ptr noundef %32) #9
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
define dso_local i64 @kor_dict_len(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 {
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
  %21 = tail call ptr @malloc(i64 noundef %20) #9
  %22 = icmp eq ptr %21, null
  br i1 %22, label %23, label %24

23:                                               ; preds = %16
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.17, ptr noundef %3, i32 noundef %4) #10
  br label %24

24:                                               ; preds = %23, %16
  %25 = tail call ptr @memset(ptr noundef %21, i32 noundef 0, i64 noundef %20) #9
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
  tail call void @free(ptr noundef %19) #9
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
  %139 = tail call i32 @memcmp(ptr noundef %137, ptr noundef %138, i64 noundef %133) #9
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
  tail call void @kor_str_release(ptr noundef %154) #9
  %155 = load i64, ptr %146, align 8
  %156 = icmp eq i64 %155, 2
  br i1 %156, label %157, label %159

157:                                              ; preds = %149
  %158 = inttoptr i64 %2 to ptr
  tail call void @kor_str_retain(ptr noundef %158) #9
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
  tail call void @kor_str_retain(ptr noundef nonnull %1) #9
  %223 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %224 = load i64, ptr %223, align 8
  %225 = icmp eq i64 %224, 2
  br i1 %225, label %226, label %228

226:                                              ; preds = %221
  %227 = inttoptr i64 %2 to ptr
  tail call void @kor_str_retain(ptr noundef %227) #9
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
  %89 = tail call i32 @memcmp(ptr noundef %87, ptr noundef %88, i64 noundef %83) #9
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
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.6, ptr noundef %2, i32 noundef %3) #10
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
  %87 = tail call i32 @memcmp(ptr noundef %85, ptr noundef %86, i64 noundef %81) #9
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
  %89 = tail call i32 @memcmp(ptr noundef %87, ptr noundef %88, i64 noundef %83) #9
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
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.6, ptr noundef %2, i32 noundef %3) #10
  br label %97

97:                                               ; preds = %95, %93
  %98 = phi i64 [ %96, %95 ], [ %71, %93 ]
  %99 = load ptr, ptr %0, align 8
  %100 = getelementptr inbounds %struct.KorDictEntry, ptr %99, i64 %98
  %101 = load ptr, ptr %100, align 8
  tail call void @kor_str_release(ptr noundef %101) #9
  %102 = getelementptr inbounds nuw i8, ptr %100, i64 16
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %104 = load i64, ptr %103, align 8
  %105 = icmp eq i64 %104, 2
  br i1 %105, label %106, label %109

106:                                              ; preds = %97
  %107 = load i64, ptr %102, align 8
  %108 = inttoptr i64 %107 to ptr
  tail call void @kor_str_release(ptr noundef %108) #9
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
  %2 = tail call ptr @malloc(i64 noundef 40) #9
  %3 = icmp eq ptr %2, null
  br i1 %3, label %4, label %5

4:                                                ; preds = %1
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.17, ptr noundef nonnull @.kor.containers.str, i32 noundef 0) #10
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
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %11 = load i64, ptr %10, align 8
  %12 = icmp sgt i64 %11, 0
  br i1 %12, label %14, label %13

13:                                               ; preds = %26, %5
  ret ptr %2

14:                                               ; preds = %5, %26
  %15 = phi i64 [ %27, %26 ], [ %11, %5 ]
  %16 = phi i64 [ %28, %26 ], [ 0, %5 ]
  %17 = load ptr, ptr %0, align 8
  %18 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %17, i64 %16
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 24
  %20 = load i64, ptr %19, align 8
  %21 = icmp eq i64 %20, 1
  br i1 %21, label %22, label %26

22:                                               ; preds = %14
  %23 = load ptr, ptr %18, align 8
  %24 = ptrtoint ptr %23 to i64
  tail call void @kor_list_append(ptr noundef nonnull %2, i64 noundef %24, ptr noundef nonnull @.kor.containers.str, i32 noundef 0) #10
  %25 = load i64, ptr %10, align 8
  br label %26

26:                                               ; preds = %14, %22
  %27 = phi i64 [ %15, %14 ], [ %25, %22 ]
  %28 = add nuw nsw i64 %16, 1
  %29 = icmp slt i64 %28, %27
  br i1 %29, label %14, label %13
}

; Function Attrs: nounwind
define dso_local i64 @kor_str_find(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 {
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %4 = load i64, ptr %3, align 8
  %5 = icmp eq i64 %4, 0
  br i1 %5, label %24, label %6

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %8 = load i64, ptr %7, align 8
  %9 = icmp sgt i64 %4, %8
  br i1 %9, label %24, label %10

10:                                               ; preds = %6
  %11 = sub i64 %8, %4
  %12 = tail call i64 @llvm.smax.i64(i64 %11, i64 0)
  br label %13

13:                                               ; preds = %10, %21
  %14 = phi i64 [ 0, %10 ], [ %22, %21 ]
  %15 = load ptr, ptr %0, align 8
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 %14
  %17 = load ptr, ptr %1, align 8
  %18 = load i64, ptr %3, align 8
  %19 = tail call i32 @memcmp(ptr noundef %16, ptr noundef %17, i64 noundef %18) #9
  %20 = icmp eq i32 %19, 0
  br i1 %20, label %24, label %21

21:                                               ; preds = %13
  %22 = add nuw i64 %14, 1
  %23 = icmp eq i64 %14, %12
  br i1 %23, label %24, label %13

24:                                               ; preds = %21, %13, %6, %2
  %25 = phi i64 [ -1, %6 ], [ 0, %2 ], [ -1, %21 ], [ %14, %13 ]
  ret i64 %25
}


; Function Attrs: nounwind
define dso_local ptr @kor_str_slice(ptr noundef readonly captures(none) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #0 {
  %4 = tail call i64 @llvm.smax.i64(i64 %1, i64 0)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = tail call i64 @llvm.smin.i64(i64 %4, i64 %6)
  %8 = tail call i64 @llvm.smax.i64(i64 %2, i64 %7)
  %9 = tail call i64 @llvm.smin.i64(i64 %8, i64 %6)
  %10 = load ptr, ptr %0, align 8
  %11 = getelementptr inbounds i8, ptr %10, i64 %7
  %12 = sub nsw i64 %9, %7
  %13 = tail call ptr @kor_str_new(ptr noundef %11, i64 noundef %12) #9
  ret ptr %13
}


; Function Attrs: nounwind
define dso_local ptr @kor_pool_alloc(i64 noundef %0) local_unnamed_addr #0 {
  %2 = atomicrmw xchg ptr @kor_pool_lock, i32 1 seq_cst, align 4
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %11, label %4

4:                                                ; preds = %1, %7
  %5 = load volatile i32, ptr @kor_pool_lock, align 4
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %8, label %7

7:                                                ; preds = %4, %8
  br label %4

8:                                                ; preds = %4
  %9 = atomicrmw xchg ptr @kor_pool_lock, i32 1 seq_cst, align 4
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %11, label %7

11:                                               ; preds = %8, %1
  %12 = icmp sgt i64 %0, 64
  br i1 %12, label %13, label %19

13:                                               ; preds = %11
  %14 = add nuw i64 %0, 16
  %15 = tail call ptr @malloc(i64 noundef %14) #9
  store atomic i32 0, ptr @kor_pool_lock release, align 4
  %16 = icmp eq ptr %15, null
  br i1 %16, label %44, label %17

17:                                               ; preds = %13
  store i64 0, ptr %15, align 8
  %18 = getelementptr inbounds nuw i8, ptr %15, i64 16
  br label %44

19:                                               ; preds = %11
  %20 = add nsw i64 %0, 15
  %21 = sdiv i64 %20, 16
  %22 = getelementptr inbounds ptr, ptr @kor_pool_free_list, i64 %21
  %23 = load ptr, ptr %22, align 8
  %24 = icmp eq ptr %23, null
  br i1 %24, label %27, label %25

25:                                               ; preds = %19
  %26 = load ptr, ptr %23, align 8
  store ptr %26, ptr %22, align 8
  store atomic i32 0, ptr @kor_pool_lock release, align 4
  br label %44

27:                                               ; preds = %19
  %28 = shl nsw i64 %21, 4
  %29 = add nsw i64 %28, 16
  %30 = load i64, ptr @kor_pool_left, align 8
  %31 = icmp slt i64 %30, %29
  br i1 %31, label %34, label %32

32:                                               ; preds = %27
  %33 = load ptr, ptr @kor_pool_slab, align 8
  br label %38

34:                                               ; preds = %27
  %35 = tail call ptr @malloc(i64 noundef 65536) #9
  %36 = icmp eq ptr %35, null
  br i1 %36, label %37, label %38

37:                                               ; preds = %34
  store atomic i32 0, ptr @kor_pool_lock release, align 4
  br label %44

38:                                               ; preds = %34, %32
  %39 = phi i64 [ %30, %32 ], [ 65536, %34 ]
  %40 = phi ptr [ %33, %32 ], [ %35, %34 ]
  %41 = getelementptr inbounds i8, ptr %40, i64 %29
  store ptr %41, ptr @kor_pool_slab, align 8
  %42 = sub nsw i64 %39, %29
  store i64 %42, ptr @kor_pool_left, align 8
  store atomic i32 0, ptr @kor_pool_lock release, align 4
  store i64 %21, ptr %40, align 8
  %43 = getelementptr inbounds nuw i8, ptr %40, i64 16
  br label %44

44:                                               ; preds = %37, %25, %38, %17, %13
  %45 = phi ptr [ null, %13 ], [ %18, %17 ], [ %23, %25 ], [ %43, %38 ], [ null, %37 ]
  ret ptr %45
}

; Function Attrs: nounwind
define dso_local void @kor_pool_free(ptr noundef %0) local_unnamed_addr #0 {
  %2 = icmp eq ptr %0, null
  br i1 %2, label %22, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -16
  %5 = load i64, ptr %4, align 8
  %6 = add i64 %5, -5
  %7 = icmp ult i64 %6, -4
  br i1 %7, label %8, label %9

8:                                                ; preds = %3
  tail call void @free(ptr noundef nonnull %4) #9
  br label %22

9:                                                ; preds = %3
  %10 = atomicrmw xchg ptr @kor_pool_lock, i32 1 seq_cst, align 4
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %19, label %12

12:                                               ; preds = %9, %15
  %13 = load volatile i32, ptr @kor_pool_lock, align 4
  %14 = icmp eq i32 %13, 0
  br i1 %14, label %16, label %15

15:                                               ; preds = %12, %16
  br label %12

16:                                               ; preds = %12
  %17 = atomicrmw xchg ptr @kor_pool_lock, i32 1 seq_cst, align 4
  %18 = icmp eq i32 %17, 0
  br i1 %18, label %19, label %15

19:                                               ; preds = %16, %9
  %20 = getelementptr inbounds nuw ptr, ptr @kor_pool_free_list, i64 %5
  %21 = load ptr, ptr %20, align 8
  store ptr %21, ptr %0, align 8
  store ptr %0, ptr %20, align 8
  store atomic i32 0, ptr @kor_pool_lock release, align 4
  br label %22

22:                                               ; preds = %8, %19, %1
  ret void
}

; Function Attrs: nounwind
define dso_local ptr @kor_str_concat_fast(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = load i64, ptr %3, align 8
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = add nsw i64 %6, %4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24
  %9 = load i64, ptr %8, align 8
  %10 = icmp eq i64 %9, 1
  %11 = add i64 %7, 1
  br i1 %10, label %12, label %45

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %14 = load i64, ptr %13, align 8
  %15 = icmp slt i64 %7, %14
  %16 = load ptr, ptr %0, align 8
  br i1 %15, label %36, label %17

17:                                               ; preds = %12
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %19 = icmp eq ptr %16, %18
  br i1 %19, label %20, label %29

20:                                               ; preds = %17
  %21 = tail call ptr @malloc(i64 noundef %11) #9
  %22 = icmp eq ptr %21, null
  br i1 %22, label %23, label %25

23:                                               ; preds = %20
  %24 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str.7, i64 noundef 0) #9
  br label %60

25:                                               ; preds = %20
  %26 = load ptr, ptr %0, align 8
  %27 = load i64, ptr %3, align 8
  %28 = tail call ptr @memcpy(ptr noundef nonnull %21, ptr noundef %26, i64 noundef %27) #9
  br label %34

29:                                               ; preds = %17
  %30 = tail call ptr @realloc(ptr noundef %16, i64 noundef %11) #9
  %31 = icmp eq ptr %30, null
  br i1 %31, label %32, label %34

32:                                               ; preds = %29
  %33 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str.7, i64 noundef 0) #9
  br label %60

34:                                               ; preds = %29, %25
  %35 = phi ptr [ %21, %25 ], [ %30, %29 ]
  store ptr %35, ptr %0, align 8
  store i64 %11, ptr %13, align 8
  br label %36

36:                                               ; preds = %34, %12
  %37 = phi ptr [ %16, %12 ], [ %35, %34 ]
  %38 = load i64, ptr %3, align 8
  %39 = getelementptr inbounds i8, ptr %37, i64 %38
  %40 = load ptr, ptr %1, align 8
  %41 = load i64, ptr %5, align 8
  %42 = tail call ptr @memcpy(ptr noundef %39, ptr noundef %40, i64 noundef %41) #9
  store i64 %7, ptr %3, align 8
  %43 = load ptr, ptr %0, align 8
  %44 = getelementptr inbounds i8, ptr %43, i64 %7
  store i8 0, ptr %44, align 1
  br label %60

45:                                               ; preds = %2
  %46 = tail call ptr @malloc(i64 noundef %11) #9
  %47 = icmp eq ptr %46, null
  br i1 %47, label %48, label %50

48:                                               ; preds = %45
  %49 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str.7, i64 noundef 0) #9
  br label %60

50:                                               ; preds = %45
  %51 = load ptr, ptr %0, align 8
  %52 = load i64, ptr %3, align 8
  %53 = tail call ptr @memcpy(ptr noundef nonnull %46, ptr noundef %51, i64 noundef %52) #9
  %54 = load i64, ptr %3, align 8
  %55 = getelementptr inbounds i8, ptr %46, i64 %54
  %56 = load ptr, ptr %1, align 8
  %57 = load i64, ptr %5, align 8
  %58 = tail call ptr @memcpy(ptr noundef nonnull %55, ptr noundef %56, i64 noundef %57) #9
  %59 = tail call ptr @kor_str_new(ptr noundef nonnull %46, i64 noundef %7) #9
  tail call void @free(ptr noundef nonnull %46) #9
  tail call void @kor_str_release(ptr noundef nonnull %0) #9
  br label %60

60:                                               ; preds = %23, %32, %48, %50, %36
  %61 = phi ptr [ %0, %36 ], [ %59, %50 ], [ %49, %48 ], [ %33, %32 ], [ %24, %23 ]
  ret ptr %61
}



; Function Attrs: nounwind
define dso_local ptr @kor_int_to_str(i64 noundef %0) local_unnamed_addr #0 {
  %2 = alloca [24 x i8], align 16
  %3 = alloca [24 x i8], align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #11
  %4 = icmp slt i64 %0, 0
  %5 = icmp eq i64 %0, 0
  br i1 %5, label %8, label %6

6:                                                ; preds = %1
  %7 = tail call i64 @llvm.abs.i64(i64 %0, i1 false)
  br label %9

8:                                                ; preds = %1
  store i8 48, ptr %2, align 16
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11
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
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #11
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
  %78 = call ptr @kor_str_new(ptr noundef nonnull %3, i64 noundef %77) #9
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #11
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #11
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
define dso_local ptr @kor_str_adopt(ptr noundef %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #0 {
  %4 = atomicrmw xchg ptr @kor_pool_lock, i32 1 seq_cst, align 4
  %5 = icmp eq i32 %4, 0
  br i1 %5, label %13, label %6

6:                                                ; preds = %3, %9
  %7 = load volatile i32, ptr @kor_pool_lock, align 4
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %10, label %9

9:                                                ; preds = %6, %10
  br label %6

10:                                               ; preds = %6
  %11 = atomicrmw xchg ptr @kor_pool_lock, i32 1 seq_cst, align 4
  %12 = icmp eq i32 %11, 0
  br i1 %12, label %13, label %9

13:                                               ; preds = %10, %3
  %14 = load ptr, ptr getelementptr inbounds nuw (i8, ptr @kor_pool_free_list, i64 16), align 16
  %15 = icmp eq ptr %14, null
  br i1 %15, label %18, label %16

16:                                               ; preds = %13
  %17 = load ptr, ptr %14, align 8
  store ptr %17, ptr getelementptr inbounds nuw (i8, ptr @kor_pool_free_list, i64 16), align 16
  store atomic i32 0, ptr @kor_pool_lock release, align 4
  br label %34

18:                                               ; preds = %13
  %19 = load i64, ptr @kor_pool_left, align 8
  %20 = icmp slt i64 %19, 48
  br i1 %20, label %24, label %21

21:                                               ; preds = %18
  %22 = load ptr, ptr @kor_pool_slab, align 8
  %23 = add nsw i64 %19, -48
  br label %27

24:                                               ; preds = %18
  %25 = tail call ptr @malloc(i64 noundef 65536) #9
  %26 = icmp eq ptr %25, null
  br i1 %26, label %32, label %27

27:                                               ; preds = %24, %21
  %28 = phi i64 [ %23, %21 ], [ 65488, %24 ]
  %29 = phi ptr [ %22, %21 ], [ %25, %24 ]
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 48
  store ptr %30, ptr @kor_pool_slab, align 8
  store i64 %28, ptr @kor_pool_left, align 8
  store atomic i32 0, ptr @kor_pool_lock release, align 4
  store i64 2, ptr %29, align 8
  %31 = getelementptr inbounds nuw i8, ptr %29, i64 16
  br label %34

32:                                               ; preds = %24
  store atomic i32 0, ptr @kor_pool_lock release, align 4
  tail call void @free(ptr noundef %0) #9
  %33 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str.7, i64 noundef 0) #9
  br label %39

34:                                               ; preds = %27, %16
  %35 = phi ptr [ %14, %16 ], [ %31, %27 ]
  store ptr %0, ptr %35, align 8
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 8
  store i64 %1, ptr %36, align 8
  %37 = getelementptr inbounds nuw i8, ptr %35, i64 16
  store i64 %2, ptr %37, align 8
  %38 = getelementptr inbounds nuw i8, ptr %35, i64 24
  store i64 1, ptr %38, align 8
  br label %39

39:                                               ; preds = %34, %32
  %40 = phi ptr [ %33, %32 ], [ %35, %34 ]
  ret ptr %40
}

; Function Attrs: nounwind
define dso_local ptr @kor_str_join(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 {
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = icmp sgt i64 %6, 0
  br i1 %7, label %8, label %44

8:                                                ; preds = %4
  %9 = load ptr, ptr %0, align 8
  %10 = load i64, ptr %9, align 8
  %11 = inttoptr i64 %10 to ptr
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 8
  %13 = load i64, ptr %12, align 8
  %14 = icmp eq i64 %6, 1
  br i1 %14, label %44, label %15

15:                                               ; preds = %8
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %17 = load i64, ptr %16, align 8
  %18 = add nsw i64 %6, -1
  %19 = add nsw i64 %6, -2
  %20 = and i64 %18, 3
  %21 = icmp ult i64 %19, 3
  br i1 %21, label %26, label %22

22:                                               ; preds = %15
  %23 = and i64 %18, -4
  br label %73

24:                                               ; preds = %73
  %25 = icmp eq i64 %20, 0
  br i1 %25, label %44, label %26

26:                                               ; preds = %24, %15
  %27 = phi i64 [ %13, %15 ], [ %107, %24 ]
  %28 = phi i64 [ 1, %15 ], [ %108, %24 ]
  %29 = icmp ne i64 %20, 0
  tail call void @llvm.assume(i1 %29)
  br label %30

30:                                               ; preds = %30, %26
  %31 = phi i64 [ %27, %26 ], [ %40, %30 ]
  %32 = phi i64 [ %28, %26 ], [ %41, %30 ]
  %33 = phi i64 [ 0, %26 ], [ %42, %30 ]
  %34 = getelementptr inbounds nuw i64, ptr %9, i64 %32
  %35 = load i64, ptr %34, align 8
  %36 = inttoptr i64 %35 to ptr
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 8
  %38 = load i64, ptr %37, align 8
  %39 = add nsw i64 %38, %31
  %40 = add nsw i64 %17, %39
  %41 = add nuw nsw i64 %32, 1
  %42 = add i64 %33, 1
  %43 = icmp eq i64 %42, %20
  br i1 %43, label %44, label %30

44:                                               ; preds = %24, %30, %8, %4
  %45 = phi i64 [ 0, %4 ], [ %13, %8 ], [ %107, %24 ], [ %40, %30 ]
  %46 = add i64 %45, 1
  %47 = tail call ptr @malloc(i64 noundef %46) #9
  %48 = icmp eq ptr %47, null
  br i1 %48, label %49, label %50

49:                                               ; preds = %44
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.17, ptr noundef %2, i32 noundef %3) #10
  br label %50

50:                                               ; preds = %44, %49
  %51 = load i64, ptr %5, align 8
  %52 = icmp sgt i64 %51, 0
  br i1 %52, label %53, label %111

53:                                               ; preds = %50
  %54 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %55 = load ptr, ptr %0, align 8
  %56 = load i64, ptr %55, align 8
  %57 = inttoptr i64 %56 to ptr
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 8
  %59 = load i64, ptr %58, align 8
  %60 = icmp eq i64 %59, 4
  br i1 %60, label %66, label %61

61:                                               ; preds = %53
  %62 = getelementptr inbounds nuw i8, ptr %57, i64 8
  %63 = load ptr, ptr %57, align 8
  %64 = tail call ptr @memcpy(ptr noundef %47, ptr noundef %63, i64 noundef %59) #9
  %65 = load i64, ptr %62, align 8
  br label %69

66:                                               ; preds = %53
  %67 = load ptr, ptr %57, align 8
  %68 = tail call ptr @memcpy(ptr noundef %47, ptr noundef %67, i64 noundef 4) #9
  br label %69

69:                                               ; preds = %66, %61
  %70 = phi i64 [ 4, %66 ], [ %65, %61 ]
  %71 = load i64, ptr %5, align 8
  %72 = icmp sgt i64 %71, 1
  br i1 %72, label %113, label %111

73:                                               ; preds = %73, %22
  %74 = phi i64 [ %13, %22 ], [ %107, %73 ]
  %75 = phi i64 [ 1, %22 ], [ %108, %73 ]
  %76 = phi i64 [ 0, %22 ], [ %109, %73 ]
  %77 = getelementptr inbounds nuw i64, ptr %9, i64 %75
  %78 = load i64, ptr %77, align 8
  %79 = inttoptr i64 %78 to ptr
  %80 = getelementptr inbounds nuw i8, ptr %79, i64 8
  %81 = load i64, ptr %80, align 8
  %82 = add nsw i64 %81, %74
  %83 = add nsw i64 %17, %82
  %84 = getelementptr inbounds nuw i64, ptr %9, i64 %75
  %85 = getelementptr inbounds nuw i8, ptr %84, i64 8
  %86 = load i64, ptr %85, align 8
  %87 = inttoptr i64 %86 to ptr
  %88 = getelementptr inbounds nuw i8, ptr %87, i64 8
  %89 = load i64, ptr %88, align 8
  %90 = add nsw i64 %89, %83
  %91 = add nsw i64 %17, %90
  %92 = getelementptr inbounds nuw i64, ptr %9, i64 %75
  %93 = getelementptr inbounds nuw i8, ptr %92, i64 16
  %94 = load i64, ptr %93, align 8
  %95 = inttoptr i64 %94 to ptr
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 8
  %97 = load i64, ptr %96, align 8
  %98 = add nsw i64 %97, %91
  %99 = add nsw i64 %17, %98
  %100 = getelementptr inbounds nuw i64, ptr %9, i64 %75
  %101 = getelementptr inbounds nuw i8, ptr %100, i64 24
  %102 = load i64, ptr %101, align 8
  %103 = inttoptr i64 %102 to ptr
  %104 = getelementptr inbounds nuw i8, ptr %103, i64 8
  %105 = load i64, ptr %104, align 8
  %106 = add nsw i64 %105, %99
  %107 = add nsw i64 %17, %106
  %108 = add nuw nsw i64 %75, 4
  %109 = add i64 %76, 4
  %110 = icmp eq i64 %109, %23
  br i1 %110, label %24, label %73

111:                                              ; preds = %147, %69, %50
  %112 = tail call ptr @kor_str_new(ptr noundef %47, i64 noundef %45) #9
  tail call void @free(ptr noundef %47) #9
  ret ptr %112

113:                                              ; preds = %69, %147
  %114 = phi i64 [ %149, %147 ], [ 1, %69 ]
  %115 = phi i64 [ %148, %147 ], [ %70, %69 ]
  %116 = load ptr, ptr %0, align 8
  %117 = getelementptr inbounds nuw i64, ptr %116, i64 %114
  %118 = load i64, ptr %117, align 8
  %119 = inttoptr i64 %118 to ptr
  %120 = load i64, ptr %54, align 8
  %121 = icmp eq i64 %120, 1
  br i1 %121, label %122, label %127

122:                                              ; preds = %113
  %123 = load ptr, ptr %1, align 8
  %124 = load i8, ptr %123, align 1
  %125 = getelementptr inbounds i8, ptr %47, i64 %115
  store i8 %124, ptr %125, align 1
  %126 = add nsw i64 %115, 1
  br label %133

127:                                              ; preds = %113
  %128 = getelementptr inbounds i8, ptr %47, i64 %115
  %129 = load ptr, ptr %1, align 8
  %130 = tail call ptr @memcpy(ptr noundef %128, ptr noundef %129, i64 noundef %120) #9
  %131 = load i64, ptr %54, align 8
  %132 = add nsw i64 %131, %115
  br label %133

133:                                              ; preds = %122, %127
  %134 = phi i64 [ %126, %122 ], [ %132, %127 ]
  %135 = getelementptr inbounds nuw i8, ptr %119, i64 8
  %136 = load i64, ptr %135, align 8
  %137 = icmp eq i64 %136, 4
  %138 = getelementptr inbounds i8, ptr %47, i64 %134
  %139 = load ptr, ptr %119, align 8
  br i1 %137, label %140, label %143

140:                                              ; preds = %133
  %141 = tail call ptr @memcpy(ptr noundef %138, ptr noundef %139, i64 noundef 4) #9
  %142 = add nsw i64 %134, 4
  br label %147

143:                                              ; preds = %133
  %144 = tail call ptr @memcpy(ptr noundef %138, ptr noundef %139, i64 noundef %136) #9
  %145 = load i64, ptr %135, align 8
  %146 = add nsw i64 %145, %134
  br label %147

147:                                              ; preds = %143, %140
  %148 = phi i64 [ %142, %140 ], [ %146, %143 ]
  %149 = add nuw nsw i64 %114, 1
  %150 = load i64, ptr %5, align 8
  %151 = icmp slt i64 %149, %150
  br i1 %151, label %113, label %111
}

; Function Attrs: nounwind
define dso_local ptr @kor_str_repeat(ptr noundef readonly captures(none) %0, i64 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 {
  %5 = tail call i64 @llvm.smax.i64(i64 %1, i64 0)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %7 = load i64, ptr %6, align 8
  %8 = mul nsw i64 %7, %5
  %9 = add i64 %8, 1
  %10 = tail call ptr @malloc(i64 noundef %9) #9
  %11 = icmp eq ptr %10, null
  br i1 %11, label %12, label %13

12:                                               ; preds = %4
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.17, ptr noundef %2, i32 noundef %3) #10
  br label %13

13:                                               ; preds = %4, %12
  %14 = icmp sgt i64 %1, 0
  br i1 %14, label %17, label %15

15:                                               ; preds = %17, %13
  %16 = tail call ptr @kor_str_new(ptr noundef %10, i64 noundef %8) #9
  tail call void @free(ptr noundef %10) #9
  ret ptr %16

17:                                               ; preds = %13, %17
  %18 = phi i64 [ %24, %17 ], [ 0, %13 ]
  %19 = load i64, ptr %6, align 8
  %20 = mul nsw i64 %19, %18
  %21 = getelementptr inbounds i8, ptr %10, i64 %20
  %22 = load ptr, ptr %0, align 8
  %23 = tail call ptr @memcpy(ptr noundef %21, ptr noundef %22, i64 noundef %19) #9
  %24 = add nuw nsw i64 %18, 1
  %25 = icmp eq i64 %24, %1
  br i1 %25, label %15, label %17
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
  %12 = tail call ptr @malloc(i64 noundef 40) #9
  %13 = icmp eq ptr %12, null
  br i1 %13, label %14, label %15

14:                                               ; preds = %4
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.17, ptr noundef nonnull @.kor.containers.str, i32 noundef 0) #10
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
  %20 = icmp sgt i64 %10, -1
  br i1 %20, label %21, label %27

21:                                               ; preds = %15
  %22 = shl i64 %11, 3
  %23 = tail call ptr @malloc(i64 noundef %22) #9
  %24 = icmp eq ptr %23, null
  br i1 %24, label %25, label %26

25:                                               ; preds = %21
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.17, ptr noundef nonnull @.kor.containers.str, i32 noundef 0) #10
  br label %26

26:                                               ; preds = %25, %21
  store ptr %23, ptr %12, align 8
  store i64 %11, ptr %17, align 8
  br label %27

27:                                               ; preds = %15, %26
  %28 = load i64, ptr %7, align 8
  switch i64 %28, label %32 [
    i64 0, label %35
    i64 1, label %29
  ]

29:                                               ; preds = %27
  %30 = load i64, ptr %5, align 8
  %31 = icmp sgt i64 %30, 0
  br i1 %31, label %44, label %68

32:                                               ; preds = %27
  %33 = load i64, ptr %5, align 8
  %34 = icmp sgt i64 %28, %33
  br i1 %34, label %101, label %75

35:                                               ; preds = %27
  tail call void @kor_str_release(ptr noundef nonnull %12) #9
  %36 = tail call ptr @malloc(i64 noundef 40) #9
  %37 = icmp eq ptr %36, null
  br i1 %37, label %38, label %39

38:                                               ; preds = %35
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.17, ptr noundef nonnull @.kor.containers.str, i32 noundef 0) #10
  br label %39

39:                                               ; preds = %35, %38
  store ptr null, ptr %36, align 8
  %40 = getelementptr inbounds nuw i8, ptr %36, i64 8
  store i64 0, ptr %40, align 8
  %41 = getelementptr inbounds nuw i8, ptr %36, i64 16
  store i64 0, ptr %41, align 8
  %42 = getelementptr inbounds nuw i8, ptr %36, i64 24
  store i64 1, ptr %42, align 8
  %43 = getelementptr inbounds nuw i8, ptr %36, i64 32
  store i64 2, ptr %43, align 8
  br label %108

44:                                               ; preds = %29, %57
  %45 = phi i64 [ %66, %57 ], [ %30, %29 ]
  %46 = phi i64 [ %65, %57 ], [ 0, %29 ]
  %47 = load ptr, ptr %0, align 8
  %48 = getelementptr inbounds i8, ptr %47, i64 %46
  %49 = load ptr, ptr %1, align 8
  %50 = load i8, ptr %49, align 1
  %51 = sext i8 %50 to i32
  %52 = sub nsw i64 %45, %46
  %53 = tail call ptr @memchr(ptr noundef %48, i32 noundef %51, i64 noundef %52) #9
  %54 = icmp eq ptr %53, null
  br i1 %54, label %55, label %57

55:                                               ; preds = %44
  %56 = load i64, ptr %5, align 8
  br label %68

57:                                               ; preds = %44
  %58 = load ptr, ptr %0, align 8
  %59 = ptrtoint ptr %53 to i64
  %60 = ptrtoint ptr %58 to i64
  %61 = sub i64 %59, %60
  %62 = getelementptr inbounds i8, ptr %58, i64 %46
  %63 = sub nsw i64 %61, %46
  %64 = tail call ptr @kor_str_new(ptr noundef %62, i64 noundef %63) #9
  tail call fastcc void @kor_list_push_owned(ptr noundef nonnull %12, ptr noundef %64) #10
  %65 = add nsw i64 %61, 1
  %66 = load i64, ptr %5, align 8
  %67 = icmp slt i64 %65, %66
  br i1 %67, label %44, label %68

68:                                               ; preds = %57, %55, %29
  %69 = phi i64 [ %30, %29 ], [ %56, %55 ], [ %66, %57 ]
  %70 = phi i64 [ 0, %29 ], [ %46, %55 ], [ %65, %57 ]
  %71 = load ptr, ptr %0, align 8
  %72 = getelementptr inbounds i8, ptr %71, i64 %70
  %73 = sub nsw i64 %69, %70
  %74 = tail call ptr @kor_str_new(ptr noundef %72, i64 noundef %73) #9
  tail call fastcc void @kor_list_push_owned(ptr noundef nonnull %12, ptr noundef %74) #10
  br label %108

75:                                               ; preds = %32, %94
  %76 = phi i64 [ %95, %94 ], [ %28, %32 ]
  %77 = phi i64 [ %97, %94 ], [ 0, %32 ]
  %78 = phi i64 [ %96, %94 ], [ 0, %32 ]
  %79 = load ptr, ptr %0, align 8
  %80 = getelementptr inbounds i8, ptr %79, i64 %78
  %81 = load ptr, ptr %1, align 8
  %82 = tail call i32 @memcmp(ptr noundef %80, ptr noundef %81, i64 noundef %76) #9
  %83 = icmp eq i32 %82, 0
  br i1 %83, label %84, label %91

84:                                               ; preds = %75
  %85 = load ptr, ptr %0, align 8
  %86 = getelementptr inbounds i8, ptr %85, i64 %77
  %87 = sub nsw i64 %78, %77
  %88 = tail call ptr @kor_str_new(ptr noundef %86, i64 noundef %87) #9
  tail call fastcc void @kor_list_push_owned(ptr noundef nonnull %12, ptr noundef %88) #10
  %89 = load i64, ptr %7, align 8
  %90 = add nsw i64 %89, %78
  br label %94

91:                                               ; preds = %75
  %92 = add nsw i64 %78, 1
  %93 = load i64, ptr %7, align 8
  br label %94

94:                                               ; preds = %91, %84
  %95 = phi i64 [ %89, %84 ], [ %93, %91 ]
  %96 = phi i64 [ %90, %84 ], [ %92, %91 ]
  %97 = phi i64 [ %90, %84 ], [ %77, %91 ]
  %98 = add nsw i64 %95, %96
  %99 = load i64, ptr %5, align 8
  %100 = icmp sgt i64 %98, %99
  br i1 %100, label %101, label %75

101:                                              ; preds = %94, %32
  %102 = phi i64 [ 0, %32 ], [ %97, %94 ]
  %103 = phi i64 [ %33, %32 ], [ %99, %94 ]
  %104 = load ptr, ptr %0, align 8
  %105 = getelementptr inbounds i8, ptr %104, i64 %102
  %106 = sub nsw i64 %103, %102
  %107 = tail call ptr @kor_str_new(ptr noundef %105, i64 noundef %106) #9
  tail call fastcc void @kor_list_push_owned(ptr noundef nonnull %12, ptr noundef %107) #10
  br label %108

108:                                              ; preds = %68, %101, %39
  %109 = phi ptr [ %36, %39 ], [ %12, %101 ], [ %12, %68 ]
  ret ptr %109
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
  %19 = tail call ptr @malloc(i64 noundef %18) #9
  %20 = icmp eq ptr %19, null
  br i1 %20, label %21, label %22

21:                                               ; preds = %17
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.17, ptr noundef nonnull @.kor.containers.str.25, i32 noundef 0) #10
  br label %22

22:                                               ; preds = %21, %17
  %23 = load ptr, ptr %0, align 8
  %24 = icmp eq ptr %23, null
  br i1 %24, label %30, label %25

25:                                               ; preds = %22
  %26 = load i64, ptr %3, align 8
  %27 = shl i64 %26, 3
  %28 = tail call ptr @memcpy(ptr noundef %19, ptr noundef nonnull %23, i64 noundef %27) #9
  %29 = load ptr, ptr %0, align 8
  tail call void @free(ptr noundef %29) #9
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
  ret void
}

; Function Attrs: nounwind
define dso_local i64 @kor_str_find_from(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) local_unnamed_addr #0 {
  %4 = tail call i64 @llvm.smax.i64(i64 %2, i64 0)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %6 = load i64, ptr %5, align 8
  %7 = icmp sgt i64 %4, %6
  br i1 %7, label %39, label %8

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %10 = load i64, ptr %9, align 8
  switch i64 %10, label %25 [
    i64 0, label %39
    i64 1, label %11
  ]

11:                                               ; preds = %8
  %12 = load ptr, ptr %0, align 8
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 %4
  %14 = load ptr, ptr %1, align 8
  %15 = load i8, ptr %14, align 1
  %16 = sext i8 %15 to i32
  %17 = sub nsw i64 %6, %4
  %18 = tail call ptr @memchr(ptr noundef %13, i32 noundef %16, i64 noundef %17) #9
  %19 = icmp eq ptr %18, null
  br i1 %19, label %39, label %20

20:                                               ; preds = %11
  %21 = load ptr, ptr %0, align 8
  %22 = ptrtoint ptr %18 to i64
  %23 = ptrtoint ptr %21 to i64
  %24 = sub i64 %22, %23
  br label %39

25:                                               ; preds = %8
  %26 = sub nsw i64 %6, %10
  %27 = icmp sgt i64 %4, %26
  br i1 %27, label %39, label %28

28:                                               ; preds = %25, %36
  %29 = phi i64 [ %37, %36 ], [ %4, %25 ]
  %30 = load ptr, ptr %0, align 8
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 %29
  %32 = load ptr, ptr %1, align 8
  %33 = load i64, ptr %9, align 8
  %34 = tail call i32 @memcmp(ptr noundef %31, ptr noundef %32, i64 noundef %33) #9
  %35 = icmp eq i32 %34, 0
  br i1 %35, label %39, label %36

36:                                               ; preds = %28
  %37 = add nuw nsw i64 %29, 1
  %38 = icmp slt i64 %29, %26
  br i1 %38, label %28, label %39

39:                                               ; preds = %28, %36, %25, %20, %11, %8, %3
  %40 = phi i64 [ -1, %11 ], [ -1, %3 ], [ %4, %8 ], [ %24, %20 ], [ -1, %25 ], [ %29, %28 ], [ -1, %36 ]
  ret i64 %40
}

; Function Attrs: nounwind
define dso_local ptr @kor_str_lower(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %3 = load i64, ptr %2, align 8
  %4 = add i64 %3, 1
  %5 = tail call ptr @malloc(i64 noundef %4) #9
  %6 = icmp eq ptr %5, null
  br i1 %6, label %10, label %7

7:                                                ; preds = %1
  %8 = load i64, ptr %2, align 8
  %9 = icmp sgt i64 %8, 0
  br i1 %9, label %15, label %12

10:                                               ; preds = %1
  %11 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str.7, i64 noundef 0) #9
  br label %28

12:                                               ; preds = %15, %7
  %13 = phi i64 [ %8, %7 ], [ %26, %15 ]
  %14 = tail call ptr @kor_str_new(ptr noundef nonnull %5, i64 noundef %13) #9
  tail call void @free(ptr noundef nonnull %5) #9
  br label %28

15:                                               ; preds = %7, %15
  %16 = phi i64 [ %25, %15 ], [ 0, %7 ]
  %17 = load ptr, ptr %0, align 8
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 %16
  %19 = load i8, ptr %18, align 1
  %20 = add i8 %19, -65
  %21 = icmp ult i8 %20, 26
  %22 = or disjoint i8 %19, 32
  %23 = select i1 %21, i8 %22, i8 %19
  %24 = getelementptr inbounds nuw i8, ptr %5, i64 %16
  store i8 %23, ptr %24, align 1
  %25 = add nuw nsw i64 %16, 1
  %26 = load i64, ptr %2, align 8
  %27 = icmp slt i64 %25, %26
  br i1 %27, label %15, label %12

28:                                               ; preds = %12, %10
  %29 = phi ptr [ %11, %10 ], [ %14, %12 ]
  ret ptr %29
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
  %27 = tail call ptr @kor_str_new(ptr noundef %25, i64 noundef %26) #9
  ret ptr %27
}

; Function Attrs: nounwind
define dso_local ptr @kor_file_read(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = load ptr, ptr %0, align 8
  %5 = tail call ptr @fopen(ptr noundef %4, ptr noundef nonnull @.kor.containers.str.8) #9
  %6 = icmp eq ptr %5, null
  br i1 %6, label %7, label %12

7:                                                ; preds = %3
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.9, ptr noundef %1, i32 noundef %2) #10
  %8 = load i32, ptr @kor_err_flag, align 4
  %9 = icmp eq i32 %8, 0
  br i1 %9, label %12, label %10

10:                                               ; preds = %7
  %11 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str.7, i64 noundef 0) #9
  br label %42

12:                                               ; preds = %7, %3
  %13 = tail call ptr @malloc(i64 noundef 4097) #9
  %14 = icmp eq ptr %13, null
  br i1 %14, label %15, label %16

15:                                               ; preds = %12
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.17, ptr noundef %1, i32 noundef %2) #10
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
  %25 = tail call ptr @malloc(i64 noundef %24) #9
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %22
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.17, ptr noundef %1, i32 noundef %2) #10
  br label %28

28:                                               ; preds = %22, %27
  %29 = tail call ptr @memcpy(ptr noundef %25, ptr noundef %18, i64 noundef %19) #9
  tail call void @free(ptr noundef %18) #9
  br label %30

30:                                               ; preds = %28, %17
  %31 = phi ptr [ %25, %28 ], [ %18, %17 ]
  %32 = phi i64 [ %23, %28 ], [ %20, %17 ]
  %33 = getelementptr inbounds i8, ptr %31, i64 %19
  %34 = sub nsw i64 %32, %19
  %35 = tail call i64 @fread(ptr noundef %33, i64 noundef 1, i64 noundef %34, ptr noundef %5) #9
  %36 = icmp eq i64 %35, 0
  %37 = add nsw i64 %35, %19
  br i1 %36, label %38, label %17

38:                                               ; preds = %30
  %39 = tail call i32 @fclose(ptr noundef %5) #9
  %40 = getelementptr inbounds i8, ptr %31, i64 %37
  store i8 0, ptr %40, align 1
  %41 = tail call ptr @kor_str_new(ptr noundef %31, i64 noundef %37) #9
  tail call void @free(ptr noundef %31) #9
  br label %42

42:                                               ; preds = %38, %10
  %43 = phi ptr [ %11, %10 ], [ %41, %38 ]
  ret ptr %43
}




; Function Attrs: nounwind
define dso_local void @kor_file_write(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i64 noundef %2, ptr noundef %3, i32 noundef %4) local_unnamed_addr #0 {
  %6 = load ptr, ptr %0, align 8
  %7 = icmp eq i64 %2, 0
  %8 = select i1 %7, ptr @.kor.containers.str.11, ptr @.kor.containers.str.10
  %9 = tail call ptr @fopen(ptr noundef %6, ptr noundef nonnull %8) #9
  %10 = icmp eq ptr %9, null
  br i1 %10, label %11, label %14

11:                                               ; preds = %5
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.12, ptr noundef %3, i32 noundef %4) #10
  %12 = load i32, ptr @kor_err_flag, align 4
  %13 = icmp eq i32 %12, 0
  br i1 %13, label %14, label %25

14:                                               ; preds = %11, %5
  %15 = load ptr, ptr %1, align 8
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %17 = load i64, ptr %16, align 8
  %18 = tail call i64 @fwrite(ptr noundef %15, i64 noundef 1, i64 noundef %17, ptr noundef %9) #9
  %19 = tail call i32 @fclose(ptr noundef %9) #9
  %20 = load i64, ptr %16, align 8
  %21 = icmp ne i64 %18, %20
  %22 = icmp ne i32 %19, 0
  %23 = select i1 %21, i1 true, i1 %22
  br i1 %23, label %24, label %25

24:                                               ; preds = %14
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.13, ptr noundef %3, i32 noundef %4) #10
  br label %25

25:                                               ; preds = %24, %14, %11
  ret void
}


; Function Attrs: nounwind
define dso_local i64 @kor_file_size(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = alloca [4096 x i8], align 16
  %5 = load ptr, ptr %0, align 8
  %6 = tail call ptr @fopen(ptr noundef %5, ptr noundef nonnull @.kor.containers.str.8) #9
  %7 = icmp eq ptr %6, null
  br i1 %7, label %8, label %11

8:                                                ; preds = %3
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.9, ptr noundef %1, i32 noundef %2) #10
  %9 = load i32, ptr @kor_err_flag, align 4
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %11, label %19

11:                                               ; preds = %8, %3
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #11
  br label %12

12:                                               ; preds = %12, %11
  %13 = phi i64 [ 0, %11 ], [ %16, %12 ]
  %14 = call i64 @fread(ptr noundef nonnull %4, i64 noundef 1, i64 noundef 4096, ptr noundef %6) #9
  %15 = icmp eq i64 %14, 0
  %16 = add nsw i64 %14, %13
  br i1 %15, label %17, label %12

17:                                               ; preds = %12
  %18 = call i32 @fclose(ptr noundef %6) #9
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #11
  br label %19

19:                                               ; preds = %8, %17
  %20 = phi i64 [ %16, %17 ], [ 0, %8 ]
  ret i64 %20
}

; Function Attrs: nounwind
define dso_local range(i64 0, 2) i64 @kor_file_remove(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 {
  %2 = load ptr, ptr %0, align 8
  %3 = tail call i32 @remove(ptr noundef %2) #9
  %4 = icmp eq i32 %3, 0
  %5 = zext i1 %4 to i64
  ret i64 %5
}


; Function Attrs: nounwind
define dso_local range(i64 0, 2) i64 @kor_file_rename(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 {
  %3 = load ptr, ptr %0, align 8
  %4 = load ptr, ptr %1, align 8
  %5 = tail call i32 @rename(ptr noundef %3, ptr noundef %4) #9
  %6 = icmp eq i32 %5, 0
  %7 = zext i1 %6 to i64
  ret i64 %7
}


; Function Attrs: nounwind
define dso_local ptr @kor_file_read_lines(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = load ptr, ptr %0, align 8
  %5 = tail call ptr @fopen(ptr noundef %4, ptr noundef nonnull @.kor.containers.str.8) #9
  %6 = icmp eq ptr %5, null
  br i1 %6, label %7, label %12

7:                                                ; preds = %3
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.9, ptr noundef %1, i32 noundef %2) #10
  %8 = load i32, ptr @kor_err_flag, align 4
  %9 = icmp eq i32 %8, 0
  br i1 %9, label %12, label %10

10:                                               ; preds = %7
  %11 = tail call ptr @kor_str_new(ptr noundef nonnull @.kor.containers.str.7, i64 noundef 0) #9
  br label %85

12:                                               ; preds = %7, %3
  %13 = tail call ptr @malloc(i64 noundef 4097) #9
  %14 = icmp eq ptr %13, null
  br i1 %14, label %15, label %16

15:                                               ; preds = %12
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.17, ptr noundef %1, i32 noundef %2) #10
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
  %25 = tail call ptr @malloc(i64 noundef %24) #9
  %26 = icmp eq ptr %25, null
  br i1 %26, label %27, label %28

27:                                               ; preds = %22
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.17, ptr noundef %1, i32 noundef %2) #10
  br label %28

28:                                               ; preds = %22, %27
  %29 = tail call ptr @memcpy(ptr noundef %25, ptr noundef %18, i64 noundef %19) #9
  tail call void @free(ptr noundef %18) #9
  br label %30

30:                                               ; preds = %28, %17
  %31 = phi ptr [ %25, %28 ], [ %18, %17 ]
  %32 = phi i64 [ %23, %28 ], [ %20, %17 ]
  %33 = getelementptr inbounds i8, ptr %31, i64 %19
  %34 = sub nsw i64 %32, %19
  %35 = tail call i64 @fread(ptr noundef %33, i64 noundef 1, i64 noundef %34, ptr noundef %5) #9
  %36 = icmp eq i64 %35, 0
  %37 = add i64 %35, %19
  br i1 %36, label %38, label %17

38:                                               ; preds = %30
  %39 = tail call i32 @fclose(ptr noundef %5) #9
  %40 = tail call ptr @malloc(i64 noundef 40) #9
  %41 = icmp eq ptr %40, null
  br i1 %41, label %42, label %43

42:                                               ; preds = %38
  tail call fastcc void @kor_fail(ptr noundef nonnull @.kor.containers.str.17, ptr noundef nonnull @.kor.containers.str, i32 noundef 0) #10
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
  %48 = icmp sgt i64 %37, 0
  br i1 %48, label %52, label %49

49:                                               ; preds = %75, %43
  %50 = phi i64 [ 0, %43 ], [ %77, %75 ]
  %51 = icmp slt i64 %50, %37
  br i1 %51, label %79, label %84

52:                                               ; preds = %43, %75
  %53 = phi i64 [ %76, %75 ], [ 0, %43 ]
  %54 = phi i64 [ %77, %75 ], [ 0, %43 ]
  %55 = getelementptr inbounds nuw i8, ptr %31, i64 %53
  %56 = load i8, ptr %55, align 1
  %57 = icmp eq i8 %56, 10
  br i1 %57, label %60, label %58

58:                                               ; preds = %52
  %59 = add nuw nsw i64 %53, 1
  br label %75

60:                                               ; preds = %52
  %61 = icmp sgt i64 %53, %54
  br i1 %61, label %62, label %68

62:                                               ; preds = %60
  %63 = add nsw i64 %53, -1
  %64 = getelementptr inbounds i8, ptr %31, i64 %63
  %65 = load i8, ptr %64, align 1
  %66 = icmp eq i8 %65, 13
  %67 = select i1 %66, i64 %63, i64 %53
  br label %68

68:                                               ; preds = %62, %60
  %69 = phi i64 [ %53, %60 ], [ %67, %62 ]
  %70 = getelementptr inbounds i8, ptr %31, i64 %54
  %71 = sub nsw i64 %69, %54
  %72 = tail call ptr @kor_str_new(ptr noundef %70, i64 noundef %71) #9
  %73 = ptrtoint ptr %72 to i64
  tail call void @kor_list_append(ptr noundef nonnull %40, i64 noundef %73, ptr noundef %1, i32 noundef %2) #10
  tail call void @kor_str_release(ptr noundef %72) #9
  %74 = add nuw nsw i64 %53, 1
  br label %75

75:                                               ; preds = %58, %68
  %76 = phi i64 [ %59, %58 ], [ %74, %68 ]
  %77 = phi i64 [ %54, %58 ], [ %74, %68 ]
  %78 = icmp eq i64 %76, %37
  br i1 %78, label %49, label %52

79:                                               ; preds = %49
  %80 = getelementptr inbounds i8, ptr %31, i64 %50
  %81 = sub nsw i64 %37, %50
  %82 = tail call ptr @kor_str_new(ptr noundef %80, i64 noundef %81) #9
  %83 = ptrtoint ptr %82 to i64
  tail call void @kor_list_append(ptr noundef nonnull %40, i64 noundef %83, ptr noundef %1, i32 noundef %2) #10
  tail call void @kor_str_release(ptr noundef %82) #9
  br label %84

84:                                               ; preds = %79, %49
  tail call void @free(ptr noundef %31) #9
  br label %85

85:                                               ; preds = %84, %10
  %86 = phi ptr [ %11, %10 ], [ %40, %84 ]
  ret ptr %86
}

; Function Attrs: nounwind
define dso_local range(i64 0, 2) i64 @kor_file_exists(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 {
  %2 = load ptr, ptr %0, align 8
  %3 = tail call ptr @fopen(ptr noundef %2, ptr noundef nonnull @.kor.containers.str.8) #9
  %4 = icmp eq ptr %3, null
  br i1 %4, label %7, label %5

5:                                                ; preds = %1
  %6 = tail call i32 @fclose(ptr noundef nonnull %3) #9
  br label %7

7:                                                ; preds = %1, %5
  %8 = phi i64 [ 1, %5 ], [ 0, %1 ]
  ret i64 %8
}

; Function Attrs: nounwind
define dso_local void @kor_dict_print(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 {
  %2 = tail call ptr @kor_stdout() #9
  %3 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.14, ptr noundef %2) #9
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %5 = load i64, ptr %4, align 8
  %6 = icmp sgt i64 %5, 0
  br i1 %6, label %7, label %9

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 32
  br label %11

9:                                                ; preds = %37, %1
  %10 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.16, ptr noundef %2) #9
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
  %23 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.4, ptr noundef %2) #9
  %24 = load ptr, ptr %0, align 8
  br label %25

25:                                               ; preds = %22, %20
  %26 = phi ptr [ %24, %22 ], [ %15, %20 ]
  %27 = add nsw i64 %14, 1
  %28 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %26, i64 %13
  %29 = load ptr, ptr %28, align 8
  tail call void @kor_print_str(ptr noundef %29) #9
  %30 = tail call i32 @fputs(ptr noundef nonnull @.kor.containers.str.15, ptr noundef %2) #9
  %31 = load ptr, ptr %0, align 8
  %32 = getelementptr inbounds nuw %struct.KorDictEntry, ptr %31, i64 %13
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 16
  %34 = load i64, ptr %33, align 8
  %35 = load i64, ptr %8, align 8
  tail call fastcc void @kor_print_word(i64 noundef %34, i64 noundef %35) #10
  %36 = load i64, ptr %4, align 8
  br label %37

37:                                               ; preds = %11, %25
  %38 = phi i64 [ %12, %11 ], [ %36, %25 ]
  %39 = phi i64 [ %14, %11 ], [ %27, %25 ]
  %40 = add nuw nsw i64 %13, 1
  %41 = icmp slt i64 %40, %38
  br i1 %41, label %11, label %9
}









; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #6

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #6

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare range(i32 -1, 2) i32 @llvm.scmp.i32.i64(i64, i64) #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.abs.i64(i64, i1 immarg) #7

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #8

attributes #0 = { nounwind "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #9 = { nobuiltin nounwind "no-builtins" }
attributes #10 = { nobuiltin "no-builtins" }
attributes #11 = { nounwind }


