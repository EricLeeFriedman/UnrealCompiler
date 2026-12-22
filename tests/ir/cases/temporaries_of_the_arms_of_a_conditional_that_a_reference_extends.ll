target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?s@S@@2HA" = dso_local global i32 0, align 4

define dso_local i32 @"?a1@@YAHXZ"() {
L0:
  %m0 = alloca [3 x i8], align 1
  %v23 = alloca i32, align 4
  %v24 = alloca ptr, align 8
  store i32 1, ptr %v23, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 3, i1 false)
  %t0 = call ptr @"??0S@@QEAA@H@Z"(ptr %m0, i32 1)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 1
  %t2 = call ptr @"??0S@@QEAA@H@Z"(ptr %t1, i32 2)
  %t3 = getelementptr inbounds i8, ptr %m0, i64 2
  %t4 = call ptr @"??0S@@QEAA@H@Z"(ptr %t3, i32 3)
  %t5 = load i32, ptr %v23, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %m0, i64 %t6
  store ptr %t7, ptr %v24, align 8
  %t8 = load i32, ptr @"?s@S@@2HA", align 4
  %t9 = getelementptr inbounds i8, ptr %m0, i64 2
  call void @"??1S@@QEAA@XZ"(ptr %t9)
  %t10 = getelementptr inbounds i8, ptr %m0, i64 1
  call void @"??1S@@QEAA@XZ"(ptr %t10)
  call void @"??1S@@QEAA@XZ"(ptr %m0)
  ret i32 %t8
}

define dso_local i32 @"?a2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v26 = alloca ptr, align 8
  %t0 = call ptr @"??0S@@QEAA@H@Z"(ptr %m0, i32 0)
  store ptr %m0, ptr %v26, align 8
  %t1 = load i32, ptr @"?s@S@@2HA", align 4
  call void @"??1S@@QEAA@XZ"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?a3@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v27 = alloca i8, align 1
  %v29 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v27, align 1
  %t1 = load i8, ptr %v27, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call ptr @"??0S@@QEAA@H@Z"(ptr %m0, i32 1)
  br label %L3
L2:
  %t4 = call ptr @"??0S@@QEAA@H@Z"(ptr %m0, i32 2)
  br label %L3
L3:
  store ptr %m0, ptr %v29, align 8
  %t5 = load i32, ptr @"?s@S@@2HA", align 4
  call void @"??1S@@QEAA@XZ"(ptr %m0)
  ret i32 %t5
}

define dso_local i32 @"?a4@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  store i8 0, ptr %m2, align 1
  %v30 = alloca i8, align 1
  %v32 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v30, align 1
  %t1 = load i8, ptr %v30, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  store i8 1, ptr %m2, align 1
  %t3 = call ptr @"??0S@@QEAA@H@Z"(ptr %m1, i32 0)
  br label %L3
L2:
  %t4 = call ptr @"??0S@@QEAA@H@Z"(ptr %m0, i32 2)
  br label %L3
L3:
  store ptr %m0, ptr %v32, align 8
  %t5 = load i8, ptr %m2, align 1
  %t6 = icmp ne i8 %t5, 0
  br i1 %t6, label %L4, label %L5
L4:
  call void @"??1S@@QEAA@XZ"(ptr %m1)
  store i8 0, ptr %m2, align 1
  br label %L5
L5:
  %t7 = load i32, ptr @"?s@S@@2HA", align 4
  call void @"??1S@@QEAA@XZ"(ptr %m0)
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca i32, align 4
  store i32 0, ptr %v34, align 4
  %t0 = call i32 @"?a1@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 3
  %t2 = load i32, ptr %v34, align 4
  %t3 = zext i1 %t1 to i32
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v34, align 4
  %t5 = call i32 @"?a2@@YAHXZ"()
  %t6 = icmp ne i32 %t5, 1
  %t7 = load i32, ptr %v34, align 4
  %t8 = zext i1 %t6 to i32
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v34, align 4
  %t10 = call i32 @"?a3@@YAH_N@Z"(i1 zeroext true)
  %t11 = icmp ne i32 %t10, 1
  %t12 = load i32, ptr %v34, align 4
  %t13 = zext i1 %t11 to i32
  %t14 = add nsw i32 %t12, %t13
  store i32 %t14, ptr %v34, align 4
  %t15 = call i32 @"?a4@@YAH_N@Z"(i1 zeroext false)
  %t16 = icmp ne i32 %t15, 1
  %t17 = load i32, ptr %v34, align 4
  %t18 = zext i1 %t16 to i32
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v34, align 4
  %t20 = load i32, ptr %v34, align 4
  %t21 = load i32, ptr @"?s@S@@2HA", align 4
  %t22 = add nsw i32 %t20, %t21
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?s@S@@2HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?s@S@@2HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0S@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?s@S@@2HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?s@S@@2HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1S@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

