target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"??$List@H@@YA?A_PH@Z"(ptr sret([4 x i8]) align 4 %m0, i32 42)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l1@@3V<lambda_1>@?1???$List@H@@YA?A_PH@Z@A", ptr align 1 %m0, i64 4, i1 false)
  ret void
}

@"?l1@@3V<lambda_1>@?1???$List@H@@YA?A_PH@Z@A" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [24 x i8], align 8
  call void @"??$List@HND@@YA?A_PHND@Z"(ptr sret([24 x i8]) align 8 %m0, i32 1, double 0x4004000000000000, i8 120)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l3@@3V<lambda_1>@?1???$List@HND@@YA?A_PHND@Z@A", ptr align 1 %m0, i64 24, i1 false)
  ret void
}

@"?l3@@3V<lambda_1>@?1???$List@HND@@YA?A_PHND@Z@A" = internal global [24 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @"??$List@$$V@@YA?A_PXZ"(ptr sret([1 x i8]) align 1 %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l0@@3V<lambda_1>@?1???$List@$$V@@YA?A_PXZ@A", ptr align 1 %m0, i64 1, i1 false)
  ret void
}

@"?l0@@3V<lambda_1>@?1???$List@$$V@@YA?A_PXZ@A" = internal global [1 x i8] zeroinitializer, align 1

define internal void @"global.init.3"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0G@@QEAA@H@Z"(ptr %m0, i32 20)
  %t1 = call ptr @"??0G@@QEAA@H@Z"(ptr %m1, i32 10)
  call void @"??$List@UG@@U1@@@YA?A_PUG@@0@Z"(ptr sret([8 x i8]) align 4 @"?lg@@3V<lambda_1>@?1???$List@UG@@U1@@@YA?A_PUG@@0@Z@A", ptr %m1, ptr %m0)
  %t2 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?lg@@3V<lambda_1>@?1???$List@UG@@U1@@@YA?A_PUG@@0@Z@A" = internal global [8 x i8] zeroinitializer, align 4

@"?a@@3HA" = dso_local global i32 1, align 4

@"?b@@3HA" = dso_local global i32 2, align 4

define internal void @"global.init.4"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @"??$Ref@HH@@YA?A_PAEAH0@Z"(ptr sret([16 x i8]) align 8 %m0, ptr @"?a@@3HA", ptr @"?b@@3HA")
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?lr@@3V<lambda_1>@?1???$Ref@HH@@YA?A_PAEAH0@Z@A", ptr align 1 %m0, i64 16, i1 false)
  ret void
}

@"?lr@@3V<lambda_1>@?1???$Ref@HH@@YA?A_PAEAH0@Z@A" = internal global [16 x i8] zeroinitializer, align 8

define internal void @"global.init.6"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @"??$Make@HH@@YA?A_PHH@Z"(ptr sret([8 x i8]) align 4 %m0, i32 3, i32 3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?n@@3V<lambda_1>@?1???$Make@HH@@YA?A_PHH@Z@A", ptr align 1 %m0, i64 8, i1 false)
  ret void
}

@"?n@@3V<lambda_1>@?1???$Make@HH@@YA?A_PHH@Z@A" = internal global [8 x i8] zeroinitializer, align 4

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.8"(ptr %closure, i8 %a0) {
L0:
  %v61 = alloca ptr, align 8
  %v25 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v61, align 8
  store i8 %a0, ptr %v25, align 1
  %t0 = load ptr, ptr %v61, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"lambda.7"(ptr %v25, i32 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.9"(ptr %closure, i32 %a0, double %a1, i8 %a2) {
L0:
  %v40 = alloca i32, align 4
  %v41 = alloca double, align 8
  %v42 = alloca i8, align 1
  store i32 %a0, ptr %v40, align 4
  store double %a1, ptr %v41, align 8
  store i8 %a2, ptr %v42, align 1
  %t0 = load i32, ptr %v40, align 4
  %t1 = load double, ptr %v41, align 8
  %t2 = sitofp i32 %t0 to double
  %t3 = fadd double %t2, %t1
  %t4 = fptosi double %t3 to i32
  %t5 = load i8, ptr %v42, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define internal i32 @"lambda.10"(ptr %closure, i8 %a0) {
L0:
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v25 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v61, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v62, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c2, ptr %v63, align 8
  store i8 %a0, ptr %v25, align 1
  %t0 = load ptr, ptr %v63, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = load ptr, ptr %v62, align 8
  %t3 = load double, ptr %t2, align 8
  %t4 = load ptr, ptr %v61, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = call i32 @"lambda.9"(ptr %v25, i32 %t5, double %t3, i8 %t1)
  ret i32 %t6
}

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  ret i32 7
}

