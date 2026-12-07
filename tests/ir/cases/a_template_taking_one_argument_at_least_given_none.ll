target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca i32, align 4
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  store i32 0, ptr %v33, align 4
  store i32 0, ptr %v34, align 4
  %t0 = trunc i64 1 to i32
  %t1 = add nsw i32 1, %t0
  store i32 %t1, ptr %v35, align 4
  %t2 = call i32 @"?format@@YAHAEBU?$Domain@$$V@@PEAH@Z"(ptr %v34, ptr %v33)
  store i32 %t2, ptr %v36, align 4
  %t3 = call i32 @"??$format@DF@@YAHAEBU?$Domain@DF@@PEAH@Z"(ptr %v35, ptr %v33)
  store i32 %t3, ptr %v37, align 4
  %t4 = load i32, ptr %v36, align 4
  %t5 = load i32, ptr %v37, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v33, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?format@@YAHAEBU?$Domain@$$V@@PEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret i32 0
}

$"?format@@YAHAEBU?$Domain@$$V@@PEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$format@DF@@YAHAEBU?$Domain@DF@@PEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  store ptr %a1, ptr %v29, align 8
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 10, %t0
  %t2 = load ptr, ptr %v29, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %v28, align 8
  call void @"?tail@?$Domain@DF@@QEBA?AU?$Domain@F@@XZ"(ptr %t5, ptr sret([4 x i8]) align 4 %m0)
  %t6 = load ptr, ptr %v29, align 8
  %t7 = call i32 @"??$format@F$$V@@YAHAEBU?$Domain@F@@PEAH@Z"(ptr %m0, ptr %t6)
  %t8 = add nsw i32 %t7, 1
  ret i32 %t8
}

$"??$format@DF@@YAHAEBU?$Domain@DF@@PEAH@Z" = comdat any

define linkonce_odr dso_local void @"?tail@?$Domain@DF@@QEBA?AU?$Domain@F@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = trunc i64 0 to i32
  %t1 = add nsw i32 1, %t0
  store i32 %t1, ptr %ret, align 4
  ret void
}

$"?tail@?$Domain@DF@@QEBA?AU?$Domain@F@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$format@F$$V@@YAHAEBU?$Domain@F@@PEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  store ptr %a1, ptr %v29, align 8
  %t0 = trunc i64 2 to i32
  %t1 = mul nsw i32 10, %t0
  %t2 = load ptr, ptr %v29, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %v28, align 8
  call void @"?tail@?$Domain@F@@QEBA?AU?$Domain@$$V@@XZ"(ptr %t5, ptr sret([4 x i8]) align 4 %m0)
  %t6 = load ptr, ptr %v29, align 8
  %t7 = call i32 @"?format@@YAHAEBU?$Domain@$$V@@PEAH@Z"(ptr %m0, ptr %t6)
  %t8 = add nsw i32 %t7, 1
  ret i32 %t8
}

$"??$format@F$$V@@YAHAEBU?$Domain@F@@PEAH@Z" = comdat any

define linkonce_odr dso_local void @"?tail@?$Domain@F@@QEBA?AU?$Domain@$$V@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 0, ptr %ret, align 4
  ret void
}

$"?tail@?$Domain@F@@QEBA?AU?$Domain@$$V@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

