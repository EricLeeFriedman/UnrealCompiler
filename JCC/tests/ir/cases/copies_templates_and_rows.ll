target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log@@3HA" = dso_local global i32 7, align 4

@"?room@@3PA_JA" = dso_local global [40 x i64] zeroinitializer, align 16

define dso_local void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = load i32, ptr %v16, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?log@@3HA", align 4
  ret void
}

define dso_local i32 @"?take@@YAHUBoth@@@Z"(ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"?note@@YAXH@Z"(i32 %t1)
  %t2 = load ptr, ptr %v42, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?which@@YAHUHides@@@Z"(ptr %a0) {
L0:
  %v69 = alloca ptr, align 8
  store ptr %a0, ptr %v69, align 8
  ret i32 1
}

define dso_local i32 @"?which@@YAHH@Z"(i32 %a0) {
L0:
  %v71 = alloca i32, align 4
  store i32 %a0, ptr %v71, align 4
  ret i32 2
}

define dso_local i32 @"?sum@@YAHH@Z"(i32 %a0) {
L0:
  %v86 = alloca i32, align 4
  %v88 = alloca i32, align 4
  %v89 = alloca i32, align 4
  store i32 %a0, ptr %v86, align 4
  store i32 7, ptr %v88, align 4
  store i32 0, ptr %v89, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v89, align 4
  %t1 = load i32, ptr %v86, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v88, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load i32, ptr %v89, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr @"?room@@3PA_JA", i64 %t7
  %t9 = load i64, ptr %t8, align 8
  %t10 = trunc i64 %t9 to i32
  %t11 = add nsw i32 %t4, %t10
  store i32 %t11, ptr %v88, align 4
  br label %L3
L3:
  %t12 = load i32, ptr %v89, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v89, align 4
  br label %L1
L4:
  %t14 = load i32, ptr %v88, align 4
  ret i32 %t14
}

define dso_local void @"?fill@@YAXXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v91 = alloca ptr, align 8
  store ptr @"?room@@3PA_JA", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr @"?room@@3PA_JA", i64 320
  store ptr %t0, ptr %m1, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %m0, align 8
  %t2 = load ptr, ptr %m1, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %m0, align 8
  store ptr %t4, ptr %v91, align 8
  %t5 = load ptr, ptr %v91, align 8
  %t6 = sext i32 99 to i64
  store i64 %t6, ptr %t5, align 8
  br label %L3
L3:
  %t7 = load ptr, ptr %m0, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  store ptr %t8, ptr %m0, align 8
  br label %L1
L4:
  ret void
}

define dso_local i32 @"?rows@@YAHH@Z"(i32 %a0) {
L0:
  %v92 = alloca i32, align 4
  store i32 %a0, ptr %v92, align 4
  call void @"?fill@@YAXXZ"()
  %t0 = load i32, ptr %v92, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 24
  call void @llvm.memset.p0.i64(ptr align 8 @"?room@@3PA_JA", i8 0, i64 96, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?room@@3PA_JA", i8 0, i64 24, i1 false)
  %t3 = getelementptr inbounds i8, ptr @"?room@@3PA_JA", i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t3, i8 0, i64 24, i1 false)
  %t4 = getelementptr inbounds i8, ptr @"?room@@3PA_JA", i64 48
  call void @llvm.memset.p0.i64(ptr align 8 %t4, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %t4, i8 0, i64 16, i1 false)
  %t5 = sext i32 1 to i64
  store i64 %t5, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr @"?room@@3PA_JA", i64 72
  call void @llvm.memset.p0.i64(ptr align 8 %t6, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %t6, i8 0, i64 16, i1 false)
  %t7 = sext i32 3 to i64
  store i64 %t7, ptr %t6, align 8
  %t8 = sub i64 %t2, 96
  %t9 = getelementptr inbounds i8, ptr @"?room@@3PA_JA", i64 96
  call void @llvm.memset.p0.i64(ptr align 1 %t9, i8 0, i64 %t8, i1 false)
  %t10 = call i32 @"?sum@@YAHH@Z"(i32 24)
  ret i32 %t10
}

define dso_local i32 @"?rest@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v94 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  call void @"?fill@@YAXXZ"()
  %t0 = load i32, ptr %v94, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 8
  call void @llvm.memset.p0.i64(ptr align 4 @"?room@@3PA_JA", i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?room@@3PA_JA", i8 0, i64 8, i1 false)
  store i32 3, ptr @"?room@@3PA_JA", align 4
  %t3 = getelementptr inbounds i8, ptr @"?room@@3PA_JA", i64 4
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr @"?room@@3PA_JA", i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 5, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr @"?room@@3PA_JA", i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t6, i8 0, i64 8, i1 false)
  store i32 1, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  store i32 5, ptr %t7, align 4
  store i64 3, ptr %m0, align 8
  br label %L1
L1:
  %t8 = load i64, ptr %m0, align 8
  %t9 = icmp ult i64 %t8, %t1
  br i1 %t9, label %L2, label %L3
L2:
  %t10 = getelementptr inbounds [8 x i8], ptr @"?room@@3PA_JA", i64 %t8
  call void @llvm.memset.p0.i64(ptr align 1 %t10, i8 0, i64 8, i1 false)
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  store i32 5, ptr %t11, align 4
  %t12 = add i64 %t8, 1
  store i64 %t12, ptr %m0, align 8
  br label %L1
