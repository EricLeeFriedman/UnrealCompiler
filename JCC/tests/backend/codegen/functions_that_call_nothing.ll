; Functions that call nothing: their arguments stay in the registers they arrive in, or change places in a loop, and
; what they return is made where it is returned.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.33.0"

%struct.N = type { ptr, ptr, i32 }

@__const.main.a = private unnamed_addr constant [6 x i32] [i32 4, i32 8, i32 15, i32 16, i32 23, i32 42], align 16
@__const.main.v = private unnamed_addr constant [4 x float] [float 1.000000e+00, float 2.000000e+00, float 3.000000e+00, float 4.000000e+00], align 16
@__const.main.x = private unnamed_addr constant %struct.N { ptr null, ptr null, i32 1 }, align 8
@__const.main.y = private unnamed_addr constant %struct.N { ptr null, ptr null, i32 9 }, align 8

define dso_local noundef i32 @"?find@@YAHPEBHHH@Z"(ptr nocapture noundef readonly %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = icmp sgt i32 %1, 0
  br i1 %4, label %5, label %17

5:                                                ; preds = %3
  %6 = zext nneg i32 %1 to i64
  br label %7

7:                                                ; preds = %5, %12
  %8 = phi i64 [ 0, %5 ], [ %13, %12 ]
  %9 = getelementptr inbounds nuw i32, ptr %0, i64 %8
  %10 = load i32, ptr %9, align 4
  %11 = icmp eq i32 %10, %2
  br i1 %11, label %15, label %12

12:                                               ; preds = %7
  %13 = add nuw nsw i64 %8, 1
  %14 = icmp eq i64 %13, %6
  br i1 %14, label %17, label %7

15:                                               ; preds = %7
  %16 = trunc nuw nsw i64 %8 to i32
  br label %17

17:                                               ; preds = %15, %12, %3
  %18 = phi i32 [ -1, %3 ], [ %16, %15 ], [ -1, %12 ]
  ret i32 %18
}

declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

define dso_local noundef float @"?mixed@@YAMMPEBMMH@Z"(float noundef %0, ptr nocapture noundef readonly %1, float noundef %2, i32 noundef %3) local_unnamed_addr #0 {
  %5 = icmp sgt i32 %3, 0
  br i1 %5, label %6, label %8

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64
  br label %12

8:                                                ; preds = %12, %4
  %9 = phi float [ %2, %4 ], [ %17, %12 ]
  %10 = fcmp ogt float %9, %0
  %11 = select i1 %10, float %9, float %0
  ret float %11

12:                                               ; preds = %6, %12
  %13 = phi i64 [ 0, %6 ], [ %18, %12 ]
  %14 = phi float [ %2, %6 ], [ %17, %12 ]
  %15 = getelementptr inbounds nuw float, ptr %1, i64 %13
  %16 = load float, ptr %15, align 4
  %17 = tail call float @llvm.fmuladd.f32(float %14, float %0, float %16)
  %18 = add nuw nsw i64 %13, 1
  %19 = icmp eq i64 %18, %7
  br i1 %19, label %8, label %12
}

declare float @llvm.fmuladd.f32(float, float, float) #2

define dso_local noundef ptr @"?look@@YAPEAUN@@PEAU1@H@Z"(ptr noundef readonly %0, i32 noundef %1) local_unnamed_addr #3 {
  %3 = icmp eq ptr %0, null
  br i1 %3, label %15, label %4

4:                                                ; preds = %2, %9
  %5 = phi ptr [ %13, %9 ], [ %0, %2 ]
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %7 = load i32, ptr %6, align 8
  %8 = icmp eq i32 %7, %1
  br i1 %8, label %15, label %9

9:                                                ; preds = %4
  %10 = icmp slt i32 %1, %7
  %11 = select i1 %10, i64 0, i64 8
  %12 = getelementptr inbounds nuw i8, ptr %5, i64 %11
  %13 = load ptr, ptr %12, align 8
  %14 = icmp eq ptr %13, null
  br i1 %14, label %15, label %4

15:                                               ; preds = %4, %9, %2
  %16 = phi ptr [ %0, %2 ], [ %5, %4 ], [ %13, %9 ]
  ret ptr %16
}

define dso_local noundef i64 @"?swapped@@YA_J_J000H@Z"(i64 noundef %0, i64 noundef %1, i64 noundef %2, i64 noundef %3, i32 noundef %4) local_unnamed_addr #4 {
  %6 = icmp sgt i32 %4, 0
  br i1 %6, label %7, label %19

