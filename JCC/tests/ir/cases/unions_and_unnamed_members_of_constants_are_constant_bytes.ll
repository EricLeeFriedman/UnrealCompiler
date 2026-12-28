target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?Sin0@@3UF32@@B" = comdat any

@"?Sin0@@3UF32@@B" = weak_odr dso_local constant [16 x i8] c"\AB\AA*\BE\86\88\08<\F1\0BP\B9\8E\B886", comdat, align 16

$"?One@@3UF32@@B" = comdat any

@"?One@@3UF32@@B" = weak_odr dso_local constant [16 x i8] c"\00\00\80?\00\00\00@\00\00@@\00\00\80@", comdat, align 16

@"?Named@@3TU@@B" = internal constant [4 x i8] c"\00\00\00@", align 4

@"?First@@3TU@@B" = internal constant [4 x i8] c"\05\00\00\00", align 4

@"?Empty@@3TU@@B" = internal constant [4 x i8] c"\00\00\00\00", align 4

@"?Parts@@3UP@@B" = internal constant [12 x i8] c"\07\00\00\00\01\00\02\00xy\00\00", align 4

@"?Short@@3UP@@B" = internal constant [12 x i8] c"\09\00\00\00\00\00\00\00\00\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca i32, align 4
  store i32 0, ptr %v39, align 4
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?Sin0@@3UF32@@B", i64 %t1
  %t3 = load float, ptr %t2, align 4
  %t4 = fneg float 0x3FC47AE140000000
  %t5 = fcmp olt float %t3, %t4
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = call ptr @"??BF32@@QEBAPEBMXZ"(ptr @"?Sin0@@3UF32@@B")
  %t7 = sext i32 3 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load float, ptr %t9, align 4
  %t11 = fcmp ogt float %t10, 0x0000000000000000
  br label %L2
L2:
  %t12 = phi i1 [ false, %L0 ], [ %t11, %L1 ]
  br i1 %t12, label %L3, label %L4
L3:
  %t13 = load i32, ptr %v39, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v39, align 4
  br label %L4
L4:
  %t15 = call ptr @"??BF32@@QEBAPEBMXZ"(ptr @"?One@@3UF32@@B")
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  %t19 = load float, ptr %t18, align 4
  %t20 = fcmp oeq float %t19, 0x4000000000000000
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = sext i32 3 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr @"?One@@3UF32@@B", i64 %t22
  %t24 = load float, ptr %t23, align 4
  %t25 = fcmp oeq float %t24, 0x4010000000000000
  br label %L6
L6:
  %t26 = phi i1 [ false, %L4 ], [ %t25, %L5 ]
  br i1 %t26, label %L7, label %L8
L7:
  %t27 = load i32, ptr %v39, align 4
  %t28 = add nsw i32 %t27, 2
  store i32 %t28, ptr %v39, align 4
  br label %L8
L8:
  %t29 = load float, ptr @"?Named@@3TU@@B", align 4
  %t30 = fcmp oeq float %t29, 0x4000000000000000
  br i1 %t30, label %L9, label %L10
L9:
  %t31 = load i32, ptr %v39, align 4
  %t32 = add nsw i32 %t31, 4
  store i32 %t32, ptr %v39, align 4
  br label %L10
L10:
  %t33 = load i32, ptr @"?First@@3TU@@B", align 4
  %t34 = icmp eq i32 %t33, 5
  br i1 %t34, label %L11, label %L12
L11:
  %t35 = load i32, ptr @"?Empty@@3TU@@B", align 4
  %t36 = icmp eq i32 %t35, 0
  br label %L12
L12:
  %t37 = phi i1 [ false, %L10 ], [ %t36, %L11 ]
  br i1 %t37, label %L13, label %L14
L13:
  %t38 = load i32, ptr %v39, align 4
  %t39 = add nsw i32 %t38, 8
  store i32 %t39, ptr %v39, align 4
  br label %L14
L14:
  %t40 = load i32, ptr @"?Parts@@3UP@@B", align 4
  %t41 = icmp eq i32 %t40, 7
  br i1 %t41, label %L15, label %L16
L15:
  %t42 = getelementptr inbounds i8, ptr @"?Parts@@3UP@@B", i64 4
  %t43 = sext i32 1 to i64
  %t44 = mul i64 %t43, 2
  %t45 = getelementptr inbounds i8, ptr %t42, i64 %t44
  %t46 = load i16, ptr %t45, align 2
  %t47 = sext i16 %t46 to i32
  %t48 = icmp eq i32 %t47, 2
  br label %L16
L16:
  %t49 = phi i1 [ false, %L14 ], [ %t48, %L15 ]
  br i1 %t49, label %L17, label %L18
L17:
  %t50 = getelementptr inbounds i8, ptr @"?Parts@@3UP@@B", i64 9
  %t51 = load i8, ptr %t50, align 1
  %t52 = sext i8 %t51 to i32
  %t53 = sext i8 121 to i32
  %t54 = icmp eq i32 %t52, %t53
  br label %L18
L18:
  %t55 = phi i1 [ false, %L16 ], [ %t54, %L17 ]
  br i1 %t55, label %L19, label %L20
L19:
  %t56 = load i32, ptr %v39, align 4
  %t57 = add nsw i32 %t56, 16
  store i32 %t57, ptr %v39, align 4
  br label %L20
L20:
  %t58 = load i32, ptr @"?Short@@3UP@@B", align 4
  %t59 = icmp eq i32 %t58, 9
  br i1 %t59, label %L21, label %L22
L21:
  %t60 = getelementptr inbounds i8, ptr @"?Short@@3UP@@B", i64 4
  %t61 = load i32, ptr %t60, align 4
  %t62 = icmp eq i32 %t61, 0
  br label %L22
L22:
  %t63 = phi i1 [ false, %L20 ], [ %t62, %L21 ]
  br i1 %t63, label %L23, label %L24
L23:
  %t64 = getelementptr inbounds i8, ptr @"?Short@@3UP@@B", i64 8
  %t65 = load i8, ptr %t64, align 1
  %t66 = sext i8 %t65 to i32
  %t67 = icmp eq i32 %t66, 0
  br label %L24
L24:
  %t68 = phi i1 [ false, %L22 ], [ %t67, %L23 ]
  br i1 %t68, label %L25, label %L26
L25:
  %t69 = load i32, ptr %v39, align 4
  %t70 = add nsw i32 %t69, 32
  store i32 %t70, ptr %v39, align 4
  br label %L26
L26:
  %t71 = load i32, ptr %v39, align 4
  ret i32 %t71
}

define linkonce_odr dso_local ptr @"??BF32@@QEBAPEBMXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BF32@@QEBAPEBMXZ" = comdat any