define internal i32 @"lambda.12"(ptr %closure, i8 %a0) {
L0:
  %v25 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v25, align 1
  %t0 = call i32 @"lambda.11"(ptr %v25)
  ret i32 %t0
}

define internal i32 @"lambda.13"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  store ptr %a1, ptr %v44, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v44, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.14"(ptr %closure, i8 %a0) {
L0:
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v25 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v61, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v62, align 8
  store i8 %a0, ptr %v25, align 1
  %t0 = load ptr, ptr %v62, align 8
  %t1 = load ptr, ptr %v61, align 8
  %t2 = call i32 @"lambda.13"(ptr %v25, ptr %t1, ptr %t0)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?run_a@@YAHXZ"()
  %t1 = call i32 @"?run_b@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal void @"static.end.0"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?lg@@3V<lambda_1>@?1???$List@UG@@U1@@@YA?A_PUG@@0@Z@A", i64 4
  call void @"??1G@@QEAA@XZ"(ptr %t0)
  call void @"??1G@@QEAA@XZ"(ptr @"?lg@@3V<lambda_1>@?1???$List@UG@@U1@@@YA?A_PUG@@0@Z@A")
  ret void
}

define linkonce_odr dso_local void @"??$List@H@@YA?A_PH@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v61 = alloca i32, align 4
  store i32 %a0, ptr %v61, align 4
  %t0 = load i32, ptr %v61, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

$"??$List@H@@YA?A_PH@Z" = comdat any

define linkonce_odr dso_local void @"??$List@HND@@YA?A_PHND@Z"(ptr sret([24 x i8]) align 8 %ret, i32 %a0, double %a1, i8 %a2) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %v61 = alloca i32, align 4
  %v62 = alloca double, align 8
  %v63 = alloca i8, align 1
  store i32 %a0, ptr %v61, align 4
  store double %a1, ptr %v62, align 8
  store i8 %a2, ptr %v63, align 1
  %t0 = load i32, ptr %v61, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load double, ptr %v62, align 8
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  %t4 = load i8, ptr %v63, align 1
  store i8 %t4, ptr %t3, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 24, i1 false)
  ret void
}

$"??$List@HND@@YA?A_PHND@Z" = comdat any

define linkonce_odr dso_local void @"??$List@$$V@@YA?A_PXZ"(ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 1, i1 false)
  ret void
}

$"??$List@$$V@@YA?A_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??0G@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v16, align 4
  %t4 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0G@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$List@UG@@U1@@@YA?A_PUG@@0@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v61, align 8
  store ptr %a1, ptr %v62, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = call ptr @"??0G@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  %t3 = load ptr, ptr %v62, align 8
  %t4 = call ptr @"??0G@@QEAA@AEBU0@@Z"(ptr %t2, ptr %t3)
  call void @"??1G@@QEAA@XZ"(ptr %a0)
  call void @"??1G@@QEAA@XZ"(ptr %a1)
  ret void
}

$"??$List@UG@@U1@@@YA?A_PUG@@0@Z" = comdat any

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v62 = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v62, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v61, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load ptr, ptr %v61, align 8
  %t1 = load ptr, ptr %v62, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v34, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load i32, ptr %t0, align 4
  %t6 = add nsw i32 %t5, %t4
  ret i32 %t6
}

