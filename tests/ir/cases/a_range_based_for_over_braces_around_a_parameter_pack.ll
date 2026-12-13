target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v61 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v61, i8 0, i64 1, i1 false)
  %t0 = trunc i32 0 to i8
  store i8 %t0, ptr %v61, align 1
  call void @"??$Add@W4Kind@@W41@@Field@@QEAAXW4Kind@@0@Z"(ptr %v61, i8 1, i8 4)
  call void @"?Add@Field@@QEAAXW4Kind@@@Z"(ptr %v61, i8 2)
  %t1 = load i8, ptr %v61, align 1
  %t2 = zext i8 %t1 to i32
  %t3 = mul nsw i32 %t2, 100000
  %t4 = call i32 @"??$Sum@HH@Field@@QEAAHHHH@Z"(ptr %v61, i32 1, i32 2, i32 3)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$Sum@$$V@Field@@QEAAHH@Z"(ptr %v61, i32 5)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$boxes@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define linkonce_odr dso_local void @"??$Add@W4Kind@@W41@@Field@@QEAAXW4Kind@@0@Z"(ptr %this, i8 %a0, i8 %a1) comdat {
L0:
  %m0 = alloca [2 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v63 = alloca i8, align 1
  %v64 = alloca i8, align 1
  %v43 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v63, align 1
  store i8 %a1, ptr %v64, align 1
  %t0 = load i8, ptr %v63, align 1
  store i8 %t0, ptr %m0, align 1
  %t1 = getelementptr inbounds i8, ptr %m0, i64 1
  %t2 = load i8, ptr %v64, align 1
  store i8 %t2, ptr %t1, align 1
  store ptr %m0, ptr %m1, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 2
  store ptr %t3, ptr %m2, align 8
  br label %L1
L1:
  %t4 = load ptr, ptr %m1, align 8
  %t5 = load ptr, ptr %m2, align 8
  %t6 = icmp ne ptr %t4, %t5
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load ptr, ptr %m1, align 8
  %t8 = load i8, ptr %t7, align 1
  store i8 %t8, ptr %v43, align 1
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load i8, ptr %v43, align 1
  call void @"?Add@Field@@QEAAXW4Kind@@@Z"(ptr %t9, i8 %t10)
  br label %L3
L3:
  %t11 = load ptr, ptr %m1, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 1
  store ptr %t12, ptr %m1, align 8
  br label %L1
L4:
  ret void
}

$"??$Add@W4Kind@@W41@@Field@@QEAAXW4Kind@@0@Z" = comdat any

define linkonce_odr dso_local void @"?Add@Field@@QEAAXW4Kind@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v32, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = load i8, ptr %v32, align 1
  %t3 = zext i8 %t1 to i32
  %t4 = zext i8 %t2 to i32
  %t5 = or i32 %t3, %t4
  %t6 = trunc i32 %t5 to i8
  %t7 = load ptr, ptr %this.addr, align 8
  store i8 %t6, ptr %t7, align 1
  ret void
}

$"?Add@Field@@QEAAXW4Kind@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Sum@HH@Field@@QEAAHHHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v39 = alloca i32, align 4
  %v63 = alloca i32, align 4
  %v64 = alloca i32, align 4
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v39, align 4
  store i32 %a1, ptr %v63, align 4
  store i32 %a2, ptr %v64, align 4
  store i32 0, ptr %v44, align 4
  %t0 = load i32, ptr %v39, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v63, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v64, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %m0, i64 12
  store i32 100, ptr %t5, align 4
  store ptr %m0, ptr %m1, align 8
  %t6 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %t6, ptr %m2, align 8
  br label %L1
L1:
  %t7 = load ptr, ptr %m1, align 8
  %t8 = load ptr, ptr %m2, align 8
  %t9 = icmp ne ptr %t7, %t8
  br i1 %t9, label %L2, label %L4
L2:
  %t10 = load ptr, ptr %m1, align 8
  %t11 = load i32, ptr %t10, align 4
  store i32 %t11, ptr %v45, align 4
  %t12 = load i32, ptr %v45, align 4
  %t13 = load i32, ptr %v44, align 4
  %t14 = add nsw i32 %t13, %t12
  store i32 %t14, ptr %v44, align 4
  br label %L3
L3:
  %t15 = load ptr, ptr %m1, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  store ptr %t16, ptr %m1, align 8
  br label %L1
L4:
  %t17 = load i32, ptr %v44, align 4
  ret i32 %t17
}

$"??$Sum@HH@Field@@QEAAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Sum@$$V@Field@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v39 = alloca i32, align 4
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v39, align 4
  store i32 0, ptr %v44, align 4
  %t0 = load i32, ptr %v39, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 100, ptr %t1, align 4
  store ptr %m0, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t2, ptr %m2, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m1, align 8
  %t4 = load ptr, ptr %m2, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m1, align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %v45, align 4
  %t8 = load i32, ptr %v45, align 4
  %t9 = load i32, ptr %v44, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v44, align 4
  br label %L3
L3:
  %t11 = load ptr, ptr %m1, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  store ptr %t12, ptr %m1, align 8
  br label %L1
L4:
  %t13 = load i32, ptr %v44, align 4
  ret i32 %t13
}

$"??$Sum@$$V@Field@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$boxes@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v63 = alloca i32, align 4
  %v64 = alloca i32, align 4
  %v65 = alloca i32, align 4
  %v58 = alloca i32, align 4
  %v59 = alloca ptr, align 8
  store i32 %a0, ptr %v63, align 4
  store i32 %a1, ptr %v64, align 4
  store i32 %a2, ptr %v65, align 4
  store i32 0, ptr %v58, align 4
  %t0 = load i32, ptr %v63, align 4
  %t1 = call ptr @"??0Box@@QEAA@H@Z"(ptr %m0, i32 %t0)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load i32, ptr %v64, align 4
  %t4 = call ptr @"??0Box@@QEAA@H@Z"(ptr %t2, i32 %t3)
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = load i32, ptr %v65, align 4
  %t7 = call ptr @"??0Box@@QEAA@H@Z"(ptr %t5, i32 %t6)
  store ptr %m0, ptr %m1, align 8
  %t8 = getelementptr inbounds i8, ptr %m0, i64 12
  store ptr %t8, ptr %m2, align 8
  br label %L1
L1:
  %t9 = load ptr, ptr %m1, align 8
  %t10 = load ptr, ptr %m2, align 8
  %t11 = icmp ne ptr %t9, %t10
  br i1 %t11, label %L2, label %L4
L2:
  %t12 = load ptr, ptr %m1, align 8
  store ptr %t12, ptr %v59, align 8
  %t13 = load i32, ptr %v58, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = load ptr, ptr %v59, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t14, %t16
  store i32 %t17, ptr %v58, align 4
  br label %L3
L3:
  %t18 = load ptr, ptr %m1, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 4
  store ptr %t19, ptr %m1, align 8
  br label %L1
L4:
  call void @"??1Box@@QEAA@XZ"(ptr %t5)
  call void @"??1Box@@QEAA@XZ"(ptr %t2)
  call void @"??1Box@@QEAA@XZ"(ptr %m0)
  %t20 = load i32, ptr %v58, align 4
  ret i32 %t20
}

$"??$boxes@HHH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Box@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v49, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v49, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Box@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Box@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Box@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

