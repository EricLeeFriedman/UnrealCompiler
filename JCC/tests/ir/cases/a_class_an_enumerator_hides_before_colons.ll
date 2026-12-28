target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?count@Target@M@@2HA" = dso_local global i32 5, align 4

define dso_local i32 @"?g@Inner@M@@YAHXZ"() {
L0:
  ret i32 11
}

define dso_local i32 @"?g2@@YAHXZ"() {
L0:
  %v43 = alloca i32, align 4
  store i32 4, ptr %v43, align 4
  %t0 = load i32, ptr %v43, align 4
  %t1 = call i32 @"?h@Q@@SAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f1@P@?A0x74C3D617@@YAHXZ"()
  %t1 = call i32 @"?f2@P@?A0x74C3D617@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?f3@P@?A0x74C3D617@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?f4@P@?A0x74C3D617@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?g1@?A0x74C3D617@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?g2@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 100000
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"?h@Q@@SAHXZ"() comdat {
L0:
  ret i32 6
}

$"?h@Q@@SAHXZ" = comdat any

define internal i32 @"?f1@P@?A0x74C3D617@@YAHXZ"() {
L0:
  %v33 = alloca [4 x i8], align 4
  %t0 = call i32 @"?create@Target@M@@SA?AU12@H@Z"(i32 7)
  store i32 %t0, ptr %v33, align 4
  %t1 = load i32, ptr %v33, align 4
  ret i32 %t1
}

define internal i32 @"?f2@P@?A0x74C3D617@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call i32 @"?create@Target@M@@SA?AU12@H@Z"(i32 8)
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  %t2 = load i32, ptr @"?count@Target@M@@2HA", align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?f3@P@?A0x74C3D617@@YAHXZ"() {
L0:
  %t0 = add nsw i32 2, 3
  ret i32 %t0
}

define internal i32 @"?f4@P@?A0x74C3D617@@YAHXZ"() {
L0:
  %t0 = call i32 @"?g@Inner@M@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"?g1@?A0x74C3D617@@YAHXZ"() {
L0:
  %v38 = alloca [4 x i8], align 4
  %t0 = call i32 @"?create@Target@M@@SA?AU12@H@Z"(i32 9)
  store i32 %t0, ptr %v38, align 4
  %t1 = load i32, ptr %v38, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?create@Target@M@@SA?AU12@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v15 = alloca i32, align 4
  %v18 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  store i32 %t0, ptr %v18, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v18, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"?create@Target@M@@SA?AU12@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

