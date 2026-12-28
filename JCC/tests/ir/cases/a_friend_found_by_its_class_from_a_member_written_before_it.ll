target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?GetTypeHash@@YAIH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [4 x i8], align 4
  %v26 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 4, i1 false)
  store i32 3, ptr %v25, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 4, i1 false)
  store i32 3, ptr %v26, align 4
  %t0 = call zeroext i1 @"?Eq@V@@QEBA_NAEBU1@@Z"(ptr %v25, ptr %v26)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t1
}

define linkonce_odr dso_local zeroext i1 @"?Eq@V@@QEBA_NAEBU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?GetTypeHash@@YAIAEBUV@@@Z"(ptr %t0)
  %t2 = load ptr, ptr %v20, align 8
  %t3 = call i32 @"?GetTypeHash@@YAIAEBUV@@@Z"(ptr %t2)
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"?Eq@V@@QEBA_NAEBU1@@Z" = comdat any

define linkonce_odr dso_local i32 @"?GetTypeHash@@YAIAEBUV@@@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?GetTypeHash@@YAIAEBUV@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

