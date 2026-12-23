target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Sorted@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

@"?Const@@3V<lambda_1>@0?A0x74C3D617@@B" = internal constant [1 x i8] zeroinitializer, align 1

@"?Constexpr@@3V<lambda_1>@0?A0x74C3D617@@B" = internal constant [1 x i8] zeroinitializer, align 1

@"?Shared@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?Shared@@3V<lambda_1>@0@A" = comdat any

@"?Unnamed@@3U<unnamed-type-Unnamed>@?A0x74C3D617@@A" = dso_local global [4 x i8] c"\05\00\00\00", align 4

@"?Deep@inner@@3V<lambda_1>@0?A0x74C3D617@1@A" = internal global [1 x i8] zeroinitializer, align 1

@"?state@@3W4<unnamed-type-state>@?A0x74C3D617@@A" = dso_local global i32 0, align 4

@"?pointer@inner@@3PEAW4<unnamed-type-pointer>@?A0x74C3D617@1@EA" = dso_local global ptr null, align 8

@"?holder@@3UHolder@@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?named_enum@@3W4NamedEnum@@A" = dso_local global i32 0, align 4

@"?number@@3HA" = internal global i32 80, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %v119 = alloca [8 x i8], align 4
  %v120 = alloca [8 x i8], align 4
  %v121 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 @"?Sorted@@3V<lambda_1>@0?A0x74C3D617@@A", i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??0?$Hold@V<lambda_1>@Sorted@?A0x74C3D617@@@@QEAA@V<lambda_1>@Sorted@?A0x74C3D617@@@Z"(ptr %v119, i8 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 @"?Const@@3V<lambda_1>@0?A0x74C3D617@@B", i64 1, i1 false)
  %t2 = load i8, ptr %m1, align 1
  %t3 = call ptr @"??0?$Hold@V<lambda_1>@Const@?A0x74C3D617@@@@QEAA@V<lambda_1>@Const@?A0x74C3D617@@@Z"(ptr %v120, i8 %t2)
  %t4 = load i32, ptr @"?Unnamed@@3U<unnamed-type-Unnamed>@?A0x74C3D617@@A", align 4
  %t5 = load i32, ptr @"?count@?$Hold@U<unnamed-type-Unnamed>@?A0x74C3D617@@@@2HA", align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr @"?count@?$Hold@U<unnamed-type-Unnamed>@?A0x74C3D617@@@@2HA", align 4
  %t7 = load i32, ptr @"??$variable@H@?A0x74C3D617@@3HA", align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr @"??$variable@H@?A0x74C3D617@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 @"?Sorted@@3V<lambda_1>@0?A0x74C3D617@@A", i64 1, i1 false)
  %t9 = load i8, ptr %m2, align 1
  %t10 = call i32 @"??$call@V<lambda_1>@Sorted@?A0x74C3D617@@@@YAHV<lambda_1>@Sorted@?A0x74C3D617@@@Z"(i8 %t9)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 @"?Const@@3V<lambda_1>@0?A0x74C3D617@@B", i64 1, i1 false)
  %t11 = load i8, ptr %m3, align 1
  %t12 = call i32 @"??$call@V<lambda_1>@Const@?A0x74C3D617@@@@YAHV<lambda_1>@Const@?A0x74C3D617@@@Z"(i8 %t11)
  %t13 = add nsw i32 %t10, %t12
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 @"?Constexpr@@3V<lambda_1>@0?A0x74C3D617@@B", i64 1, i1 false)
  %t14 = load i8, ptr %m4, align 1
  %t15 = call i32 @"??$call@V<lambda_1>@Constexpr@?A0x74C3D617@@@@YAHV<lambda_1>@Constexpr@?A0x74C3D617@@@Z"(i8 %t14)
  %t16 = add nsw i32 %t13, %t15
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m5, ptr align 1 @"?Shared@@3V<lambda_1>@0@A", i64 1, i1 false)
  %t17 = load i8, ptr %m5, align 1
  %t18 = call i32 @"??$call@V<lambda_1>@Shared@@@@YAHV<lambda_1>@Shared@@@Z"(i8 %t17)
  %t19 = add nsw i32 %t16, %t18
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m6, ptr align 1 %m7, i64 1, i1 false)
  %t20 = load i8, ptr %m6, align 1
  %t21 = call i32 @"??$call@V<lambda_1>@?A0x74C3D617@@@@YAHV<lambda_1>@?A0x74C3D617@@@Z"(i8 %t20)
  %t22 = add nsw i32 %t19, %t21
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m8, ptr align 1 @"?Deep@inner@@3V<lambda_1>@0?A0x74C3D617@1@A", i64 1, i1 false)
  %t23 = load i8, ptr %m8, align 1
  %t24 = call i32 @"??$call@V<lambda_1>@Deep@?A0x74C3D617@inner@@@@YAHV<lambda_1>@Deep@?A0x74C3D617@inner@@@Z"(i8 %t23)
  %t25 = add nsw i32 %t22, %t24
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m9, ptr align 1 @"?Member@Class@@2V<lambda_1>@01@A", i64 1, i1 false)
  %t26 = load i8, ptr %m9, align 1
  %t27 = call i32 @"??$call@V<lambda_1>@Member@Class@@@@YAHV<lambda_1>@Member@Class@@@Z"(i8 %t26)
  %t28 = add nsw i32 %t25, %t27
  store i32 %t28, ptr %v121, align 4
  %t29 = call i32 @"?go@?$Hold@V<lambda_1>@Sorted@?A0x74C3D617@@@@QEAAHXZ"(ptr %v119)
  %t30 = call i32 @"?go@?$Hold@V<lambda_1>@Const@?A0x74C3D617@@@@QEAAHXZ"(ptr %v120)
  %t31 = add nsw i32 %t29, %t30
  %t32 = load i32, ptr @"?count@?$Hold@U<unnamed-type-Unnamed>@?A0x74C3D617@@@@2HA", align 4
  %t33 = add nsw i32 %t31, %t32
  %t34 = call i32 @"?local@@YAHXZ"()
  %t35 = add nsw i32 %t33, %t34
  %t36 = load i32, ptr %v121, align 4
  %t37 = add nsw i32 %t36, %t35
  store i32 %t37, ptr %v121, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m10, i8 0, i64 4, i1 false)
  %t38 = call i32 @"?function@@YAHXZ"()
  store i32 %t38, ptr %m10, align 4
  %t39 = load i32, ptr %m10, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m11, i8 0, i64 4, i1 false)
  %t40 = load i32, ptr @"?number@@3HA", align 4
  store i32 %t40, ptr %m11, align 4
  %t41 = load i32, ptr %m11, align 4
  %t42 = add nsw i32 %t39, %t41
  call void @llvm.memset.p0.i64(ptr align 4 %m12, i8 0, i64 4, i1 false)
  %t43 = load i32, ptr @"?number@@3HA", align 4
  store i32 %t43, ptr %m12, align 4
  %t44 = call i32 @"?read@?$At@$1?number@?A0x74C3D617@@3HA@@QEAAHXZ"(ptr %m12)
  %t45 = add nsw i32 %t42, %t44
  %t46 = load i32, ptr %v121, align 4
  %t47 = add nsw i32 %t46, %t45
  store i32 %t47, ptr %v121, align 4
  %t48 = call i32 @"?thrown@@YAHH@Z"(i32 1)
  %t49 = call i32 @"?in_inline@@YAHXZ"()
  %t50 = add nsw i32 %t48, %t49
  %t51 = load i32, ptr @"?count@?$Hold@UTypedefed@@@@2HA", align 4
  %t52 = add nsw i32 %t50, %t51
  %t53 = load i32, ptr %v121, align 4
  %t54 = add nsw i32 %t53, %t52
  store i32 %t54, ptr %v121, align 4
  %t55 = load i32, ptr @"?state@@3W4<unnamed-type-state>@?A0x74C3D617@@A", align 4
  call void @"?takes@@YAXW4<unnamed-type-state>@?A0x74C3D617@@@Z"(i32 %t55)
  %t56 = load i32, ptr @"?count@?$Hold@W4<unnamed-enum-C>@?A0x74C3D617@@@@2HA", align 4
  %t57 = add nsw i32 %t56, 1
  store i32 %t57, ptr @"?count@?$Hold@W4<unnamed-enum-C>@?A0x74C3D617@@@@2HA", align 4
  %t58 = trunc i64 4 to i32
  %t59 = load i32, ptr @"?count@?$Hold@W4NamedEnum@@@@2HA", align 4
  %t60 = add nsw i32 %t59, %t58
  store i32 %t60, ptr @"?count@?$Hold@W4NamedEnum@@@@2HA", align 4
  %t61 = call i32 @"??$one@H@@YAHH@Z"(i32 1)
  %t62 = call i32 @"??$one@D@@YAHD@Z"(i8 97)
  %t63 = add nsw i32 %t61, %t62
  %t64 = call i32 @"??$later@H@@YAHH@Z"(i32 2)
  %t65 = add nsw i32 %t63, %t64
  %t66 = load i32, ptr @"??$variable@H@?A0x74C3D617@@3HA", align 4
  %t67 = add nsw i32 %t65, %t66
  %t68 = load i32, ptr @"??$variable@D@?A0x74C3D617@@3HA", align 4
  %t69 = add nsw i32 %t67, %t68
  %t70 = load i32, ptr %v121, align 4
  %t71 = add nsw i32 %t70, %t69
  store i32 %t71, ptr %v121, align 4
  %t72 = load i32, ptr %v121, align 4
  %t73 = call i32 @"?read@@YAHPEBH@Z"(ptr @"??$constant@H@@3HB")
  %t74 = add nsw i32 %t72, %t73
  %t75 = call i32 @"?read@@YAHPEBH@Z"(ptr @"??$own_constant@H@?A0x74C3D617@@3HB")
  %t76 = add nsw i32 %t74, %t75
  ret i32 %t76
}

