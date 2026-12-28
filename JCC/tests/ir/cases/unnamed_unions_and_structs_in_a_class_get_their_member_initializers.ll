target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = sext i32 7 to i64
  store i64 %t0, ptr @"?g@@3UV@@A", align 8
  ret void
}

@"?g@@3UV@@A" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local void @"??1V3@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v56 = alloca [8 x i8], align 8
  %v57 = alloca [8 x i8], align 8
  %v58 = alloca [8 x i8], align 8
  %v59 = alloca [24 x i8], align 8
  %v60 = alloca [12 x i8], align 4
  %v61 = alloca [12 x i8], align 4
  %v62 = alloca i32, align 4
  %t0 = sext i32 7 to i64
  store i64 %t0, ptr %v56, align 8
  %t1 = sext i32 7 to i64
  store i64 %t1, ptr %v57, align 8
  %t2 = sext i32 7 to i64
  store i64 %t2, ptr %v58, align 8
  %t3 = call ptr @"??0V4@@QEAA@XZ"(ptr %v59)
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 12, i1 false)
  store i32 4294967295, ptr %v60, align 4
  %t4 = getelementptr inbounds i8, ptr %v60, i64 4
  store i32 4294967295, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v60, i64 8
  store i32 4294967295, ptr %t5, align 4
  %t6 = call ptr @"??0FIndex3i@@QEAA@HHH@Z"(ptr %v61, i32 1, i32 2, i32 3)
  %t7 = load i64, ptr %v56, align 8
  %t8 = trunc i64 %t7 to i32
  %t9 = load i64, ptr %v57, align 8
  %t10 = trunc i64 %t9 to i32
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t8, %t11
  %t13 = load i64, ptr %v58, align 8
  %t14 = trunc i64 %t13 to i32
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t12, %t15
  %t17 = getelementptr inbounds i8, ptr %v59, i64 8
  %t18 = load i64, ptr %t17, align 8
  %t19 = trunc i64 %t18 to i32
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t16, %t20
  %t22 = getelementptr inbounds i8, ptr %v59, i64 16
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 %t23, 10000
  %t25 = add nsw i32 %t21, %t24
  %t26 = load i64, ptr @"?g@@3UV@@A", align 8
  %t27 = trunc i64 %t26 to i32
  %t28 = mul nsw i32 %t27, 100000
  %t29 = add nsw i32 %t25, %t28
  store i32 %t29, ptr %v62, align 4
  %t30 = load i32, ptr %v62, align 4
  %t31 = load i32, ptr %v60, align 4
  %t32 = getelementptr inbounds i8, ptr %v60, i64 4
  %t33 = load i32, ptr %t32, align 4
  %t34 = add nsw i32 %t31, %t33
  %t35 = getelementptr inbounds i8, ptr %v60, i64 8
  %t36 = load i32, ptr %t35, align 4
  %t37 = add nsw i32 %t34, %t36
  %t38 = sub nsw i32 0, 3
  %t39 = icmp eq i32 %t37, %t38
  %t40 = zext i1 %t39 to i32
  %t41 = mul nsw i32 %t40, 1000000
  %t42 = add nsw i32 %t30, %t41
  %t43 = load i32, ptr %v61, align 4
  %t44 = getelementptr inbounds i8, ptr %v61, i64 4
  %t45 = load i32, ptr %t44, align 4
  %t46 = add nsw i32 %t43, %t45
  %t47 = getelementptr inbounds i8, ptr %v61, i64 8
  %t48 = load i32, ptr %t47, align 4
  %t49 = add nsw i32 %t46, %t48
  %t50 = icmp eq i32 %t49, 6
  %t51 = zext i1 %t50 to i32
  %t52 = mul nsw i32 %t51, 2000000
  %t53 = add nsw i32 %t42, %t52
  call void @"??1V3@@QEAA@XZ"(ptr %v58)
  ret i32 %t53
}

define linkonce_odr dso_local ptr @"??0V4@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = sext i32 7 to i64
  store i64 %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 16
  store i32 3, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0V4@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0FIndex3i@@QEAA@HHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca i32, align 4
  %v51 = alloca i32, align 4
  %v52 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v50, align 4
  store i32 %a1, ptr %v51, align 4
  store i32 %a2, ptr %v52, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %v50, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  %t6 = load i32, ptr %v51, align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %t3, i64 8
  %t8 = load i32, ptr %v52, align 4
  store i32 %t8, ptr %t7, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0FIndex3i@@QEAA@HHH@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

