target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3PAHA" = internal global [32 x i32] zeroinitializer, align 4

@"?N@@3HA" = internal global i32 0, align 4

define internal void @"lambda.0"(ptr %closure, i64 %a0, i32 %a1, ptr %a2) {
L0:
  %v44 = alloca [8 x i8], align 8
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca ptr, align 8
  store i64 %a0, ptr %v44, align 8
  store i32 %a1, ptr %v45, align 4
  store ptr %a2, ptr %v46, align 8
  %t0 = load double, ptr %v44, align 8
  %t1 = fptosi double %t0 to i32
  %t2 = load i32, ptr %v45, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load ptr, ptr %v46, align 8
  %t5 = load i64, ptr %t4, align 8
  %t6 = trunc i64 %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  call void @"?put@@YAXH@Z"(i32 %t7)
  call void @"??1C@@QEAA@XZ"(ptr %v44)
  call void @"??1A@@QEAA@XZ"(ptr %v45)
  call void @"??1B@@QEAA@XZ"(ptr %a2)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [24 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [24 x i8], align 8
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [24 x i8], align 8
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [24 x i8], align 8
  %v43 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 24, i1 false)
  %t1 = sext i32 0 to i64
  store i64 %t1, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  %t3 = sext i32 0 to i64
  store i64 %t3, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 16
  %t5 = sext i32 3 to i64
  store i64 %t5, ptr %t4, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 8, i1 false)
  store double 0x4010000000000000, ptr %m2, align 8
  %t6 = load i64, ptr %m2, align 8
  %t7 = call i32 @"?take@@YAHUA@@HUB@@UC@@@Z"(i32 %t0, i32 2, ptr %m1, i64 %t6)
  call void @"?put@@YAXH@Z"(i32 %t7)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 8, ptr %m3, align 4
  %t8 = load i32, ptr %m3, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m4, i8 0, i64 24, i1 false)
  %t9 = call i32 @"?early@@YAHUA@@UB@@H@Z"(i32 %t8, ptr %m4, i32 1)
  call void @"?put@@YAXH@Z"(i32 %t9)
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 4, i1 false)
  store i32 8, ptr %m5, align 4
  %t10 = load i32, ptr %m5, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m6, i8 0, i64 24, i1 false)
  %t11 = sext i32 0 to i64
  store i64 %t11, ptr %m6, align 8
  %t12 = getelementptr inbounds i8, ptr %m6, i64 8
  %t13 = sext i32 9 to i64
  store i64 %t13, ptr %t12, align 8
  %t14 = getelementptr inbounds i8, ptr %m6, i64 16
  %t15 = sext i32 0 to i64
  store i64 %t15, ptr %t14, align 8
  %t16 = call i32 @"?early@@YAHUA@@UB@@H@Z"(i32 %t10, ptr %m6, i32 0)
  call void @"?put@@YAXH@Z"(i32 %t16)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v43, ptr align 1 %m7, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m8, i8 0, i64 8, i1 false)
  store double 0x4000000000000000, ptr %m8, align 8
  %t17 = load i64, ptr %m8, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m9, i8 0, i64 4, i1 false)
  store i32 3, ptr %m9, align 4
  %t18 = load i32, ptr %m9, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m10, i8 0, i64 24, i1 false)
  %t19 = sext i32 4 to i64
  store i64 %t19, ptr %m10, align 8
  %t20 = getelementptr inbounds i8, ptr %m10, i64 8
  %t21 = sext i32 0 to i64
  store i64 %t21, ptr %t20, align 8
  %t22 = getelementptr inbounds i8, ptr %m10, i64 16
  %t23 = sext i32 0 to i64
  store i64 %t23, ptr %t22, align 8
  call void @"lambda.0"(ptr %v43, i64 %t17, i32 %t18, ptr %m10)
  %t24 = call i32 @"?digest@@YAHXZ"()
  ret i32 %t24
}

define internal i32 @"?take@@YAHUA@@HUB@@UC@@@Z"(i32 %a0, i32 %a1, ptr %a2, i64 %a3) {
L0:
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca i32, align 4
  %v34 = alloca ptr, align 8
  %v35 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v32, align 4
  store i32 %a1, ptr %v33, align 4
  store ptr %a2, ptr %v34, align 8
  store i64 %a3, ptr %v35, align 8
  %t0 = load i32, ptr %v32, align 4
  %t1 = load i32, ptr %v33, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v34, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 16
  %t5 = load i64, ptr %t4, align 8
  %t6 = load double, ptr %v35, align 8
  %t7 = sitofp i64 %t5 to double
  %t8 = fadd double %t7, %t6
  %t9 = fptosi double %t8 to i32
  %t10 = add nsw i32 %t2, %t9
  call void @"?put@@YAXH@Z"(i32 %t10)
  call void @"??1A@@QEAA@XZ"(ptr %v32)
  call void @"??1B@@QEAA@XZ"(ptr %a2)
  call void @"??1C@@QEAA@XZ"(ptr %v35)
  ret i32 5
}

define internal void @"?put@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?N@@3HA", align 4
  %t1 = icmp slt i32 %t0, 32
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

define internal i32 @"?early@@YAHUA@@UB@@H@Z"(i32 %a0, ptr %a1, i32 %a2) {
L0:
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca ptr, align 8
  %v39 = alloca i32, align 4
  %v41 = alloca [24 x i8], align 8
  store i32 %a0, ptr %v37, align 4
  store ptr %a1, ptr %v38, align 8
  store i32 %a2, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = icmp sgt i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v37, align 4
  call void @"??1A@@QEAA@XZ"(ptr %v37)
  call void @"??1B@@QEAA@XZ"(ptr %a1)
  ret i32 %t2
L2:
  call void @llvm.memset.p0.i64(ptr align 8 %v41, i8 0, i64 24, i1 false)
  %t3 = sext i32 1 to i64
  store i64 %t3, ptr %v41, align 8
  %t4 = getelementptr inbounds i8, ptr %v41, i64 8
  %t5 = sext i32 2 to i64
  store i64 %t5, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %v41, i64 16
  %t7 = sext i32 3 to i64
  store i64 %t7, ptr %t6, align 8
  %t8 = load i64, ptr %v41, align 8
  %t9 = load ptr, ptr %v38, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = load i64, ptr %t10, align 8
  %t12 = add nsw i64 %t8, %t11
  %t13 = trunc i64 %t12 to i32
  call void @"?put@@YAXH@Z"(i32 %t13)
  call void @"??1B@@QEAA@XZ"(ptr %v41)
  call void @"??1A@@QEAA@XZ"(ptr %v37)
  call void @"??1B@@QEAA@XZ"(ptr %a1)
  ret i32 7
}

define linkonce_odr dso_local void @"??1C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sub nsw i32 0, 3
  call void @"?put@@YAXH@Z"(i32 %t0)
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sub nsw i32 0, 1
  call void @"?put@@YAXH@Z"(i32 %t0)
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1B@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sub nsw i32 0, 2
  call void @"?put@@YAXH@Z"(i32 %t0)
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1B@@QEAA@XZ" = comdat any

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

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

