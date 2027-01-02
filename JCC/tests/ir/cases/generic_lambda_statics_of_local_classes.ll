target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i8 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load atomic i32, ptr @"static.20.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.20.0.guard")
  %t4 = load atomic i32, ptr @"static.20.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v20 = getelementptr inbounds i8, ptr @"static.20.0", i64 0
  %t6 = load i32, ptr %v19, align 4
  %t7 = add nsw i32 %t6, 2
  %t8 = call ptr @"??0S@@QEAA@H@Z"(ptr %v20, i32 %t7)
  %t9 = call i32 @atexit(ptr @"static.end.0")
  call void @_Init_thread_footer(ptr @"static.20.0.guard")
  br label %L3
L3:
  %t10 = load i8, ptr %m0, align 1
  ret i8 %t10
}

define internal i8 @"lambda.2"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v19 = alloca i8, align 1
  store i8 %a0, ptr %v19, align 1
  %t0 = load atomic i32, ptr @"static.20.1.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.20.1.guard")
  %t4 = load atomic i32, ptr @"static.20.1.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v20 = getelementptr inbounds i8, ptr @"static.20.1", i64 0
  %t6 = load i8, ptr %v19, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = add nsw i32 %t7, 2
  %t9 = call ptr @"??0S@@QEAA@H@Z"(ptr %v20, i32 %t8)
  %t10 = call i32 @atexit(ptr @"static.end.1")
  call void @_Init_thread_footer(ptr @"static.20.1.guard")
  br label %L3
L3:
  %t11 = load i8, ptr %m0, align 1
  ret i8 %t11
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v18 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v18, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i8 @"lambda.1"(ptr %v18, i32 1)
  store i8 %t0, ptr %m1, align 1
  %t1 = call i32 @"?get@L@?1???$?RH@<lambda_1>@?1??c_0@@YAHXZ@QEBA@H@Z@QEBAHXZ"(ptr %m1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i8 @"lambda.2"(ptr %v18, i8 99)
  store i8 %t3, ptr %m2, align 1
  %t4 = call i32 @"?get@L@?1???$?RD@<lambda_1>@?1??c_0@@YAHXZ@QEBA@D@Z@QEBAHXZ"(ptr %m2)
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i8 @"lambda.1"(ptr %v18, i32 5)
  store i8 %t6, ptr %m3, align 1
  %t7 = call i32 @"?get@L@?1???$?RH@<lambda_1>@?1??c_0@@YAHXZ@QEBA@H@Z@QEBAHXZ"(ptr %m3)
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i8 @"lambda.1"(ptr %v18, i32 1)
  store i8 %t9, ptr %m4, align 1
  %t10 = call i32 @"?get@L@?1???$?RH@<lambda_1>@?1??c_0@@YAHXZ@QEBA@H@Z@QEBAHXZ"(ptr %m4)
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define internal i8 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v70 = alloca i32, align 4
  store i32 %a0, ptr %v70, align 4
  %t0 = trunc i64 1 to i32
  %t1 = load i32, ptr @"static.27.2", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"static.27.2", align 4
  %t3 = load i8, ptr %m0, align 1
  ret i8 %t3
}

define internal i8 @"lambda.5"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v70 = alloca i32, align 4
  %v71 = alloca i32, align 4
  store i32 %a0, ptr %v70, align 4
  store i32 %a1, ptr %v71, align 4
  %t0 = trunc i64 2 to i32
  %t1 = load i32, ptr @"static.27.3", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"static.27.3", align 4
  %t3 = load i8, ptr %m0, align 1
  ret i8 %t3
}

