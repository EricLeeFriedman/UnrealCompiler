target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?table@@3QBHB" = internal constant [4 x i32] [i32 5, i32 6, i32 7, i32 8], align 16

@"?ended@@3HA" = dso_local global i32 0, align 4

@"?n1@@3UNumbers@@B" = internal constant [20 x i8] c"\02\00\00\00\04\00\00\00\00\00\00\00\00\00\00\00ab\00\00", align 4

@"?n2@@3UMade@@B" = internal constant [16 x i8] c"\02\00\00\00\06\00\00\00\08\00\00\00\00\00\00\00", align 4

@"?n3@@3UPoints@@B" = internal constant <{ ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @"?table@@3QBHB", i64 8), [8 x i8] c"\02\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?table@@3QBHB", i64 12), [8 x i8] c"\02\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?table@@3QBHB", i64 12), [8 x i8] c"\02\00\00\00\00\00\00\00" }>, align 8

@"?n4@@3UWhole@@B" = internal constant [72 x i8] c"\02\00\00\00\02\00\00\00\04\00\00\00\00\00\00\00ab\00\00\00\00\00\00\04\00\00\00\00\00\00\00\00\00\00\00ab\00\00\02\00\00\00\06\00\00\00\08\00\00\00\00\00\00\00\02\00\00\00\06\00\00\00\08\00\00\00\00\00\00\00", align 4

@"?n5@@3QBUMade@@B" = internal constant [48 x i8] c"\02\00\00\00\06\00\00\00\08\00\00\00\00\00\00\00\02\00\00\00\06\00\00\00\08\00\00\00\00\00\00\00\02\00\00\00\06\00\00\00\08\00\00\00\00\00\00\00", align 16

@"?n6@@3UEnds@@B" = internal constant [4 x i8] c"\0E\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 2 to i64
  %t1 = mul i64 %t0, 16
  %t2 = getelementptr inbounds i8, ptr @"?n5@@3QBUMade@@B", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr @"?n2@@3UMade@@B", i64 4
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = load i32, ptr @"?n2@@3UMade@@B", align 4
  %t10 = getelementptr inbounds i8, ptr @"?n1@@3UNumbers@@B", i64 16
  %t11 = getelementptr inbounds i8, ptr @"?n1@@3UNumbers@@B", i64 4
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = load i32, ptr @"?n1@@3UNumbers@@B", align 4
  %t17 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t16, i32 %t15, ptr %t10, i32 %t9, i32 %t8, i32 %t3)
  %t18 = sext i32 1 to i64
  %t19 = mul i64 %t18, 20
  %t20 = getelementptr inbounds i8, ptr @"?n4@@3UWhole@@B", i64 %t19
  %t21 = getelementptr inbounds i8, ptr %t20, i64 4
  %t22 = sext i32 0 to i64
  %t23 = mul i64 %t22, 4
  %t24 = getelementptr inbounds i8, ptr %t21, i64 %t23
  %t25 = load i32, ptr %t24, align 4
  %t26 = sext i32 0 to i64
  %t27 = mul i64 %t26, 20
  %t28 = getelementptr inbounds i8, ptr @"?n4@@3UWhole@@B", i64 %t27
  %t29 = getelementptr inbounds i8, ptr %t28, i64 4
  %t30 = sext i32 1 to i64
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr %t29, i64 %t31
  %t33 = load i32, ptr %t32, align 4
  %t34 = sext i32 1 to i64
  %t35 = mul i64 %t34, 16
  %t36 = getelementptr inbounds i8, ptr @"?n3@@3UPoints@@B", i64 %t35
  %t37 = getelementptr inbounds i8, ptr %t36, i64 8
  %t38 = load i32, ptr %t37, align 4
  %t39 = sext i32 2 to i64
  %t40 = mul i64 %t39, 16
  %t41 = getelementptr inbounds i8, ptr @"?n3@@3UPoints@@B", i64 %t40
  %t42 = load ptr, ptr %t41, align 8
  %t43 = load i32, ptr %t42, align 4
  %t44 = sext i32 0 to i64
  %t45 = mul i64 %t44, 16
  %t46 = getelementptr inbounds i8, ptr @"?n3@@3UPoints@@B", i64 %t45
  %t47 = load ptr, ptr %t46, align 8
  %t48 = load i32, ptr %t47, align 4
  %t49 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 %t48, i32 %t43, i32 %t38, i32 %t33, i32 %t25)
  %t50 = getelementptr inbounds i8, ptr @"?n4@@3UWhole@@B", i64 40
  %t51 = sext i32 1 to i64
  %t52 = mul i64 %t51, 16
  %t53 = getelementptr inbounds i8, ptr %t50, i64 %t52
  %t54 = getelementptr inbounds i8, ptr %t53, i64 4
  %t55 = sext i32 0 to i64
  %t56 = mul i64 %t55, 4
  %t57 = getelementptr inbounds i8, ptr %t54, i64 %t56
  %t58 = load i32, ptr %t57, align 4
  %t59 = load i32, ptr @"?n6@@3UEnds@@B", align 4
  %t60 = add nsw i32 %t58, %t59
  %t61 = call i32 @"??$ends@UEnds@@@@YAHXZ"()
  %t62 = call i32 @"??$pack@DHN@@YAHDHN@Z"(i8 97, i32 1, double 0x4000000000000000)
  %t63 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 %t62, i32 %t61, i32 %t60)
  ret i32 0
}

