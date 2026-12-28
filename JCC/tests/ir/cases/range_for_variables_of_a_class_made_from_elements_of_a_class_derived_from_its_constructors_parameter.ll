target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?sum@@YAHXZ"()
  %t1 = call i32 @"?one@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?sum@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %v34 = alloca [3 x [8 x i8]], align 4
  %v35 = alloca i32, align 4
  %v36 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 24, i1 false)
  %t0 = call ptr @"??0PID@@QEAA@H@Z"(ptr %v34, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v34, i64 8
  %t2 = call ptr @"??0PID@@QEAA@H@Z"(ptr %t1, i32 2)
  %t3 = getelementptr inbounds i8, ptr %v34, i64 16
  %t4 = call ptr @"??0PID@@QEAA@H@Z"(ptr %t3, i32 3)
  store i32 0, ptr %v35, align 4
  store ptr %v34, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %v34, i64 24
  store ptr %t5, ptr %m1, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load ptr, ptr %m1, align 8
  %t8 = icmp ne ptr %t6, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %m0, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %t10, i64 4, i1 false)
  %t11 = load i32, ptr %m2, align 4
  %t12 = call ptr @"??0TID@@QEAA@UEID@@@Z"(ptr %v36, i32 %t11)
  %t13 = load i32, ptr %v36, align 4
  %t14 = load i32, ptr %v35, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v35, align 4
  br label %L3
L3:
  %t16 = load ptr, ptr %m0, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 8
  store ptr %t17, ptr %m0, align 8
  br label %L1
L4:
  %t18 = load i32, ptr %v35, align 4
  ret i32 %t18
}

$"?sum@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?one@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v38 = alloca [8 x i8], align 4
  %v39 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0PID@@QEAA@H@Z"(ptr %v38, i32 5)
  %t1 = getelementptr inbounds i8, ptr %v38, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t1, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call ptr @"??0TID@@QEAA@UEID@@@Z"(ptr %v39, i32 %t2)
  %t4 = load i32, ptr %v39, align 4
  ret i32 %t4
}

$"?one@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0PID@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Pad@@QEAA@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  %t3 = load i32, ptr %v24, align 4
  %t4 = call ptr @"??0EID@@QEAA@H@Z"(ptr %t2, i32 %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0PID@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0TID@@QEAA@UEID@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v29, align 4
  %t2 = call ptr @"??0EID@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0TID@@QEAA@UEID@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Pad@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Pad@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0EID@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0EID@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

