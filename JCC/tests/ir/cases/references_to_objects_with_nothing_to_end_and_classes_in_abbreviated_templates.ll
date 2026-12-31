target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?live@@3HA" = internal global i32 0, align 4

@"?log@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?plain@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [8 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %m1, i32 5)
  %t1 = load i32, ptr %m1, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 1, ptr %t2, align 4
  store ptr %m0, ptr %v45, align 8
  call void @"??1Counted@@QEAA@XZ"(ptr %m1)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 1, ptr %m2, align 4
  %t3 = getelementptr inbounds i8, ptr %m2, i64 4
  %t4 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %m3, i32 6)
  %t5 = load i32, ptr %m3, align 4
  store i32 %t5, ptr %t3, align 4
  store ptr %m2, ptr %v46, align 8
  call void @"??1Counted@@QEAA@XZ"(ptr %m3)
  %t6 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %m4, i32 7)
  %t7 = call i64 @"?make@@YA?AUPair@@AEBUCounted@@@Z"(ptr %m4)
  store i64 %t7, ptr %m5, align 4
  store ptr %m5, ptr %v47, align 8
  call void @"??1Counted@@QEAA@XZ"(ptr %m4)
  call void @llvm.memset.p0.i64(ptr align 4 %m6, i8 0, i64 8, i1 false)
  %t8 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %m7, i32 8)
  %t9 = load i32, ptr %m7, align 4
  store i32 %t9, ptr %m6, align 4
  %t10 = getelementptr inbounds i8, ptr %m6, i64 4
  store i32 9, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %m6, i64 4
  store ptr %t11, ptr %v48, align 8
  call void @"??1Counted@@QEAA@XZ"(ptr %m7)
  %t12 = load ptr, ptr %v45, align 8
  %t13 = call i32 @"?get@Pair@@QEBAHXZ"(ptr %t12)
  %t14 = load ptr, ptr %v46, align 8
  %t15 = call i32 @"?get@Pair@@QEBAHXZ"(ptr %t14)
  %t16 = add nsw i32 %t13, %t15
  %t17 = load ptr, ptr %v47, align 8
  %t18 = call i32 @"?get@Pair@@QEBAHXZ"(ptr %t17)
  %t19 = add nsw i32 %t16, %t18
  %t20 = load ptr, ptr %v48, align 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t19, %t21
  ret i32 %t22
}

define dso_local i32 @"?members@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %v50 = alloca [16 x i8], align 8
  %v51 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v50, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %m1, i32 1)
  %t1 = load i32, ptr %m1, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t2, align 4
  store ptr %m0, ptr %v50, align 8
  %t3 = getelementptr inbounds i8, ptr %v50, i64 8
  %t4 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %m2, i32 3)
  %t5 = load i32, ptr %m2, align 4
  store i32 %t5, ptr %t3, align 4
  call void @"??1Counted@@QEAA@XZ"(ptr %m2)
  call void @"??1Counted@@QEAA@XZ"(ptr %m1)
  call void @llvm.memset.p0.i64(ptr align 8 %m3, i8 0, i64 16, i1 false)
  %t6 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %m4, i32 4)
  %t7 = load i32, ptr %m4, align 4
  store i32 %t7, ptr %m3, align 4
  %t8 = getelementptr inbounds i8, ptr %m3, i64 8
  %t9 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %m5, i32 5)
  store ptr %m5, ptr %t8, align 8
  store ptr %m3, ptr %v51, align 8
  call void @"??1Counted@@QEAA@XZ"(ptr %m4)
  %t10 = load ptr, ptr %v50, align 8
  %t11 = call i32 @"?get@Pair@@QEBAHXZ"(ptr %t10)
  %t12 = getelementptr inbounds i8, ptr %v50, i64 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  %t15 = load ptr, ptr %v51, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t14, %t16
  %t18 = load ptr, ptr %v51, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 8
  %t20 = load ptr, ptr %t19, align 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t17, %t21
  %t23 = load i32, ptr @"?live@@3HA", align 4
  %t24 = mul nsw i32 %t23, 1000
  %t25 = add nsw i32 %t22, %t24
  call void @"??1Counted@@QEAA@XZ"(ptr %m5)
  ret i32 %t25
}

