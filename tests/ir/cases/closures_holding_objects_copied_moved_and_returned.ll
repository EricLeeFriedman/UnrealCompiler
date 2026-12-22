target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3PAHA" = internal global [64 x i32] zeroinitializer, align 4

@"?N@@3HA" = internal global i32 0, align 4

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v44, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v45, align 4
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = load i32, ptr %v45, align 4
  %t6 = mul nsw i32 %t4, %t5
  %t7 = add nsw i32 %t1, %t6
  ret i32 %t7
}

define linkonce_odr dso_local void @"?maker@Widget@@QEAA@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t2, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 16, i1 false)
  ret void
}

$"?maker@Widget@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1000
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  call void @"?put@@YAXH@Z"(i32 %t6)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0T@@QEAA@AEBU0@@Z" = comdat any

define internal void @"?put@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?N@@3HA", align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v13, align 4
  %t3 = load i32, ptr @"?N@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?N@@3HA", align 4
  %t5 = sext i32 %t3 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t6
  store i32 %t2, ptr %t7, align 4
  br label %L2
L2:
  ret void
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v47 = alloca ptr, align 8
  %v49 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v47, align 8
  store i32 %a0, ptr %v49, align 4
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v49, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v54 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v56, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v56, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal void @"lambda.2"(ptr %closure, ptr sret([8 x i8]) align 4 %ret) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v54 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v56, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load ptr, ptr %v56, align 8
  %t4 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %t2, ptr %t3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %v47 = alloca [4 x i8], align 4
  %v48 = alloca [4 x i8], align 4
  %v50 = alloca [4 x i8], align 4
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca [8 x i8], align 4
  %v53 = alloca [16 x i8], align 8
  %v54 = alloca i32, align 4
  %v55 = alloca [8 x i8], align 4
  %v57 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr %v47, i32 1)
  %t1 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v47)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v48, ptr align 4 %m0, i64 4, i1 false)
  %t2 = call i32 @"lambda.0"(ptr %v48, i32 10)
  call void @"?put@@YAXH@Z"(i32 %t2)
  %t3 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %v50, ptr %v48)
  %t4 = call i32 @"lambda.0"(ptr %v50, i32 20)
  call void @"?put@@YAXH@Z"(i32 %t4)
  %t5 = call ptr @"??$mv@V<lambda_1>@?2??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?2??run@@YAHXZ@AEAV0?2??1@YAHXZ@@Z"(ptr %v48)
  %t6 = call ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %v51, ptr %t5)
  %t7 = call i32 @"lambda.0"(ptr %v51, i32 30)
  call void @"?put@@YAXH@Z"(i32 %t7)
  call void @"??1T@@QEAA@XZ"(ptr %v51)
  call void @"??1T@@QEAA@XZ"(ptr %v50)
  call void @"??1T@@QEAA@XZ"(ptr %v48)
  call void @"??1T@@QEAA@XZ"(ptr %v47)
  %t8 = call ptr @"??0T@@QEAA@H@Z"(ptr %v52, i32 70)
  %t9 = getelementptr inbounds i8, ptr %v52, i64 4
  store i32 3, ptr %t9, align 4
  call void @"?maker@Widget@@QEAA@XZ"(ptr %v52, ptr sret([16 x i8]) align 8 %m1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v53, ptr align 8 %m1, i64 16, i1 false)
  %t10 = getelementptr inbounds i8, ptr %v52, i64 4
  store i32 5, ptr %t10, align 4
  %t11 = call i32 @"lambda.1"(ptr %v53, i32 2)
  call void @"?put@@YAXH@Z"(i32 %t11)
  call void @"??1T@@QEAA@XZ"(ptr %v53)
  call void @"??1T@@QEAA@XZ"(ptr %v52)
  store i32 4, ptr %v54, align 4
  %t12 = load i32, ptr %v54, align 4
  store i32 %t12, ptr %m2, align 4
  %t13 = getelementptr inbounds i8, ptr %m2, i64 4
  %t14 = call ptr @"??0T@@QEAA@H@Z"(ptr %t13, i32 4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v55, ptr align 4 %m2, i64 8, i1 false)
  call void @"lambda.2"(ptr %v55, ptr sret([8 x i8]) align 4 %m3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v57, ptr align 4 %m3, i64 8, i1 false)
  %t15 = call i32 @"lambda.3"(ptr %v57)
  call void @"?put@@YAXH@Z"(i32 %t15)
  %t16 = getelementptr inbounds i8, ptr %v57, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t16)
  %t17 = getelementptr inbounds i8, ptr %v55, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t17)
  call void @"?put@@YAXH@Z"(i32 999)
  %t18 = call i32 @"?digest@@YAHXZ"()
  ret i32 %t18
}

define linkonce_odr dso_local ptr @"??0T@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v21, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v21, align 4
  call void @"?put@@YAXH@Z"(i32 %t3)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0T@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@V<lambda_1>@?2??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?2??run@@YAHXZ@AEAV0?2??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  ret ptr %t0
}

$"??$mv@V<lambda_1>@?2??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?2??run@@YAHXZ@AEAV0?2??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 2000
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  call void @"?put@@YAXH@Z"(i32 %t6)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0T@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sub nsw i32 0, %t1
  call void @"?put@@YAXH@Z"(i32 %t2)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1T@@QEAA@XZ" = comdat any

define internal i32 @"?digest@@YAHXZ"() {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 0, ptr %v16, align 4
  store i32 0, ptr %v17, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v17, align 4
  %t1 = load i32, ptr @"?N@@3HA", align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v16, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load i32, ptr %v17, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t4, %t9
  store i32 %t10, ptr %v16, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v17, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v17, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v16, align 4
  %t14 = load i32, ptr @"?N@@3HA", align 4
  %t15 = xor i32 %t13, %t14
  ret i32 %t15
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

