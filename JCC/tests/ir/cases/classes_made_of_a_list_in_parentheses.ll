target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca [4 x i8], align 4
  %v39 = alloca [4 x i8], align 4
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 4, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = call ptr @"??0I@@QEAA@AEBUF@@@Z"(ptr %v37, ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t2 = call ptr @"??0I@@QEAA@AEBUF@@@Z"(ptr %v38, ptr %m1)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 3, ptr %m2, align 4
  %t3 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 4, ptr %t3, align 4
  %t4 = call ptr @"??0I@@QEAA@AEBUF@@@Z"(ptr %v39, ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  %t5 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 7, ptr %t5, align 4
  %t6 = call ptr @"??0I@@QEAA@AEBUF@@@Z"(ptr %v40, ptr %m3)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  store i32 5, ptr %m4, align 4
  %t7 = call ptr @"??0J@@QEAA@AEBUF@@@Z"(ptr %v41, ptr %m4)
  %t8 = load i32, ptr %v37, align 4
  %t9 = load i32, ptr %v38, align 4
  %t10 = mul nsw i32 %t9, 3
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr %v39, align 4
  %t13 = mul nsw i32 %t12, 5
  %t14 = add nsw i32 %t11, %t13
  %t15 = load i32, ptr %v40, align 4
  %t16 = mul nsw i32 %t15, 7
  %t17 = add nsw i32 %t14, %t16
  %t18 = load i32, ptr %v41, align 4
  %t19 = mul nsw i32 %t18, 11
  %t20 = add nsw i32 %t17, %t19
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0I@@QEAA@AEBUF@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load ptr, ptr %v20, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t4, %t7
  store i32 %t8, ptr %t1, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0I@@QEAA@AEBUF@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0J@@QEAA@AEBUF@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0J@@QEAA@AEBUF@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