define linkonce_odr dso_local void @"??$Ref@HH@@YA?A_PAEAH0@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v61, align 8
  store ptr %a1, ptr %v62, align 8
  %t0 = load ptr, ptr %v62, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v61, align 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 16, i1 false)
  ret void
}

$"??$Ref@HH@@YA?A_PAEAH0@Z" = comdat any

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v61, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v62, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v63, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = load ptr, ptr %v62, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = load ptr, ptr %v63, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local void @"??$Make@HHH@@YA?A_PHHH@Z"(ptr sret([12 x i8]) align 4 %ret, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %v61 = alloca i32, align 4
  %v62 = alloca i32, align 4
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v61, align 4
  store i32 %a1, ptr %v62, align 4
  store i32 %a2, ptr %v63, align 4
  %t0 = load i32, ptr %v61, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v62, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v63, align 4
  store i32 %t4, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 12, i1 false)
  ret void
}

$"??$Make@HHH@@YA?A_PHHH@Z" = comdat any

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v61, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v62, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = load ptr, ptr %v62, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local void @"??$Make@HH@@YA?A_PHH@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v61 = alloca i32, align 4
  %v62 = alloca i32, align 4
  store i32 %a0, ptr %v61, align 4
  store i32 %a1, ptr %v62, align 4
  %t0 = load i32, ptr %v61, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v62, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

$"??$Make@HH@@YA?A_PHH@Z" = comdat any

define internal i32 @"lambda.15"(ptr %closure) {
L0:
  %v61 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v61, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$Make@H@@YA?A_PH@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v61 = alloca i32, align 4
  store i32 %a0, ptr %v61, align 4
  %t0 = load i32, ptr %v61, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

$"??$Make@H@@YA?A_PH@Z" = comdat any

define linkonce_odr dso_local void @"??1G@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 %t1)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1G@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0G@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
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
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 %t6)
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0G@@QEAA@AEBU0@@Z" = comdat any

define dso_local i32 @"?run_a@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  store i32 10, ptr @"?a@@3HA", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"lambda.8"(ptr @"?l1@@3V<lambda_1>@?1???$List@H@@YA?A_PH@Z@A", i8 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t2 = load i8, ptr %m2, align 1
  %t3 = call i32 @"lambda.10"(ptr @"?l3@@3V<lambda_1>@?1???$List@HND@@YA?A_PHND@Z@A", i8 %t2)
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t1, %t4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 %m5, i64 1, i1 false)
  %t6 = load i8, ptr %m4, align 1
  %t7 = call i32 @"lambda.12"(ptr @"?l0@@3V<lambda_1>@?1???$List@$$V@@YA?A_PXZ@A", i8 %t6)
  %t8 = mul nsw i32 %t7, 100000
  %t9 = add nsw i32 %t5, %t8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m6, ptr align 1 %m7, i64 1, i1 false)
  %t10 = load i8, ptr %m6, align 1
  %t11 = call i32 @"lambda.14"(ptr @"?lg@@3V<lambda_1>@?1???$List@UG@@U1@@@YA?A_PUG@@0@Z@A", i8 %t10)
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"lambda.4"(ptr @"?lr@@3V<lambda_1>@?1???$Ref@HH@@YA?A_PAEAH0@Z@A", i32 3)
  %t14 = mul nsw i32 %t13, 1000000
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?run_b@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  %t0 = load atomic i32, ptr @"static.57.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.57.0.guard")
  %t4 = load atomic i32, ptr @"static.57.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v57 = getelementptr inbounds i8, ptr @"static.57.0", i64 0
  call void @"??$Make@HH@@YA?A_PHH@Z"(ptr sret([8 x i8]) align 4 %m0, i32 7, i32 8)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v57, ptr align 4 %m0, i64 8, i1 false)
  call void @_Init_thread_footer(ptr @"static.57.0.guard")
  br label %L3
