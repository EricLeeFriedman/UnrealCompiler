target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i8 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  store i32 8, ptr %v19, align 4
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal i8 @"lambda.2"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v18 = alloca i8, align 1
  %v19 = alloca i32, align 4
  store i8 %a0, ptr %v18, align 1
  store i32 5, ptr %v19, align 4
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v17 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v17, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i8 @"lambda.1"(ptr %v17, i32 1)
  store i8 %t0, ptr %m1, align 1
  %t1 = call i32 @"?m@L@?1???$?RH@<lambda_1>@?1??c_0@@YAHXZ@QEBA@H@Z@QEBAHH@Z"(ptr %m1, i32 2)
  %t2 = mul nsw i32 %t1, 100
  %t3 = call i8 @"lambda.2"(ptr %v17, i8 99)
  store i8 %t3, ptr %m2, align 1
  %t4 = call i32 @"?m@L@?1???$?RD@<lambda_1>@?1??c_0@@YAHXZ@QEBA@D@Z@QEBAHH@Z"(ptr %m2, i32 3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i8 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v27 = alloca i32, align 4
  %v28 = alloca double, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = uitofp i64 4 to double
  %t1 = fadd double %t0, 0x3FE0000000000000
  store double %t1, ptr %v28, align 8
  %t2 = load i8, ptr %m0, align 1
  ret i8 %t2
}

define internal i8 @"lambda.5"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v27 = alloca i8, align 1
  %v28 = alloca double, align 8
  store i8 %a0, ptr %v27, align 1
  %t0 = uitofp i64 1 to double
  %t1 = fadd double %t0, 0x3FE0000000000000
  store double %t1, ptr %v28, align 8
  %t2 = load i8, ptr %m0, align 1
  ret i8 %t2
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v26 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v26, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i8 @"lambda.4"(ptr %v26, i32 1)
  store i8 %t0, ptr %m1, align 1
  %t1 = call double @"?m@L@?1???$?RH@<lambda_1>@?1??c_1@@YAHXZ@QEBA@H@Z@QEBANH@Z"(ptr %m1, i32 2)
  %t2 = sitofp i32 100 to double
  %t3 = fmul double %t1, %t2
  %t4 = call i8 @"lambda.5"(ptr %v26, i8 99)
  store i8 %t4, ptr %m2, align 1
  %t5 = call double @"?n@L@?1???$?RD@<lambda_1>@?1??c_1@@YAHXZ@QEBA@D@Z@QEBANH@Z"(ptr %m2, i32 3)
  %t6 = fadd double %t3, %t5
  %t7 = fptosi double %t6 to i32
  ret i32 %t7
}

define internal i8 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v38 = alloca i32, align 4
  %v39 = alloca ptr, align 8
  store i32 %a0, ptr %v38, align 4
  store ptr @.str.0, ptr %v39, align 8
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v37 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v37, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i8 @"lambda.6"(ptr %v37, i32 1)
  store i8 %t0, ptr %m1, align 1
  %t1 = call i8 @"?m@L@?1???R<lambda_1>@?1??c_2@@YAHXZ@QEBA@H@Z@QEBADH@Z"(ptr %m1, i32 2)
  %t2 = sext i8 %t1 to i32
  %t3 = mul nsw i32 %t2, 1000
  %t4 = sext i8 99 to i32
  %t5 = call i8 @"lambda.6"(ptr %v37, i32 %t4)
  store i8 %t5, ptr %m2, align 1
  %t6 = call i8 @"?n@L@?1???R<lambda_1>@?1??c_2@@YAHXZ@QEBA@H@Z@QEBADH@Z"(ptr %m2, i32 1)
  %t7 = sext i8 %t6 to i32
  %t8 = add nsw i32 %t3, %t7
  ret i32 %t8
}

