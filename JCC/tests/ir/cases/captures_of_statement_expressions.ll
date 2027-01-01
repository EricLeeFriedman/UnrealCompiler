target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?lg@@3ULog@@A" = internal global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v29 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_a@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v27 = alloca i32, align 4
  %v28 = alloca i32, align 4
  %v30 = alloca [4 x i8], align 4
  store i32 2, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = call ptr @"??0L@@QEAA@H@Z"(ptr %v30, i32 %t0)
  %t2 = call ptr @"??0L@@QEAA@H@Z"(ptr %m1, i32 4)
  call void @"??1L@@QEAA@XZ"(ptr %v30)
  %t3 = call i32 @"?get@L@@QEBAHXZ"(ptr %m1)
  store i32 %t3, ptr %m0, align 4
  %t4 = call i32 @"lambda.0"(ptr %m0)
  store i32 %t4, ptr %v28, align 4
  call void @"??1L@@QEAA@XZ"(ptr %m1)
  %t5 = load i32, ptr %v28, align 4
  ret i32 %t5
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v33 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v32 = alloca i32, align 4
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  store i32 %t0, ptr %v34, align 4
  %t1 = load i32, ptr %v34, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %m0, align 4
  %t3 = call i32 @"lambda.2"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?c_b@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.1"(ptr %m0, i32 3)
  ret i32 %t0
}

define dso_local i32 @"?c_c@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0S@@QEAA@XZ"(ptr %m0)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_d@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$in@H@@YAHH@Z"(i32 3)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$in@D@@YAHD@Z"(i8 98)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v57 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_e@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v58 = alloca i32, align 4
  store i32 4, ptr %v58, align 4
  %t0 = load i32, ptr %v58, align 4
  store i32 %t0, ptr %m1, align 4
  %t1 = call i32 @"lambda.4"(ptr %m1)
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"lambda.3"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?c_f@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?lg@@3ULog@@A", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v61 = alloca i32, align 4
  store i32 0, ptr %v61, align 4
  %t0 = load i32, ptr %v61, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_a@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v61, align 4
  %t4 = load i32, ptr %v61, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_b@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v61, align 4
  %t8 = load i32, ptr %v61, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_c@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v61, align 4
  %t12 = load i32, ptr %v61, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_d@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v61, align 4
  %t16 = load i32, ptr %v61, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_e@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v61, align 4
  %t20 = load i32, ptr %v61, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_f@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v61, align 4
  %t24 = load i32, ptr %v61, align 4
  %t25 = and i32 %t24, 2147483647
  ret i32 %t25
}

define linkonce_odr dso_local ptr @"??0L@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v20, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v20, align 4
  call void @"?add@Log@@QEAAXH@Z"(ptr @"?lg@@3ULog@@A", i32 %t3)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0L@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1L@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 50
  call void @"?add@Log@@QEAAXH@Z"(ptr @"?lg@@3ULog@@A", i32 %t2)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1L@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?get@L@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@L@@QEBAHXZ" = comdat any

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v40 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v40, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v42, align 8
  store i32 %a0, ptr %v45, align 4
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v45, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load ptr, ptr %v42, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v39 = alloca i32, align 4
  %v41 = alloca [4 x i8], align 4
  %v43 = alloca i32, align 4
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = call ptr @"??0L@@QEAA@H@Z"(ptr %v41, i32 %t0)
  %t2 = call ptr @"??0L@@QEAA@H@Z"(ptr %m1, i32 4)
  call void @"??1L@@QEAA@XZ"(ptr %v41)
  %t3 = call i32 @"?get@L@@QEBAHXZ"(ptr %m1)
  store i32 %t3, ptr %m0, align 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 4
  %t5 = load i32, ptr %v39, align 4
  store i32 %t5, ptr %v43, align 4
  %t6 = load i32, ptr %v43, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v44, align 4
  %t8 = load i32, ptr %v44, align 4
  %t9 = load i32, ptr %v43, align 4
  %t10 = mul nsw i32 %t8, %t9
  store i32 %t10, ptr %t4, align 4
  %t11 = call i32 @"lambda.7"(ptr %m0, i32 2)
  call void @"??1L@@QEAA@XZ"(ptr %m1)
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"lambda.5"(ptr %m0, i32 3)
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@@QEAA@XZ" = comdat any

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  %v51 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v51, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v53, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v53, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$in@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v48 = alloca i32, align 4
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  store i32 %t0, ptr %v52, align 4
  %t1 = load i32, ptr %v52, align 4
  %t2 = mul nsw i32 %t1, 2
  store i32 %t2, ptr %m0, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v48, ptr %t3, align 8
  %t4 = call i32 @"lambda.8"(ptr %m0)
  ret i32 %t4
}

$"??$in@H@@YAHH@Z" = comdat any

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %v51 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v51, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v53, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v53, align 8
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$in@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v48 = alloca i8, align 1
  %v52 = alloca i8, align 1
  store i8 %a0, ptr %v48, align 1
  %t0 = load i8, ptr %v48, align 1
  store i8 %t0, ptr %v52, align 1
  %t1 = load i8, ptr %v52, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = mul nsw i32 %t2, 2
  store i32 %t3, ptr %m0, align 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v48, ptr %t4, align 8
  %t5 = call i32 @"lambda.9"(ptr %m0)
  ret i32 %t5
}

$"??$in@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local void @"?add@Log@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 7
  %t3 = load i32, ptr %v14, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = and i32 %t4, 16777215
  %t6 = load ptr, ptr %this.addr, align 8
  store i32 %t5, ptr %t6, align 4
  ret void
}

$"?add@Log@@QEAAXH@Z" = comdat any

