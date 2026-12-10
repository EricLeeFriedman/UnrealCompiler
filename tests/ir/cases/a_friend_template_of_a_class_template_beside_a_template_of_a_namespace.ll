target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 7, ptr %v41, align 4
  store i32 0, ptr %v42, align 4
  store i32 5, ptr %m0, align 4
  %t0 = call ptr @"??$?6DH@@YAAEAU?$SB@D@@AEAU0@$$QEAH@Z"(ptr %v42, ptr %m0)
  %t1 = call i32 @"?Put@?$V3@H@M@@QEBAHXZ"(ptr %v41)
  %t2 = load i32, ptr %v42, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??$?6DH@@YAAEAU?$SB@D@@AEAU0@$$QEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v23, align 8
  ret ptr %t3
}

$"??$?6DH@@YAAEAU?$SB@D@@AEAU0@$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Put@?$V3@H@M@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v39, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$?6D@M@@YAAEAU?$SB@D@@AEAU1@AEBU?$V3@H@0@@Z"(ptr %v39, ptr %t0)
  %t2 = load i32, ptr %v39, align 4
  ret i32 %t2
}

$"?Put@?$V3@H@M@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?6D@M@@YAAEAU?$SB@D@@AEAU1@AEBU?$V3@H@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v34, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %v34, align 8
  ret ptr %t5
}

$"??$?6D@M@@YAAEAU?$SB@D@@AEAU1@AEBU?$V3@H@0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