L3:
  %t13 = call i32 @"?sum@@YAHH@Z"(i32 6)
  ret i32 %t13
}

define dso_local i32 @"?nested@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v96 = alloca i32, align 4
  store i32 %a0, ptr %v96, align 4
  call void @"?fill@@YAXXZ"()
  %t0 = load i32, ptr %v96, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 12
  call void @llvm.memset.p0.i64(ptr align 4 @"?room@@3PA_JA", i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?room@@3PA_JA", i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?room@@3PA_JA", i8 0, i64 8, i1 false)
  store i32 3, ptr @"?room@@3PA_JA", align 4
  %t3 = getelementptr inbounds i8, ptr @"?room@@3PA_JA", i64 4
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr @"?room@@3PA_JA", i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  store i32 1, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 5, ptr %t5, align 4
  store i64 2, ptr %m0, align 8
  br label %L1
L1:
  %t6 = load i64, ptr %m0, align 8
  %t7 = icmp ult i64 %t6, %t1
  br i1 %t7, label %L2, label %L3
L2:
  %t8 = getelementptr inbounds [12 x i8], ptr @"?room@@3PA_JA", i64 %t6
  call void @llvm.memset.p0.i64(ptr align 1 %t8, i8 0, i64 12, i1 false)
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  store i32 5, ptr %t9, align 4
  %t10 = add i64 %t6, 1
  store i64 %t10, ptr %m0, align 8
  br label %L1
L3:
  %t11 = call i32 @"?sum@@YAHH@Z"(i32 7)
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v99 = alloca [8 x i8], align 4
  %v100 = alloca [8 x i8], align 4
  %v101 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Any@@QEAA@XZ"(ptr %v99)
  %t1 = getelementptr inbounds i8, ptr %v99, i64 4
  %t2 = call ptr @"??0NonConst@@QEAA@XZ"(ptr %t1)
  %t3 = call ptr @"??$?0AEAUAny@@@Any@@QEAA@AEAU0@@Z"(ptr %m0, ptr %v99)
  %t4 = getelementptr inbounds i8, ptr %m0, i64 4
  %t5 = getelementptr inbounds i8, ptr %v99, i64 4
  %t6 = call ptr @"??0NonConst@@QEAA@AEAU0@@Z"(ptr %t4, ptr %t5)
  %t7 = call i32 @"?take@@YAHUBoth@@@Z"(ptr %m0)
  call void @"?note@@YAXH@Z"(i32 %t7)
  %t8 = call ptr @"??$?0AEAUAny@@@Any@@QEAA@AEAU0@@Z"(ptr %v100, ptr %v99)
  %t9 = getelementptr inbounds i8, ptr %v100, i64 4
  %t10 = getelementptr inbounds i8, ptr %v99, i64 4
  %t11 = call ptr @"??0NonConst@@QEAA@AEAU0@@Z"(ptr %t9, ptr %t10)
  %t12 = call ptr @"??$?0UAny@@@Any@@QEAA@$$QEAU0@@Z"(ptr %m1, ptr %v100)
  %t13 = getelementptr inbounds i8, ptr %m1, i64 4
  %t14 = getelementptr inbounds i8, ptr %v100, i64 4
  %t15 = call ptr @"??0NonConst@@QEAA@$$QEAU0@@Z"(ptr %t13, ptr %t14)
  %t16 = call i32 @"?take@@YAHUBoth@@@Z"(ptr %m1)
  call void @"?note@@YAXH@Z"(i32 %t16)
  %t17 = call ptr @"??0Base@@QEAA@XZ"(ptr %v101)
  %t18 = call i32 @"??BBase@@QEGBAHXZ"(ptr %v101)
  %t19 = call i32 @"?which@@YAHH@Z"(i32 %t18)
  call void @"?note@@YAXH@Z"(i32 %t19)
  %t20 = call i32 @"??BBase@@QEGBAHXZ"(ptr %v101)
  %t21 = call i32 @"?which@@YAHH@Z"(i32 %t20)
  call void @"?note@@YAXH@Z"(i32 %t21)
  %t22 = call i32 @"?rows@@YAHH@Z"(i32 5)
  call void @"?note@@YAXH@Z"(i32 %t22)
  %t23 = call i32 @"?rows@@YAHH@Z"(i32 6)
  call void @"?note@@YAXH@Z"(i32 %t23)
  %t24 = call i32 @"?rest@@YAHH@Z"(i32 4)
  call void @"?note@@YAXH@Z"(i32 %t24)
  %t25 = call i32 @"?nested@@YAHH@Z"(i32 3)
  call void @"?note@@YAXH@Z"(i32 %t25)
  %t26 = load i32, ptr @"?log@@3HA", align 4
  ret i32 %t26
}

define linkonce_odr dso_local ptr @"??0Any@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Any@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0NonConst@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0NonConst@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUAny@@@Any@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 4, %t2
  call void @"?note@@YAXH@Z"(i32 %t3)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0AEAUAny@@@Any@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0NonConst@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v22, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  call void @"?note@@YAXH@Z"(i32 1)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0NonConst@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UAny@@@Any@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 4, %t2
  call void @"?note@@YAXH@Z"(i32 %t3)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0UAny@@@Any@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0NonConst@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  call void @"?note@@YAXH@Z"(i32 2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0NonConst@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Base@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Base@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??BBase@@QEGBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 7)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BBase@@QEGBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

