target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"??Hfb@@YA?AUStr@0@AEBU10@0@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, ptr %a1) {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = add nsw i32 %t4, 1000
  %t6 = call ptr @"??0Str@fb@@QEAA@H@Z"(ptr %ret, i32 %t5)
  ret void
}

define dso_local void @"??Hfb@@YA?AUStr@0@AEBU10@H@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, i32 %a1) {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %a0, ptr %v27, align 8
  store i32 %a1, ptr %v28, align 4
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v28, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = add nsw i32 %t3, 2000
  %t5 = call ptr @"??0Str@fb@@QEAA@H@Z"(ptr %ret, i32 %t4)
  ret void
}

define dso_local void @"??Hfb@@YA?AUStr@0@AEBU10@N@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, double %a1) {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca double, align 8
  store ptr %a0, ptr %v30, align 8
  store double %a1, ptr %v31, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load double, ptr %v31, align 8
  %t3 = fptosi double %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  %t5 = add nsw i32 %t4, 3000
  %t6 = call ptr @"??0Str@fb@@QEAA@H@Z"(ptr %ret, i32 %t5)
  ret void
}

define dso_local i32 @"??6fb@@YAHAEBUStr@0@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %a0, ptr %v33, align 8
  store i32 %a1, ptr %v34, align 4
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v34, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = add nsw i32 %t3, 4000
  ret i32 %t4
}

define dso_local i32 @"??U@YAHW4Flag@@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  store i32 %a0, ptr %v54, align 4
  store i32 %a1, ptr %v55, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v55, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v67 = alloca [4 x i8], align 4
  %v68 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v67, i8 0, i64 4, i1 false)
  call void @"?f@S@@QEAAXXZ"(ptr %v67)
  call void @"??$SetField@UOp@@@S@@QEAAXW4Type@Op@@@Z"(ptr %v67, i32 2)
  %t0 = call ptr @"??0Str@fb@@QEAA@H@Z"(ptr %m0, i32 5)
  call void @"??Hfb@@YA?AUStr@0@AEBU10@H@Z"(ptr sret([4 x i8]) align 4 %v68, ptr %m0, i32 2)
  %t1 = load i32, ptr %v67, align 4
  %t2 = call i32 @"??U@YAHW4Flag@@0@Z"(i32 1, i32 2)
  %t3 = mul nsw i32 %t2, 1000
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v68, align 4
  %t6 = mul nsw i32 %t5, 100000
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??0Str@fb@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v20, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Str@fb@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"?f@S@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = add nsw i32 1, 3
  %t1 = shl i32 1, %t0
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = or i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

$"?f@S@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"??$SetField@UOp@@@S@@QEAAXW4Type@Op@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v62 = alloca i32, align 4
  %v65 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v62, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v65, align 4
  %t2 = add nsw i32 3, 1
  %t3 = shl i32 15, %t2
  %t4 = xor i32 %t3, -1
  %t5 = load i32, ptr %v65, align 4
  %t6 = and i32 %t5, %t4
  store i32 %t6, ptr %v65, align 4
  %t7 = load i32, ptr %v62, align 4
  %t8 = add nsw i32 3, 1
  %t9 = shl i32 %t7, %t8
  %t10 = load i32, ptr %v65, align 4
  %t11 = or i32 %t10, %t9
  store i32 %t11, ptr %v65, align 4
  %t12 = load i32, ptr %v65, align 4
  %t13 = load ptr, ptr %this.addr, align 8
  store i32 %t12, ptr %t13, align 4
  ret void
}

$"??$SetField@UOp@@@S@@QEAAXW4Type@Op@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