7:                                                ; preds = %5, %7
  %8 = phi i32 [ %13, %7 ], [ %4, %5 ]
  %9 = phi i64 [ %10, %7 ], [ %0, %5 ]
  %10 = phi i64 [ %11, %7 ], [ %1, %5 ]
  %11 = phi i64 [ %12, %7 ], [ %2, %5 ]
  %12 = phi i64 [ %17, %7 ], [ %3, %5 ]
  %13 = add nsw i32 %8, -1
  %14 = and i32 %13, 7
  %15 = zext nneg i32 %14 to i64
  %16 = shl i64 %10, %15
  %17 = add nsw i64 %16, %9
  %18 = icmp sgt i32 %8, 1
  br i1 %18, label %7, label %19

19:                                               ; preds = %7, %5
  %20 = phi i64 [ %3, %5 ], [ %17, %7 ]
  %21 = phi i64 [ %2, %5 ], [ %12, %7 ]
  %22 = phi i64 [ %1, %5 ], [ %11, %7 ]
  %23 = phi i64 [ %0, %5 ], [ %10, %7 ]
  %24 = mul nsw i64 %22, 3
  %25 = mul nsw i64 %21, 5
  %26 = mul nsw i64 %20, 7
  %27 = add i64 %25, %26
  %28 = add i64 %27, %24
  %29 = add i64 %28, %23
  ret i64 %29
}

define dso_local noundef double @"?turned@@YANNNNNH@Z"(double noundef %0, double noundef %1, double noundef %2, double noundef %3, i32 noundef %4) local_unnamed_addr #4 {
  %6 = icmp sgt i32 %4, 0
  br i1 %6, label %7, label %16

7:                                                ; preds = %5, %7
  %8 = phi i32 [ %13, %7 ], [ %4, %5 ]
  %9 = phi double [ %10, %7 ], [ %0, %5 ]
  %10 = phi double [ %11, %7 ], [ %1, %5 ]
  %11 = phi double [ %12, %7 ], [ %2, %5 ]
  %12 = phi double [ %14, %7 ], [ %3, %5 ]
  %13 = add nsw i32 %8, -1
  %14 = fmul double %9, 5.000000e-01
  %15 = icmp sgt i32 %8, 1
  br i1 %15, label %7, label %16

16:                                               ; preds = %7, %5
  %17 = phi double [ %3, %5 ], [ %14, %7 ]
  %18 = phi double [ %2, %5 ], [ %12, %7 ]
  %19 = phi double [ %1, %5 ], [ %11, %7 ]
  %20 = phi double [ %0, %5 ], [ %10, %7 ]
  %21 = tail call double @llvm.fmuladd.f64(double %19, double 3.000000e+00, double %20)
  %22 = tail call double @llvm.fmuladd.f64(double %18, double 5.000000e+00, double %21)
  %23 = tail call double @llvm.fmuladd.f64(double %17, double 7.000000e+00, double %22)
  ret double %23
}

declare double @llvm.fmuladd.f64(double, double, double) #2

define dso_local noundef i32 @"?divided@@YAIIII@Z"(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #4 {
  %4 = icmp eq i32 %2, 0
  br i1 %4, label %16, label %5

5:                                                ; preds = %3, %5
  %6 = phi i32 [ %13, %5 ], [ 0, %3 ]
  %7 = phi i32 [ %14, %5 ], [ %0, %3 ]
  %8 = phi i32 [ %9, %5 ], [ %2, %3 ]
  %9 = add i32 %8, -1
  %10 = udiv i32 %7, %1
  %11 = urem i32 %7, %1
  %12 = add i32 %10, %6
  %13 = add i32 %12, %11
  %14 = add i32 %13, %7
  %15 = icmp eq i32 %9, 0
  br i1 %15, label %16, label %5

16:                                               ; preds = %5, %3
  %17 = phi i32 [ 0, %3 ], [ %13, %5 ]
  ret i32 %17
}

define dso_local noundef i32 @"?late@@YAHHHHH@Z"(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #4 {
  %5 = icmp sgt i32 %0, 3
  %6 = icmp sgt i32 %1, %3
  %7 = sub nsw i32 %3, %0
  %8 = select i1 %6, i32 %2, i32 %7
  %9 = select i1 %5, i32 %8, i32 %1
  ret i32 %9
}

define dso_local noundef range(i32 0, 64) i32 @main() local_unnamed_addr #5 {
  %1 = alloca %struct.N, align 8
  %2 = alloca %struct.N, align 8
  %3 = alloca %struct.N, align 8
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %1) #7
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %1, ptr noundef nonnull align 8 dereferenceable(24) @__const.main.x, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #7
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, ptr noundef nonnull align 8 dereferenceable(24) @__const.main.y, i64 24, i1 false)
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %3) #7
  store ptr %1, ptr %3, align 8
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 8
  store ptr %2, ptr %4, align 8
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 16
  store i32 5, ptr %5, align 8
  %6 = call noundef i32 @"?find@@YAHPEBHHH@Z"(ptr noundef nonnull @__const.main.a, i32 noundef 6, i32 noundef 16)
  %7 = icmp eq i32 %6, 3
  br i1 %7, label %8, label %18

