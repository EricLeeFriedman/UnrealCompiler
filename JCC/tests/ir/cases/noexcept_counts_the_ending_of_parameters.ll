target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?value@@YAHUD@@@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  call void @"??1D@@QEAA@XZ"(ptr %a0)
  ret i32 0
}

define dso_local i32 @"?refers@@YAHAEBUD@@@Z"(ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  ret i32 0
}

define dso_local i32 @"?holds@@YAHUHolds@@@Z"(i8 %a0) {
L0:
  %v45 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v45, align 1
  ret i32 0
}

define dso_local i32 @"?rows@@YAHAEAY01$$CBUD@@@Z"(ptr %a0) {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  ret i32 0
}

define internal i32 @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  call void @"??1D@@QEAA@XZ"(ptr %a0)
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v50 = alloca [4 x i8], align 4
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca [1 x i8], align 1
  %v53 = alloca [1 x i8], align 1
  %v54 = alloca [1 x i8], align 1
  %v56 = alloca [22 x i8], align 1
  %v57 = alloca i32, align 4
  %v58 = alloca i8, align 1
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr %v50, i32 0)
  %t1 = call ptr @"??0D@@QEAA@H@Z"(ptr %v51, i32 0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v54, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v56, i8 0, i64 22, i1 false)
  %t2 = zext i1 false to i8
  store i8 %t2, ptr %v56, align 1
  %t3 = getelementptr inbounds i8, ptr %v56, i64 1
  %t4 = zext i1 false to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v56, i64 2
  %t6 = zext i1 false to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = getelementptr inbounds i8, ptr %v56, i64 3
  %t8 = zext i1 false to i8
  store i8 %t8, ptr %t7, align 1
  %t9 = getelementptr inbounds i8, ptr %v56, i64 4
  %t10 = zext i1 true to i8
  store i8 %t10, ptr %t9, align 1
  %t11 = getelementptr inbounds i8, ptr %v56, i64 5
  %t12 = zext i1 true to i8
  store i8 %t12, ptr %t11, align 1
  %t13 = getelementptr inbounds i8, ptr %v56, i64 6
  %t14 = zext i1 false to i8
  store i8 %t14, ptr %t13, align 1
  %t15 = getelementptr inbounds i8, ptr %v56, i64 7
  %t16 = zext i1 false to i8
  store i8 %t16, ptr %t15, align 1
  %t17 = getelementptr inbounds i8, ptr %v56, i64 8
  %t18 = zext i1 false to i8
  store i8 %t18, ptr %t17, align 1
  %t19 = getelementptr inbounds i8, ptr %v56, i64 9
  %t20 = zext i1 false to i8
  store i8 %t20, ptr %t19, align 1
  %t21 = getelementptr inbounds i8, ptr %v56, i64 10
  %t22 = zext i1 true to i8
  store i8 %t22, ptr %t21, align 1
  %t23 = getelementptr inbounds i8, ptr %v56, i64 11
  %t24 = zext i1 false to i8
  store i8 %t24, ptr %t23, align 1
  %t25 = getelementptr inbounds i8, ptr %v56, i64 12
  %t26 = zext i1 false to i8
  store i8 %t26, ptr %t25, align 1
  %t27 = getelementptr inbounds i8, ptr %v56, i64 13
  %t28 = zext i1 false to i8
  store i8 %t28, ptr %t27, align 1
  %t29 = getelementptr inbounds i8, ptr %v56, i64 14
  %t30 = zext i1 false to i8
  store i8 %t30, ptr %t29, align 1
  %t31 = getelementptr inbounds i8, ptr %v56, i64 15
  %t32 = zext i1 false to i8
  store i8 %t32, ptr %t31, align 1
  %t33 = getelementptr inbounds i8, ptr %v56, i64 16
  %t34 = zext i1 false to i8
  store i8 %t34, ptr %t33, align 1
  %t35 = getelementptr inbounds i8, ptr %v56, i64 17
  %t36 = zext i1 true to i8
  store i8 %t36, ptr %t35, align 1
  %t37 = getelementptr inbounds i8, ptr %v56, i64 18
  %t38 = zext i1 false to i8
  store i8 %t38, ptr %t37, align 1
  %t39 = getelementptr inbounds i8, ptr %v56, i64 19
  %t40 = zext i1 true to i8
  store i8 %t40, ptr %t39, align 1
  %t41 = getelementptr inbounds i8, ptr %v56, i64 20
  %t42 = zext i1 false to i8
  store i8 %t42, ptr %t41, align 1
  %t43 = getelementptr inbounds i8, ptr %v56, i64 21
  %t44 = zext i1 false to i8
  store i8 %t44, ptr %t43, align 1
  store i32 0, ptr %v57, align 4
  store ptr %v56, ptr %m1, align 8
  %t45 = getelementptr inbounds i8, ptr %v56, i64 22
  store ptr %t45, ptr %m2, align 8
  br label %L1
L1:
  %t46 = load ptr, ptr %m1, align 8
  %t47 = load ptr, ptr %m2, align 8
  %t48 = icmp ne ptr %t46, %t47
  br i1 %t48, label %L2, label %L4
L2:
  %t49 = load ptr, ptr %m1, align 8
  %t50 = load i8, ptr %t49, align 1
  %t51 = trunc i8 %t50 to i1
  %t52 = zext i1 %t51 to i8
  store i8 %t52, ptr %v58, align 1
  %t53 = load i32, ptr %v57, align 4
  %t54 = mul nsw i32 %t53, 2
  %t55 = load i8, ptr %v58, align 1
  %t56 = trunc i8 %t55 to i1
  %t57 = zext i1 %t56 to i32
  %t58 = add nsw i32 %t54, %t57
  %t59 = srem i32 %t58, 1000003
  store i32 %t59, ptr %v57, align 4
  br label %L3
L3:
  %t60 = load ptr, ptr %m1, align 8
  %t61 = getelementptr inbounds i8, ptr %t60, i64 1
  store ptr %t61, ptr %m1, align 8
  br label %L1
L4:
  %t62 = load i32, ptr %v57, align 4
  call void @"??1D@@QEAA@XZ"(ptr %v51)
  call void @"??1D@@QEAA@XZ"(ptr %v50)
  ret i32 %t62
}

define linkonce_odr dso_local void @"??1D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0D@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

