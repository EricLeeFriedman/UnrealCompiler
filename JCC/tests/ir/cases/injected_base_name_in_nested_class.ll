target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?m_dummy@@3PEAU?$Base@Um5@@@@EA" = dso_local global ptr null, align 8

define dso_local i32 @"?run2@@YAHXZ"() {
L0:
  %v96 = alloca [1 x i8], align 1
  %v97 = alloca [4 x i8], align 4
  %v98 = alloca [4 x i8], align 4
  %v99 = alloca [8 x i8], align 8
  %v100 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v97, i8 0, i64 4, i1 false)
  store i32 4, ptr %v97, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v98, i8 0, i64 4, i1 false)
  store i32 5, ptr %v98, align 4
  %t0 = call i32 @"?f@t@s@m3@@QEAAHAEBU?$Base@Um3@@@@@Z"(ptr %v96, ptr %v97)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?f@s@m4@@QEAAHPEAU?$Base@Um4@@@@@Z"(ptr %v99, ptr %v98)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = mul nsw i32 4, 1000
  %t6 = add nsw i32 %t4, %t5
  %t7 = call ptr @"?make@s@m5@@QEAAPEAU?$Base@Um5@@@@XZ"(ptr %v100)
  %t8 = icmp eq ptr %t7, null
  %t9 = zext i1 %t8 to i32
  %t10 = mul nsw i32 %t9, 10000
  %t11 = add nsw i32 %t6, %t10
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v102 = alloca [8 x i8], align 8
  %v103 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v103, i8 0, i64 8, i1 false)
  %t0 = call i32 @"?run2@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?h@s@l1@@QEAAHXZ"(ptr %v102)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?f@s@?$l3@H@@QEAAHXZ"(ptr %v103)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?f@t@s@m3@@QEAAHAEBU?$Base@Um3@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v79, align 8
  %t0 = load ptr, ptr %v79, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 3
  ret i32 %t2
}

$"?f@t@s@m3@@QEAAHAEBU?$Base@Um3@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@s@m4@@QEAAHPEAU?$Base@Um4@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v87, align 8
  %t0 = load ptr, ptr %v87, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"?f@s@m4@@QEAAHPEAU?$Base@Um4@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?make@s@m5@@QEAAPEAU?$Base@Um5@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"?make@s@m5@@QEAAPEAU?$Base@Um5@@@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?h@s@l1@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr null, ptr %v30, align 8
  %t0 = sext i32 3 to i64
  %t1 = add i64 4, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"?h@s@l1@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@s@?$l3@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?f@s@?$l3@H@@QEAAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

