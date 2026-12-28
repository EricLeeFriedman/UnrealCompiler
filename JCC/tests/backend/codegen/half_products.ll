; The upper and the lower half of the product of two numbers of 64 bits.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.33.0"

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i64 0, -1) i64 @"?high@@YA_K_K0@Z"(i64 noundef %0, i64 noundef %1) local_unnamed_addr #0 {
  %3 = zext i64 %0 to i128
  %4 = zext i64 %1 to i128
  %5 = mul nuw i128 %4, %3
  %6 = lshr i128 %5, 64
  %7 = trunc nuw i128 %6 to i64
  ret i64 %7
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i64 -4611686018427387904, 4611686018427387905) i64 @"?highs@@YA_J_J0@Z"(i64 noundef %0, i64 noundef %1) local_unnamed_addr #0 {
  %3 = sext i64 %0 to i128
  %4 = sext i64 %1 to i128
  %5 = mul nsw i128 %4, %3
  %6 = lshr i128 %5, 64
  %7 = trunc nuw i128 %6 to i64
  ret i64 %7
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @"?mixed@@YA_K_K@Z"(i64 noundef %0) local_unnamed_addr #0 {
  %2 = zext i64 %0 to i128
  %3 = mul nuw i128 %2, 11400714819323198485
  %4 = lshr i128 %3, 64
  %5 = trunc nuw i128 %4 to i64
  %6 = mul i64 %0, -7046029254386353131
  %7 = xor i64 %6, %5
  ret i64 %7
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @"?low@@YA_K_K0@Z"(i64 noundef %0, i64 noundef %1) local_unnamed_addr #0 {
  %3 = mul i64 %1, %0
  ret i64 %3
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i64 0, -1) i64 @"?same@@YA_K_K@Z"(i64 noundef %0) local_unnamed_addr #0 {
  %2 = zext i64 %0 to i128
  %3 = mul nuw i128 %2, %2
  %4 = lshr i128 %3, 64
  %5 = trunc nuw i128 %4 to i64
  ret i64 %5
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @"?other@@YA_K_K_J@Z"(i64 noundef %0, i64 noundef %1) local_unnamed_addr #0 {
  %3 = zext i64 %0 to i128
  %4 = sext i64 %1 to i128
  %5 = mul nsw i128 %4, %3
  %6 = lshr i128 %5, 64
  %7 = trunc nuw i128 %6 to i64
  ret i64 %7
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i64 @"?many@@YA_KPEA_KH@Z"(ptr nocapture noundef readonly %0, i32 noundef %1) local_unnamed_addr #1 {
  %3 = icmp sgt i32 %1, 0
  br i1 %3, label %4, label %24

4:                                                ; preds = %2
  %5 = zext nneg i32 %1 to i64
  %6 = and i64 %5, 1
  %7 = icmp eq i32 %1, 1
  br i1 %7, label %10, label %8

8:                                                ; preds = %4
  %9 = and i64 %5, 2147483646
  br label %26

10:                                               ; preds = %26, %4
  %11 = phi i64 [ poison, %4 ], [ %46, %26 ]
  %12 = phi i64 [ 0, %4 ], [ %47, %26 ]
  %13 = phi i64 [ 1, %4 ], [ %46, %26 ]
  %14 = icmp eq i64 %6, 0
  br i1 %14, label %24, label %15

15:                                               ; preds = %10
  %16 = getelementptr inbounds nuw i64, ptr %0, i64 %12
  %17 = load i64, ptr %16, align 8
  %18 = xor i64 %17, %13
  %19 = zext i64 %18 to i128
  %20 = mul nuw i128 %19, 10433931476587282713
  %21 = lshr i128 %20, 64
  %22 = xor i128 %21, %20
  %23 = trunc i128 %22 to i64
  br label %24

24:                                               ; preds = %15, %10, %2
  %25 = phi i64 [ 1, %2 ], [ %11, %10 ], [ %23, %15 ]
  ret i64 %25

