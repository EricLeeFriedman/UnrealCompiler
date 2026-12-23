target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v44 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 4, i1 false)
  store i32 3, ptr %v44, align 4
  %t0 = call ptr @"??0N@@QEAA@H@Z"(ptr %m0, i32 5)
  %t1 = call i32 @"?f@Q@@QEAAHAEBUN@@@Z"(ptr %v44, ptr %m0)
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??0N@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0N@@QEAA@H@Z" = comdat any

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v32 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = call i32 @"?def@W@@SAHAEBUN@@@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v33, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v33, align 8
  %t2 = call i32 @"?mine@Q@@QEAAHAEBUN@@@Z"(ptr %t0, ptr %t1)
  ret i32 %t2
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v34 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = call i32 @"?ours@Q@@SAHAEBUN@@@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call i32 @"?def@W@@SAHAEBUN@@@Z"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v36, align 8
  %t4 = call i32 @"?mine@Q@@QEAAHAEBUN@@@Z"(ptr %t2, ptr %t3)
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v35, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = call ptr @"??0N@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t2, ptr %t3, align 8
  %t4 = call i32 @"lambda.6"(ptr %m0)
  ret i32 %t4
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v37, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call i32 @"?def@W@@SAHAEBUN@@@Z"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v37, align 8
  %t4 = call i32 @"?mine@Q@@QEAAHAEBUN@@@Z"(ptr %t2, ptr %t3)
  %t5 = add nsw i32 %t1, %t4
  %t6 = load i32, ptr %v38, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v40 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = call i32 @"?def@W@@SAHAEBUN@@@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v42, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v42, align 8
  %t2 = call i32 @"?mine@Q@@QEAAHAEBUN@@@Z"(ptr %t0, ptr %t1)
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?f@Q@@QEAAHAEBUN@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %v39 = alloca [4 x i8], align 4
  %v41 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = call ptr @"??0N@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  %t2 = call i32 @"lambda.2"(ptr %m0)
  store i32 %t2, ptr %v31, align 4
  %t3 = load ptr, ptr %v29, align 8
  %t4 = call ptr @"??0N@@QEAA@AEBU0@@Z"(ptr %m1, ptr %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t5, ptr %t6, align 8
  %t7 = call i32 @"lambda.3"(ptr %m1)
  %t8 = load i32, ptr %v31, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v31, align 4
  %t10 = load ptr, ptr %v29, align 8
  %t11 = call ptr @"??0N@@QEAA@AEBU0@@Z"(ptr %m2, ptr %t10)
  %t12 = call i32 @"lambda.4"(ptr %m2)
  %t13 = load i32, ptr %v31, align 4
  %t14 = add nsw i32 %t13, %t12
  store i32 %t14, ptr %v31, align 4
  %t15 = load ptr, ptr %v29, align 8
  %t16 = call ptr @"??0N@@QEAA@AEBU0@@Z"(ptr %m3, ptr %t15)
  %t17 = load ptr, ptr %this.addr, align 8
  %t18 = getelementptr inbounds i8, ptr %m3, i64 8
  store ptr %t17, ptr %t18, align 8
  %t19 = call i32 @"lambda.5"(ptr %m3)
  %t20 = load i32, ptr %v31, align 4
  %t21 = add nsw i32 %t20, %t19
  store i32 %t21, ptr %v31, align 4
  %t22 = load ptr, ptr %v29, align 8
  %t23 = call ptr @"??0N@@QEAA@AEBU0@@Z"(ptr %m4, ptr %t22)
  %t24 = load ptr, ptr %this.addr, align 8
  %t25 = getelementptr inbounds i8, ptr %m4, i64 8
  store ptr %t24, ptr %t25, align 8
  %t26 = call i32 @"lambda.8"(ptr %m4, i32 7)
  %t27 = load i32, ptr %v31, align 4
  %t28 = add nsw i32 %t27, %t26
  store i32 %t28, ptr %v31, align 4
  %t29 = load ptr, ptr %v29, align 8
  %t30 = call ptr @"??0N@@QEAA@AEBU0@@Z"(ptr %m5, ptr %t29)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v39, ptr align 4 %m5, i64 4, i1 false)
  %t31 = load ptr, ptr %v29, align 8
  %t32 = call ptr @"??0N@@QEAA@AEBU0@@Z"(ptr %m6, ptr %t31)
  %t33 = load ptr, ptr %this.addr, align 8
  %t34 = getelementptr inbounds i8, ptr %m6, i64 8
  store ptr %t33, ptr %t34, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v41, ptr align 8 %m6, i64 16, i1 false)
  %t35 = load i32, ptr %v31, align 4
  %t36 = trunc i64 4 to i32
  %t37 = add nsw i32 %t35, %t36
  %t38 = trunc i64 16 to i32
  %t39 = add nsw i32 %t37, %t38
  ret i32 %t39
}

$"?f@Q@@QEAAHAEBUN@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0N@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0N@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?def@W@@SAHAEBUN@@@Z"(ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?def@W@@SAHAEBUN@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?mine@Q@@QEAAHAEBUN@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t1, %t3
  ret i32 %t4
}

$"?mine@Q@@QEAAHAEBUN@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?ours@Q@@SAHAEBUN@@@Z"(ptr %a0) comdat {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  ret i32 %t2
}

$"?ours@Q@@SAHAEBUN@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

