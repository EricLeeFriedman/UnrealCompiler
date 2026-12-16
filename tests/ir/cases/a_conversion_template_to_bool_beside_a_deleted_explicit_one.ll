target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"?as_bool@@YA_NAEBUFlag@@@Z"(ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = call zeroext i1 @"??$?BX@Flag@@QEBA_NXZ"(ptr %t0)
  ret i1 %t1
}

define dso_local zeroext i1 @"?plain_bool@@YA_NAEBUPlain@@@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  %v28 = alloca i8, align 1
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = call zeroext i1 @"??$?BX@Plain@@QEBA_NXZ"(ptr %t0)
  %t2 = zext i1 %t1 to i8
  store i8 %t2, ptr %v28, align 1
  %t3 = load i8, ptr %v28, align 1
  %t4 = trunc i8 %t3 to i1
  ret i1 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  store i32 0, ptr %v30, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 4, i1 false)
  store i32 3, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 4, i1 false)
  store i32 2, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 4, i1 false)
  store i32 1, ptr %v33, align 4
  %t0 = call zeroext i1 @"?as_bool@@YA_NAEBUFlag@@@Z"(ptr %v30)
  %t1 = call zeroext i1 @"?as_bool@@YA_NAEBUFlag@@@Z"(ptr %v31)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = call zeroext i1 @"?plain_bool@@YA_NAEBUPlain@@@Z"(ptr %v32)
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 4
  %t9 = add nsw i32 %t5, %t8
  %t10 = call zeroext i1 @"?plain_bool@@YA_NAEBUPlain@@@Z"(ptr %v33)
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 %t11, 8
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

define linkonce_odr dso_local zeroext i1 @"??$?BX@Flag@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  ret i1 %t2
}

$"??$?BX@Flag@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?BX@Plain@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp sgt i32 %t1, 1
  ret i1 %t2
}

$"??$?BX@Plain@@QEBA_NXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

