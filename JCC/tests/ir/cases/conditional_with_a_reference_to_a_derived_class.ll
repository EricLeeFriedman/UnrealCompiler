target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0B@@QEAA@H@Z"(ptr @"?near_one@@3UB@@A", i32 7)
  ret void
}

@"?near_one@@3UB@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0Far@@QEAA@H@Z"(ptr @"?far_one@@3UFar@@A", i32 9, i32 1)
  ret void
}

@"?far_one@@3UFar@@A" = dso_local global [24 x i8] zeroinitializer, align 8

define dso_local i32 @"?written@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v46 = alloca i8, align 1
  %v48 = alloca [4 x i8], align 4
  %v49 = alloca [1 x i8], align 1
  %v50 = alloca i32, align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v46, align 1
  %t1 = call ptr @"??0A@@QEAA@H@Z"(ptr %v48, i32 1)
  %t2 = load i8, ptr %v46, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  %t4 = call ptr @"??BToNear@@QEBAAEAUB@@XZ"(ptr %v49)
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  br label %L3
L3:
  %t6 = phi ptr [ %v48, %L1 ], [ %t5, %L2 ]
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 5
  store i32 %t8, ptr %t6, align 4
  %t9 = load i8, ptr %v46, align 1
  %t10 = trunc i8 %t9 to i1
  br i1 %t10, label %L4, label %L5
L4:
  %t11 = call ptr @"??BToNear@@QEBAAEAUB@@XZ"(ptr %v49)
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  br label %L6
L5:
  br label %L6
L6:
  %t13 = phi ptr [ %t12, %L4 ], [ %v48, %L5 ]
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t14, 40
  store i32 %t15, ptr %t13, align 4
  %t16 = getelementptr inbounds i8, ptr @"?near_one@@3UB@@A", i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = load i32, ptr %v48, align 4
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %v50, align 4
  %t21 = getelementptr inbounds i8, ptr @"?near_one@@3UB@@A", i64 4
  store i32 7, ptr %t21, align 4
  %t22 = load i32, ptr %v50, align 4
  ret i32 %t22
}

define dso_local i32 @"?places@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %v51 = alloca i8, align 1
  %v53 = alloca [4 x i8], align 4
  %v54 = alloca [4 x i8], align 4
  %v55 = alloca [1 x i8], align 1
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v51, align 1
  %t1 = call ptr @"??0A@@QEAA@H@Z"(ptr %v53, i32 1)
  %t2 = call ptr @"??0A@@QEAA@H@Z"(ptr %v54, i32 1)
  %t3 = load i8, ptr %v51, align 1
  %t4 = trunc i8 %t3 to i1
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  %t5 = call ptr @"??BToFar@@QEBAAEAUFar@@XZ"(ptr %v55)
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = getelementptr inbounds i8, ptr %t6, i64 %t10
  br label %L3
L3:
  %t12 = phi ptr [ %v53, %L1 ], [ %t11, %L2 ]
  store ptr %t12, ptr %v56, align 8
  %t13 = load i8, ptr %v51, align 1
  %t14 = trunc i8 %t13 to i1
  br i1 %t14, label %L4, label %L5
L4:
  br label %L6
L5:
  %t15 = call ptr @"??BToConst@@QEBAAEBUB@@XZ"(ptr %m0)
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  br label %L6
L6:
  %t17 = phi ptr [ %v54, %L4 ], [ %t16, %L5 ]
  store ptr %t17, ptr %v57, align 8
  %t18 = load i8, ptr %v51, align 1
  %t19 = trunc i8 %t18 to i1
  br i1 %t19, label %L7, label %L8
L7:
  br label %L9
L8:
  %t20 = call ptr @"??BToMoved@@QEBA$$QEAUB@@XZ"(ptr %m1)
  %t21 = getelementptr inbounds i8, ptr %t20, i64 4
  br label %L9
L9:
  %t22 = phi ptr [ %v54, %L7 ], [ %t21, %L8 ]
  store ptr %t22, ptr %v58, align 8
  %t23 = load ptr, ptr %v56, align 8
  store ptr null, ptr %m2, align 8
  %t24 = icmp eq ptr @"?far_one@@3UFar@@A", null
  br i1 %t24, label %L11, label %L10
L10:
  %t25 = getelementptr inbounds i8, ptr @"?far_one@@3UFar@@A", i64 8
  %t26 = load ptr, ptr %t25, align 8
  %t27 = getelementptr inbounds i8, ptr %t26, i64 4
  %t28 = load i32, ptr %t27, align 4
  %t29 = sext i32 %t28 to i64
  %t30 = getelementptr inbounds i8, ptr %t25, i64 %t29
  store ptr %t30, ptr %m2, align 8
  br label %L11