define internal i8 @"lambda.6"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v70 = alloca i8, align 1
  store i8 %a0, ptr %v70, align 1
  %t0 = trunc i64 1 to i32
  %t1 = load i32, ptr @"static.27.4", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"static.27.4", align 4
  %t3 = load i8, ptr %m0, align 1
  ret i8 %t3
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v25 = alloca [1 x i8], align 1
  %v31 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v25, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i8 @"lambda.4"(ptr %v25, i32 1)
  store i8 %t0, ptr %m1, align 1
  %t1 = call i8 @"lambda.5"(ptr %v25, i32 2, i32 3)
  store i8 %t1, ptr %m2, align 1
  %t2 = call i8 @"lambda.4"(ptr %v25, i32 3)
  store i8 %t2, ptr %v31, align 1
  %t3 = call i8 @"lambda.6"(ptr %v25, i8 99)
  store i8 %t3, ptr %m3, align 1
  %t4 = call i32 @"?get@L@?1???$?RH@<lambda_1>@?1??c_2@@YAHXZ@QEBA@H@Z@QEBAHXZ"(ptr %v31)
  %t5 = mul nsw i32 %t4, 100
  %t6 = call i8 @"lambda.5"(ptr %v25, i32 1, i32 2)
  store i8 %t6, ptr %m4, align 1
  %t7 = call i32 @"?get@L@?1???$?RHH@<lambda_1>@?1??c_2@@YAHXZ@QEBA@HH@Z@QEBAHXZ"(ptr %m4)
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t5, %t8
  %t10 = call i8 @"lambda.6"(ptr %v25, i8 100)
  store i8 %t10, ptr %m5, align 1
  %t11 = call i32 @"?get@L@?1???$?RD@<lambda_1>@?1??c_2@@YAHXZ@QEBA@D@Z@QEBAHXZ"(ptr %m5)
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define internal i8 @"lambda.8"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i32, ptr @"static.35.5", align 4
  %t1 = add nsw i32 %t0, 3
  store i32 %t1, ptr @"static.35.5", align 4
  %t2 = load i8, ptr %m0, align 1
  ret i8 %t2
}

define internal i8 @"lambda.9"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i32, ptr @"static.35.6", align 4
  %t1 = add nsw i32 %t0, 4
  store i32 %t1, ptr @"static.35.6", align 4
  %t2 = load i8, ptr %m0, align 1
  ret i8 %t2
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v33 = alloca [1 x i8], align 1
  %v39 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v33, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i8 @"lambda.8"(ptr %v33)
  store i8 %t0, ptr %m1, align 1
  %t1 = call i8 @"lambda.8"(ptr %v33)
  store i8 %t1, ptr %v39, align 1
  %t2 = call i8 @"lambda.9"(ptr %v33)
  store i8 %t2, ptr %m2, align 1
  %t3 = call i32 @"?get@L@?1???$?R$02@<lambda_1>@?1??c_3@@YAHXZ@QEBA@XZ@QEBAHXZ"(ptr %v39)
  %t4 = mul nsw i32 %t3, 10
  %t5 = call i8 @"lambda.9"(ptr %v33)
  store i8 %t5, ptr %m3, align 1
  %t6 = call i32 @"?get@L@?1???$?R$03@<lambda_1>@?1??c_3@@YAHXZ@QEBA@XZ@QEBAHXZ"(ptr %m3)
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define internal i8 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr @"static.43.7", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.43.7", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t2 = load i8, ptr %m0, align 1
  ret i8 %t2
}

define internal i8 @"lambda.13"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v44, align 4
  %t0 = load i32, ptr @"static.45.8", align 4
  %t1 = add nsw i32 %t0, 2
  store i32 %t1, ptr @"static.45.8", align 4
  %t2 = load i32, ptr @"static.43.7", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"static.43.7", align 4
  %t4 = load i8, ptr %m0, align 1
  ret i8 %t4
}

define internal i8 @"lambda.14"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v44 = alloca i8, align 1
  store i8 %a0, ptr %v44, align 1
  %t0 = load i32, ptr @"static.45.9", align 4
  %t1 = add nsw i32 %t0, 2
  store i32 %t1, ptr @"static.45.9", align 4
  %t2 = load i32, ptr @"static.43.7", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"static.43.7", align 4
  %t4 = load i8, ptr %m0, align 1
  ret i8 %t4
}

define internal i8 @"lambda.15"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v42 = alloca i8, align 1
  store i8 %a0, ptr %v42, align 1
  %t0 = load i32, ptr @"static.43.10", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.43.10", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t2 = load i8, ptr %m0, align 1
  ret i8 %t2
}