define internal i8 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v48 = alloca i32, align 4
  %v49 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v48, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v49, ptr align 4 @.const.0, i64 8, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal i8 @"lambda.9"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v48 = alloca i8, align 1
  %v49 = alloca [8 x i8], align 4
  store i8 %a0, ptr %v48, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v49, ptr align 4 @.const.1, i64 8, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v47 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v47, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i8 @"lambda.8"(ptr %v47, i32 1)
  store i8 %t0, ptr %m1, align 1
  %t1 = call i32 @"?m@L@?1???$?RH@<lambda_1>@?1??c_3@@YAHXZ@QEBA@H@Z@QEBAHH@Z"(ptr %m1, i32 2)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = call i8 @"lambda.9"(ptr %v47, i8 99)
  store i8 %t3, ptr %m2, align 1
  %t4 = call i32 @"?n@L@?1???$?RD@<lambda_1>@?1??c_3@@YAHXZ@QEBA@D@Z@QEBAHH@Z"(ptr %m2, i32 1)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal void @"lambda.11"(ptr %closure, ptr sret([12 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v72 = alloca i32, align 4
  store i32 %a0, ptr %v72, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  store i32 3, ptr %ret, align 4
  ret void
}

define internal void @"lambda.12"(ptr %closure, ptr sret([16 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v72 = alloca i32, align 4
  store i32 %a0, ptr %v72, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 16, i1 false)
  store i32 4, ptr %ret, align 4
  ret void
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [16 x i8], align 4
  %v70 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v70, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.11"(ptr %v70, ptr sret([12 x i8]) align 4 %m1, i32 2)
  %t0 = call i32 @"?m@L@?1???$?R$02@<lambda_1>@?1??c_6@@YAHXZ@QEBA@H@Z@QEBAHH@Z"(ptr %m1, i32 2)
  %t1 = mul nsw i32 %t0, 100
  call void @"lambda.12"(ptr %v70, ptr sret([16 x i8]) align 4 %m2, i32 1)
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %m2, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

define internal i8 @"lambda.14"(ptr %closure, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v91 = alloca i32, align 4
  %v92 = alloca i32, align 4
  %v93 = alloca i32, align 4
  %v82 = alloca i32, align 4
  store i32 %a0, ptr %v91, align 4
  store i32 %a1, ptr %v92, align 4
  store i32 %a2, ptr %v93, align 4
  %t0 = trunc i64 3 to i32
  store i32 %t0, ptr %v82, align 4
  %t1 = load i8, ptr %m0, align 1
  ret i8 %t1
}

define internal i8 @"lambda.15"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v91 = alloca i8, align 1
  %v82 = alloca i32, align 4
  store i8 %a0, ptr %v91, align 1
  %t0 = trunc i64 1 to i32
  store i32 %t0, ptr %v82, align 4
  %t1 = load i8, ptr %m0, align 1
  ret i8 %t1
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v80 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v80, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i8 @"lambda.14"(ptr %v80, i32 1, i32 2, i32 3)
  store i8 %t0, ptr %m1, align 1
  %t1 = call i32 @"?m@L@?1???$?RHHH@<lambda_1>@?1??c_7@@YAHXZ@QEBA@HHH@Z@QEBAHH@Z"(ptr %m1, i32 2)
  %t2 = mul nsw i32 %t1, 100
  %t3 = call i8 @"lambda.15"(ptr %v80, i8 99)
  store i8 %t3, ptr %m2, align 1
  %t4 = call i32 @"?m@L@?1???$?RD@<lambda_1>@?1??c_7@@YAHXZ@QEBA@D@Z@QEBAHH@Z"(ptr %m2, i32 3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v89 = alloca i32, align 4
  store i32 0, ptr %v89, align 4
  %t0 = load i32, ptr %v89, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v89, align 4
  %t4 = load i32, ptr %v89, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v89, align 4
  %t8 = load i32, ptr %v89, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v89, align 4
  %t12 = load i32, ptr %v89, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v89, align 4
  %t16 = load i32, ptr %v89, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_6@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v89, align 4
  %t20 = load i32, ptr %v89, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_7@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v89, align 4
  %t24 = load i32, ptr %v89, align 4
  %t25 = and i32 %t24, 2147483647
  ret i32 %t25
}

define internal i32 @"lambda.17"(ptr %closure, i32 %a0) {
L0:
  %v22 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v22, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = load ptr, ptr %v22, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  %t4 = add nsw i32 %t3, 8
  ret i32 %t4
}

define internal i32 @"?m@L@?1???$?RH@<lambda_1>@?1??c_0@@YAHXZ@QEBA@H@Z@QEBAHH@Z"(ptr %this, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"lambda.17"(ptr %m0, i32 3)
  ret i32 %t1
}

define internal i32 @"lambda.19"(ptr %closure, i32 %a0) {
L0:
  %v22 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v22, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = load ptr, ptr %v22, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  %t4 = add nsw i32 %t3, 5
  ret i32 %t4
}

define internal i32 @"?m@L@?1???$?RD@<lambda_1>@?1??c_0@@YAHXZ@QEBA@D@Z@QEBAHH@Z"(ptr %this, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"lambda.19"(ptr %m0, i32 3)
  ret i32 %t1
}

define internal double @"?m@L@?1???$?RH@<lambda_1>@?1??c_1@@YAHXZ@QEBA@H@Z@QEBANH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = uitofp i64 4 to double
  %t1 = fadd double %t0, 0x3FE0000000000000
  %t2 = load i32, ptr %v31, align 4
  %t3 = sitofp i32 %t2 to double
  %t4 = fmul double %t1, %t3
  ret double %t4
}

define internal double @"lambda.21"(ptr %closure, i32 %a0) {
L0:
  %v33 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v33, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = load ptr, ptr %v33, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  %t4 = uitofp i64 1 to double
  %t5 = fadd double %t4, 0x3FE0000000000000
  %t6 = sitofp i32 %t3 to double
  %t7 = fadd double %t6, %t5
  ret double %t7
}

define internal double @"?n@L@?1???$?RD@<lambda_1>@?1??c_1@@YAHXZ@QEBA@D@Z@QEBANH@Z"(ptr %this, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = call double @"lambda.21"(ptr %m0, i32 3)
  ret double %t1
}

define internal i8 @"?m@L@?1???R<lambda_1>@?1??c_2@@YAHXZ@QEBA@H@Z@QEBADH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = getelementptr inbounds i8, ptr @.str.0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  ret i8 %t3
}

define internal i8 @"lambda.22"(ptr %closure) {
L0:
  %v44 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr @.str.0, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  ret i8 %t4
}

define internal i8 @"?n@L@?1???R<lambda_1>@?1??c_2@@YAHXZ@QEBA@H@Z@QEBADH@Z"(ptr %this, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = call i8 @"lambda.22"(ptr %m0)
  ret i8 %t1
}

define internal i32 @"?m@L@?1???$?RH@<lambda_1>@?1??c_3@@YAHXZ@QEBA@H@Z@QEBAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v52, align 4
  %t0 = load i32, ptr @.const.2, align 4
  %t1 = load i32, ptr %v52, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"lambda.24"(ptr %closure, i32 %a0) {
L0:
  %v54 = alloca ptr, align 8
  %v56 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  store i32 %a0, ptr %v56, align 4
  %t0 = getelementptr inbounds i8, ptr @.const.3, i64 4
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v54, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t1, %t3
  %t5 = load i32, ptr %v56, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"?n@L@?1???$?RD@<lambda_1>@?1??c_3@@YAHXZ@QEBA@D@Z@QEBAHH@Z"(ptr %this, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v54 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"lambda.24"(ptr %m0, i32 3)
  ret i32 %t1
}

define internal i32 @"lambda.26"(ptr %closure, i32 %a0) {
L0:
  %v75 = alloca ptr, align 8
  %v78 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v75, align 8
  store i32 %a0, ptr %v78, align 4
  %t0 = load i32, ptr %v78, align 4
  %t1 = load ptr, ptr %v75, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  %t4 = add nsw i32 %t3, 3
  ret i32 %t4
}

define internal i32 @"?m@L@?1???$?R$02@<lambda_1>@?1??c_6@@YAHXZ@QEBA@H@Z@QEBAHH@Z"(ptr %this, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v75 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v75, align 4
  %t0 = load i32, ptr %v75, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"lambda.26"(ptr %m0, i32 3)
  ret i32 %t1
}

define internal i32 @"lambda.28"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v85 = alloca ptr, align 8
  %v91 = alloca i32, align 4
  %v92 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v85, align 8
  store i32 %a0, ptr %v91, align 4
  store i32 %a1, ptr %v92, align 4
  %t0 = load ptr, ptr %v85, align 8
  %t1 = load i32, ptr %v92, align 4
  %t2 = load i32, ptr %t0, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr %v91, align 4
  %t5 = add nsw i32 %t4, %t3
  %t6 = add nsw i32 %t5, 3
  ret i32 %t6
}

define internal i32 @"?m@L@?1???$?RHHH@<lambda_1>@?1??c_7@@YAHXZ@QEBA@HHH@Z@QEBAHH@Z"(ptr %this, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v85 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v85, align 4
  store ptr %v85, ptr %m0, align 8
  %t0 = call i32 @"lambda.28"(ptr %m0, i32 3, i32 4)
  ret i32 %t0
}

define internal i32 @"lambda.30"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v85 = alloca ptr, align 8
  %v91 = alloca i32, align 4
  %v92 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v85, align 8
  store i32 %a0, ptr %v91, align 4
  store i32 %a1, ptr %v92, align 4
  %t0 = load ptr, ptr %v85, align 8
  %t1 = load i32, ptr %v92, align 4
  %t2 = load i32, ptr %t0, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr %v91, align 4
  %t5 = add nsw i32 %t4, %t3
  %t6 = add nsw i32 %t5, 1
  ret i32 %t6
}

define internal i32 @"?m@L@?1???$?RD@<lambda_1>@?1??c_7@@YAHXZ@QEBA@D@Z@QEBAHH@Z"(ptr %this, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v85 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v85, align 4
  store ptr %v85, ptr %m0, align 8
  %t0 = call i32 @"lambda.30"(ptr %m0, i32 3, i32 4)
  ret i32 %t0
}

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.const.0 = private unnamed_addr constant [8 x i8] c"\04\00\00\00\02\00\00\00", align 4

@.const.1 = private unnamed_addr constant [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

@.const.2 = private unnamed_addr constant [8 x i8] c"\04\00\00\00\02\00\00\00", align 4

@.const.3 = private unnamed_addr constant [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

