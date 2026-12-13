target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v40, i64 4
  store i32 7, ptr %v40, align 4
  %t1 = call i32 @"?go@S@@QEAAH_N@Z"(ptr %v40, i1 zeroext true)
  %t2 = call i32 @"?go@S@@QEAAH_N@Z"(ptr %v40, i1 zeroext false)
  %t3 = mul nsw i32 %t2, 1000
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal void @"lambda.2"(ptr %closure, i32 %a0, ptr %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %v32 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v27, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v29, align 4
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v32, align 8
  %t2 = load i32, ptr %v29, align 4
  %t3 = call ptr %t1(ptr %t0, i32 %t2, i32 2)
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v27, align 8
  store i32 %t4, ptr %t5, align 4
  ret void
}

define internal void @"lambda.3"(ptr %closure, i32 %a0, ptr %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  %v38 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v27, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v34, align 4
  store ptr %a1, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v38, align 8
  %t2 = load i32, ptr %v34, align 4
  %t3 = call ptr %t1(ptr %t0, i32 %t2, i32 2, i32 3)
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v27, align 8
  store i32 %t4, ptr %t5, align 4
  ret void
}

define linkonce_odr dso_local i32 @"?go@S@@QEAAH_N@Z"(ptr %this, i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v25 = alloca i8, align 1
  %v27 = alloca i32, align 4
  %v28 = alloca [16 x i8], align 8
  %v33 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v25, align 1
  store i32 0, ptr %v27, align 4
  store ptr %v27, ptr %m0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t1, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v28, ptr align 8 %m0, i64 16, i1 false)
  store ptr %v27, ptr %m1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t3, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v33, ptr align 8 %m1, i64 16, i1 false)
  %t5 = load i8, ptr %v25, align 1
  %t6 = trunc i8 %t5 to i1
  br i1 %t6, label %L1, label %L2
L1:
  call void @"lambda.2"(ptr %v28, i32 5, ptr @"?Create@S@@QEAAPEAUNode@@HH@Z")
  br label %L3
L2:
  call void @"lambda.3"(ptr %v33, i32 5, ptr @"?Create@S@@QEAAPEAUNode@@HHH@Z")
  br label %L3
L3:
  %t7 = load i32, ptr %v27, align 4
  ret i32 %t7
}

$"?go@S@@QEAAH_N@Z" = comdat any

define linkonce_odr dso_local ptr @"?Create@S@@QEAAPEAUNode@@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  store i32 %a1, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v18, align 4
  %t3 = load i32, ptr %v19, align 4
  %t4 = mul nsw i32 %t2, %t3
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  store i32 %t5, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  ret ptr %t9
}

$"?Create@S@@QEAAPEAUNode@@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"?Create@S@@QEAAPEAUNode@@HHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  store i32 %a1, ptr %v22, align 4
  store i32 %a2, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v21, align 4
  %t3 = load i32, ptr %v22, align 4
  %t4 = mul nsw i32 %t2, %t3
  %t5 = load i32, ptr %v23, align 4
  %t6 = mul nsw i32 %t4, %t5
  %t7 = add nsw i32 %t1, %t6
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  store i32 %t7, ptr %t9, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  ret ptr %t11
}

$"?Create@S@@QEAAPEAUNode@@HHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

