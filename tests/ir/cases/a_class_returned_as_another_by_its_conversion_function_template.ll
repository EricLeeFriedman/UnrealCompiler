target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?write@@YA?AU?$StatusOr@_J@@H@Z"(ptr sret([24 x i8]) align 8 %ret, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  %t1 = icmp sgt i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v46, align 4
  %t3 = call ptr @"??0Builder@@QEAA@H@Z"(ptr %m0, i32 %t2)
  %t4 = call ptr @"??6Builder@@QEAAAEAU0@H@Z"(ptr %m0, i32 3)
  %t5 = call ptr @"??6Builder@@QEAAAEAU0@H@Z"(ptr %t4, i32 4)
  call void @"??$?B_J@Builder@@QEAA?AU?$StatusOr@_J@@XZ"(ptr %t5, ptr sret([24 x i8]) align 8 %ret)
  ret void
L2:
  store i64 9, ptr %m1, align 8
  %t6 = call ptr @"??0?$StatusOr@_J@@QEAA@AEB_J@Z"(ptr %ret, ptr %m1)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v49 = alloca [24 x i8], align 8
  %v50 = alloca [24 x i8], align 8
  call void @"?write@@YA?AU?$StatusOr@_J@@H@Z"(ptr sret([24 x i8]) align 8 %v49, i32 2)
  call void @"?write@@YA?AU?$StatusOr@_J@@H@Z"(ptr sret([24 x i8]) align 8 %v50, i32 0)
  %t0 = load i32, ptr %v49, align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = getelementptr inbounds i8, ptr %v49, i64 16
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = getelementptr inbounds i8, ptr %v50, i64 8
  %t7 = load i64, ptr %t6, align 8
  %t8 = trunc i64 %t7 to i32
  %t9 = add nsw i32 %t5, %t8
  %t10 = getelementptr inbounds i8, ptr %v50, i64 16
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 100000
  %t13 = add nsw i32 %t9, %t12
  call void @"??1?$StatusOr@_J@@QEAA@XZ"(ptr %v50)
  call void @"??1?$StatusOr@_J@@QEAA@XZ"(ptr %v49)
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??0Builder@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v38, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Builder@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??6Builder@@QEAAAEAU0@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t0
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??6Builder@@QEAAAEAU0@H@Z" = comdat any

define linkonce_odr dso_local void @"??$?B_J@Builder@@QEAA?AU?$StatusOr@_J@@XZ"(ptr %this, ptr sret([24 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  %t7 = call ptr @"??0Status@@QEAA@H@Z"(ptr %m0, i32 %t6)
  %t8 = load i32, ptr %m0, align 4
  %t9 = call ptr @"??0?$StatusOr@_J@@QEAA@UStatus@@@Z"(ptr %ret, i32 %t8)
  ret void
}

$"??$?B_J@Builder@@QEAA?AU?$StatusOr@_J@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$StatusOr@_J@@QEAA@AEB_J@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Status@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v31, align 8
  %t5 = load i64, ptr %t4, align 8
  store i64 %t5, ptr %t3, align 8
  %t6 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 2, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$StatusOr@_J@@QEAA@AEB_J@Z" = comdat any

define linkonce_odr dso_local void @"??1?$StatusOr@_J@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$StatusOr@_J@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Status@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Status@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$StatusOr@_J@@QEAA@UStatus@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %v29, i64 4, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i64 0, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$StatusOr@_J@@QEAA@UStatus@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Status@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Status@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

