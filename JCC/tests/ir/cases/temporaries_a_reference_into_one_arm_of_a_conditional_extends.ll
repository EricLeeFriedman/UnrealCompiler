target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?c@S@@2HA" = dso_local global i32 0, align 4

define dso_local i32 @"?foo@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [3 x i8], align 1
  %m1 = alloca [2 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  store i8 0, ptr %m2, align 1
  %m3 = alloca [4 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  store i8 0, ptr %m4, align 1
  %m5 = alloca [1 x i8], align 1
  store i8 0, ptr %m5, align 1
  %m6 = alloca [1 x i8], align 1
  store i8 0, ptr %m6, align 1
  %m7 = alloca [1 x i8], align 1
  store i8 0, ptr %m7, align 1
  %m8 = alloca [1 x i8], align 1
  store i8 0, ptr %m8, align 1
  %m9 = alloca [1 x i8], align 1
  store i8 0, ptr %m9, align 1
  %m10 = alloca [1 x i8], align 1
  store i8 0, ptr %m10, align 1
  %v23 = alloca i32, align 4
  %v25 = alloca ptr, align 8
  store i32 %a0, ptr %v23, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 3, i1 false)
  %t0 = call ptr @"??0S@@QEAA@_N@Z"(ptr %m0, i1 zeroext false)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 1
  %t2 = call ptr @"??0S@@QEAA@_N@Z"(ptr %t1, i1 zeroext true)
  %t3 = getelementptr inbounds i8, ptr %m0, i64 2
  %t4 = call ptr @"??0S@@QEAA@_N@Z"(ptr %t3, i1 zeroext false)
  %t5 = load i32, ptr %v23, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %m0, i64 %t6
  %t8 = load i8, ptr %t7, align 1
  %t9 = trunc i8 %t8 to i1
  br i1 %t9, label %L1, label %L2
L1:
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 2, i1 false)
  %t10 = call ptr @"??0S@@QEAA@_N@Z"(ptr %m1, i1 zeroext true)
  %t11 = getelementptr inbounds i8, ptr %m1, i64 1
  %t12 = call ptr @"??0S@@QEAA@_N@Z"(ptr %t11, i1 zeroext false)
  store i8 1, ptr %m2, align 1
  %t13 = load i32, ptr %v23, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = getelementptr inbounds i8, ptr %m1, i64 %t14
  br label %L3
L2:
  call void @llvm.memset.p0.i64(ptr align 1 %m3, i8 0, i64 4, i1 false)
  %t16 = call ptr @"??0S@@QEAA@_N@Z"(ptr %m3, i1 zeroext true)
  %t17 = getelementptr inbounds i8, ptr %m3, i64 1
  %t18 = call ptr @"??0S@@QEAA@_N@Z"(ptr %t17, i1 zeroext false)
  %t19 = getelementptr inbounds i8, ptr %m3, i64 2
  %t20 = call ptr @"??0S@@QEAA@_N@Z"(ptr %t19, i1 zeroext true)
  %t21 = getelementptr inbounds i8, ptr %m3, i64 3
  %t22 = call ptr @"??0S@@QEAA@_N@Z"(ptr %t21, i1 zeroext false)
  store i8 1, ptr %m4, align 1
  %t23 = load i32, ptr %v23, align 4
  %t24 = sext i32 %t23 to i64
  %t25 = getelementptr inbounds i8, ptr %m3, i64 %t24
  br label %L3