define internal i8 @"lambda.17"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v44, align 4
  %t0 = load i32, ptr @"static.45.11", align 4
  %t1 = add nsw i32 %t0, 2
  store i32 %t1, ptr @"static.45.11", align 4
  %t2 = load i32, ptr @"static.43.10", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"static.43.10", align 4
  %t4 = load i8, ptr %m0, align 1
  ret i8 %t4
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %v41 = alloca [1 x i8], align 1
  %v49 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v41, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i8 @"lambda.11"(ptr %v41, i32 1)
  store i8 %t0, ptr %m1, align 1
  %t1 = call i8 @"lambda.13"(ptr %m1, i32 2)
  store i8 %t1, ptr %m2, align 1
  %t2 = call i8 @"lambda.11"(ptr %v41, i32 1)
  store i8 %t2, ptr %m3, align 1
  %t3 = call i8 @"lambda.14"(ptr %m3, i8 99)
  store i8 %t3, ptr %m4, align 1
  %t4 = call i8 @"lambda.15"(ptr %v41, i8 99)
  store i8 %t4, ptr %m5, align 1
  %t5 = call i8 @"lambda.17"(ptr %m5, i32 1)
  store i8 %t5, ptr %v49, align 1
  %t6 = call i8 @"lambda.11"(ptr %v41, i32 1)
  store i8 %t6, ptr %m6, align 1
  %t7 = call i8 @"lambda.13"(ptr %m6, i32 2)
  store i8 %t7, ptr %m7, align 1
  %t8 = call i32 @"?get@L@?1???$?RH@<lambda_1>@?1???$?RH@2?1??c_4@@YAHXZ@QEBA@H@Z@QEBA@H@Z@QEBAHXZ"(ptr %m7)
  %t9 = mul nsw i32 %t8, 100
  %t10 = call i32 @"?get@L@?1???$?RH@<lambda_1>@?1???$?RD@2?1??c_4@@YAHXZ@QEBA@D@Z@QEBA@H@Z@QEBAHXZ"(ptr %v49)
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define internal i64 @"lambda.19"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v60 = alloca i32, align 4
  store i32 %a0, ptr %v60, align 4
  %t0 = load i32, ptr %v60, align 4
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr @"static.61.12", i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t0
  store i32 %t5, ptr %t3, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr @"static.61.12", ptr %m0, align 8
  %t6 = load i64, ptr %m0, align 8
  ret i64 %t6
}

define internal i64 @"lambda.20"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v60 = alloca i8, align 1
  store i8 %a0, ptr %v60, align 1
  %t0 = load i8, ptr %v60, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr @"static.61.13", i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t1
  store i32 %t6, ptr %t4, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr @"static.61.13", ptr %m0, align 8
  %t7 = load i64, ptr %m0, align 8
  ret i64 %t7
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v59 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v59, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i64 @"lambda.19"(ptr %v59, i32 1)
  store i64 %t0, ptr %m1, align 8
  %t1 = call i64 @"lambda.19"(ptr %v59, i32 2)
  store i64 %t1, ptr %m2, align 8
  %t2 = call i32 @"?get@L@?1???$?RH@<lambda_1>@?1??c_6@@YAHXZ@QEBA@H@Z@QEBAHH@Z"(ptr %m2, i32 0)
  %t3 = mul nsw i32 %t2, 100
  %t4 = call i64 @"lambda.20"(ptr %v59, i8 97)
  store i64 %t4, ptr %m3, align 8
  %t5 = call i32 @"?get@L@?1???$?RD@<lambda_1>@?1??c_6@@YAHXZ@QEBA@D@Z@QEBAHH@Z"(ptr %m3, i32 1)
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v68 = alloca i32, align 4
  store i32 0, ptr %v68, align 4
  %t0 = load i32, ptr %v68, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v68, align 4
  %t4 = load i32, ptr %v68, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v68, align 4
  %t8 = load i32, ptr %v68, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v68, align 4
  %t12 = load i32, ptr %v68, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v68, align 4
  %t16 = load i32, ptr %v68, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_6@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v68, align 4
  %t20 = load i32, ptr %v68, align 4
  %t21 = and i32 %t20, 2147483647
  ret i32 %t21
}

