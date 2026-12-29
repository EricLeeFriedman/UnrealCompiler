target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?first@@3UTable@@B" = internal constant [16 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00", align 4

@"?second@@3UTable@@B" = internal constant [16 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00", align 4

@"?entries@@3QBUEntry@@B" = internal constant <{ ptr, [24 x i8] }> <{ ptr @.str.0, [24 x i8] c"\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\02\00\00\00\00\00\00\00" }>, align 16

@"?plain@@3PAHA" = dso_local global [4 x i32] zeroinitializer, align 16

@"?sized@@3PADA" = dso_local global [3 x i8] zeroinitializer, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v43 = alloca [2 x i8], align 1
  %v44 = alloca [4 x i8], align 1
  %v45 = alloca [3 x [2 x i8]], align 1
  %v46 = alloca [2 x i8], align 1
  %v47 = alloca i32, align 4
  %v48 = alloca i8, align 1
  %v49 = alloca i8, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v40, ptr align 8 @.const.0, i64 8, i1 false)
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?plain@@3PAHA", i64 %t1
  store ptr %t2, ptr %v42, align 8
  %t3 = sext i32 10 to i64
  %t4 = mul i64 4, %t3
  %t5 = add i64 2, %t4
  %t6 = sext i32 100 to i64
  %t7 = mul i64 6, %t6
  %t8 = add i64 %t5, %t7
  %t9 = sext i32 1000 to i64
  %t10 = mul i64 2, %t9
  %t11 = add i64 %t8, %t10
  %t12 = sext i32 10000 to i64
  %t13 = mul i64 3, %t12
  %t14 = add i64 %t11, %t13
  %t15 = trunc i64 %t14 to i32
  store i32 %t15, ptr %v47, align 4
  %t16 = load i32, ptr %v47, align 4
  %t17 = mul nsw i32 %t16, 2
  %t18 = add nsw i32 %t17, 2
  %t19 = mul nsw i32 3, 10
  %t20 = add nsw i32 %t18, %t19
  %t21 = mul nsw i32 1, 100
  %t22 = add nsw i32 %t20, %t21
  %t23 = mul nsw i32 3, 1000
  %t24 = add nsw i32 %t22, %t23
  store i32 %t24, ptr %v47, align 4
  %t25 = load i32, ptr %v47, align 4
  %t26 = mul nsw i32 %t25, 2
  %t27 = call i32 @"??$number@$01@@YAHXZ"()
  %t28 = add nsw i32 %t26, %t27
  %t29 = call i32 @"??$number@$03@@YAHXZ"()
  %t30 = mul nsw i32 %t29, 10
  %t31 = add nsw i32 %t28, %t30
  %t32 = call i32 @"??$told@$00@@YAHXZ"()
  %t33 = mul nsw i32 %t32, 100
  %t34 = add nsw i32 %t31, %t33
  %t35 = call i32 @"??$told@$00@@YAHXZ"()
  %t36 = mul nsw i32 %t35, 1000
  %t37 = add nsw i32 %t34, %t36
  %t38 = call i32 @"??$told@$0A@@@YAHXZ"()
  %t39 = mul nsw i32 %t38, 10000
  %t40 = add nsw i32 %t37, %t39
  store i32 %t40, ptr %v47, align 4
  %t41 = load i32, ptr %v47, align 4
  %t42 = add nsw i32 %t41, 1
  store i32 %t42, ptr %v47, align 4
  %t43 = load i32, ptr %v47, align 4
  %t44 = add nsw i32 %t43, 4
  store i32 %t44, ptr %v47, align 4
  %t45 = load i32, ptr %v47, align 4
  %t46 = add nsw i32 %t45, 16
  store i32 %t46, ptr %v47, align 4
  %t47 = load i32, ptr %v47, align 4
  %t48 = add nsw i32 %t47, 64
  store i32 %t48, ptr %v47, align 4
  %t49 = load i32, ptr %v47, align 4
  %t50 = add nsw i32 %t49, 128
  store i32 %t50, ptr %v47, align 4
  %t51 = load i32, ptr %v47, align 4
  %t52 = add nsw i32 %t51, 256
  store i32 %t52, ptr %v47, align 4
  %t53 = zext i1 false to i8
  store i8 %t53, ptr %v48, align 1
  %t54 = sext i32 1 to i64
  %t55 = mul i64 %t54, 4
  %t56 = getelementptr inbounds i8, ptr @"?first@@3UTable@@B", i64 %t55
  %t57 = load ptr, ptr %v40, align 8
  %t58 = icmp eq ptr %t56, %t57
  %t59 = zext i1 %t58 to i8
  store i8 %t59, ptr %v49, align 1
  %t60 = load i32, ptr %v47, align 4
  %t61 = and i32 %t60, 0
  %t62 = or i32 %t61, 3
  switch i32 %t62, label %L1 [
    i32 3, label %L2
  ]
L2:
  %t63 = load i32, ptr %v47, align 4
  %t64 = add nsw i32 %t63, 512
  store i32 %t64, ptr %v47, align 4
  br label %L1
L1:
  %t65 = load i32, ptr %v47, align 4
  %t66 = mul nsw i32 %t65, 4
  %t67 = load i8, ptr %v48, align 1
  %t68 = trunc i8 %t67 to i1
  %t69 = zext i1 %t68 to i32
  %t70 = mul nsw i32 %t69, 2
  %t71 = add nsw i32 %t66, %t70
  %t72 = load i8, ptr %v49, align 1
  %t73 = trunc i8 %t72 to i1
  %t74 = zext i1 %t73 to i32
  %t75 = add nsw i32 %t71, %t74
  ret i32 %t75
}

define linkonce_odr dso_local i32 @"??$number@$01@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$number@$01@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$number@$03@@YAHXZ"() comdat {
L0:
  ret i32 4
}

$"??$number@$03@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$told@$00@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 5, %L1 ], [ 7, %L2 ]
  ret i32 %t0
}

$"??$told@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$told@$0A@@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 5, %L1 ], [ 7, %L2 ]
  ret i32 %t0
}

$"??$told@$0A@@@YAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.const.0 = private unnamed_addr constant <{ ptr }> <{ ptr getelementptr (i8, ptr @"?first@@3UTable@@B", i64 4) }>, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