L11:
  %t31 = load ptr, ptr %m2, align 8
  %t32 = icmp eq ptr %t23, %t31
  %t33 = load ptr, ptr %v57, align 8
  %t34 = icmp eq ptr @"?near_one@@3UB@@A", null
  %t35 = getelementptr inbounds i8, ptr @"?near_one@@3UB@@A", i64 4
  %t36 = select i1 %t34, ptr null, ptr %t35
  %t37 = icmp eq ptr %t33, %t36
  %t38 = zext i1 %t37 to i32
  %t39 = mul nsw i32 2, %t38
  %t40 = zext i1 %t32 to i32
  %t41 = add nsw i32 %t40, %t39
  %t42 = load ptr, ptr %v58, align 8
  %t43 = icmp eq ptr @"?near_one@@3UB@@A", null
  %t44 = getelementptr inbounds i8, ptr @"?near_one@@3UB@@A", i64 4
  %t45 = select i1 %t43, ptr null, ptr %t44
  %t46 = icmp eq ptr %t42, %t45
  %t47 = zext i1 %t46 to i32
  %t48 = mul nsw i32 4, %t47
  %t49 = add nsw i32 %t41, %t48
  %t50 = load i8, ptr %v51, align 1
  %t51 = trunc i8 %t50 to i1
  br i1 %t51, label %L12, label %L13
L12:
  br label %L14
L13:
  %t52 = call ptr @"??BToNear@@QEBAAEAUB@@XZ"(ptr %m3)
  %t53 = getelementptr inbounds i8, ptr %t52, i64 4
  br label %L14
L14:
  %t54 = phi ptr [ %v53, %L12 ], [ %t53, %L13 ]
  %t55 = icmp eq ptr @"?near_one@@3UB@@A", null
  %t56 = getelementptr inbounds i8, ptr @"?near_one@@3UB@@A", i64 4
  %t57 = select i1 %t55, ptr null, ptr %t56
  %t58 = icmp eq ptr %t54, %t57
  %t59 = zext i1 %t58 to i32
  %t60 = mul nsw i32 8, %t59
  %t61 = add nsw i32 %t49, %t60
  ret i32 %t61
}

define dso_local i32 @"?copied@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [8 x i8], align 4
  %v59 = alloca i8, align 1
  %v61 = alloca [4 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v59, align 1
  %t1 = call ptr @"??0A@@QEAA@H@Z"(ptr %v61, i32 1)
  %t2 = load i8, ptr %v59, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  %t4 = call ptr @"??BToMoved@@QEBA$$QEAUB@@XZ"(ptr %m0)
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  br label %L3
L3:
  %t6 = phi ptr [ %v61, %L1 ], [ %t5, %L2 ]
  %t7 = load i32, ptr %t6, align 4
  %t8 = load i8, ptr %v59, align 1
  %t9 = trunc i8 %t8 to i1
  br i1 %t9, label %L4, label %L5
L4:
  %t10 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v61)
  br label %L6
L5:
  %t11 = call ptr @"??BToConst@@QEBAAEBUB@@XZ"(ptr %m2)
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %m1, ptr %t12)
  br label %L6
L6:
  %t14 = load i32, ptr %m1, align 4
  %t15 = mul nsw i32 1000, %t14
  %t16 = add nsw i32 %t7, %t15
  %t17 = load i8, ptr %v59, align 1
  %t18 = trunc i8 %t17 to i1
  br i1 %t18, label %L7, label %L8
L7:
  %t19 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %m3, ptr %v61)
  br label %L9
L8:
  call void @"??BToValue@@QEBA?AUB@@XZ"(ptr %m4, ptr sret([8 x i8]) align 4 %m5)
  %t20 = getelementptr inbounds i8, ptr %m5, i64 4
  %t21 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %m3, ptr %t20)
  br label %L9
L9:
  %t22 = load i32, ptr %m3, align 4
  %t23 = mul nsw i32 1000000, %t22
  %t24 = add nsw i32 %t16, %t23
  ret i32 %t24
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?written@@YAH_N@Z"(i1 zeroext false)
  %t1 = icmp ne i32 %t0, 1241
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = call i32 @"?written@@YAH_N@Z"(i1 zeroext true)
  %t3 = icmp ne i32 %t2, 4706
  br i1 %t3, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t4 = call i32 @"?places@@YAH_N@Z"(i1 zeroext false)
  %t5 = icmp ne i32 %t4, 15
  br i1 %t5, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t6 = call i32 @"?places@@YAH_N@Z"(i1 zeroext true)
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t8 = call i32 @"?copied@@YAH_N@Z"(i1 zeroext false)
  %t9 = icmp ne i32 %t8, 120107007
  br i1 %t9, label %L9, label %L10
L9:
  ret i32 5
L10:
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0B@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %v23, align 4
  %t3 = call ptr @"??0A@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0B@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Far@@QEAA@H@Z"(ptr %this, i32 %a0, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8Far@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 16
  %t4 = load i32, ptr %v27, align 4
  %t5 = call ptr @"??0A@@QEAA@H@Z"(ptr %t3, i32 %t4)
  br label %L2
L2:
  store i32 3, ptr %t0, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Far@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0A@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??BToNear@@QEBAAEAUB@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?near_one@@3UB@@A"
}

$"??BToNear@@QEBAAEAUB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BToFar@@QEBAAEAUFar@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?far_one@@3UFar@@A"
}

$"??BToFar@@QEBAAEAUFar@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BToConst@@QEBAAEBUB@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?near_one@@3UB@@A"
}

$"??BToConst@@QEBAAEBUB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BToMoved@@QEBA$$QEAUB@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?near_one@@3UB@@A"
}

$"??BToMoved@@QEBA$$QEAUB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0A@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??BToValue@@QEBA?AUB@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0B@@QEAA@H@Z"(ptr %ret, i32 20)
  ret void
}

$"??BToValue@@QEBA?AUB@@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

$"??_8Far@@7B@" = comdat any

@"??_8Far@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 8], comdat, align 4