define dso_local i32 @"?arms@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  store i8 0, ptr %m1, align 1
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  store i8 0, ptr %m3, align 1
  %m4 = alloca [1 x i8], align 1
  store i8 0, ptr %m4, align 1
  %m5 = alloca [1 x i8], align 1
  store i8 0, ptr %m5, align 1
  %m6 = alloca [1 x i8], align 1
  store i8 0, ptr %m6, align 1
  %m7 = alloca [1 x i8], align 1
  store i8 0, ptr %m7, align 1
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  %v55 = alloca ptr, align 8
  store i32 0, ptr %v53, align 4
  store i32 0, ptr %v54, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v54, align 4
  %t1 = icmp slt i32 %t0, 4
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v54, align 4
  %t3 = and i32 %t2, 1
  %t4 = icmp ne i32 %t3, 0
  br i1 %t4, label %L5, label %L6
L5:
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t5 = load i32, ptr %v54, align 4
  %t6 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %m0, i32 %t5)
  %t7 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 1, ptr %t7, align 4
  store i8 1, ptr %m1, align 1
  br label %L7
L6:
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 1, ptr %m2, align 4
  %t8 = getelementptr inbounds i8, ptr %m2, i64 4
  %t9 = load i32, ptr %v54, align 4
  %t10 = add nsw i32 %t9, 10
  %t11 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %t8, i32 %t10)
  store i8 1, ptr %m3, align 1
  %t12 = getelementptr inbounds i8, ptr %m2, i64 4
  br label %L7
L7:
  %t13 = phi ptr [ %m0, %L5 ], [ %t12, %L6 ]
  store ptr %t13, ptr %v55, align 8
  %t16 = ptrtoint ptr %t13 to i64
  %t17 = ptrtoint ptr %m0 to i64
  %t14 = sub i64 %t16, %t17
  %t15 = icmp ult i64 %t14, 8
  %t19 = load i8, ptr %m1, align 1
  %t18 = icmp ne i8 %t19, 0
  store i8 0, ptr %m1, align 1
  %t20 = and i1 %t18, %t15
  %t21 = xor i1 %t15, true
  %t22 = and i1 %t18, %t21
  %t23 = zext i1 %t20 to i8
  %t24 = zext i1 %t22 to i8
  store i8 %t23, ptr %m4, align 1
  store i8 %t24, ptr %m5, align 1
  %t27 = ptrtoint ptr %t13 to i64
  %t28 = ptrtoint ptr %m2 to i64
  %t25 = sub i64 %t27, %t28
  %t26 = icmp ult i64 %t25, 8
  %t30 = load i8, ptr %m3, align 1
  %t29 = icmp ne i8 %t30, 0
  store i8 0, ptr %m3, align 1
  %t31 = and i1 %t29, %t26
  %t32 = xor i1 %t26, true
  %t33 = and i1 %t29, %t32
  %t34 = zext i1 %t31 to i8
  %t35 = zext i1 %t33 to i8
  store i8 %t34, ptr %m6, align 1
  store i8 %t35, ptr %m7, align 1
  %t36 = load i8, ptr %m7, align 1
  %t37 = icmp ne i8 %t36, 0
  br i1 %t37, label %L8, label %L9
L8:
  %t38 = getelementptr inbounds i8, ptr %m2, i64 4
  call void @"??1Counted@@QEAA@XZ"(ptr %t38)
  store i8 0, ptr %m7, align 1
  br label %L9
L9:
  %t39 = load i8, ptr %m5, align 1
  %t40 = icmp ne i8 %t39, 0
  br i1 %t40, label %L10, label %L11
L10:
  call void @"??1Counted@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m5, align 1
  br label %L11
L11:
  %t41 = load i32, ptr %v53, align 4
  %t42 = mul nsw i32 %t41, 5
  %t43 = load ptr, ptr %v55, align 8
  %t44 = load i32, ptr %t43, align 4
  %t45 = add nsw i32 %t42, %t44
  %t46 = load i32, ptr @"?live@@3HA", align 4
  %t47 = mul nsw i32 %t46, 100
  %t48 = add nsw i32 %t45, %t47
  store i32 %t48, ptr %v53, align 4
  %t49 = load i8, ptr %m6, align 1
  %t50 = icmp ne i8 %t49, 0
  br i1 %t50, label %L12, label %L13
L12:
  %t51 = getelementptr inbounds i8, ptr %m2, i64 4
  call void @"??1Counted@@QEAA@XZ"(ptr %t51)
  store i8 0, ptr %m6, align 1
  br label %L13
L13:
  %t52 = load i8, ptr %m4, align 1
  %t53 = icmp ne i8 %t52, 0
  br i1 %t53, label %L14, label %L15
L14:
  call void @"??1Counted@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m4, align 1
  br label %L15