L3:
  %t26 = phi ptr [ %t15, %L1 ], [ %t25, %L2 ]
  store ptr %t26, ptr %v25, align 8
  %t29 = ptrtoint ptr %t26 to i64
  %t30 = ptrtoint ptr %m0 to i64
  %t27 = sub i64 %t29, %t30
  %t28 = icmp ult i64 %t27, 3
  %t31 = icmp eq i8 0, 0
  %t32 = and i1 %t31, %t28
  %t33 = xor i1 %t28, true
  %t34 = and i1 %t31, %t33
  %t35 = zext i1 %t32 to i8
  %t36 = zext i1 %t34 to i8
  store i8 %t35, ptr %m5, align 1
  store i8 %t36, ptr %m6, align 1
  %t39 = ptrtoint ptr %t26 to i64
  %t40 = ptrtoint ptr %m1 to i64
  %t37 = sub i64 %t39, %t40
  %t38 = icmp ult i64 %t37, 2
  %t42 = load i8, ptr %m2, align 1
  %t41 = icmp ne i8 %t42, 0
  store i8 0, ptr %m2, align 1
  %t43 = and i1 %t41, %t38
  %t44 = xor i1 %t38, true
  %t45 = and i1 %t41, %t44
  %t46 = zext i1 %t43 to i8
  %t47 = zext i1 %t45 to i8
  store i8 %t46, ptr %m7, align 1
  store i8 %t47, ptr %m8, align 1
  %t50 = ptrtoint ptr %t26 to i64
  %t51 = ptrtoint ptr %m3 to i64
  %t48 = sub i64 %t50, %t51
  %t49 = icmp ult i64 %t48, 4
  %t53 = load i8, ptr %m4, align 1
  %t52 = icmp ne i8 %t53, 0
  store i8 0, ptr %m4, align 1
  %t54 = and i1 %t52, %t49
  %t55 = xor i1 %t49, true
  %t56 = and i1 %t52, %t55
  %t57 = zext i1 %t54 to i8
  %t58 = zext i1 %t56 to i8
  store i8 %t57, ptr %m9, align 1
  store i8 %t58, ptr %m10, align 1
  %t59 = load i8, ptr %m10, align 1
  %t60 = icmp ne i8 %t59, 0
  br i1 %t60, label %L4, label %L5
L4:
  %t61 = getelementptr inbounds i8, ptr %m3, i64 3
  call void @"??1S@@QEAA@XZ"(ptr %t61)
  %t62 = getelementptr inbounds i8, ptr %m3, i64 2
  call void @"??1S@@QEAA@XZ"(ptr %t62)
  %t63 = getelementptr inbounds i8, ptr %m3, i64 1
  call void @"??1S@@QEAA@XZ"(ptr %t63)
  call void @"??1S@@QEAA@XZ"(ptr %m3)
  store i8 0, ptr %m10, align 1
  br label %L5
L5:
  %t64 = load i8, ptr %m8, align 1
  %t65 = icmp ne i8 %t64, 0
  br i1 %t65, label %L6, label %L7
L6:
  %t66 = getelementptr inbounds i8, ptr %m1, i64 1
  call void @"??1S@@QEAA@XZ"(ptr %t66)
  call void @"??1S@@QEAA@XZ"(ptr %m1)
  store i8 0, ptr %m8, align 1
  br label %L7
L7:
  %t67 = load i8, ptr %m6, align 1
  %t68 = icmp ne i8 %t67, 0
  br i1 %t68, label %L8, label %L9
L8:
  %t69 = getelementptr inbounds i8, ptr %m0, i64 2
  call void @"??1S@@QEAA@XZ"(ptr %t69)
  %t70 = getelementptr inbounds i8, ptr %m0, i64 1
  call void @"??1S@@QEAA@XZ"(ptr %t70)
  call void @"??1S@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m6, align 1
  br label %L9
L9:
  %t71 = load i32, ptr @"?c@S@@2HA", align 4
  %t72 = load i8, ptr %m9, align 1
  %t73 = icmp ne i8 %t72, 0
  br i1 %t73, label %L10, label %L11
L10:
  %t74 = getelementptr inbounds i8, ptr %m3, i64 3
  call void @"??1S@@QEAA@XZ"(ptr %t74)
  %t75 = getelementptr inbounds i8, ptr %m3, i64 2
  call void @"??1S@@QEAA@XZ"(ptr %t75)
  %t76 = getelementptr inbounds i8, ptr %m3, i64 1
  call void @"??1S@@QEAA@XZ"(ptr %t76)
  call void @"??1S@@QEAA@XZ"(ptr %m3)
  store i8 0, ptr %m9, align 1
  br label %L11
L11:
  %t77 = load i8, ptr %m7, align 1
  %t78 = icmp ne i8 %t77, 0
  br i1 %t78, label %L12, label %L13
