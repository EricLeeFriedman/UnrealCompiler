target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?k@@3_NA" = dso_local global [1 x i8] c"\01", align 1

@"?k2@@3_NB" = internal constant i8 1, align 1

@"?s@@3US@@A" = dso_local global [1 x i8] c"\01", align 1

@"?arr@@3PA_NA" = dso_local global [3 x i8] [i8 0, i8 0, i8 1], align 1

@"?par@@3_NA" = dso_local global [1 x i8] c"\01", align 1

@"?ss@@3HA" = dso_local global i32 1, align 4

define internal void @"lambda.0"(ptr %closure) {
L0:
  ret void
}

define internal void @"lambda.1"(ptr %closure) {
L0:
  ret void
}

define internal void @"lambda.2"(ptr %closure) {
L0:
  ret void
}

define internal void @"lambda.3"(ptr %closure) {
L0:
  ret void
}

define internal void @"lambda.4"(ptr %closure) {
L0:
  ret void
}

define internal void @"lambda.5"(ptr %closure) {
L0:
  ret void
}

define internal void @"lambda.6"(ptr %closure) {
L0:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v26 = alloca i8, align 1
  %v28 = alloca i32, align 4
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v26, align 1
  %t1 = load atomic i32, ptr @"static.27.0.guard" unordered, align 4
  %t2 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp sgt i32 %t1, %t3
  br i1 %t4, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.27.0.guard")
  %t5 = load atomic i32, ptr @"static.27.0.guard" unordered, align 4
  %t6 = icmp eq i32 %t5, -1
  br i1 %t6, label %L2, label %L3
L2:
  %v27 = getelementptr inbounds i8, ptr @"static.27.0", i64 0
  %t7 = zext i1 true to i8
  store i8 %t7, ptr %v27, align 1
  call void @_Init_thread_footer(ptr @"static.27.0.guard")
  br label %L3
L3:
  store i32 0, ptr %v28, align 4
  br i1 true, label %L4, label %L5
L4:
  %t8 = load i32, ptr %v28, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v28, align 4
  br label %L5
L5:
  br label %L6
L6:
  br i1 true, label %L7, label %L8
L7:
  %t10 = load i32, ptr %v28, align 4
  %t11 = add nsw i32 %t10, 2
  store i32 %t11, ptr %v28, align 4
  br label %L8
L8:
  %t12 = load i8, ptr @"?k@@3_NA", align 1
  %t13 = trunc i8 %t12 to i1
  %t14 = zext i1 true to i32
  %t15 = mul nsw i32 %t14, 2
  %t16 = zext i1 %t13 to i32
  %t17 = add nsw i32 %t16, %t15
  %t18 = zext i1 true to i32
  %t19 = mul nsw i32 %t18, 4
  %t20 = add nsw i32 %t17, %t19
  %t21 = load i8, ptr @"?s@@3US@@A", align 1
  %t22 = trunc i8 %t21 to i1
  %t23 = zext i1 %t22 to i32
  %t24 = mul nsw i32 %t23, 8
  %t25 = add nsw i32 %t20, %t24
  %t26 = load i8, ptr %v26, align 1
  %t27 = trunc i8 %t26 to i1
  %t28 = zext i1 %t27 to i32
  %t29 = mul nsw i32 %t28, 16
  %t30 = add nsw i32 %t25, %t29
  br i1 true, label %L9, label %L10
L9:
  br label %L11
L10:
  br label %L11
L11:
  %t31 = phi i32 [ 32, %L9 ], [ 0, %L10 ]
  %t32 = add nsw i32 %t30, %t31
  %t33 = xor i1 true, true
  br i1 %t33, label %L12, label %L13
L12:
  br label %L14
L13:
  br label %L14
L14:
  %t34 = phi i32 [ 0, %L12 ], [ 64, %L13 ]
  %t35 = add nsw i32 %t32, %t34
  %t36 = load i8, ptr @"static.27.0", align 1
  %t37 = trunc i8 %t36 to i1
  %t38 = zext i1 %t37 to i32
  %t39 = mul nsw i32 %t38, 128
  %t40 = add nsw i32 %t35, %t39
  %t41 = load i32, ptr %v28, align 4
  %t42 = mul nsw i32 %t41, 256
  %t43 = add nsw i32 %t40, %t42
  %t44 = load i8, ptr @"?par@@3_NA", align 1
  %t45 = trunc i8 %t44 to i1
  %t46 = zext i1 %t45 to i32
  %t47 = mul nsw i32 %t46, 65536
  %t48 = add nsw i32 %t43, %t47
  %t49 = load i32, ptr @"?ss@@3HA", align 4
  %t50 = mul nsw i32 %t49, 131072
  %t51 = add nsw i32 %t48, %t50
  br i1 true, label %L15, label %L16
L15:
  %t52 = load i8, ptr @"?k@@3_NA", align 1
  %t53 = trunc i8 %t52 to i1
  br label %L16
L16:
  %t54 = phi i1 [ false, %L14 ], [ %t53, %L15 ]
  %t55 = zext i1 %t54 to i32
  %t56 = mul nsw i32 %t55, 524288
  %t57 = add nsw i32 %t51, %t56
  ret i32 %t57
}

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.27.0" = internal global i8 0, align 1

@"static.27.0.guard" = internal global i32 0, align 4