define linkonce_odr dso_local ptr @"??0?$Hold@V<lambda_1>@Sorted@?A0x74C3D617@@@@QEAA@V<lambda_1>@Sorted@?A0x74C3D617@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v22, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %v22, i64 1, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Hold@V<lambda_1>@Sorted@?A0x74C3D617@@@@QEAA@V<lambda_1>@Sorted@?A0x74C3D617@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Hold@V<lambda_1>@Const@?A0x74C3D617@@@@QEAA@V<lambda_1>@Const@?A0x74C3D617@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v22, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %v22, i64 1, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Hold@V<lambda_1>@Const@?A0x74C3D617@@@@QEAA@V<lambda_1>@Const@?A0x74C3D617@@@Z" = comdat any

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  ret i32 10
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@Sorted@?A0x74C3D617@@@@YAHV<lambda_1>@Sorted@?A0x74C3D617@@@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = call i32 @"lambda.0"(ptr %v12)
  %t1 = load i32, ptr @"?calls@?1???$call@V<lambda_1>@Sorted@?A0x74C3D617@@@@YAHV<lambda_1>@Sorted@?A0x74C3D617@@@Z@4HA", align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?calls@?1???$call@V<lambda_1>@Sorted@?A0x74C3D617@@@@YAHV<lambda_1>@Sorted@?A0x74C3D617@@@Z@4HA", align 4
  %t3 = add nsw i32 %t0, %t1
  ret i32 %t3
}

