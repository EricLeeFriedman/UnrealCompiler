target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v38 = alloca [8 x i8], align 4
  %v39 = alloca [8 x i8], align 8
  %t0 = call i32 @"?More@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 73
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = sub nsw i32 0, 1
  ret i32 %t2
L2:
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 4, i1 false)
  store i32 4, ptr %v38, align 4
  store ptr null, ptr %v39, align 8
  call void @"?Set@B@@QEAAXPEAUUP@@@Z"(ptr %v39, ptr %v38)
  %t3 = load ptr, ptr %v39, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?More@@YAHXZ"() {
L0:
  %v49 = alloca [8 x i8], align 4
  %v50 = alloca [16 x i8], align 8
  %v51 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 4, i1 false)
  store i32 6, ptr %v49, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v50, i8 0, i64 16, i1 false)
  %t0 = call ptr @"??4NQ@@QEAAAEAU0@PEAUUO@@@Z"(ptr %v50, ptr %v49)
  %t1 = getelementptr inbounds i8, ptr %v50, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v50, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  store i32 %t5, ptr %v51, align 4
  %t6 = trunc i32 3 to i16
  %t7 = sext i16 %t6 to i32
  %t8 = call ptr @"??4NQ@@QEAAAEAU0@H@Z"(ptr %v50, i32 %t7)
  %t9 = load i32, ptr %v51, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = getelementptr inbounds i8, ptr %v50, i64 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define linkonce_odr dso_local void @"?Set@B@@QEAAXPEAUUP@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v34, align 8
  %t2 = call ptr @"??4?$NP@UUO@@@@QEAAAEAU0@PEAUUO@@@Z"(ptr %t0, ptr %t1)
  ret void
}

$"?Set@B@@QEAAXPEAUUP@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4NQ@@QEAAAEAU0@PEAUUO@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4NQ@@QEAAAEAU0@PEAUUO@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4NQ@@QEAAAEAU0@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 %t0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4NQ@@QEAAAEAU0@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??4?$NP@UUO@@@@QEAAAEAU0@PEAUUO@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??4?$NP@UUO@@@@QEAAAEAU0@PEAUUO@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

