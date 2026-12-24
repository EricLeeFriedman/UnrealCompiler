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
  store { ptr, i32, i32 } { ptr @"?f@A@@QEAAHH@Z", i32 0, i32 0 }, ptr @"?gp@@3P8A@@EAAHH@ZEQ1@", align 8
  ret void
}

@"?gp@@3P8A@@EAAHH@ZEQ1@" = dso_local global [16 x i8] zeroinitializer, align 8

@"?gn@@3P8A@@EAAHH@ZEQ1@" = dso_local global { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, align 8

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
  %t2 = load { ptr, i32, i32 }, ptr %t1, align 8
  %t3 = extractvalue { ptr, i32, i32 } %t2, 0
  %t4 = extractvalue { ptr, i32, i32 } %t2, 1
  %t5 = extractvalue { ptr, i32, i32 } %t2, 2
  %t6 = load ptr, ptr %t0, align 8
  %t7 = ashr exact i32 %t5, 2
  %t8 = getelementptr inbounds i32, ptr %t6, i32 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %t0, i32 %t9
  %t11 = getelementptr inbounds i8, ptr %t10, i32 %t4
  %t12 = call i32 %t3(ptr %t11, i32 1)
  %t13 = load ptr, ptr %v31, align 8
  %t14 = load { i32, i32 }, ptr %v34, align 4
  %t15 = extractvalue { i32, i32 } %t14, 1
  %t16 = load ptr, ptr %t13, align 8
  %t17 = ashr exact i32 %t15, 2
  %t18 = getelementptr inbounds i32, ptr %t16, i32 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = getelementptr inbounds i8, ptr %t13, i32 %t19
  %t21 = extractvalue { i32, i32 } %t14, 0
  %t22 = getelementptr inbounds i8, ptr %t20, i32 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t12, %t23
  ret i32 %t24
}

