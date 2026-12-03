; ===== CLI-рантайм KOR =====
; Сгенерировано из cli.c командой tools/gen-cli.ps1.


%union._LARGE_INTEGER = type { i64 }

$"kor_cli__00CNPNBAHC@?$AA@" = comdat any

@"kor_cli__00CNPNBAHC@?$AA@" = linkonce_odr dso_local unnamed_addr constant [1 x i8] zeroinitializer, comdat, align 1
@kor_clock_us.kor_clock_calls = internal global i64 0, align 8

; Function Attrs: nounwind
define dso_local ptr @kor_args() local_unnamed_addr uwtable {
  %1 = tail call ptr @kor_list_new(i64 noundef 2, i64 noundef 0)
  %2 = load i32, ptr @kor_argc, align 4
  %3 = icmp sgt i32 %2, 1
  br i1 %3, label %4, label %15

4:                                                ; preds = %0, %4
  %5 = phi i64 [ %11, %4 ], [ 1, %0 ]
  %6 = load ptr, ptr @kor_argv, align 8
  %7 = getelementptr inbounds nuw ptr, ptr %6, i64 %5
  %8 = load ptr, ptr %7, align 8
  %9 = tail call fastcc ptr @kor_text_from_native(ptr noundef %8)
  %10 = ptrtoint ptr %9 to i64
  tail call void @kor_list_append(ptr noundef %1, i64 noundef %10, ptr noundef null, i32 noundef 0)
  tail call void @kor_str_release(ptr noundef %9)
  %11 = add nuw nsw i64 %5, 1
  %12 = load i32, ptr @kor_argc, align 4
  %13 = sext i32 %12 to i64
  %14 = icmp slt i64 %11, %13
  br i1 %14, label %4, label %15

15:                                               ; preds = %4, %0
  ret ptr %1
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)


; Function Attrs: nounwind
define internal fastcc ptr @kor_text_from_native(ptr noundef %0) unnamed_addr uwtable {
  %2 = tail call i32 @MultiByteToWideChar(i32 noundef 0, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef null, i32 noundef 0)
  %3 = icmp slt i32 %2, 2
  br i1 %3, label %4, label %6

4:                                                ; preds = %1
  %5 = tail call ptr @kor_str_new(ptr noundef nonnull @"kor_cli__00CNPNBAHC@?$AA@", i64 noundef 0)
  br label %29

6:                                                ; preds = %1
  %7 = shl nuw i32 %2, 1
  %8 = zext i32 %7 to i64
  %9 = tail call noalias ptr @malloc(i64 noundef %8)
  %10 = icmp eq ptr %9, null
  br i1 %10, label %11, label %13

11:                                               ; preds = %6
  %12 = tail call ptr @kor_str_new(ptr noundef nonnull @"kor_cli__00CNPNBAHC@?$AA@", i64 noundef 0)
  br label %29

13:                                               ; preds = %6
  %14 = tail call i32 @MultiByteToWideChar(i32 noundef 0, i32 noundef 0, ptr noundef %0, i32 noundef -1, ptr noundef nonnull %9, i32 noundef %2)
  %15 = tail call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %9, i32 noundef -1, ptr noundef null, i32 noundef 0, ptr noundef null, ptr noundef null)
  %16 = icmp slt i32 %15, 2
  br i1 %16, label %17, label %19

17:                                               ; preds = %13
  tail call void @free(ptr noundef nonnull %9)
  %18 = tail call ptr @kor_str_new(ptr noundef nonnull @"kor_cli__00CNPNBAHC@?$AA@", i64 noundef 0)
  br label %29

19:                                               ; preds = %13
  %20 = zext nneg i32 %15 to i64
  %21 = tail call noalias ptr @malloc(i64 noundef %20)
  %22 = icmp eq ptr %21, null
  br i1 %22, label %23, label %25

23:                                               ; preds = %19
  tail call void @free(ptr noundef nonnull %9)
  %24 = tail call ptr @kor_str_new(ptr noundef nonnull @"kor_cli__00CNPNBAHC@?$AA@", i64 noundef 0)
  br label %29

25:                                               ; preds = %19
  %26 = tail call i32 @WideCharToMultiByte(i32 noundef 65001, i32 noundef 0, ptr noundef nonnull %9, i32 noundef -1, ptr noundef nonnull %21, i32 noundef %15, ptr noundef null, ptr noundef null)
  %27 = add nsw i64 %20, -1
  %28 = tail call ptr @kor_str_new(ptr noundef nonnull %21, i64 noundef %27)
  tail call void @free(ptr noundef nonnull %21)
  tail call void @free(ptr noundef nonnull %9)
  br label %29

29:                                               ; preds = %11, %23, %25, %17, %4
  %30 = phi ptr [ %5, %4 ], [ %12, %11 ], [ %18, %17 ], [ %24, %23 ], [ %28, %25 ]
  ret ptr %30
}



; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)

; Function Attrs: nounwind
define dso_local ptr @kor_env(ptr noundef readonly captures(none) %0) local_unnamed_addr uwtable {
  %2 = load ptr, ptr %0, align 8
  %3 = tail call ptr @getenv(ptr noundef %2)
  %4 = icmp eq ptr %3, null
  br i1 %4, label %5, label %7

5:                                                ; preds = %1
  %6 = tail call ptr @kor_str_new(ptr noundef nonnull @"kor_cli__00CNPNBAHC@?$AA@", i64 noundef 0)
  br label %9

7:                                                ; preds = %1
  %8 = tail call fastcc ptr @kor_text_from_native(ptr noundef nonnull %3)
  br label %9

9:                                                ; preds = %7, %5
  %10 = phi ptr [ %6, %5 ], [ %8, %7 ]
  ret ptr %10
}



; Function Attrs: nounwind
define dso_local i64 @kor_clock_ms() local_unnamed_addr uwtable {
  %1 = tail call i64 @GetTickCount64()
  ret i64 %1
}


; Function Attrs: nounwind
define dso_local i64 @kor_clock_us() local_unnamed_addr uwtable {
  %1 = alloca %union._LARGE_INTEGER, align 8
  %2 = alloca %union._LARGE_INTEGER, align 8
  %3 = load atomic volatile i64, ptr @kor_clock_us.kor_clock_calls acquire, align 8
  %4 = add nsw i64 %3, 1
  store atomic volatile i64 %4, ptr @kor_clock_us.kor_clock_calls release, align 8
  call void @llvm.lifetime.start.p0(ptr nonnull %1)
  call void @llvm.lifetime.start.p0(ptr nonnull %2)
  %5 = call i32 @QueryPerformanceFrequency(ptr noundef nonnull %1)
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %13, label %7

7:                                                ; preds = %0
  %8 = call i32 @QueryPerformanceCounter(ptr noundef nonnull %2)
  %9 = load i64, ptr %2, align 8
  %10 = mul nsw i64 %9, 1000000
  %11 = load i64, ptr %1, align 8
  %12 = sdiv i64 %10, %11
  br label %13

13:                                               ; preds = %0, %7
  %14 = phi i64 [ %12, %7 ], [ 0, %0 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %2)
  call void @llvm.lifetime.end.p0(ptr nonnull %1)
  ret i64 %14
}



