target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?sum@@YAHHPEAH@Z"(i32 %a0, ptr %a1) {
L0:
  %v19 = alloca i32, align 4
  %v20 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %v24 = alloca [16 x i8], align 8
  store i32 %a0, ptr %v19, align 4
  store ptr %a1, ptr %v20, align 8
  store i32 0, ptr %v22, align 4
  store i32 0, ptr %v23, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v23, align 4
  %t1 = load i32, ptr %v19, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v20, align 8
  %t4 = load i32, ptr %v23, align 4
  %t5 = call ptr @"??0Scoped@@QEAA@HPEAH@Z"(ptr %v24, i32 %t4, ptr %t3)
  %t6 = load i32, ptr %v23, align 4
  %t7 = icmp eq i32 %t6, 2
  br i1 %t7, label %L5, label %L6
L5:
  call void @"??1Scoped@@QEAA@XZ"(ptr %v24)
  br label %L3
L6:
  %t8 = load i32, ptr %v23, align 4
  %t9 = icmp eq i32 %t8, 4
  br i1 %t9, label %L7, label %L8
L7:
  call void @"??1Scoped@@QEAA@XZ"(ptr %v24)
  br label %L4
L8:
  %t10 = load i32, ptr %v24, align 4
  call void @"??1Scoped@@QEAA@XZ"(ptr %v24)
  %t11 = load i32, ptr %v22, align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr %v22, align 4
  br label %L3
L3:
  %t13 = load i32, ptr %v23, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v23, align 4
  br label %L1
L4:
  %t15 = load i32, ptr %v22, align 4
  ret i32 %t15
}

define dso_local i32 @"?leaves@@YAHH@Z"(i32 %a0) {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v25, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L2, label %L3
L2:
  br label %L3
L4:
  %t2 = load i32, ptr %v25, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v25, align 4
  br label %L1
L3:
  %t4 = load i32, ptr %v25, align 4
  ret i32 7
L5:
  %t5 = add nsw i32 %t4, 2
  ret i32 %t5
}

define dso_local i32 @"?leaving@@YAHPEAH@Z"(ptr %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v35 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  store ptr %a0, ptr %v35, align 8
  store i32 0, ptr %v37, align 4
  store i32 0, ptr %v38, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v38, align 4
  %t1 = icmp slt i32 %t0, 4
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load ptr, ptr %v35, align 8
  %t3 = call ptr @"??0Temp@@QEAA@HPEAH@Z"(ptr %m0, i32 1, ptr %t2)
  %t4 = load i32, ptr %m0, align 4
  %t5 = load i32, ptr %v38, align 4
  %t6 = icmp eq i32 %t5, 1
  br i1 %t6, label %L5, label %L6
L5:
  call void @"??1Temp@@QEAA@XZ"(ptr %m0)
  br label %L3
L6:
  %t7 = load i32, ptr %v38, align 4
  %t8 = icmp eq i32 %t7, 3
  br i1 %t8, label %L7, label %L8
L7:
  call void @"??1Temp@@QEAA@XZ"(ptr %m0)
  br label %L4
L8:
  %t9 = add nsw i32 %t4, 5
  %t10 = load i32, ptr %v37, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v37, align 4
  call void @"??1Temp@@QEAA@XZ"(ptr %m0)
  br label %L3
L3:
  %t12 = load i32, ptr %v38, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v38, align 4
  br label %L1
L4:
  store i32 0, ptr %v39, align 4
  br label %L9
L9:
  %t14 = load i32, ptr %v39, align 4
  %t15 = icmp slt i32 %t14, 2
  br i1 %t15, label %L10, label %L12
L10:
  %t16 = load ptr, ptr %v35, align 8
  %t17 = call ptr @"??0Temp@@QEAA@HPEAH@Z"(ptr %m1, i32 2, ptr %t16)
  %t18 = load i32, ptr %m1, align 4
  %t19 = load i32, ptr %v39, align 4
  %t20 = icmp ne i32 %t19, 0
  br i1 %t20, label %L13, label %L14
L13:
  %t21 = load i32, ptr %v37, align 4
  %t22 = load ptr, ptr %v35, align 8
  %t23 = call ptr @"??0Temp@@QEAA@HPEAH@Z"(ptr %m2, i32 3, ptr %t22)
  %t24 = load i32, ptr %m2, align 4
  %t25 = add nsw i32 %t21, %t24
  %t26 = load i32, ptr %v37, align 4
  call void @"??1Temp@@QEAA@XZ"(ptr %m2)
  call void @"??1Temp@@QEAA@XZ"(ptr %m1)
  ret i32 %t26
L15:
  %t27 = add nsw i32 %t25, 1
  call void @"??1Temp@@QEAA@XZ"(ptr %m2)
  call void @"??1Temp@@QEAA@XZ"(ptr %m1)
  ret i32 %t27
L14:
  %t28 = add nsw i32 %t18, 4
  %t29 = load i32, ptr %v37, align 4
  %t30 = add nsw i32 %t29, %t28
  store i32 %t30, ptr %v37, align 4
  call void @"??1Temp@@QEAA@XZ"(ptr %m1)
  br label %L11
L11:
  %t31 = load i32, ptr %v39, align 4
  %t32 = add nsw i32 %t31, 1
  store i32 %t32, ptr %v39, align 4
  br label %L9
L12:
  %t33 = load i32, ptr %v37, align 4
  ret i32 %t33
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  %v44 = alloca i32, align 4
  store i32 0, ptr %v41, align 4
  %t0 = call i32 @"?sum@@YAHHPEAH@Z"(i32 9, ptr %v41)
  store i32 %t0, ptr %v42, align 4
  store i32 0, ptr %v43, align 4
  %t1 = call i32 @"?leaving@@YAHPEAH@Z"(ptr %v43)
  store i32 %t1, ptr %v44, align 4
  %t2 = load i32, ptr %v42, align 4
  %t3 = mul nsw i32 %t2, 10000
  %t4 = load i32, ptr %v41, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?leaves@@YAHH@Z"(i32 3)
  %t8 = add nsw i32 %t6, %t7
  %t9 = load i32, ptr %v44, align 4
  %t10 = mul nsw i32 %t9, 100000
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr %v43, align 4
  %t13 = mul nsw i32 %t12, 7
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??0Scoped@@QEAA@HPEAH@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  store ptr %a1, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v16, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Scoped@@QEAA@HPEAH@Z" = comdat any

define linkonce_odr dso_local void @"??1Scoped@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %t2, align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Scoped@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Temp@@QEAA@HPEAH@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v31, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v32, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Temp@@QEAA@HPEAH@Z" = comdat any

define linkonce_odr dso_local void @"??1Temp@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 3
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load ptr, ptr %t9, align 8
  store i32 %t7, ptr %t10, align 4
  br label %L1
L1:
  %t11 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Temp@@QEAA@XZ" = comdat any