L12:
  %t79 = getelementptr inbounds i8, ptr %m1, i64 1
  call void @"??1S@@QEAA@XZ"(ptr %t79)
  call void @"??1S@@QEAA@XZ"(ptr %m1)
  store i8 0, ptr %m7, align 1
  br label %L13
L13:
  %t80 = load i8, ptr %m5, align 1
  %t81 = icmp ne i8 %t80, 0
  br i1 %t81, label %L14, label %L15
L14:
  %t82 = getelementptr inbounds i8, ptr %m0, i64 2
  call void @"??1S@@QEAA@XZ"(ptr %t82)
  %t83 = getelementptr inbounds i8, ptr %m0, i64 1
  call void @"??1S@@QEAA@XZ"(ptr %t83)
  call void @"??1S@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m5, align 1
  br label %L15
L15:
  ret i32 %t71
}

define dso_local i32 @"?baz@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [3 x i8], align 1
  %m1 = alloca [4 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  store i8 0, ptr %m2, align 1
  %m3 = alloca [1 x i8], align 1
  store i8 0, ptr %m3, align 1
  %m4 = alloca [1 x i8], align 1
  store i8 0, ptr %m4, align 1
  %m5 = alloca [1 x i8], align 1
  store i8 0, ptr %m5, align 1
  %m6 = alloca [1 x i8], align 1
  store i8 0, ptr %m6, align 1
  %v26 = alloca i32, align 4
  %v28 = alloca ptr, align 8
  store i32 %a0, ptr %v26, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 3, i1 false)
  %t0 = call ptr @"??0S@@QEAA@_N@Z"(ptr %m0, i1 zeroext false)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 1
  %t2 = call ptr @"??0S@@QEAA@_N@Z"(ptr %t1, i1 zeroext true)
  %t3 = getelementptr inbounds i8, ptr %m0, i64 2
  %t4 = call ptr @"??0S@@QEAA@_N@Z"(ptr %t3, i1 zeroext false)
  %t5 = load i32, ptr %v26, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %m0, i64 %t6
  %t8 = load i8, ptr %t7, align 1
  %t9 = trunc i8 %t8 to i1
  br i1 %t9, label %L2, label %L1
L1:
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 4, i1 false)
  %t10 = call ptr @"??0S@@QEAA@_N@Z"(ptr %m1, i1 zeroext true)
  %t11 = getelementptr inbounds i8, ptr %m1, i64 1
  %t12 = call ptr @"??0S@@QEAA@_N@Z"(ptr %t11, i1 zeroext false)
  %t13 = getelementptr inbounds i8, ptr %m1, i64 2
  %t14 = call ptr @"??0S@@QEAA@_N@Z"(ptr %t13, i1 zeroext true)
  %t15 = getelementptr inbounds i8, ptr %m1, i64 3
  %t16 = call ptr @"??0S@@QEAA@_N@Z"(ptr %t15, i1 zeroext false)
  store i8 1, ptr %m2, align 1
  %t17 = load i32, ptr %v26, align 4
  %t18 = sext i32 %t17 to i64
  %t19 = getelementptr inbounds i8, ptr %m1, i64 %t18
  br label %L2
L2:
  %t20 = phi ptr [ %t7, %L0 ], [ %t19, %L1 ]
  store ptr %t20, ptr %v28, align 8
  %t23 = ptrtoint ptr %t20 to i64
  %t24 = ptrtoint ptr %m0 to i64
  %t21 = sub i64 %t23, %t24
  %t22 = icmp ult i64 %t21, 3
  %t25 = icmp eq i8 0, 0
  %t26 = and i1 %t25, false
  %t27 = xor i1 false, true
  %t28 = and i1 %t25, %t27
  %t29 = zext i1 %t26 to i8
  %t30 = zext i1 %t28 to i8
  store i8 %t29, ptr %m3, align 1
  store i8 %t30, ptr %m4, align 1
  %t33 = ptrtoint ptr %t20 to i64
  %t34 = ptrtoint ptr %m1 to i64
  %t31 = sub i64 %t33, %t34
  %t32 = icmp ult i64 %t31, 4
  %t36 = load i8, ptr %m2, align 1
  %t35 = icmp ne i8 %t36, 0
  store i8 0, ptr %m2, align 1
  %t37 = and i1 %t35, %t32
  %t38 = xor i1 %t32, true
  %t39 = and i1 %t35, %t38
  %t40 = zext i1 %t37 to i8
  %t41 = zext i1 %t39 to i8
  store i8 %t40, ptr %m5, align 1
  store i8 %t41, ptr %m6, align 1
  %t42 = load i8, ptr %m6, align 1
  %t43 = icmp ne i8 %t42, 0
  br i1 %t43, label %L3, label %L4