L15:
  br label %L3
L3:
  %t54 = load i32, ptr %v54, align 4
  %t55 = add nsw i32 %t54, 1
  store i32 %t55, ptr %v54, align 4
  br label %L1
L4:
  %t56 = load i32, ptr %v53, align 4
  %t57 = load i32, ptr @"?live@@3HA", align 4
  %t58 = add nsw i32 %t56, %t57
  ret i32 %t58
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v75 = alloca i32, align 4
  %t0 = call i32 @"?plain@@YAHXZ"()
  %t1 = call i32 @"?members@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?arms@@YAHXZ"()
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr @"?log@@3HA", align 4
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v75, align 4
  %t8 = load i32, ptr %v75, align 4
  %t9 = mul nsw i32 %t8, 7
  %t10 = call i32 @"??$abbreviated@HD@@YAHHD@Z"(i32 1, i8 97)
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"??$abbreviated@HD@@YAHHD@Z"(i32 2, i8 97)
  %t13 = mul nsw i32 %t12, 3
  %t14 = add nsw i32 %t11, %t13
  %t15 = call i32 @"??$abbreviated@D_J@@YAHD_J@Z"(i8 98, i64 4)
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v75, align 4
  %t17 = load i32, ptr %v75, align 4
  %t18 = load i32, ptr @"?live@@3HA", align 4
  %t19 = mul nsw i32 %t18, 1000003
  %t20 = add nsw i32 %t17, %t19
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?live@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?live@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Counted@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?live@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?live@@3HA", align 4
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = mul nsw i32 %t2, 3
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr @"?log@@3HA", align 4
  br label %L1
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Counted@@QEAA@XZ" = comdat any

define internal i64 @"?make@@YA?AUPair@@AEBUCounted@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = load i64, ptr %m0, align 4
  ret i64 %t3
}

define linkonce_odr dso_local i32 @"?get@Pair@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?live@@3HA", align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"?get@Pair@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$abbreviated@HD@@YAHHD@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %v56 = alloca i32, align 4
  %v57 = alloca i8, align 1
  %v72 = alloca [16 x i8], align 8
  %v73 = alloca ptr, align 8
  store i32 %a0, ptr %v56, align 4
  store i8 %a1, ptr %v57, align 1
  store ptr @"??_7Local@?1???$abbreviated@HD@@YAHHD@Z@6B@", ptr %v72, align 8
  store ptr @"??_7Derived@?1???$abbreviated@HD@@YAHHD@Z@6B@", ptr %v72, align 8
  %t0 = load i32, ptr %v56, align 4
  %t1 = getelementptr inbounds i8, ptr %v72, i64 8
  store i32 %t0, ptr %t1, align 4
  store ptr %v72, ptr %v73, align 8
  %t2 = load ptr, ptr %v73, align 8
  %t3 = call i32 @"?times@Local@?1???$abbreviated@HD@@YAHHD@Z@QEBAHH@Z"(ptr %t2, i32 3)
  %t4 = load ptr, ptr %v73, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds ptr, ptr %t5, i64 0
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call i32 %t7(ptr %t4)
  %t9 = add nsw i32 %t3, %t8
  ret i32 %t9
}

$"??$abbreviated@HD@@YAHHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$abbreviated@D_J@@YAHD_J@Z"(i8 %a0, i64 %a1) comdat {
L0:
  %v56 = alloca i8, align 1
  %v57 = alloca i64, align 8
  %v72 = alloca [16 x i8], align 8
  %v73 = alloca ptr, align 8
  store i8 %a0, ptr %v56, align 1
  store i64 %a1, ptr %v57, align 8
  store ptr @"??_7Local@?1???$abbreviated@D_J@@YAHD_J@Z@6B@", ptr %v72, align 8
  store ptr @"??_7Derived@?1???$abbreviated@D_J@@YAHD_J@Z@6B@", ptr %v72, align 8
  %t0 = load i8, ptr %v56, align 1
  %t1 = getelementptr inbounds i8, ptr %v72, i64 8
  store i8 %t0, ptr %t1, align 1
  store ptr %v72, ptr %v73, align 8
  %t2 = load ptr, ptr %v73, align 8
  %t3 = call i32 @"?times@Local@?1???$abbreviated@D_J@@YAHD_J@Z@QEBAHH@Z"(ptr %t2, i32 3)
  %t4 = load ptr, ptr %v73, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds ptr, ptr %t5, i64 0
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call i32 %t7(ptr %t4)
  %t9 = add nsw i32 %t3, %t8
  ret i32 %t9
}