; Function Attrs: nounwind
define dso_local ptr @kor_now() local_unnamed_addr uwtable {
  %1 = alloca [20 x i8], align 16
  %2 = tail call i64 @time(ptr noundef null)
  %3 = sdiv i64 %2, 86400
  %4 = srem i64 %2, 86400
  %5 = add nsw i64 %3, 719468
  %6 = icmp sgt i64 %2, -62162121600
  %7 = add nsw i64 %3, 573372
  %8 = select i1 %6, i64 %5, i64 %7
  %9 = sdiv i64 %8, 146097
  %10 = mul nsw i64 %9, -146097
  %11 = add nsw i64 %10, %5
  %12 = sdiv i64 %11, -1460
  %13 = add nsw i64 %12, %11
  %14 = sdiv i64 %11, 36524
  %15 = add nsw i64 %13, %14
  %16 = sdiv i64 %11, -146096
  %17 = add nsw i64 %15, %16
  %18 = sdiv i64 %17, 365
  %19 = mul nsw i64 %9, 400
  %20 = add nsw i64 %18, %19
  %21 = mul nsw i64 %18, -365
  %22 = sdiv i64 %17, -1460
  %23 = sdiv i64 %17, 36500
  %24 = add nsw i64 %22, %11
  %25 = add nsw i64 %24, %23
  %26 = add nsw i64 %25, %21
  %27 = mul nsw i64 %26, 5
  %28 = add nsw i64 %27, 2
  %29 = sdiv i64 %28, 153
  %30 = mul nsw i64 %29, 153
  %31 = add nsw i64 %30, 2
  %32 = sdiv i64 %31, -5
  %33 = add nsw i64 %26, 1
  %34 = add nsw i64 %33, %32
  %35 = icmp slt i64 %26, 306
  %36 = select i1 %35, i64 3, i64 -9
  %37 = add nsw i64 %29, %36
  %38 = icmp slt i64 %37, 3
  %39 = zext i1 %38 to i64
  %40 = add nsw i64 %20, %39
  %41 = trunc nsw i64 %4 to i32
  %42 = sdiv i32 %41, 3600
  %43 = mul nsw i32 %42, -3600
  %44 = trunc nsw i64 %4 to i32
  %45 = add nsw i32 %43, %44
  %46 = sdiv i32 %45, 60
  %47 = srem i32 %41, 60
  call void @llvm.lifetime.start.p0(ptr nonnull %1)
  %48 = sdiv i64 %40, 1000
  %49 = trunc nsw i64 %48 to i32
  %50 = srem i32 %49, 10
  %51 = trunc nsw i32 %50 to i8
  %52 = add nsw i8 %51, 48
  store i8 %52, ptr %1, align 16
  %53 = sdiv i64 %40, 100
  %54 = srem i64 %53, 10
  %55 = trunc nsw i64 %54 to i8
  %56 = add nsw i8 %55, 48
  %57 = getelementptr inbounds nuw i8, ptr %1, i64 1
  store i8 %56, ptr %57, align 1
  %58 = sdiv i64 %40, 10
  %59 = srem i64 %58, 10
  %60 = trunc nsw i64 %59 to i8
  %61 = add nsw i8 %60, 48
  %62 = getelementptr inbounds nuw i8, ptr %1, i64 2
  store i8 %61, ptr %62, align 2
  %63 = srem i64 %40, 10
  %64 = trunc nsw i64 %63 to i8
  %65 = add nsw i8 %64, 48
  %66 = getelementptr inbounds nuw i8, ptr %1, i64 3
  store i8 %65, ptr %66, align 1
  %67 = getelementptr inbounds nuw i8, ptr %1, i64 4
  store i8 45, ptr %67, align 4
  %68 = sdiv i64 %37, 10
  %69 = srem i64 %68, 10
  %70 = trunc nsw i64 %69 to i8
  %71 = add nsw i8 %70, 48
  %72 = getelementptr inbounds nuw i8, ptr %1, i64 5
  store i8 %71, ptr %72, align 1
  %73 = srem i64 %37, 10
  %74 = trunc nsw i64 %73 to i8
  %75 = add nsw i8 %74, 48
  %76 = getelementptr inbounds nuw i8, ptr %1, i64 6
  store i8 %75, ptr %76, align 2
  %77 = getelementptr inbounds nuw i8, ptr %1, i64 7
  store i8 45, ptr %77, align 1
  %78 = sdiv i64 %34, 10
  %79 = srem i64 %78, 10
  %80 = trunc nsw i64 %79 to i8
  %81 = add nsw i8 %80, 48
  %82 = getelementptr inbounds nuw i8, ptr %1, i64 8
  store i8 %81, ptr %82, align 8
  %83 = srem i64 %34, 10
  %84 = trunc nsw i64 %83 to i8
  %85 = add nsw i8 %84, 48
  %86 = getelementptr inbounds nuw i8, ptr %1, i64 9
  store i8 %85, ptr %86, align 1
  %87 = getelementptr inbounds nuw i8, ptr %1, i64 10
  store i8 32, ptr %87, align 2
  %88 = sdiv i32 %41, 36000
  %89 = trunc nsw i32 %88 to i8
  %90 = add nsw i8 %89, 48
  %91 = getelementptr inbounds nuw i8, ptr %1, i64 11
  store i8 %90, ptr %91, align 1
  %92 = trunc nsw i32 %42 to i8
  %93 = srem i8 %92, 10
  %94 = add nsw i8 %93, 48
  %95 = getelementptr inbounds nuw i8, ptr %1, i64 12
  store i8 %94, ptr %95, align 4
  %96 = getelementptr inbounds nuw i8, ptr %1, i64 13
  store i8 58, ptr %96, align 1
  %97 = sdiv i32 %45, 600
  %98 = trunc nsw i32 %97 to i16
  %99 = srem i16 %98, 10
  %100 = trunc nsw i16 %99 to i8
  %101 = add nsw i8 %100, 48
  %102 = getelementptr inbounds nuw i8, ptr %1, i64 14
  store i8 %101, ptr %102, align 2
  %103 = trunc nsw i32 %46 to i16
  %104 = srem i16 %103, 10
  %105 = trunc nsw i16 %104 to i8
  %106 = add nsw i8 %105, 48
  %107 = getelementptr inbounds nuw i8, ptr %1, i64 15
  store i8 %106, ptr %107, align 1
  %108 = getelementptr inbounds nuw i8, ptr %1, i64 16
  store i8 58, ptr %108, align 16
  %109 = trunc nsw i32 %47 to i8
  %110 = sdiv i8 %109, 10
  %111 = add nsw i8 %110, 48
  %112 = getelementptr inbounds nuw i8, ptr %1, i64 17
  store i8 %111, ptr %112, align 1
  %113 = srem i8 %109, 10
  %114 = add nsw i8 %113, 48
  %115 = getelementptr inbounds nuw i8, ptr %1, i64 18
  store i8 %114, ptr %115, align 2
  %116 = call ptr @kor_str_new(ptr noundef nonnull %1, i64 noundef 19)
  call void @llvm.lifetime.end.p0(ptr nonnull %1)
  ret ptr %116
}








