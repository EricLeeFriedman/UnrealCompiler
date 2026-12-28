; What is needed up to a call and not after it, passed in another order than it came, and what a call returns.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.33.0"

@"?seen@@3HA" = dso_local local_unnamed_addr global i32 0, align 4
@"?weight@@3MA" = dso_local local_unnamed_addr global float 0.000000e+00, align 4

define dso_local noundef range(i32 0, 65536) i32 @"?add@@YAHHHHH@Z"(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) #0 {
  %5 = load i32, ptr @"?seen@@3HA", align 4
  %6 = mul nsw i32 %5, 3
  %7 = mul i32 %1, -5
  %8 = mul nsw i32 %2, 7
  %9 = add i32 %7, %0
  %10 = add i32 %9, %8
  %11 = sub i32 %10, %3
  %12 = add i32 %11, %6
  store i32 %12, ptr @"?seen@@3HA", align 4
  %13 = and i32 %12, 65535
  ret i32 %13
}

define dso_local noundef float @"?mix@@YAMMHMM@Z"(float noundef %0, i32 noundef %1, float noundef %2, float noundef %3) local_unnamed_addr #0 {
  %5 = load float, ptr @"?weight@@3MA", align 4
  %6 = tail call float @llvm.fmuladd.f32(float %5, float 5.000000e-01, float %0)
  %7 = sitofp i32 %1 to float
  %8 = fsub float %6, %7
  %9 = tail call float @llvm.fmuladd.f32(float %2, float 2.000000e+00, float %8)
  %10 = fsub float %9, %3
  store float %10, ptr @"?weight@@3MA", align 4
  ret float %10
}

declare float @llvm.fmuladd.f32(float, float, float) #1

define dso_local noundef i32 @"?guarded@@YAHPEAHHHH@Z"(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #2 {
  %5 = icmp eq ptr %0, null
  br i1 %5, label %15, label %6

6:                                                ; preds = %4
  %7 = load i32, ptr %0, align 4
  %8 = icmp sgt i32 %7, 3
  br i1 %8, label %9, label %13

9:                                                ; preds = %6
  %10 = tail call noundef i32 @"?add@@YAHHHHH@Z"(i32 noundef %3, i32 noundef %2, i32 noundef %1, i32 noundef %7)
  %11 = and i32 %10, 1
  %12 = add nuw nsw i32 %11, %10
  br label %15

13:                                               ; preds = %6
  store i32 %1, ptr %0, align 4
  %14 = sub nsw i32 %3, %2
  br label %15

15:                                               ; preds = %9, %4, %13
  %16 = phi i32 [ %14, %13 ], [ %2, %4 ], [ %12, %9 ]
  ret i32 %16
}

define dso_local noundef i32 @"?turned@@YAHHHHH@Z"(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #2 {
  %5 = and i32 %0, 1
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %10, label %7

7:                                                ; preds = %4
  %8 = tail call noundef i32 @"?add@@YAHHHHH@Z"(i32 noundef %3, i32 noundef %2, i32 noundef %1, i32 noundef %0)
  %9 = add nuw nsw i32 %8, 1
  br label %18

10:                                               ; preds = %4
  %11 = and i32 %1, 1
  %12 = icmp eq i32 %11, 0
  br i1 %12, label %16, label %13

13:                                               ; preds = %10
  %14 = tail call noundef i32 @"?add@@YAHHHHH@Z"(i32 noundef %1, i32 noundef %0, i32 noundef %3, i32 noundef %2)
  %15 = add nsw i32 %14, -1
  br label %18

16:                                               ; preds = %10
  %17 = add nsw i32 %1, %0
  br label %18

18:                                               ; preds = %16, %13, %7
  %19 = phi i32 [ %9, %7 ], [ %15, %13 ], [ %17, %16 ]
  ret i32 %19
}

define dso_local noundef float @"?turned@@YAMMMMH@Z"(float noundef %0, float noundef %1, float noundef %2, i32 noundef %3) local_unnamed_addr #2 {
  %5 = and i32 %3, 1
  %6 = icmp eq i32 %5, 0
  br i1 %6, label %10, label %7

7:                                                ; preds = %4
  %8 = tail call noundef float @"?mix@@YAMMHMM@Z"(float noundef %2, i32 noundef %3, float noundef %0, float noundef %1)
  %9 = fadd float %8, 1.000000e+00
  br label %19

10:                                               ; preds = %4
  %11 = fcmp ogt float %0, %1
  br i1 %11, label %12, label %17

12:                                               ; preds = %10
  %13 = tail call noundef float @"?mix@@YAMMHMM@Z"(float noundef %1, i32 noundef %3, float noundef %2, float noundef %0)
  %14 = fcmp ogt float %13, 4.000000e+00
  %15 = fadd float %13, -4.000000e+00
  %16 = select i1 %14, float %15, float %13
  br label %19

17:                                               ; preds = %10
  %18 = fmul float %0, %1
  br label %19

19:                                               ; preds = %17, %12, %7
  %20 = phi float [ %9, %7 ], [ %16, %12 ], [ %18, %17 ]
  ret float %20
}

declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #3

declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #3