define internal void @"static.end.0"() {
L0:
  call void @"??1S@@QEAA@XZ"(ptr @"static.20.0")
  ret void
}

define internal void @"static.end.1"() {
L0:
  call void @"??1S@@QEAA@XZ"(ptr @"static.20.1")
  ret void
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0S@@QEAA@H@Z" = comdat any

define internal i32 @"?get@L@?1???$?RH@<lambda_1>@?1??c_0@@YAHXZ@QEBA@H@Z@QEBAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"static.20.0", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.20.0", align 4
  %t2 = load i32, ptr @"static.20.0", align 4
  ret i32 %t2
}

define internal i32 @"?get@L@?1???$?RD@<lambda_1>@?1??c_0@@YAHXZ@QEBA@D@Z@QEBAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"static.20.1", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.20.1", align 4
  %t2 = load i32, ptr @"static.20.1", align 4
  ret i32 %t2
}

define internal i32 @"?get@L@?1???$?RH@<lambda_1>@?1??c_2@@YAHXZ@QEBA@H@Z@QEBAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"static.27.2", align 4
  ret i32 %t0
}

define internal i32 @"?get@L@?1???$?RHH@<lambda_1>@?1??c_2@@YAHXZ@QEBA@HH@Z@QEBAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"static.27.3", align 4
  ret i32 %t0
}

define internal i32 @"?get@L@?1???$?RD@<lambda_1>@?1??c_2@@YAHXZ@QEBA@D@Z@QEBAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"static.27.4", align 4
  ret i32 %t0
}

define internal i32 @"lambda.21"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"static.35.5", align 4
  ret i32 %t0
}

define internal i32 @"?get@L@?1???$?R$02@<lambda_1>@?1??c_3@@YAHXZ@QEBA@XZ@QEBAHXZ"(ptr %this) {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"lambda.21"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.22"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"static.35.6", align 4
  ret i32 %t0
}

define internal i32 @"?get@L@?1???$?R$03@<lambda_1>@?1??c_3@@YAHXZ@QEBA@XZ@QEBAHXZ"(ptr %this) {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"lambda.22"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"?get@L@?1???$?RH@<lambda_1>@?1???$?RH@2?1??c_4@@YAHXZ@QEBA@H@Z@QEBA@H@Z@QEBAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"static.43.7", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr @"static.45.8", align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?get@L@?1???$?RH@<lambda_1>@?1???$?RD@2?1??c_4@@YAHXZ@QEBA@D@Z@QEBA@H@Z@QEBAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"static.43.10", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr @"static.45.11", align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?get@L@?1???$?RH@<lambda_1>@?1??c_6@@YAHXZ@QEBA@H@Z@QEBAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v65, align 4
  %t0 = load i32, ptr %v65, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr @"static.61.12", i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t4, %t10
  ret i32 %t11
}

define internal i32 @"?get@L@?1???$?RD@<lambda_1>@?1??c_6@@YAHXZ@QEBA@D@Z@QEBAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v65, align 4
  %t0 = load i32, ptr %v65, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr @"static.61.13", i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t4, %t10
  ret i32 %t11
}

define linkonce_odr dso_local void @"??1S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1S@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.20.0" = internal global [4 x i8] zeroinitializer, align 4

@"static.20.0.guard" = internal global i32 0, align 4

@"static.20.1" = internal global [4 x i8] zeroinitializer, align 4

@"static.20.1.guard" = internal global i32 0, align 4

@"static.27.2" = internal global i32 0, align 4

@"static.27.3" = internal global i32 0, align 4

@"static.27.4" = internal global i32 0, align 4

@"static.35.5" = internal global i32 0, align 4

@"static.35.6" = internal global i32 0, align 4

@"static.43.7" = internal global i32 0, align 4

@"static.45.8" = internal global i32 0, align 4

@"static.45.9" = internal global i32 0, align 4

@"static.43.10" = internal global i32 0, align 4

@"static.45.11" = internal global i32 0, align 4

@"static.61.12" = internal global [12 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00", align 4

@"static.61.13" = internal global [12 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00", align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