define linkonce_odr dso_local i32 @"??$ends@UEnds@@@@YAHXZ"() comdat {
L0:
  %v63 = alloca [4 x i8], align 4
  %v64 = alloca [2 x [4 x i8]], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v63, ptr align 4 @.const.0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v64, ptr align 4 @.const.1, i64 8, i1 false)
  %t0 = load i32, ptr %v63, align 4
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %v64, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t0, %t4
  %t6 = load i32, ptr @"?c@?2???$ends@UEnds@@@@YAHXZ@4UEnds@@B", align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = mul nsw i32 %t7, 100
  %t9 = load i32, ptr @"?ended@@3HA", align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr @"?ended@@3HA", align 4
  %t11 = load i32, ptr @"?ended@@3HA", align 4
  ret i32 %t11
}

$"??$ends@UEnds@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pack@DHN@@YAHDHN@Z"(i8 %a0, i32 %a1, double %a2) comdat {
L0:
  %v68 = alloca i8, align 1
  %v69 = alloca i32, align 4
  %v70 = alloca double, align 8
  %v59 = alloca [4 x [16 x i8]], align 4
  store i8 %a0, ptr %v68, align 1
  store i32 %a1, ptr %v69, align 4
  store double %a2, ptr %v70, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v59, ptr align 4 @.const.4, i64 64, i1 false)
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 16
  %t2 = getelementptr inbounds i8, ptr @"?a@?1???$pack@DHN@@YAHDHN@Z@4QBUMade@@B", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = sext i32 2 to i64
  %t6 = mul i64 %t5, 16
  %t7 = getelementptr inbounds i8, ptr %v59, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t4, %t9
  %t11 = sext i32 3 to i64
  %t12 = mul i64 %t11, 16
  %t13 = getelementptr inbounds i8, ptr %v59, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t10, %t14
  ret i32 %t15
}

$"??$pack@DHN@@YAHDHN@Z" = comdat any

@.str.0 = private unnamed_addr constant [19 x i8] c"%d %d %s %d %d %d \00", align 1

@.str.1 = private unnamed_addr constant [16 x i8] c"%d %d %d %d %d \00", align 1

@.str.2 = private unnamed_addr constant [10 x i8] c"%d %d %d\0A\00", align 1

@.const.0 = private unnamed_addr constant [4 x i8] c"\02\00\00\00", align 4

@.const.1 = private unnamed_addr constant [8 x i8] c"\04\00\00\00\06\00\00\00", align 4

$"?c@?2???$ends@UEnds@@@@YAHXZ@4UEnds@@B" = comdat any

@"?c@?2???$ends@UEnds@@@@YAHXZ@4UEnds@@B" = linkonce_odr dso_local constant [4 x i8] c"\08\00\00\00", comdat, align 4

$"?a@?1???$pack@DHN@@YAHDHN@Z@4QBUMade@@B" = comdat any

@"?a@?1???$pack@DHN@@YAHDHN@Z@4QBUMade@@B" = linkonce_odr dso_local constant [48 x i8] c"\02\00\00\00\06\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\06\00\00\00\08\00\00\00\00\00\00\00\10\00\00\00\06\00\00\00\08\00\00\00\00\00\00\00", comdat, align 16

@.const.4 = private unnamed_addr constant [64 x i8] c"\12\00\00\00\06\00\00\00\08\00\00\00\00\00\00\00\02\00\00\00\06\00\00\00\08\00\00\00\00\00\00\00\08\00\00\00\06\00\00\00\08\00\00\00\00\00\00\00\10\00\00\00\06\00\00\00\08\00\00\00\00\00\00\00", align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