define dso_local noundef i32 @"?through@@YAHP6AHHHHH@ZHHH@Z"(ptr nocapture noundef readonly %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #4 {
  %5 = icmp sgt i32 %1, %2
  br i1 %5, label %6, label %8

6:                                                ; preds = %4
  %7 = tail call noundef i32 %0(i32 noundef %2, i32 noundef %1, i32 noundef %3, i32 noundef 1)
  br label %12

8:                                                ; preds = %4
  %9 = tail call noundef i32 %0(i32 noundef %3, i32 noundef %3, i32 noundef %1, i32 noundef %2)
  %10 = icmp sgt i32 %9, %1
  %11 = select i1 %10, i32 %9, i32 3
  br label %12

12:                                               ; preds = %8, %6
  %13 = phi i32 [ %7, %6 ], [ %11, %8 ]
  ret i32 %13
}

define dso_local noundef range(i32 0, 16) i32 @main() local_unnamed_addr #5 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %1) #6
  store i32 9, ptr %1, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #6
  store i32 1, ptr %2, align 4
  %3 = tail call noundef i32 @"?guarded@@YAHPEAHHHH@Z"(ptr noundef null, i32 noundef 1, i32 noundef 2, i32 noundef 3)
  %4 = icmp eq i32 %3, 2
  br i1 %4, label %5, label %15

5:                                                ; preds = %0
  %6 = call noundef i32 @"?guarded@@YAHPEAHHHH@Z"(ptr noundef nonnull %1, i32 noundef 4, i32 noundef 5, i32 noundef 6)
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %15

8:                                                ; preds = %5
  %9 = call noundef i32 @"?guarded@@YAHPEAHHHH@Z"(ptr noundef nonnull %2, i32 noundef 7, i32 noundef 8, i32 noundef 9)
  %10 = icmp eq i32 %9, 1
  br i1 %10, label %11, label %15

11:                                               ; preds = %8
  %12 = load i32, ptr %2, align 4
  %13 = icmp ne i32 %12, 7
  %14 = zext i1 %13 to i32
  br label %15

15:                                               ; preds = %11, %8, %5, %0
  %16 = phi i32 [ 1, %8 ], [ 1, %5 ], [ 1, %0 ], [ %14, %11 ]
  %17 = call noundef i32 @"?turned@@YAHHHHH@Z"(i32 noundef 1, i32 noundef 2, i32 noundef 3, i32 noundef 4)
  %18 = icmp eq i32 %17, 3
  br i1 %18, label %19, label %26

19:                                               ; preds = %15
  %20 = call noundef i32 @"?turned@@YAHHHHH@Z"(i32 noundef 2, i32 noundef 3, i32 noundef 4, i32 noundef 5)
  %21 = icmp eq i32 %20, 29
  br i1 %21, label %22, label %26

22:                                               ; preds = %19
  %23 = call noundef i32 @"?turned@@YAHHHHH@Z"(i32 noundef 2, i32 noundef 4, i32 noundef 6, i32 noundef 8)
  %24 = icmp eq i32 %23, 6
  %25 = select i1 %24, i32 0, i32 2
  br label %26

26:                                               ; preds = %22, %19, %15
  %27 = phi i32 [ 2, %19 ], [ 2, %15 ], [ %25, %22 ]
  %28 = call noundef float @"?turned@@YAMMMMH@Z"(float noundef 1.000000e+00, float noundef 2.000000e+00, float noundef 3.000000e+00, i32 noundef 5)
  %29 = fcmp une float %28, -1.000000e+00
  br i1 %29, label %37, label %30

30:                                               ; preds = %26
  %31 = call noundef float @"?turned@@YAMMMMH@Z"(float noundef 3.000000e+00, float noundef 2.000000e+00, float noundef 9.000000e+00, i32 noundef 4)
  %32 = fcmp une float %31, 8.000000e+00
  br i1 %32, label %37, label %33

33:                                               ; preds = %30
  %34 = call noundef float @"?turned@@YAMMMMH@Z"(float noundef 1.000000e+00, float noundef 2.000000e+00, float noundef 3.000000e+00, i32 noundef 4)
  %35 = fcmp une float %34, 2.000000e+00
  %36 = select i1 %35, i32 4, i32 0
  br label %37

37:                                               ; preds = %33, %30, %26
  %38 = phi i32 [ 4, %30 ], [ 4, %26 ], [ %36, %33 ]
  %39 = call noundef i32 @"?through@@YAHP6AHHHHH@ZHHH@Z"(ptr noundef nonnull @"?add@@YAHHHHH@Z", i32 noundef 5, i32 noundef 4, i32 noundef 3)
  %40 = icmp eq i32 %39, 89
  br i1 %40, label %41, label %45

41:                                               ; preds = %37
  %42 = call noundef i32 @"?through@@YAHP6AHHHHH@ZHHH@Z"(ptr noundef nonnull @"?add@@YAHHHHH@Z", i32 noundef 1, i32 noundef 4, i32 noundef 3)
  %43 = icmp eq i32 %42, 258
  %44 = select i1 %43, i32 0, i32 8
  br label %45

45:                                               ; preds = %41, %37
  %46 = phi i32 [ 8, %37 ], [ %44, %41 ]
  %47 = or disjoint i32 %27, %16
  %48 = or disjoint i32 %47, %38
  %49 = or disjoint i32 %48, %46
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #6
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %1) #6
  ret i32 %49
}

attributes #0 = { noinline }
attributes #1 = { noinline }
attributes #2 = { noinline }
attributes #3 = { noinline }
attributes #4 = { noinline }
attributes #5 = { noinline }
attributes #6 = { noinline }