8:                                                ; preds = %0
  %9 = call noundef i32 @"?find@@YAHPEBHHH@Z"(ptr noundef nonnull @__const.main.a, i32 noundef 6, i32 noundef 17)
  %10 = icmp eq i32 %9, -1
  br i1 %10, label %11, label %18

11:                                               ; preds = %8
  %12 = call noundef float @"?mixed@@YAMMPEBMMH@Z"(float noundef 2.000000e+00, ptr noundef nonnull @__const.main.v, float noundef 1.000000e+00, i32 noundef 4)
  %13 = fcmp une float %12, 4.200000e+01
  br i1 %13, label %18, label %14

14:                                               ; preds = %11
  %15 = call noundef float @"?mixed@@YAMMPEBMMH@Z"(float noundef 5.000000e+01, ptr noundef nonnull @__const.main.v, float noundef 1.000000e+00, i32 noundef 0)
  %16 = fcmp une float %15, 5.000000e+01
  %17 = zext i1 %16 to i32
  br label %18

18:                                               ; preds = %14, %11, %8, %0
  %19 = phi i32 [ 1, %11 ], [ 1, %8 ], [ 1, %0 ], [ %17, %14 ]
  %20 = call noundef ptr @"?look@@YAPEAUN@@PEAU1@H@Z"(ptr noundef nonnull %3, i32 noundef 9)
  %21 = icmp eq ptr %20, %2
  br i1 %21, label %22, label %29

22:                                               ; preds = %18
  %23 = call noundef ptr @"?look@@YAPEAUN@@PEAU1@H@Z"(ptr noundef nonnull %3, i32 noundef 1)
  %24 = icmp eq ptr %23, %1
  br i1 %24, label %25, label %29

25:                                               ; preds = %22
  %26 = call noundef ptr @"?look@@YAPEAUN@@PEAU1@H@Z"(ptr noundef nonnull %3, i32 noundef 7)
  %27 = icmp eq ptr %26, null
  %28 = select i1 %27, i32 0, i32 2
  br label %29

29:                                               ; preds = %25, %22, %18
  %30 = phi i32 [ 2, %22 ], [ 2, %18 ], [ %28, %25 ]
  %31 = call noundef i32 @"?late@@YAHHHHH@Z"(i32 noundef 5, i32 noundef 9, i32 noundef 7, i32 noundef 3)
  %32 = icmp eq i32 %31, 7
  br i1 %32, label %33, label %40

33:                                               ; preds = %29
  %34 = call noundef i32 @"?late@@YAHHHHH@Z"(i32 noundef 5, i32 noundef 2, i32 noundef 7, i32 noundef 3)
  %35 = icmp eq i32 %34, -2
  br i1 %35, label %36, label %40

36:                                               ; preds = %33
  %37 = call noundef i32 @"?late@@YAHHHHH@Z"(i32 noundef 1, i32 noundef 2, i32 noundef 7, i32 noundef 3)
  %38 = icmp eq i32 %37, 2
  %39 = select i1 %38, i32 0, i32 32
  br label %40

40:                                               ; preds = %36, %33, %29
  %41 = phi i32 [ 32, %33 ], [ 32, %29 ], [ %39, %36 ]
  %42 = call noundef i32 @"?divided@@YAIIII@Z"(i32 noundef 1000, i32 noundef 7, i32 noundef 9)
  %43 = call noundef double @"?turned@@YANNNNNH@Z"(double noundef 1.000000e+00, double noundef 2.000000e+00, double noundef 3.000000e+00, double noundef 4.000000e+00, i32 noundef 7)
  %44 = call noundef i64 @"?swapped@@YA_J_J000H@Z"(i64 noundef 1, i64 noundef 2, i64 noundef 3, i64 noundef 4, i32 noundef 11)
  %45 = icmp eq i64 %44, 362650
  %46 = select i1 %45, i32 0, i32 4
  %47 = fcmp une double %43, 1.050000e+01
  %48 = select i1 %47, i32 8, i32 0
  %49 = icmp eq i32 %42, 5566
  %50 = select i1 %49, i32 0, i32 16
  %51 = or disjoint i32 %30, %19
  %52 = or disjoint i32 %51, %41
  %53 = or disjoint i32 %52, %50
  %54 = or disjoint i32 %53, %48
  %55 = or i32 %54, %46
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %3) #7
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #7
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %1) #7
  ret i32 %55
}

declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #6

attributes #0 = { noinline }
attributes #1 = { noinline }
attributes #2 = { noinline }
attributes #3 = { noinline }
attributes #4 = { noinline }
attributes #5 = { noinline }
attributes #6 = { noinline }
attributes #7 = { noinline }