$"??$call@V<lambda_1>@Sorted@?A0x74C3D617@@@@YAHV<lambda_1>@Sorted@?A0x74C3D617@@@Z" = comdat any

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  ret i32 20
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@Const@?A0x74C3D617@@@@YAHV<lambda_1>@Const@?A0x74C3D617@@@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = call i32 @"lambda.1"(ptr %v12)
  %t1 = load i32, ptr @"?calls@?1???$call@V<lambda_1>@Const@?A0x74C3D617@@@@YAHV<lambda_1>@Const@?A0x74C3D617@@@Z@4HA", align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?calls@?1???$call@V<lambda_1>@Const@?A0x74C3D617@@@@YAHV<lambda_1>@Const@?A0x74C3D617@@@Z@4HA", align 4
  %t3 = add nsw i32 %t0, %t1
  ret i32 %t3
}

$"??$call@V<lambda_1>@Const@?A0x74C3D617@@@@YAHV<lambda_1>@Const@?A0x74C3D617@@@Z" = comdat any

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  ret i32 30
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@Constexpr@?A0x74C3D617@@@@YAHV<lambda_1>@Constexpr@?A0x74C3D617@@@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = call i32 @"lambda.2"(ptr %v12)
  %t1 = load i32, ptr @"?calls@?1???$call@V<lambda_1>@Constexpr@?A0x74C3D617@@@@YAHV<lambda_1>@Constexpr@?A0x74C3D617@@@Z@4HA", align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?calls@?1???$call@V<lambda_1>@Constexpr@?A0x74C3D617@@@@YAHV<lambda_1>@Constexpr@?A0x74C3D617@@@Z@4HA", align 4
  %t3 = add nsw i32 %t0, %t1
  ret i32 %t3
}

