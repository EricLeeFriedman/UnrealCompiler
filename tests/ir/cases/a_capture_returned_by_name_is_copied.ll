target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.0"(ptr %closure, ptr sret([4 x i8]) align 4 %ret) {
L0:
  %v27 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local void @"?by_reference@@YA?AUC@@$$QEAU1@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v27 = alloca ptr, align 8
  %v29 = alloca [8 x i8], align 8
  %v30 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v29, ptr align 8 %m0, i64 8, i1 false)
  call void @"lambda.0"(ptr %v29, ptr sret([4 x i8]) align 4 %v30)
  %t1 = load i32, ptr %v30, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  store i32 %t5, ptr %v30, align 4
  ret void
}

define internal void @"lambda.2"(ptr %closure, ptr sret([4 x i8]) align 4 %ret) {
L0:
  %v31 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define internal void @"lambda.1"(ptr %closure, ptr sret([4 x i8]) align 4 %ret) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v31 = alloca ptr, align 8
  %v34 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v34, ptr align 8 %m0, i64 8, i1 false)
  call void @"lambda.2"(ptr %v34, ptr sret([4 x i8]) align 4 %ret)
  ret void
}

define dso_local void @"?two_deep@@YA?AUC@@U1@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v31 = alloca ptr, align 8
  %v33 = alloca [8 x i8], align 8
  %v35 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v33, ptr align 8 %m0, i64 8, i1 false)
  call void @"lambda.1"(ptr %v33, ptr sret([4 x i8]) align 4 %v35)
  %t1 = load i32, ptr %v35, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v31, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  store i32 %t5, ptr %v35, align 4
  ret void
}

define internal void @"lambda.3"(ptr %closure, ptr sret([4 x i8]) align 4 %ret) {
L0:
  %v36 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local void @"?by_value@@YA?AUC@@U1@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v36 = alloca ptr, align 8
  %v38 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v38, ptr align 4 %m0, i64 4, i1 false)
  call void @"lambda.3"(ptr %v38, ptr sret([4 x i8]) align 4 %ret)
  ret void
}

define internal void @"lambda.4"(ptr %closure, ptr sret([4 x i8]) align 4 %ret) {
L0:
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local i32 @"?by_value_twice@@YAHUC@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v39 = alloca ptr, align 8
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca i32, align 4
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v41, ptr align 4 %m0, i64 4, i1 false)
  call void @"lambda.4"(ptr %v41, ptr sret([4 x i8]) align 4 %m1)
  %t2 = load i32, ptr %m1, align 4
  store i32 %t2, ptr %v42, align 4
  %t3 = load i32, ptr %v42, align 4
  %t4 = mul nsw i32 %t3, 100
  call void @"lambda.4"(ptr %v41, ptr sret([4 x i8]) align 4 %m2)
  %t5 = load i32, ptr %m2, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal void @"lambda.5"(ptr %closure, ptr sret([4 x i8]) align 4 %ret) {
L0:
  %v45 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local i32 @"?an_init_capture@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v44 = alloca [4 x i8], align 4
  %v46 = alloca i32, align 4
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr %m0, i32 5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v44, ptr align 4 %m0, i64 4, i1 false)
  call void @"lambda.5"(ptr %v44, ptr sret([4 x i8]) align 4 %m1)
  %t1 = load i32, ptr %m1, align 4
  store i32 %t1, ptr %v46, align 4
  %t2 = load i32, ptr %v46, align 4
  %t3 = mul nsw i32 %t2, 100
  call void @"lambda.5"(ptr %v44, ptr sret([4 x i8]) align 4 %m2)
  %t4 = load i32, ptr %m2, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal void @"lambda.6"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local i32 @"?its_own_parameter@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v48 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v48, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr %m1, i32 6)
  call void @"lambda.6"(ptr %v48, ptr sret([4 x i8]) align 4 %m2, ptr %m1)
  %t1 = load i32, ptr %m2, align 4
  ret i32 %t1
}

define dso_local void @"?forwarded@@YA?AUC@@AEAU1@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  store ptr %t0, ptr %v52, align 8
  %t1 = load ptr, ptr %v52, align 8
  %t2 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %ret, ptr %t1)
  ret void
}

define dso_local void @"?converted_rvalue@@YA?AUC@@$$QEAUCv@@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  call void @"??BCv@@QEHAA?AUC@@XZ"(ptr %t0, ptr sret([4 x i8]) align 4 %ret)
  ret void
}

