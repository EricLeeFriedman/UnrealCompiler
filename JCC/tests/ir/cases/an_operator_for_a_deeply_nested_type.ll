target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?use@@YAHAEAUAr@N@@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  store ptr %a1, ptr %v33, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load ptr, ptr %v33, align 8
  %t2 = call ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %v32, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca [4 x i8], align 4
  %v38 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 4, i1 false)
  store i32 0, ptr %v36, align 4
  store ptr @"static.37.0", ptr %v38, align 8
  store i32 300, ptr @"static.37.0", align 1
  %t0 = load ptr, ptr %v38, align 8
  %t1 = call i32 @"?use@@YAHAEAUAr@N@@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %v36, ptr %t0)
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = call ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %t3, ptr %t4)
  ret ptr %t5
}

$"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = call ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %t3, ptr %t4)
  ret ptr %t5
}

$"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = call ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %t3, ptr %t4)
  ret ptr %t5
}

$"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = call ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %t3, ptr %t4)
  ret ptr %t5
}

$"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = call ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %t3, ptr %t4)
  ret ptr %t5
}

$"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = call ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %t3, ptr %t4)
  ret ptr %t5
}

$"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = call ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %t3, ptr %t4)
  ret ptr %t5
}

$"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = call ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %t3, ptr %t4)
  ret ptr %t5
}

$"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = call ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %t3, ptr %t4)
  ret ptr %t5
}

$"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = call ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %t3, ptr %t4)
  ret ptr %t5
}

$"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = call ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@Z"(ptr %t3, ptr %t4)
  ret ptr %t5
}

$"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = call ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@Z"(ptr %t3, ptr %t4)
  ret ptr %t5
}

$"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = call ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@Z"(ptr %t3, ptr %t4)
  ret ptr %t5
}

$"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = call ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@Z"(ptr %t3, ptr %t4)
  ret ptr %t5
}

$"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = call ptr @"??$?6U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@Z"(ptr %t3, ptr %t4)
  ret ptr %t5
}

$"??$?6U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = call ptr @"??$?6U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@Z"(ptr %t3, ptr %t4)
  ret ptr %t5
}

$"??$?6U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = call ptr @"??$?6U?$W@U?$W@ULeaf@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@ULeaf@@@@@@@@@Z"(ptr %t3, ptr %t4)
  ret ptr %t5
}

$"??$?6U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@U?$W@ULeaf@@@@@@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6U?$W@U?$W@ULeaf@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@ULeaf@@@@@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = call ptr @"??$?6U?$W@ULeaf@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@ULeaf@@@@@@@Z"(ptr %t3, ptr %t4)
  ret ptr %t5
}

$"??$?6U?$W@U?$W@ULeaf@@@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@U?$W@ULeaf@@@@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6U?$W@ULeaf@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@ULeaf@@@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = call ptr @"??$?6ULeaf@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@ULeaf@@@@@Z"(ptr %t3, ptr %t4)
  ret ptr %t5
}

$"??$?6U?$W@ULeaf@@@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@U?$W@ULeaf@@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6ULeaf@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@ULeaf@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = call ptr @"??6@YAAEAUAr@N@@AEAU01@AEAULeaf@@@Z"(ptr %t3, ptr %t4)
  ret ptr %t5
}

$"??$?6ULeaf@@@@YAAEAUAr@N@@AEAU01@AEAU?$W@ULeaf@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??6@YAAEAUAr@N@@AEAU01@AEAULeaf@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v23, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %v23, align 8
  ret ptr %t5
}

$"??6@YAAEAUAr@N@@AEAU01@AEAULeaf@@@Z" = comdat any

@"static.37.0" = internal global [16 x i8] zeroinitializer, align 16

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

