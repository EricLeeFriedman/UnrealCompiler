target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  store { i32, i32 } { i32 8, i32 0 }, ptr @"?gq@@3PEQA@@HEQ1@", align 4
  ret void
}

@"?gq@@3PEQA@@HEQ1@" = dso_local global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  store { ptr, i32 } { ptr @"?f@A@@QEAAHH@Z", i32 0 }, ptr @"?gp@@3P8A@@EAAHH@ZEQ1@", align 8
  ret void
}

@"?gp@@3P8A@@EAAHH@ZEQ1@" = dso_local global [16 x i8] zeroinitializer, align 8

@"?gn@@3P8A@@EAAHH@ZEQ1@" = dso_local global { ptr, i32 } zeroinitializer, align 8

define dso_local i32 @"?use@@YAHAEAUA@@P81@EAAHH@ZPEQ1@H@Z"(ptr %a0, ptr %a1, i64 %a2) {
L0:
  %v31 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v33, align 8
  store i64 %a2, ptr %v34, align 4
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load ptr, ptr %v33, align 8
  %t2 = load { ptr, i32 }, ptr %t1, align 8
  %t3 = extractvalue { ptr, i32 } %t2, 0
  %t4 = extractvalue { ptr, i32 } %t2, 1
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t0, i64 %t5
  %t7 = call i32 %t3(ptr %t6, i32 1)
  %t8 = load ptr, ptr %v31, align 8
  %t9 = load { i32, i32 }, ptr %v34, align 4
  %t10 = extractvalue { i32, i32 } %t9, 1
  %t11 = load ptr, ptr %t8, align 8
  %t12 = ashr exact i32 %t10, 2
  %t13 = getelementptr inbounds i32, ptr %t11, i32 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = getelementptr inbounds i8, ptr %t8, i32 %t14
  %t16 = extractvalue { i32, i32 } %t9, 0
  %t17 = getelementptr inbounds i8, ptr %t15, i32 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t7, %t18
  ret i32 %t19
}

define dso_local void @"?get@@YAP8A@@EAAHH@ZXZ"(ptr sret([16 x i8]) align 8 %ret) {
L0:
  store { ptr, i32 } { ptr @"?f@A@@QEAAHH@Z", i32 0 }, ptr %ret, align 8
  ret void
}

