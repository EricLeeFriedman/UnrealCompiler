target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?lots@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  %v36 = alloca [48 x i8], align 4
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  store i32 %t0, ptr %v34, align 4
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t1 = load i64, ptr %m0, align 8
  %t2 = icmp ult i64 %t1, 12
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = mul i64 %t1, 4
  %t4 = getelementptr inbounds i8, ptr %v36, i64 %t3
  %t6 = call ptr @"??0Obj@@QEAA@XZ"(ptr %t4)
  %t5 = add i64 %t1, 1
  store i64 %t5, ptr %m0, align 8
  br label %L1
L3:
  %t7 = call i32 @"?sum@Lots@@QEBAHXZ"(ptr %v36)
  store i32 %t7, ptr %v35, align 4
  store i64 12, ptr %m1, align 8
  br label %L4
L4:
  %t8 = load i64, ptr %m1, align 8
  %t9 = icmp ne i64 %t8, 0
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = sub i64 %t8, 1
  store i64 %t10, ptr %m1, align 8
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v36, i64 %t11
  call void @"??1Obj@@QEAA@XZ"(ptr %t12)
  br label %L4
L6:
  store i32 0, ptr %v37, align 4
  %t13 = load i32, ptr @"?ended@@3HA", align 4
  store i32 %t13, ptr %v38, align 4
  br label %L7
L7:
  %t14 = load i32, ptr %v38, align 4
  %t15 = icmp ne i32 %t14, 0
  br i1 %t15, label %L11, label %L12
L11:
  %t16 = load i32, ptr %v38, align 4
  %t17 = load i32, ptr %v34, align 4
  %t18 = icmp ne i32 %t16, %t17
  br label %L12
L12:
  %t19 = phi i1 [ false, %L7 ], [ %t18, %L11 ]
  br i1 %t19, label %L8, label %L10
L8:
  %t20 = load i32, ptr %v37, align 4
  %t21 = add nsw i32 %t20, 1
  store i32 %t21, ptr %v37, align 4
  br label %L9
L9:
  %t22 = load i32, ptr %v38, align 4
  %t23 = sdiv i32 %t22, 10
  store i32 %t23, ptr %v38, align 4
  br label %L7