$"??$abbreviated@D_J@@YAHD_J@Z" = comdat any

define linkonce_odr dso_local i32 @"?times@Local@?1???$abbreviated@HD@@YAHHD@Z@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v65, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v65, align 4
  %t4 = mul nsw i32 %t2, %t3
  %t5 = trunc i64 1 to i32
  %t6 = add nsw i32 %t4, %t5
  %t7 = load i32, ptr @"?calls@?1??times@Local@?1???$abbreviated@HD@@YAHHD@Z@QEBAHH@Z@4HA", align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr @"?calls@?1??times@Local@?1???$abbreviated@HD@@YAHHD@Z@QEBAHH@Z@4HA", align 4
  %t9 = load i32, ptr @"?calls@?1??times@Local@?1???$abbreviated@HD@@YAHHD@Z@QEBAHH@Z@4HA", align 4
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

$"?times@Local@?1???$abbreviated@HD@@YAHHD@Z@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?times@Local@?1???$abbreviated@D_J@@YAHD_J@Z@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v65, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = sext i8 %t2 to i32
  %t4 = load i32, ptr %v65, align 4
  %t5 = mul nsw i32 %t3, %t4
  %t6 = trunc i64 8 to i32
  %t7 = add nsw i32 %t5, %t6
  %t8 = load i32, ptr @"?calls@?1??times@Local@?1???$abbreviated@D_J@@YAHD_J@Z@QEBAHH@Z@4HA", align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr @"?calls@?1??times@Local@?1???$abbreviated@D_J@@YAHD_J@Z@QEBAHH@Z@4HA", align 4
  %t10 = load i32, ptr @"?calls@?1??times@Local@?1???$abbreviated@D_J@@YAHD_J@Z@QEBAHH@Z@4HA", align 4
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

$"?times@Local@?1???$abbreviated@D_J@@YAHD_J@Z@QEBAHH@Z" = comdat any

@"??_7Local@?1???$abbreviated@HD@@YAHHD@Z@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?kind@Local@?1???$abbreviated@HD@@YAHHD@Z@UEAAHXZ"], comdat, align 8

$"??_7Local@?1???$abbreviated@HD@@YAHHD@Z@6B@" = comdat any

@"??_7Derived@?1???$abbreviated@HD@@YAHHD@Z@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?kind@Derived@?1???$abbreviated@HD@@YAHHD@Z@UEAAHXZ"], comdat, align 8

$"??_7Derived@?1???$abbreviated@HD@@YAHHD@Z@6B@" = comdat any

@"??_7Local@?1???$abbreviated@D_J@@YAHD_J@Z@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?kind@Local@?1???$abbreviated@D_J@@YAHD_J@Z@UEAAHXZ"], comdat, align 8

$"??_7Local@?1???$abbreviated@D_J@@YAHD_J@Z@6B@" = comdat any

@"??_7Derived@?1???$abbreviated@D_J@@YAHD_J@Z@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?kind@Derived@?1???$abbreviated@D_J@@YAHD_J@Z@UEAAHXZ"], comdat, align 8

$"??_7Derived@?1???$abbreviated@D_J@@YAHD_J@Z@6B@" = comdat any

define linkonce_odr dso_local i32 @"?kind@Local@?1???$abbreviated@HD@@YAHHD@Z@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"?kind@Local@?1???$abbreviated@HD@@YAHHD@Z@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?kind@Derived@?1???$abbreviated@HD@@YAHHD@Z@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 6
}

$"?kind@Derived@?1???$abbreviated@HD@@YAHHD@Z@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?kind@Local@?1???$abbreviated@D_J@@YAHD_J@Z@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"?kind@Local@?1???$abbreviated@D_J@@YAHD_J@Z@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?kind@Derived@?1???$abbreviated@D_J@@YAHD_J@Z@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 6
}

$"?kind@Derived@?1???$abbreviated@D_J@@YAHD_J@Z@UEAAHXZ" = comdat any

$"?calls@?1??times@Local@?1???$abbreviated@HD@@YAHHD@Z@QEBAHH@Z@4HA" = comdat any

@"?calls@?1??times@Local@?1???$abbreviated@HD@@YAHHD@Z@QEBAHH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?calls@?1??times@Local@?1???$abbreviated@D_J@@YAHD_J@Z@QEBAHH@Z@4HA" = comdat any

@"?calls@?1??times@Local@?1???$abbreviated@D_J@@YAHD_J@Z@QEBAHH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