$"??$call@V<lambda_1>@Constexpr@?A0x74C3D617@@@@YAHV<lambda_1>@Constexpr@?A0x74C3D617@@@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  ret i32 40
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@Shared@@@@YAHV<lambda_1>@Shared@@@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = call i32 @"lambda.3"(ptr %v12)
  %t1 = load i32, ptr @"?calls@?1???$call@V<lambda_1>@Shared@@@@YAHV<lambda_1>@Shared@@@Z@4HA", align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?calls@?1???$call@V<lambda_1>@Shared@@@@YAHV<lambda_1>@Shared@@@Z@4HA", align 4
  %t3 = add nsw i32 %t0, %t1
  ret i32 %t3
}

$"??$call@V<lambda_1>@Shared@@@@YAHV<lambda_1>@Shared@@@Z" = comdat any

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  ret i32 50
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?A0x74C3D617@@@@YAHV<lambda_1>@?A0x74C3D617@@@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = call i32 @"lambda.4"(ptr %v12)
  %t1 = load i32, ptr @"?calls@?1???$call@V<lambda_1>@?A0x74C3D617@@@@YAHV<lambda_1>@?A0x74C3D617@@@Z@4HA", align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?calls@?1???$call@V<lambda_1>@?A0x74C3D617@@@@YAHV<lambda_1>@?A0x74C3D617@@@Z@4HA", align 4
  %t3 = add nsw i32 %t0, %t1
  ret i32 %t3
}

$"??$call@V<lambda_1>@?A0x74C3D617@@@@YAHV<lambda_1>@?A0x74C3D617@@@Z" = comdat any

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  ret i32 60
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@Deep@?A0x74C3D617@inner@@@@YAHV<lambda_1>@Deep@?A0x74C3D617@inner@@@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = call i32 @"lambda.5"(ptr %v12)
  %t1 = load i32, ptr @"?calls@?1???$call@V<lambda_1>@Deep@?A0x74C3D617@inner@@@@YAHV<lambda_1>@Deep@?A0x74C3D617@inner@@@Z@4HA", align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?calls@?1???$call@V<lambda_1>@Deep@?A0x74C3D617@inner@@@@YAHV<lambda_1>@Deep@?A0x74C3D617@inner@@@Z@4HA", align 4
  %t3 = add nsw i32 %t0, %t1
  ret i32 %t3
}

$"??$call@V<lambda_1>@Deep@?A0x74C3D617@inner@@@@YAHV<lambda_1>@Deep@?A0x74C3D617@inner@@@Z" = comdat any

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  ret i32 70
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@Member@Class@@@@YAHV<lambda_1>@Member@Class@@@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = call i32 @"lambda.6"(ptr %v12)
  %t1 = load i32, ptr @"?calls@?1???$call@V<lambda_1>@Member@Class@@@@YAHV<lambda_1>@Member@Class@@@Z@4HA", align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?calls@?1???$call@V<lambda_1>@Member@Class@@@@YAHV<lambda_1>@Member@Class@@@Z@4HA", align 4
  %t3 = add nsw i32 %t0, %t1
  ret i32 %t3
}