L10:
  %t24 = load i32, ptr %v35, align 4
  ret i32 %t24
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v40 = alloca [3 x [4 x i8]], align 4
  %v41 = alloca i32, align 4
  %v42 = alloca [16 x i8], align 4
  %v43 = alloca i32, align 4
  %v44 = alloca [24 x i8], align 4
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  %v47 = alloca [2 x [4 x i8]], align 4
  %v48 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 12, i1 false)
  %t0 = call ptr @"??0Obj@@QEAA@H@Z"(ptr %v40, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v40, i64 4
  %t2 = call ptr @"??0Obj@@QEAA@H@Z"(ptr %t1, i32 2)
  %t3 = getelementptr inbounds i8, ptr %v40, i64 8
  %t4 = call ptr @"??0Obj@@QEAA@H@Z"(ptr %t3, i32 3)
  %t5 = getelementptr inbounds i8, ptr %v40, i64 8
  call void @"??1Obj@@QEAA@XZ"(ptr %t5)
  %t6 = getelementptr inbounds i8, ptr %v40, i64 4
  call void @"??1Obj@@QEAA@XZ"(ptr %t6)
  call void @"??1Obj@@QEAA@XZ"(ptr %v40)
  %t7 = load i32, ptr @"?ended@@3HA", align 4
  store i32 %t7, ptr %v41, align 4
  store i32 0, ptr @"?ended@@3HA", align 4
  %t8 = call ptr @"??0Obj@@QEAA@XZ"(ptr %v42)
  %t9 = getelementptr inbounds i8, ptr %v42, i64 4
  %t10 = call ptr @"??0Obj@@QEAA@XZ"(ptr %t9)
  %t11 = getelementptr inbounds i8, ptr %v42, i64 8
  %t12 = call ptr @"??0Obj@@QEAA@XZ"(ptr %t11)
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %v42, i64 %t14
  store i32 5, ptr %t15, align 4
  %t16 = getelementptr inbounds i8, ptr %v42, i64 12
  store i32 2, ptr %t16, align 4
  call void @"??1Holder@@QEAA@XZ"(ptr %v42)
  %t17 = load i32, ptr @"?ended@@3HA", align 4
  store i32 %t17, ptr %v43, align 4
  store i32 0, ptr @"?ended@@3HA", align 4
  %t18 = call ptr @"??0Obj@@QEAA@XZ"(ptr %v44)
  %t19 = getelementptr inbounds i8, ptr %v44, i64 4
  %t20 = call ptr @"??0Obj@@QEAA@XZ"(ptr %t19)
  %t21 = getelementptr inbounds i8, ptr %v44, i64 8
  %t22 = call ptr @"??0Obj@@QEAA@XZ"(ptr %t21)
  %t23 = getelementptr inbounds i8, ptr %v44, i64 12
  %t24 = call ptr @"??0Obj@@QEAA@XZ"(ptr %t23)
  %t25 = getelementptr inbounds i8, ptr %v44, i64 16
  %t26 = call ptr @"??0Obj@@QEAA@XZ"(ptr %t25)
  %t27 = getelementptr inbounds i8, ptr %v44, i64 20
  %t28 = call ptr @"??0Obj@@QEAA@XZ"(ptr %t27)
  store i32 0, ptr %v45, align 4
  br label %L1
L1:
  %t29 = load i32, ptr %v45, align 4
  %t30 = icmp slt i32 %t29, 6
  br i1 %t30, label %L2, label %L4
L2:
  %t31 = load i32, ptr %v45, align 4
  %t32 = add nsw i32 %t31, 1
  %t33 = load i32, ptr %v45, align 4
  %t34 = sext i32 %t33 to i64
  %t35 = mul i64 %t34, 4
  %t36 = getelementptr inbounds i8, ptr %v44, i64 %t35
  store i32 %t32, ptr %t36, align 4
  br label %L3
L3:
  %t37 = load i32, ptr %v45, align 4
  %t38 = add nsw i32 %t37, 1
  store i32 %t38, ptr %v45, align 4
  br label %L1
L4:
  store i64 6, ptr %m0, align 8
  br label %L5
L5:
  %t39 = load i64, ptr %m0, align 8
  %t40 = icmp ne i64 %t39, 0
  br i1 %t40, label %L6, label %L7
L6:
  %t41 = sub i64 %t39, 1
  store i64 %t41, ptr %m0, align 8
  %t42 = mul i64 %t41, 4
  %t43 = getelementptr inbounds i8, ptr %v44, i64 %t42
  call void @"??1Obj@@QEAA@XZ"(ptr %t43)
  br label %L5
L7:
  %t44 = load i32, ptr @"?ended@@3HA", align 4
  store i32 %t44, ptr %v46, align 4
  store i32 0, ptr @"?ended@@3HA", align 4
  %t45 = call ptr @"??0Obj@@QEAA@XZ"(ptr %v47)
  %t46 = getelementptr inbounds i8, ptr %v47, i64 4
  %t47 = call ptr @"??0Obj@@QEAA@XZ"(ptr %t46)
  %t48 = sext i32 0 to i64
  %t49 = mul i64 %t48, 4
  %t50 = getelementptr inbounds i8, ptr %v47, i64 %t49
  store i32 7, ptr %t50, align 4
  %t51 = getelementptr inbounds i8, ptr %v47, i64 4
  call void @"??1Obj@@QEAA@XZ"(ptr %t51)
  call void @"??1Obj@@QEAA@XZ"(ptr %v47)
  %t52 = load i32, ptr @"?ended@@3HA", align 4
  %t53 = mul nsw i32 %t52, 7
  store i32 %t53, ptr %v48, align 4
  store i32 0, ptr @"?ended@@3HA", align 4
  %t54 = load i32, ptr %v41, align 4
  %t55 = load i32, ptr %v43, align 4
  %t56 = mul nsw i32 %t55, 10
  %t57 = add nsw i32 %t54, %t56
  %t58 = load i32, ptr %v46, align 4
  %t59 = srem i32 %t58, 100000
  %t60 = mul nsw i32 %t59, 1000
  %t61 = add nsw i32 %t57, %t60
  %t62 = load i32, ptr %v48, align 4
  %t63 = add nsw i32 %t61, %t62
  %t64 = call i32 @"?lots@@YAHXZ"()
  %t65 = mul nsw i32 %t64, 100000000
  %t66 = add nsw i32 %t63, %t65
  ret i32 %t66
}

define linkonce_odr dso_local ptr @"??0Obj@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Obj@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?sum@Lots@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v31, align 4
  store i32 0, ptr %v32, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v32, align 4
  %t1 = icmp slt i32 %t0, 12
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %v32, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = load i32, ptr %v31, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v31, align 4
  br label %L3
L3:
  %t10 = load i32, ptr %v32, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v32, align 4
  br label %L1
L4:
  %t12 = load i32, ptr %v31, align 4
  ret i32 %t12
}

$"?sum@Lots@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Obj@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Obj@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Obj@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Obj@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Holder@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 1000, %t2
  %t4 = load i32, ptr @"?ended@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  call void @"??1Obj@@QEAA@XZ"(ptr %t7)
  %t8 = getelementptr inbounds i8, ptr %t6, i64 4
  call void @"??1Obj@@QEAA@XZ"(ptr %t8)
  call void @"??1Obj@@QEAA@XZ"(ptr %t6)
  ret void
}

$"??1Holder@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