26:                                               ; preds = %26, %8
  %27 = phi i64 [ 0, %8 ], [ %47, %26 ]
  %28 = phi i64 [ 1, %8 ], [ %46, %26 ]
  %29 = phi i64 [ 0, %8 ], [ %48, %26 ]
  %30 = getelementptr inbounds nuw i64, ptr %0, i64 %27
  %31 = load i64, ptr %30, align 8
  %32 = xor i64 %31, %28
  %33 = zext i64 %32 to i128
  %34 = mul nuw i128 %33, 10433931476587282713
  %35 = lshr i128 %34, 64
  %36 = xor i128 %35, %34
  %37 = trunc i128 %36 to i64
  %38 = or disjoint i64 %27, 1
  %39 = getelementptr inbounds nuw i64, ptr %0, i64 %38
  %40 = load i64, ptr %39, align 8
  %41 = xor i64 %40, %37
  %42 = zext i64 %41 to i128
  %43 = mul nuw i128 %42, 10433931476587282713
  %44 = lshr i128 %43, 64
  %45 = xor i128 %44, %43
  %46 = trunc i128 %45 to i64
  %47 = add nuw nsw i64 %27, 2
  %48 = add i64 %29, 2
  %49 = icmp eq i64 %48, %9
  br i1 %49, label %10, label %26, !llvm.loop !5
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @"?constant@@YA_KXZ"() local_unnamed_addr #0 {
  ret i64 -8529961672308874728
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef range(i32 0, 6) i32 @main() local_unnamed_addr #3 {
  %1 = alloca [5 x i64], align 16
  call void @llvm.lifetime.start.p0(i64 40, ptr nonnull %1) #4
  store i64 1, ptr %1, align 16
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 8
  store i64 2, ptr %2, align 8
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 16
  store i64 3, ptr %3, align 16
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 24
  store i64 -1, ptr %4, align 8
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 32
  store i64 -9223372036854775808, ptr %5, align 16
  %6 = tail call noundef i64 @"?high@@YA_K_K0@Z"(i64 noundef -1, i64 noundef -1)
  %7 = icmp eq i64 %6, -2
  br i1 %7, label %8, label %37

8:                                                ; preds = %0
  %9 = tail call noundef i64 @"?high@@YA_K_K0@Z"(i64 noundef 1099511627776, i64 noundef 1073741824)
  %10 = icmp eq i64 %9, 64
  br i1 %10, label %11, label %37

11:                                               ; preds = %8
  %12 = tail call noundef i64 @"?highs@@YA_J_J0@Z"(i64 noundef -1, i64 noundef 5)
  %13 = icmp eq i64 %12, -1
  br i1 %13, label %14, label %37

14:                                               ; preds = %11
  %15 = tail call noundef i64 @"?highs@@YA_J_J0@Z"(i64 noundef -4611686018427387904, i64 noundef 8)
  %16 = icmp eq i64 %15, -2
  br i1 %16, label %17, label %37

17:                                               ; preds = %14
  %18 = tail call noundef i64 @"?highs@@YA_J_J0@Z"(i64 noundef -1, i64 noundef -1)
  %19 = icmp eq i64 %18, 0
  br i1 %19, label %20, label %37

20:                                               ; preds = %17
  %21 = tail call noundef i64 @"?low@@YA_K_K0@Z"(i64 noundef -1, i64 noundef -1)
  %22 = icmp eq i64 %21, 1
  br i1 %22, label %23, label %37

23:                                               ; preds = %20
  %24 = tail call noundef i64 @"?same@@YA_K_K@Z"(i64 noundef 8589934592)
  %25 = icmp eq i64 %24, 4
  br i1 %25, label %26, label %37

26:                                               ; preds = %23
  %27 = tail call noundef i64 @"?other@@YA_K_K_J@Z"(i64 noundef -1, i64 noundef -1)
  %28 = icmp eq i64 %27, -1
  br i1 %28, label %29, label %37

29:                                               ; preds = %26
  %30 = tail call noundef i64 @"?mixed@@YA_K_K@Z"(i64 noundef 1311768467294899695)
  %31 = mul i64 %30, 31
  %32 = call noundef i64 @"?many@@YA_KPEA_KH@Z"(ptr noundef nonnull %1, i32 noundef 5)
  %33 = mul i64 %32, 7
  %34 = add i64 %33, %31
  %35 = icmp eq i64 %34, 2812094484992878713
  %36 = select i1 %35, i32 0, i32 5
  br label %37

37:                                               ; preds = %26, %20, %23, %11, %14, %17, %0, %8, %29
  %38 = phi i32 [ %36, %29 ], [ 1, %8 ], [ 1, %0 ], [ 2, %17 ], [ 2, %14 ], [ 2, %11 ], [ 3, %23 ], [ 3, %20 ], [ 4, %26 ]
  call void @llvm.lifetime.end.p0(i64 40, ptr nonnull %1) #4
  ret i32 %38
}

attributes #0 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87" "tune-cpu"="generic" }
attributes #4 = { nounwind }


