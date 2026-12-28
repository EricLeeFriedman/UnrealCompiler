target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  ret void
}

define dso_local i32 @"?one@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v19 = alloca [1 x i8], align 1
  %v21 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %v25 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v19, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"??$g@V<lambda_1_>@?1??one@@YAHXZ@@@YAHXZ"()
  store i32 %t0, ptr %v21, align 4
  %t1 = call i32 @"??$g@V<lambda_2_>@?1??one@@YAHXZ@@@YAHXZ"()
  store i32 %t1, ptr %v23, align 4
  %t2 = call i32 @"??$g@V<lambda_1>@?1??one@@YAHXZ@@@YAHXZ"()
  store i32 %t2, ptr %v25, align 4
  %t3 = load i32, ptr %v21, align 4
  %t4 = load i32, ptr %v23, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr %v25, align 4
  %t7 = add nsw i32 %t5, %t6
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v19, i64 1, i1 false)
  %t8 = load i8, ptr %m1, align 1
  %t9 = call i32 @"??$f@V<lambda_1>@?1??one@@YAHXZ@@@YAHV<lambda_1>@?1??one@@YAHXZ@@Z"(i8 %t8)
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define dso_local i32 @"?two@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$g@V<lambda_3_>@?1??two@@YAHXZ@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?three@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$g@V<lambda_4>@?A0x74C3D617@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?use_four@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$four@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?four_checks@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"??$has_named_overload@V<lambda_6_>@?1??four_checks@@YAHXZ@@@YA_NXZ"()
  %t1 = call zeroext i1 @"??$has_named_overload@V<lambda_7_>@?1??four_checks@@YAHXZ@@@YA_NXZ"()
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 2, %t2
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?four_checks@@YAHXZ"()
  %t1 = call i32 @"?one@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?two@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?three@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?use_four@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$g@V<lambda_1_>@?1??one@@YAHXZ@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$g@V<lambda_1_>@?1??one@@YAHXZ@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@V<lambda_2_>@?1??one@@YAHXZ@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$g@V<lambda_2_>@?1??one@@YAHXZ@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@V<lambda_1>@?1??one@@YAHXZ@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$g@V<lambda_1>@?1??one@@YAHXZ@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@V<lambda_1>@?1??one@@YAHXZ@@@YAHV<lambda_1>@?1??one@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$f@V<lambda_1>@?1??one@@YAHXZ@@@YAHV<lambda_1>@?1??one@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@V<lambda_3_>@?1??two@@YAHXZ@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$g@V<lambda_3_>@?1??two@@YAHXZ@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@V<lambda_4>@?A0x74C3D617@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$g@V<lambda_4>@?A0x74C3D617@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$four@H@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$g@V<lambda_5_>@?1???$four@H@@YAHXZ@@@YAHXZ"()
  ret i32 %t0
}

$"??$four@H@@YAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$has_named_overload@V<lambda_6_>@?1??four_checks@@YAHXZ@@@YA_NXZ"() comdat {
L0:
  ret i1 false
}

$"??$has_named_overload@V<lambda_6_>@?1??four_checks@@YAHXZ@@@YA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$has_named_overload@V<lambda_7_>@?1??four_checks@@YAHXZ@@@YA_NXZ"() comdat {
L0:
  ret i1 false
}

$"??$has_named_overload@V<lambda_7_>@?1??four_checks@@YAHXZ@@@YA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@V<lambda_5_>@?1???$four@H@@YAHXZ@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$g@V<lambda_5_>@?1???$four@H@@YAHXZ@@@YAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