define dso_local void @"?converted_local@@YA?AUC@@UCv@@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v55 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v55, align 4
  call void @"??BCv@@QEHAA?AUC@@XZ"(ptr %v55, ptr sret([4 x i8]) align 4 %ret)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca i32, align 4
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr %v58, i32 4)
  %t1 = call ptr @"??0C@@QEAA@H@Z"(ptr %m0, i32 1)
  call void @"?by_reference@@YA?AUC@@$$QEAU1@@Z"(ptr sret([4 x i8]) align 4 %m1, ptr %m0)
  %t2 = load i32, ptr %m1, align 4
  store i32 %t2, ptr %v59, align 4
  %t3 = load i32, ptr %v59, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = call ptr @"??0C@@QEAA@H@Z"(ptr %m2, i32 2)
  call void @"?two_deep@@YA?AUC@@U1@@Z"(ptr sret([4 x i8]) align 4 %m3, ptr %m2)
  %t6 = load i32, ptr %m3, align 4
  %t7 = srem i32 %t6, 1000
  %t8 = add nsw i32 %t4, %t7
  store i32 %t8, ptr %v59, align 4
  %t9 = load i32, ptr %v59, align 4
  %t10 = srem i32 %t9, 100000
  %t11 = call ptr @"??0C@@QEAA@H@Z"(ptr %m4, i32 3)
  call void @"?by_value@@YA?AUC@@U1@@Z"(ptr sret([4 x i8]) align 4 %m5, ptr %m4)
  %t12 = load i32, ptr %m5, align 4
  %t13 = mul nsw i32 %t12, 100000
  %t14 = add nsw i32 %t10, %t13
  store i32 %t14, ptr %v59, align 4
  %t15 = load i32, ptr %v59, align 4
  %t16 = srem i32 %t15, 1000000
  %t17 = call ptr @"??0C@@QEAA@H@Z"(ptr %m6, i32 3)
  %t18 = call i32 @"?by_value_twice@@YAHUC@@@Z"(ptr %m6)
  %t19 = srem i32 %t18, 1000
  %t20 = mul nsw i32 %t19, 1000000
  %t21 = add nsw i32 %t16, %t20
  store i32 %t21, ptr %v59, align 4
  %t22 = call i32 @"?an_init_capture@@YAHXZ"()
  %t23 = call i32 @"?its_own_parameter@@YAHXZ"()
  %t24 = add nsw i32 %t22, %t23
  %t25 = load i32, ptr %v59, align 4
  %t26 = add nsw i32 %t25, %t24
  store i32 %t26, ptr %v59, align 4
  call void @"?forwarded@@YA?AUC@@AEAU1@@Z"(ptr sret([4 x i8]) align 4 %m7, ptr %v58)
  %t27 = load i32, ptr %m7, align 4
  %t28 = mul nsw i32 %t27, 7
  %t29 = load i32, ptr %v58, align 4
  %t30 = add nsw i32 %t28, %t29
  %t31 = load i32, ptr %v59, align 4
  %t32 = add nsw i32 %t31, %t30
  store i32 %t32, ptr %v59, align 4
  %t33 = load i32, ptr %v59, align 4
  %t34 = srem i32 %t33, 100000000
  call void @llvm.memset.p0.i64(ptr align 4 %m8, i8 0, i64 4, i1 false)
  store i32 1, ptr %m8, align 4
  call void @"?converted_rvalue@@YA?AUC@@$$QEAUCv@@@Z"(ptr sret([4 x i8]) align 4 %m9, ptr %m8)
  %t35 = load i32, ptr %m9, align 4
  %t36 = mul nsw i32 %t35, 3
  %t37 = add nsw i32 %t34, %t36
  call void @llvm.memset.p0.i64(ptr align 4 %m10, i8 0, i64 4, i1 false)
  store i32 2, ptr %m10, align 4
  %t38 = load i32, ptr %m10, align 4
  call void @"?converted_local@@YA?AUC@@UCv@@@Z"(ptr sret([4 x i8]) align 4 %m11, i32 %t38)
  %t39 = load i32, ptr %m11, align 4
  %t40 = mul nsw i32 %t39, 5
  %t41 = add nsw i32 %t37, %t40
  ret i32 %t41
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 10
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0C@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0C@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %v18, align 8
  store i32 0, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0C@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??BCv@@QEHAA?AUC@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??0C@@QEAA@H@Z"(ptr %ret, i32 %t1)
  ret void
}

$"??BCv@@QEHAA?AUC@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