define dso_local void @"?get@@YAP8A@@EAAHH@ZXZ"(ptr sret([16 x i8]) align 8 %ret) {
L0:
  store { ptr, i32, i32 } { ptr @"?f@A@@QEAAHH@Z", i32 0, i32 0 }, ptr %ret, align 8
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
  store { ptr, i32, i32 } { ptr @"?f@A@@QEAAHH@Z", i32 0, i32 0 }, ptr %v41, align 8
  %t1 = getelementptr inbounds i8, ptr %v41, i64 16
  store { i32, i32 } { i32 8, i32 0 }, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v42, ptr align 8 %v41, i64 24, i1 false)
  store { i32, i32 } { i32 8, i32 0 }, ptr %m0, align 4
  %t2 = load i64, ptr %m0, align 4
  store { ptr, i32, i32 } { ptr @"?f@A@@QEAAHH@Z", i32 0, i32 0 }, ptr %m1, align 8
  %t3 = call i32 @"?use@@YAHAEAUA@@P81@EAAHH@ZPEQ1@H@Z"(ptr %v40, ptr %m1, i64 %t2)
  call void @"?get@@YAP8A@@EAAHH@ZXZ"(ptr sret([16 x i8]) align 8 %m2)
  %t4 = load { ptr, i32, i32 }, ptr %m2, align 8
  %t5 = extractvalue { ptr, i32, i32 } %t4, 0
  %t6 = extractvalue { ptr, i32, i32 } %t4, 1
  %t7 = extractvalue { ptr, i32, i32 } %t4, 2
  %t8 = load ptr, ptr %v40, align 8
  %t9 = ashr exact i32 %t7, 2
  %t10 = getelementptr inbounds i32, ptr %t8, i32 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = getelementptr inbounds i8, ptr %v40, i32 %t11
  %t13 = getelementptr inbounds i8, ptr %t12, i32 %t6
  %t14 = call i32 %t5(ptr %t13, i32 2)
  %t15 = add nsw i32 %t3, %t14
  %t16 = call i64 @"?getd@@YAPEQA@@HXZ"()
  store i64 %t16, ptr %m3, align 4
  %t17 = load { i32, i32 }, ptr %m3, align 4
  %t18 = extractvalue { i32, i32 } %t17, 1
  %t19 = load ptr, ptr %v40, align 8
  %t20 = ashr exact i32 %t18, 2
  %t21 = getelementptr inbounds i32, ptr %t19, i32 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = getelementptr inbounds i8, ptr %v40, i32 %t22
  %t24 = extractvalue { i32, i32 } %t17, 0
  %t25 = getelementptr inbounds i8, ptr %t23, i32 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t15, %t26
  %t28 = load { ptr, i32, i32 }, ptr @"?gp@@3P8A@@EAAHH@ZEQ1@", align 8
  %t29 = extractvalue { ptr, i32, i32 } %t28, 0
  %t30 = extractvalue { ptr, i32, i32 } %t28, 1
  %t31 = extractvalue { ptr, i32, i32 } %t28, 2
  %t32 = load ptr, ptr %v40, align 8
  %t33 = ashr exact i32 %t31, 2
  %t34 = getelementptr inbounds i32, ptr %t32, i32 %t33
  %t35 = load i32, ptr %t34, align 4
  %t36 = getelementptr inbounds i8, ptr %v40, i32 %t35
  %t37 = getelementptr inbounds i8, ptr %t36, i32 %t30
  %t38 = call i32 %t29(ptr %t37, i32 3)
  %t39 = add nsw i32 %t27, %t38
  %t40 = load { i32, i32 }, ptr @"?gq@@3PEQA@@HEQ1@", align 4
  %t41 = extractvalue { i32, i32 } %t40, 1
  %t42 = load ptr, ptr %v40, align 8
  %t43 = ashr exact i32 %t41, 2
  %t44 = getelementptr inbounds i32, ptr %t42, i32 %t43
  %t45 = load i32, ptr %t44, align 4
  %t46 = getelementptr inbounds i8, ptr %v40, i32 %t45
  %t47 = extractvalue { i32, i32 } %t40, 0
  %t48 = getelementptr inbounds i8, ptr %t46, i32 %t47
  %t49 = load i32, ptr %t48, align 4
  %t50 = add nsw i32 %t39, %t49
  %t51 = load { ptr, i32, i32 }, ptr @"?gn@@3P8A@@EAAHH@ZEQ1@", align 8
  %t52 = extractvalue { ptr, i32, i32 } %t51, 0
  %t53 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 0
  %t54 = icmp eq ptr %t52, %t53
  %t55 = icmp eq ptr %t52, null
  %t56 = extractvalue { ptr, i32, i32 } %t51, 1
  %t57 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 1
  %t58 = icmp eq i32 %t56, %t57
  %t59 = extractvalue { ptr, i32, i32 } %t51, 2
  %t60 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 2
  %t61 = icmp eq i32 %t59, %t60
  %t62 = and i1 %t58, %t61
  %t63 = or i1 %t55, %t62
  %t64 = and i1 %t54, %t63
  %t65 = zext i1 %t64 to i32
  %t66 = add nsw i32 %t50, %t65
  %t67 = load { ptr, i32, i32 }, ptr %v42, align 8
  %t68 = extractvalue { ptr, i32, i32 } %t67, 0
  %t69 = extractvalue { ptr, i32, i32 } %t67, 1
  %t70 = extractvalue { ptr, i32, i32 } %t67, 2
  %t71 = load ptr, ptr %v40, align 8
  %t72 = ashr exact i32 %t70, 2
  %t73 = getelementptr inbounds i32, ptr %t71, i32 %t72
  %t74 = load i32, ptr %t73, align 4
  %t75 = getelementptr inbounds i8, ptr %v40, i32 %t74
  %t76 = getelementptr inbounds i8, ptr %t75, i32 %t69
  %t77 = call i32 %t68(ptr %t76, i32 4)
  %t78 = add nsw i32 %t66, %t77
  %t79 = getelementptr inbounds i8, ptr %v42, i64 16
  %t80 = load { i32, i32 }, ptr %t79, align 4
  %t81 = extractvalue { i32, i32 } %t80, 1
  %t82 = load ptr, ptr %v40, align 8
  %t83 = ashr exact i32 %t81, 2
  %t84 = getelementptr inbounds i32, ptr %t82, i32 %t83
  %t85 = load i32, ptr %t84, align 4
  %t86 = getelementptr inbounds i8, ptr %v40, i32 %t85
  %t87 = extractvalue { i32, i32 } %t80, 0
  %t88 = getelementptr inbounds i8, ptr %t86, i32 %t87
  %t89 = load i32, ptr %t88, align 4
  %t90 = add nsw i32 %t78, %t89
  ret i32 %t90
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