L3:
  %t44 = getelementptr inbounds i8, ptr %m1, i64 3
  call void @"??1S@@QEAA@XZ"(ptr %t44)
  %t45 = getelementptr inbounds i8, ptr %m1, i64 2
  call void @"??1S@@QEAA@XZ"(ptr %t45)
  %t46 = getelementptr inbounds i8, ptr %m1, i64 1
  call void @"??1S@@QEAA@XZ"(ptr %t46)
  call void @"??1S@@QEAA@XZ"(ptr %m1)
  store i8 0, ptr %m6, align 1
  br label %L4
L4:
  %t47 = load i8, ptr %m4, align 1
  %t48 = icmp ne i8 %t47, 0
  br i1 %t48, label %L5, label %L6
L5:
  %t49 = getelementptr inbounds i8, ptr %m0, i64 2
  call void @"??1S@@QEAA@XZ"(ptr %t49)
  %t50 = getelementptr inbounds i8, ptr %m0, i64 1
  call void @"??1S@@QEAA@XZ"(ptr %t50)
  call void @"??1S@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m4, align 1
  br label %L6
L6:
  %t51 = load i32, ptr @"?c@S@@2HA", align 4
  %t52 = load i8, ptr %m5, align 1
  %t53 = icmp ne i8 %t52, 0
  br i1 %t53, label %L7, label %L8
L7:
  %t54 = getelementptr inbounds i8, ptr %m1, i64 3
  call void @"??1S@@QEAA@XZ"(ptr %t54)
  %t55 = getelementptr inbounds i8, ptr %m1, i64 2
  call void @"??1S@@QEAA@XZ"(ptr %t55)
  %t56 = getelementptr inbounds i8, ptr %m1, i64 1
  call void @"??1S@@QEAA@XZ"(ptr %t56)
  call void @"??1S@@QEAA@XZ"(ptr %m1)
  store i8 0, ptr %m5, align 1
  br label %L8
L8:
  %t57 = load i8, ptr %m3, align 1
  %t58 = icmp ne i8 %t57, 0
  br i1 %t58, label %L9, label %L10
L9:
  %t59 = getelementptr inbounds i8, ptr %m0, i64 2
  call void @"??1S@@QEAA@XZ"(ptr %t59)
  %t60 = getelementptr inbounds i8, ptr %m0, i64 1
  call void @"??1S@@QEAA@XZ"(ptr %t60)
  call void @"??1S@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m3, align 1
  br label %L10
L10:
  ret i32 %t51
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca i32, align 4
  %t0 = call i32 @"?foo@@YAHH@Z"(i32 0)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?foo@@YAHH@Z"(i32 1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?baz@@YAHH@Z"(i32 0)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?baz@@YAHH@Z"(i32 1)
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v30, align 4
  %t10 = load i32, ptr %v30, align 4
  %t11 = load i32, ptr @"?c@S@@2HA", align 4
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@_N@Z"(ptr %this, i1 zeroext %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v17, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i8, ptr %v17, align 1
  %t4 = trunc i8 %t3 to i1
  %t5 = zext i1 %t4 to i8
  store i8 %t5, ptr %t2, align 1
  %t6 = load i32, ptr @"?c@S@@2HA", align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr @"?c@S@@2HA", align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0S@@QEAA@_N@Z" = comdat any

define linkonce_odr dso_local void @"??1S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?c@S@@2HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?c@S@@2HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1S@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

