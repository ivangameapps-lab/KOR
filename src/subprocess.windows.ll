; ===== Subprocess KOR =====
; Сгенерировано из subprocess_windows.c командой tools/gen-subprocess.ps1.


$"kor_subprocess_windows__02JDPG@rb?$AA@" = comdat any

$"kor_subprocess_windows__00CNPNBAHC@?$AA@" = comdat any

@"kor_subprocess_windows__02JDPG@rb?$AA@" = linkonce_odr dso_local unnamed_addr constant [3 x i8] c"rb\00", comdat, align 1
@"kor_subprocess_windows__00CNPNBAHC@?$AA@" = linkonce_odr dso_local unnamed_addr constant [1 x i8] zeroinitializer, comdat, align 1

; Function Attrs: nounwind
define dso_local ptr @kor_run_capture(ptr noundef readonly captures(none) %0) local_unnamed_addr uwtable {
  %2 = load ptr, ptr %0, align 8
  %3 = tail call ptr @_popen(ptr noundef %2, ptr noundef nonnull @"kor_subprocess_windows__02JDPG@rb?$AA@")
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %7

5:                                                ; preds = %1
  %6 = tail call ptr @kor_str_new(ptr noundef nonnull @"kor_subprocess_windows__00CNPNBAHC@?$AA@", i64 noundef 0)
  br label %39

7:                                                ; preds = %1
  %8 = tail call noalias ptr @malloc(i64 noundef 4097)
  %9 = icmp eq ptr %8, null
  br i1 %9, label %10, label %13

10:                                               ; preds = %7
  %11 = tail call i32 @_pclose(ptr noundef nonnull %3)
  %12 = tail call ptr @kor_str_new(ptr noundef nonnull @"kor_subprocess_windows__00CNPNBAHC@?$AA@", i64 noundef 0)
  br label %39

13:                                               ; preds = %7, %25
  %14 = phi ptr [ %26, %25 ], [ %8, %7 ]
  %15 = phi i64 [ %32, %25 ], [ 0, %7 ]
  %16 = phi i64 [ %27, %25 ], [ 4096, %7 ]
  %17 = icmp eq i64 %15, %16
  br i1 %17, label %18, label %25

18:                                               ; preds = %13
  %19 = shl nsw i64 %15, 1
  %20 = or disjoint i64 %19, 1
  %21 = tail call noalias ptr @malloc(i64 noundef %20)
  %22 = icmp eq ptr %21, null
  br i1 %22, label %33, label %23

23:                                               ; preds = %18
  %24 = tail call ptr @memcpy(ptr noundef nonnull %21, ptr noundef %14, i64 noundef %15)
  tail call void @free(ptr noundef %14)
  br label %25

25:                                               ; preds = %23, %13
  %26 = phi ptr [ %21, %23 ], [ %14, %13 ]
  %27 = phi i64 [ %19, %23 ], [ %16, %13 ]
  %28 = sub nsw i64 %27, %15
  %29 = getelementptr inbounds i8, ptr %26, i64 %15
  %30 = tail call i64 @fread(ptr noundef %29, i64 noundef 1, i64 noundef %28, ptr noundef nonnull %3)
  %31 = icmp eq i64 %30, 0
  %32 = add nsw i64 %30, %15
  br i1 %31, label %33, label %13

33:                                               ; preds = %18, %25
  %34 = phi ptr [ %26, %25 ], [ %14, %18 ]
  %35 = phi i64 [ %32, %25 ], [ %15, %18 ]
  %36 = tail call i32 @_pclose(ptr noundef nonnull %3)
  %37 = getelementptr inbounds i8, ptr %34, i64 %35
  store i8 0, ptr %37, align 1
  %38 = tail call ptr @kor_str_new(ptr noundef %34, i64 noundef %35)
  tail call void @free(ptr noundef %34)
  br label %39

39:                                               ; preds = %10, %33, %5
  %40 = phi ptr [ %6, %5 ], [ %12, %10 ], [ %38, %33 ]
  ret ptr %40
}








; Function Attrs: nounwind
define dso_local range(i64 -2147483648, 2147483648) i64 @kor_run_status(ptr noundef readonly captures(none) %0) local_unnamed_addr uwtable {
  %2 = load ptr, ptr %0, align 8
  %3 = tail call i32 @system(ptr noundef %2)
  %4 = sext i32 %3 to i64
  ret i64 %4
}