L3:
  call void @"??$Make@H@@YA?A_PH@Z"(ptr sret([4 x i8]) align 4 %m1, i32 9)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v58, ptr align 4 %m1, i64 4, i1 false)
  %t6 = call i32 @"lambda.5"(ptr @"?m@S@@2V<lambda_1>@?1???$Make@HHH@@YA?A_PHHH@Z@A")
  %t7 = call i32 @"lambda.6"(ptr @"??$tv@H@@3V<lambda_1>@?1???$Make@HH@@YA?A_PHH@Z@A")
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"lambda.6"(ptr @"?n@@3V<lambda_1>@?1???$Make@HH@@YA?A_PHH@Z@A")
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"lambda.6"(ptr @"static.57.0")
  %t14 = mul nsw i32 %t13, 1000000
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"lambda.15"(ptr %v58)
  %t17 = mul nsw i32 %t16, 100000000
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  call void @"global.init.6"()
  ret void
}

@llvm.global_ctors = appending global [3 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?m@S@@2V<lambda_1>@?1???$Make@HHH@@YA?A_PHHH@Z@A@@YAXXZ", ptr @"?m@S@@2V<lambda_1>@?1???$Make@HHH@@YA?A_PHHH@Z@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?$tv@H@@3V<lambda_1>@?1???$Make@HH@@YA?A_PHH@Z@A@@YAXXZ", ptr @"??$tv@H@@3V<lambda_1>@?1???$Make@HH@@YA?A_PHH@Z@A" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@llvm.used = appending global [2 x ptr] [ptr @"?m@S@@2V<lambda_1>@?1???$Make@HHH@@YA?A_PHHH@Z@A", ptr @"??$tv@H@@3V<lambda_1>@?1???$Make@HH@@YA?A_PHH@Z@A"], section "llvm.metadata"

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [5 x i8] c"G%d \00", align 1

@.str.1 = private unnamed_addr constant [5 x i8] c"~%d \00", align 1

@.str.2 = private unnamed_addr constant [5 x i8] c"c%d \00", align 1

define linkonce_odr dso_local void @"??__E?m@S@@2V<lambda_1>@?1???$Make@HHH@@YA?A_PHHH@Z@A@@YAXXZ"() comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  call void @"??$Make@HHH@@YA?A_PHHH@Z"(ptr sret([12 x i8]) align 4 %m0, i32 1, i32 2, i32 3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?m@S@@2V<lambda_1>@?1???$Make@HHH@@YA?A_PHHH@Z@A", ptr align 1 %m0, i64 12, i1 false)
  ret void
}

$"??__E?m@S@@2V<lambda_1>@?1???$Make@HHH@@YA?A_PHHH@Z@A@@YAXXZ" = comdat any

$"?m@S@@2V<lambda_1>@?1???$Make@HHH@@YA?A_PHHH@Z@A" = comdat any

@"?m@S@@2V<lambda_1>@?1???$Make@HHH@@YA?A_PHHH@Z@A" = linkonce_odr dso_local global [12 x i8] zeroinitializer, comdat, align 4

@"static.57.0" = internal global [8 x i8] zeroinitializer, align 4

@"static.57.0.guard" = internal global i32 0, align 4

define linkonce_odr dso_local void @"??__E?$tv@H@@3V<lambda_1>@?1???$Make@HH@@YA?A_PHH@Z@A@@YAXXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @"??$Make@HH@@YA?A_PHH@Z"(ptr sret([8 x i8]) align 4 %m0, i32 4, i32 5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"??$tv@H@@3V<lambda_1>@?1???$Make@HH@@YA?A_PHH@Z@A", ptr align 1 %m0, i64 8, i1 false)
  ret void
}

$"??__E?$tv@H@@3V<lambda_1>@?1???$Make@HH@@YA?A_PHH@Z@A@@YAXXZ" = comdat any

$"??$tv@H@@3V<lambda_1>@?1???$Make@HH@@YA?A_PHH@Z@A" = comdat any

@"??$tv@H@@3V<lambda_1>@?1???$Make@HH@@YA?A_PHH@Z@A" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