define dso_local i64 @"?getd@@YAPEQA@@HXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  store { i32, i32 } { i32 8, i32 0 }, ptr %m0, align 4
  %t0 = load i64, ptr %m0, align 4
  ret i64 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [8 x i8], align 4
  %v40 = alloca [24 x i8], align 8
  %v41 = alloca [24 x i8], align 8
  %v42 = alloca [24 x i8], align 8
  %t0 = call ptr @"??0A@@QEAA@XZ"(ptr %v40, i32 1)
  call void @llvm.memset.p0.i64(ptr align 8 %v41, i8 0, i64 24, i1 false)
  store { ptr, i32 } { ptr @"?f@A@@QEAAHH@Z", i32 0 }, ptr %v41, align 8
  %t1 = getelementptr inbounds i8, ptr %v41, i64 16
  store { i32, i32 } { i32 8, i32 0 }, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v42, ptr align 8 %v41, i64 24, i1 false)
  store { i32, i32 } { i32 8, i32 0 }, ptr %m0, align 4
  %t2 = load i64, ptr %m0, align 4
  store { ptr, i32 } { ptr @"?f@A@@QEAAHH@Z", i32 0 }, ptr %m1, align 8
  %t3 = call i32 @"?use@@YAHAEAUA@@P81@EAAHH@ZPEQ1@H@Z"(ptr %v40, ptr %m1, i64 %t2)
  call void @"?get@@YAP8A@@EAAHH@ZXZ"(ptr sret([16 x i8]) align 8 %m2)
  %t4 = load { ptr, i32 }, ptr %m2, align 8
  %t5 = extractvalue { ptr, i32 } %t4, 0
  %t6 = extractvalue { ptr, i32 } %t4, 1
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %v40, i64 %t7
  %t9 = call i32 %t5(ptr %t8, i32 2)
  %t10 = add nsw i32 %t3, %t9
  %t11 = call i64 @"?getd@@YAPEQA@@HXZ"()
  store i64 %t11, ptr %m3, align 4
  %t12 = load { i32, i32 }, ptr %m3, align 4
  %t13 = extractvalue { i32, i32 } %t12, 1
  %t14 = load ptr, ptr %v40, align 8
  %t15 = ashr exact i32 %t13, 2
  %t16 = getelementptr inbounds i32, ptr %t14, i32 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = getelementptr inbounds i8, ptr %v40, i32 %t17
  %t19 = extractvalue { i32, i32 } %t12, 0
  %t20 = getelementptr inbounds i8, ptr %t18, i32 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t10, %t21
  %t23 = load { ptr, i32 }, ptr @"?gp@@3P8A@@EAAHH@ZEQ1@", align 8
  %t24 = extractvalue { ptr, i32 } %t23, 0
  %t25 = extractvalue { ptr, i32 } %t23, 1
  %t26 = sext i32 %t25 to i64
  %t27 = getelementptr inbounds i8, ptr %v40, i64 %t26
  %t28 = call i32 %t24(ptr %t27, i32 3)
  %t29 = add nsw i32 %t22, %t28
  %t30 = load { i32, i32 }, ptr @"?gq@@3PEQA@@HEQ1@", align 4
  %t31 = extractvalue { i32, i32 } %t30, 1
  %t32 = load ptr, ptr %v40, align 8
  %t33 = ashr exact i32 %t31, 2
  %t34 = getelementptr inbounds i32, ptr %t32, i32 %t33
  %t35 = load i32, ptr %t34, align 4
  %t36 = getelementptr inbounds i8, ptr %v40, i32 %t35
  %t37 = extractvalue { i32, i32 } %t30, 0
  %t38 = getelementptr inbounds i8, ptr %t36, i32 %t37
  %t39 = load i32, ptr %t38, align 4
  %t40 = add nsw i32 %t29, %t39
  %t41 = load { ptr, i32 }, ptr @"?gn@@3P8A@@EAAHH@ZEQ1@", align 8
  %t42 = extractvalue { ptr, i32 } %t41, 0
  %t43 = extractvalue { ptr, i32 } zeroinitializer, 0
  %t44 = extractvalue { ptr, i32 } %t41, 1
  %t45 = extractvalue { ptr, i32 } zeroinitializer, 1
  %t46 = icmp eq ptr %t42, %t43
  %t47 = icmp eq ptr %t42, null
  %t48 = icmp eq i32 %t44, %t45
  %t49 = or i1 %t47, %t48
  %t50 = and i1 %t46, %t49
  %t51 = zext i1 %t50 to i32
  %t52 = add nsw i32 %t40, %t51
  %t53 = load { ptr, i32 }, ptr %v42, align 8
  %t54 = extractvalue { ptr, i32 } %t53, 0
  %t55 = extractvalue { ptr, i32 } %t53, 1
  %t56 = sext i32 %t55 to i64
  %t57 = getelementptr inbounds i8, ptr %v40, i64 %t56
  %t58 = call i32 %t54(ptr %t57, i32 4)
  %t59 = add nsw i32 %t52, %t58
  %t60 = getelementptr inbounds i8, ptr %v42, i64 16
  %t61 = load { i32, i32 }, ptr %t60, align 4
  %t62 = extractvalue { i32, i32 } %t61, 1
  %t63 = load ptr, ptr %v40, align 8
  %t64 = ashr exact i32 %t62, 2
  %t65 = getelementptr inbounds i32, ptr %t63, i32 %t64
  %t66 = load i32, ptr %t65, align 4
  %t67 = getelementptr inbounds i8, ptr %v40, i32 %t66
  %t68 = extractvalue { i32, i32 } %t61, 0
  %t69 = getelementptr inbounds i8, ptr %t67, i32 %t68
  %t70 = load i32, ptr %t69, align 4
  %t71 = add nsw i32 %t59, %t70
  ret i32 %t71
}

define linkonce_odr dso_local i32 @"?f@A@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t0, %t7
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

$"?f@A@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8A@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  %t3 = call ptr @"??0V@@QEAA@XZ"(ptr %t2)
  br label %L2
L2:
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 4, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0V@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 10, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0V@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

$"??_8A@@7B@" = comdat any

@"??_8A@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