$"??$call@V<lambda_1>@Member@Class@@@@YAHV<lambda_1>@Member@Class@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@?$Hold@V<lambda_1>@Sorted@?A0x74C3D617@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?go@?$Hold@V<lambda_1>@Sorted@?A0x74C3D617@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?go@?$Hold@V<lambda_1>@Const@?A0x74C3D617@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"lambda.1"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?go@?$Hold@V<lambda_1>@Const@?A0x74C3D617@@@@QEAAHXZ" = comdat any

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  ret i32 110
}

define internal i32 @"?local@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v81 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v81, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i32, ptr @"?count@?$Hold@UL@?1??local@?A0x74C3D617@@YAHXZ@@@2HA", align 4
  %t1 = load i32, ptr @"?count@?$Hold@PEAUL@?1??local@?A0x74C3D617@@YAHXZ@@@2HA", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?count@?$Hold@PEAUL@?1??local@?A0x74C3D617@@YAHXZ@@@2HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v81, i64 1, i1 false)
  %t3 = load i8, ptr %m1, align 1
  %t4 = call i32 @"??$call@V<lambda_1>@?1??local@?A0x74C3D617@@YAHXZ@@@YAHV<lambda_1>@?1??local@?A0x74C3D617@@YAHXZ@@Z"(i8 %t3)
  %t5 = load i32, ptr @"?count@?$Hold@UL@?1??local@?A0x74C3D617@@YAHXZ@@@2HA", align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"?function@@YAHXZ"() {
L0:
  ret i32 90
}

define internal i32 @"?read@?$At@$1?number@?A0x74C3D617@@3HA@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?number@@3HA", align 4
  ret i32 %t0
}

define internal i32 @"?thrown@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v82 = alloca i32, align 4
  store i32 %a0, ptr %v82, align 4
  %t0 = load i32, ptr %v82, align 4
  %t1 = icmp sgt i32 %t0, 1000
  br i1 %t1, label %L1, label %L2
L1:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 @"?Unnamed@@3U<unnamed-type-Unnamed>@?A0x74C3D617@@A", i64 4, i1 false)
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1?AU<unnamed-type-Unnamed>@?A0x74C3D617@@")
  unreachable
L2:
  %t2 = load i32, ptr %v82, align 4
  ret i32 %t2
}

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  ret i32 140
}

define linkonce_odr dso_local i32 @"?in_inline@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v91 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v91, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v91, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"??$call@V<lambda_1>@?1??in_inline@@YAHXZ@@@YAHV<lambda_1>@?1??in_inline@@YAHXZ@@Z"(i8 %t0)
  %t2 = load i32, ptr @"?count@?$Hold@PEAUL@?1??in_inline@@YAHXZ@@@2HA", align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?in_inline@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"?takes@@YAXW4<unnamed-type-state>@?A0x74C3D617@@@Z"(i32 %a0) comdat {
L0:
  %v72 = alloca i32, align 4
  store i32 %a0, ptr %v72, align 4
  ret void
}

$"?takes@@YAXW4<unnamed-type-state>@?A0x74C3D617@@@Z" = comdat any

