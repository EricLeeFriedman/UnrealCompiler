target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v39 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v41 = alloca [2 x i32], align 4
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca [8 x i8], align 4
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v39, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v37, align 8
  %t0 = load ptr, ptr %v39, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v41, ptr align 4 %t0, i64 8, i1 false)
  store ptr %v41, ptr %v42, align 8
  %t1 = getelementptr inbounds i8, ptr %v41, i64 4
  store ptr %t1, ptr %v43, align 8
  %t2 = load ptr, ptr %v37, align 8
  %t3 = load i32, ptr %t2, align 4
  call void @"?put@S@@QEBA?AUR@@H@Z"(ptr %m0, ptr sret([8 x i8]) align 4 %v44, i32 %t3)
  store ptr %v44, ptr %v45, align 8
  %t4 = getelementptr inbounds i8, ptr %v44, i64 4
  store ptr %t4, ptr %v46, align 8
  %t5 = load ptr, ptr %v42, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load ptr, ptr %v43, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t6, %t8
  %t10 = load ptr, ptr %v45, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = load ptr, ptr %v46, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t11, %t13
  %t15 = add nsw i32 %t9, %t14
  ret i32 %t15
}

define internal void @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v36 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  %v49 = alloca [8 x i8], align 4
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v36, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v38, align 8
  store i32 %a0, ptr %v48, align 4
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %v48, align 4
  call void @"?put@S@@QEBA?AUR@@H@Z"(ptr %t0, ptr sret([8 x i8]) align 4 %v49, i32 %t1)
  store ptr %v49, ptr %v50, align 8
  %t2 = getelementptr inbounds i8, ptr %v49, i64 4
  store ptr %t2, ptr %v51, align 8
  %t3 = load ptr, ptr %v50, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v51, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t4, %t6
  %t8 = load ptr, ptr %v38, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, %t7
  store i32 %t10, ptr %t8, align 4
  ret void
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v54 = alloca [8 x i8], align 4
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v36, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v37, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load ptr, ptr %v37, align 8
  %t2 = load i32, ptr %t1, align 4
  call void @"?put@S@@QEBA?AUR@@H@Z"(ptr %t0, ptr sret([8 x i8]) align 4 %v54, i32 %t2)
  store ptr %v54, ptr %v55, align 8
  %t3 = getelementptr inbounds i8, ptr %v54, i64 4
  store ptr %t3, ptr %v56, align 8
  %t4 = load ptr, ptr %v55, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v56, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v53 = alloca [16 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v36, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v37, align 8
  %t0 = load ptr, ptr %v36, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v37, align 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v53, ptr align 8 %m0, i64 16, i1 false)
  %t3 = call i32 @"lambda.3"(ptr %v53)
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [1 x i8], align 1
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  %v39 = alloca [2 x i32], align 4
  %v40 = alloca [12 x i8], align 4
  %v47 = alloca [16 x i8], align 8
  %v52 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  store i32 5, ptr %v35, align 4
  store i32 7, ptr %v37, align 4
  store i32 0, ptr %v38, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 8, i1 false)
  store i32 3, ptr %v39, align 4
  %t0 = getelementptr inbounds i8, ptr %v39, i64 4
  store i32 4, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v39, i64 8, i1 false)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load i32, ptr %v37, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v40, ptr align 4 %m0, i64 12, i1 false)
  store ptr %v36, ptr %m1, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v38, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v47, ptr align 8 %m1, i64 16, i1 false)
  call void @"lambda.1"(ptr %v47, i32 4)
  store ptr %v36, ptr %m2, align 8
  %t4 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %v37, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v52, ptr align 8 %m2, i64 16, i1 false)
  %t5 = call i32 @"?go@T@@QEAAHXZ"(ptr %v35)
  %t6 = call i32 @"lambda.0"(ptr %v40)
  %t7 = mul nsw i32 %t6, 1000
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr %v38, align 4
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"lambda.2"(ptr %v52)
  %t12 = mul nsw i32 %t11, 7
  %t13 = add nsw i32 %t10, %t12
  %t14 = trunc i64 12 to i32
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

define linkonce_odr dso_local void @"?put@S@@QEBA?AUR@@H@Z"(ptr %this, ptr sret([8 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v32, align 4
  store i32 %t0, ptr %ret, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 4
  %t2 = load i32, ptr %v32, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"?put@S@@QEBA?AUR@@H@Z" = comdat any

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  %v23 = alloca [8 x i8], align 4
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v22, align 4
  call void @"?get@T@@QEAA?AUR@@H@Z"(ptr %t0, ptr sret([8 x i8]) align 4 %v23, i32 %t1)
  store ptr %v23, ptr %v24, align 8
  %t2 = getelementptr inbounds i8, ptr %v23, i64 4
  store ptr %t2, ptr %v25, align 8
  %t3 = load ptr, ptr %v24, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = load ptr, ptr %v25, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca [8 x i8], align 4
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?get@T@@QEAA?AUR@@H@Z"(ptr %t0, ptr sret([8 x i8]) align 4 %v27, i32 3)
  store ptr %v27, ptr %v28, align 8
  %t1 = getelementptr inbounds i8, ptr %v27, i64 4
  store ptr %t1, ptr %v29, align 8
  %t2 = load ptr, ptr %v28, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v29, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?go@T@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v21 = alloca [8 x i8], align 8
  %v26 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v21, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v26, ptr align 8 %m1, i64 8, i1 false)
  %t2 = call i32 @"lambda.4"(ptr %v21, i32 2)
  %t3 = call i32 @"lambda.5"(ptr %v26)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?go@T@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?get@T@@QEAA?AUR@@H@Z"(ptr %this, ptr sret([8 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v18, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %ret, align 4
  %t4 = getelementptr inbounds i8, ptr %ret, i64 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load i32, ptr %v18, align 4
  %t8 = mul nsw i32 %t6, %t7
  store i32 %t8, ptr %t4, align 4
  ret void
}

$"?get@T@@QEAA?AUR@@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

