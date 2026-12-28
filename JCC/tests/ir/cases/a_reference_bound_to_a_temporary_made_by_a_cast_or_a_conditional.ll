target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?s@S@@2HA" = dso_local global i32 0, align 4

define dso_local void @"?mk@@YA?AUS@@XZ"(ptr sret([1 x i8]) align 1 %ret) {
L0:
  %t0 = call ptr @"??0S@@QEAA@H@Z"(ptr %ret, i32 1)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [3 x i8], align 1
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %v29 = alloca ptr, align 8
  store i32 0, ptr %v24, align 4
  store i32 0, ptr %v25, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v25, align 4
  %t1 = icmp slt i32 %t0, 2
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v25, align 4
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L5, label %L6
L5:
  call void @"?mk@@YA?AUS@@XZ"(ptr sret([1 x i8]) align 1 %m0)
  br label %L7
L6:
  %t4 = call ptr @"??0S@@QEAA@H@Z"(ptr %m0, i32 2)
  br label %L7
L7:
  store ptr %m0, ptr %v26, align 8
  %t5 = load i32, ptr @"?s@S@@2HA", align 4
  %t6 = icmp ne i32 %t5, 1
  br i1 %t6, label %L8, label %L9
L8:
  %t7 = load i32, ptr %v24, align 4
  %t8 = or i32 %t7, 1
  store i32 %t8, ptr %v24, align 4
  br label %L9
L9:
  call void @"??1S@@QEAA@XZ"(ptr %m0)
  %t9 = load i32, ptr @"?s@S@@2HA", align 4
  %t10 = icmp ne i32 %t9, 0
  br i1 %t10, label %L10, label %L11
L10:
  %t11 = load i32, ptr %v24, align 4
  %t12 = or i32 %t11, 2
  store i32 %t12, ptr %v24, align 4
  br label %L11
L11:
  br label %L3
L3:
  %t13 = load i32, ptr %v25, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v25, align 4
  br label %L1
L4:
  %t15 = call ptr @"??0S@@QEAA@H@Z"(ptr %m1, i32 0)
  store ptr %m1, ptr %v27, align 8
  %t16 = load i32, ptr @"?s@S@@2HA", align 4
  %t17 = icmp ne i32 %t16, 1
  br i1 %t17, label %L12, label %L13
L12:
  %t18 = load i32, ptr %v24, align 4
  %t19 = or i32 %t18, 4
  store i32 %t19, ptr %v24, align 4
  br label %L13
L13:
  call void @"??1S@@QEAA@XZ"(ptr %m1)
  %t20 = load i32, ptr @"?s@S@@2HA", align 4
  %t21 = icmp ne i32 %t20, 0
  br i1 %t21, label %L14, label %L15
L14:
  %t22 = load i32, ptr %v24, align 4
  %t23 = or i32 %t22, 8
  store i32 %t23, ptr %v24, align 4
  br label %L15
L15:
  store i32 1, ptr %v28, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m2, i8 0, i64 3, i1 false)
  %t24 = call ptr @"??0S@@QEAA@H@Z"(ptr %m2, i32 1)
  %t25 = getelementptr inbounds i8, ptr %m2, i64 1
  %t26 = call ptr @"??0S@@QEAA@H@Z"(ptr %t25, i32 2)
  %t27 = getelementptr inbounds i8, ptr %m2, i64 2
  %t28 = call ptr @"??0S@@QEAA@H@Z"(ptr %t27, i32 3)
  %t29 = load i32, ptr %v28, align 4
  %t30 = sext i32 %t29 to i64
  %t31 = getelementptr inbounds i8, ptr %m2, i64 %t30
  store ptr %t31, ptr %v29, align 8
  %t32 = load i32, ptr @"?s@S@@2HA", align 4
  %t33 = icmp ne i32 %t32, 3
  br i1 %t33, label %L16, label %L17
L16:
  %t34 = load i32, ptr %v24, align 4
  %t35 = or i32 %t34, 16
  store i32 %t35, ptr %v24, align 4
  br label %L17
L17:
  %t36 = getelementptr inbounds i8, ptr %m2, i64 2
  call void @"??1S@@QEAA@XZ"(ptr %t36)
  %t37 = getelementptr inbounds i8, ptr %m2, i64 1
  call void @"??1S@@QEAA@XZ"(ptr %t37)
  call void @"??1S@@QEAA@XZ"(ptr %m2)
  %t38 = load i32, ptr @"?s@S@@2HA", align 4
  %t39 = icmp ne i32 %t38, 0
  br i1 %t39, label %L18, label %L19
L18:
  %t40 = load i32, ptr %v24, align 4
  %t41 = or i32 %t40, 32
  store i32 %t41, ptr %v24, align 4
  br label %L19
L19:
  %t42 = load i32, ptr %v24, align 4
  %t43 = add nsw i32 %t42, 7
  ret i32 %t43
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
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