define internal i32 @"??$one@H@@YAHH@Z"(i32 %a0) {
L0:
  %v93 = alloca i32, align 4
  store i32 %a0, ptr %v93, align 4
  %t0 = load i32, ptr %v93, align 4
  %t1 = load i32, ptr @"static.96.7", align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"??$one@D@@YAHD@Z"(i8 %a0) {
L0:
  %v105 = alloca i8, align 1
  store i8 %a0, ptr %v105, align 1
  ret i32 6
}

define internal i32 @"??$later@H@@YAHH@Z"(i32 %a0) {
L0:
  %v102 = alloca i32, align 4
  store i32 %a0, ptr %v102, align 4
  %t0 = load i32, ptr %v102, align 4
  %t1 = add nsw i32 %t0, 4
  ret i32 %t1
}

define internal i32 @"?read@@YAHPEBH@Z"(ptr %a0) {
L0:
  %v116 = alloca ptr, align 8
  store ptr %a0, ptr %v116, align 8
  %t0 = load ptr, ptr %v116, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"??$call@V<lambda_1>@?1??local@?A0x74C3D617@@YAHXZ@@@YAHV<lambda_1>@?1??local@?A0x74C3D617@@YAHXZ@@Z"(i8 %a0) {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = call i32 @"lambda.7"(ptr %v12)
  %t1 = load i32, ptr @"static.15.8", align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"static.15.8", align 4
  %t3 = add nsw i32 %t0, %t1
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?1??in_inline@@YAHXZ@@@YAHV<lambda_1>@?1??in_inline@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = call i32 @"lambda.8"(ptr %v12)
  %t1 = load i32, ptr @"?calls@?1???$call@V<lambda_1>@?1??in_inline@@YAHXZ@@@YAHV<lambda_1>@?1??in_inline@@YAHXZ@@Z@4HA", align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?calls@?1???$call@V<lambda_1>@?1??in_inline@@YAHXZ@@@YAHV<lambda_1>@?1??in_inline@@YAHXZ@@Z@4HA", align 4
  %t3 = add nsw i32 %t0, %t1
  ret i32 %t3
}

$"??$call@V<lambda_1>@?1??in_inline@@YAHXZ@@@YAHV<lambda_1>@?1??in_inline@@YAHXZ@@Z" = comdat any

declare void @_CxxThrowException(ptr, ptr)

$"?count@?$Hold@U<unnamed-type-Unnamed>@?A0x74C3D617@@@@2HA" = comdat any

@"?count@?$Hold@U<unnamed-type-Unnamed>@?A0x74C3D617@@@@2HA" = linkonce_odr dso_local global [4 x i8] c"\02\00\00\00", comdat, align 4

$"??$variable@H@?A0x74C3D617@@3HA" = comdat any

@"??$variable@H@?A0x74C3D617@@3HA" = linkonce_odr dso_local global [4 x i8] c"\04\00\00\00", comdat, align 4

@"?Member@Class@@2V<lambda_1>@01@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?Member@Class@@2V<lambda_1>@01@A" = comdat any

$"?count@?$Hold@UTypedefed@@@@2HA" = comdat any

@"?count@?$Hold@UTypedefed@@@@2HA" = linkonce_odr dso_local global [4 x i8] c"\02\00\00\00", comdat, align 4

$"?count@?$Hold@W4<unnamed-enum-C>@?A0x74C3D617@@@@2HA" = comdat any

@"?count@?$Hold@W4<unnamed-enum-C>@?A0x74C3D617@@@@2HA" = linkonce_odr dso_local global [4 x i8] c"\02\00\00\00", comdat, align 4

$"?count@?$Hold@W4NamedEnum@@@@2HA" = comdat any

@"?count@?$Hold@W4NamedEnum@@@@2HA" = linkonce_odr dso_local global [4 x i8] c"\02\00\00\00", comdat, align 4

$"??$variable@D@?A0x74C3D617@@3HA" = comdat any

@"??$variable@D@?A0x74C3D617@@3HA" = linkonce_odr dso_local global [4 x i8] c"\01\00\00\00", comdat, align 4

$"??$constant@H@@3HB" = comdat any

@"??$constant@H@@3HB" = linkonce_odr dso_local constant [4 x i8] c"\05\00\00\00", comdat, align 4

$"??$own_constant@H@?A0x74C3D617@@3HB" = comdat any

@"??$own_constant@H@?A0x74C3D617@@3HB" = linkonce_odr dso_local constant [4 x i8] c"\06\00\00\00", comdat, align 4

$"?calls@?1???$call@V<lambda_1>@Sorted@?A0x74C3D617@@@@YAHV<lambda_1>@Sorted@?A0x74C3D617@@@Z@4HA" = comdat any

@"?calls@?1???$call@V<lambda_1>@Sorted@?A0x74C3D617@@@@YAHV<lambda_1>@Sorted@?A0x74C3D617@@@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?calls@?1???$call@V<lambda_1>@Const@?A0x74C3D617@@@@YAHV<lambda_1>@Const@?A0x74C3D617@@@Z@4HA" = comdat any

@"?calls@?1???$call@V<lambda_1>@Const@?A0x74C3D617@@@@YAHV<lambda_1>@Const@?A0x74C3D617@@@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?calls@?1???$call@V<lambda_1>@Constexpr@?A0x74C3D617@@@@YAHV<lambda_1>@Constexpr@?A0x74C3D617@@@Z@4HA" = comdat any

@"?calls@?1???$call@V<lambda_1>@Constexpr@?A0x74C3D617@@@@YAHV<lambda_1>@Constexpr@?A0x74C3D617@@@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?calls@?1???$call@V<lambda_1>@Shared@@@@YAHV<lambda_1>@Shared@@@Z@4HA" = comdat any

@"?calls@?1???$call@V<lambda_1>@Shared@@@@YAHV<lambda_1>@Shared@@@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?calls@?1???$call@V<lambda_1>@?A0x74C3D617@@@@YAHV<lambda_1>@?A0x74C3D617@@@Z@4HA" = comdat any

@"?calls@?1???$call@V<lambda_1>@?A0x74C3D617@@@@YAHV<lambda_1>@?A0x74C3D617@@@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?calls@?1???$call@V<lambda_1>@Deep@?A0x74C3D617@inner@@@@YAHV<lambda_1>@Deep@?A0x74C3D617@inner@@@Z@4HA" = comdat any

@"?calls@?1???$call@V<lambda_1>@Deep@?A0x74C3D617@inner@@@@YAHV<lambda_1>@Deep@?A0x74C3D617@inner@@@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?calls@?1???$call@V<lambda_1>@Member@Class@@@@YAHV<lambda_1>@Member@Class@@@Z@4HA" = comdat any

@"?calls@?1???$call@V<lambda_1>@Member@Class@@@@YAHV<lambda_1>@Member@Class@@@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?count@?$Hold@UL@?1??local@?A0x74C3D617@@YAHXZ@@@2HA" = comdat any

@"?count@?$Hold@UL@?1??local@?A0x74C3D617@@YAHXZ@@@2HA" = linkonce_odr dso_local global [4 x i8] c"\02\00\00\00", comdat, align 4

$"?count@?$Hold@PEAUL@?1??local@?A0x74C3D617@@YAHXZ@@@2HA" = comdat any

@"?count@?$Hold@PEAUL@?1??local@?A0x74C3D617@@YAHXZ@@@2HA" = linkonce_odr dso_local global [4 x i8] c"\02\00\00\00", comdat, align 4

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

$"??_R0?AU<unnamed-type-Unnamed>@?A0x74C3D617@@@8" = comdat any

@"??_R0?AU<unnamed-type-Unnamed>@?A0x74C3D617@@@8" = linkonce_odr global { ptr, ptr, [29 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [29 x i8] c".?AU<unnamed-type-Unnamed>@@\00" }, comdat

$"_CT??_R0?AU<unnamed-type-Unnamed>@?A0x74C3D617@@@84" = comdat any

@"_CT??_R0?AU<unnamed-type-Unnamed>@?A0x74C3D617@@@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU<unnamed-type-Unnamed>@?A0x74C3D617@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1?AU<unnamed-type-Unnamed>@?A0x74C3D617@@" = comdat any

@"_CTA1?AU<unnamed-type-Unnamed>@?A0x74C3D617@@" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AU<unnamed-type-Unnamed>@?A0x74C3D617@@@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1?AU<unnamed-type-Unnamed>@?A0x74C3D617@@" = comdat any

@"_TI1?AU<unnamed-type-Unnamed>@?A0x74C3D617@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1?AU<unnamed-type-Unnamed>@?A0x74C3D617@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"?count@?$Hold@PEAUL@?1??in_inline@@YAHXZ@@@2HA" = comdat any

@"?count@?$Hold@PEAUL@?1??in_inline@@YAHXZ@@@2HA" = linkonce_odr dso_local global [4 x i8] c"\02\00\00\00", comdat, align 4

@"static.96.7" = internal global i32 3, align 4

@"static.15.8" = internal global i32 0, align 4

$"?calls@?1???$call@V<lambda_1>@?1??in_inline@@YAHXZ@@@YAHV<lambda_1>@?1??in_inline@@YAHXZ@@Z@4HA" = comdat any

@"?calls@?1???$call@V<lambda_1>@?1??in_inline@@YAHXZ@@@YAHV<lambda_1>@?1??in_inline@@YAHXZ@@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

