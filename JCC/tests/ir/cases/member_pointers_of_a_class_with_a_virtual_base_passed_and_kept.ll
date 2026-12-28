target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  store { i32, i32 } { i32 8, i32 0 }, ptr @"?gq@@3PEQA@@HEQ1@", align 4
  ret void
}

@"?gq@@3PEQA@@HEQ1@" = dso_local global [8 x i8] c"\00\00\00\00\FF\FF\FF\FF", align 4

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
  %t1 = getelementptr inbounds i8, ptr %v41, i64 20
  store i32 -1, ptr %t1, align 4
  store { ptr, i32, i32 } { ptr @"?f@A@@QEAAHH@Z", i32 0, i32 0 }, ptr %v41, align 8
  %t2 = getelementptr inbounds i8, ptr %v41, i64 16
  store { i32, i32 } { i32 8, i32 0 }, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v42, ptr align 8 %v41, i64 24, i1 false)
  store { i32, i32 } { i32 8, i32 0 }, ptr %m0, align 4
  %t3 = load i64, ptr %m0, align 4
  store { ptr, i32, i32 } { ptr @"?f@A@@QEAAHH@Z", i32 0, i32 0 }, ptr %m1, align 8
  %t4 = call i32 @"?use@@YAHAEAUA@@P81@EAAHH@ZPEQ1@H@Z"(ptr %v40, ptr %m1, i64 %t3)
  call void @"?get@@YAP8A@@EAAHH@ZXZ"(ptr sret([16 x i8]) align 8 %m2)
  %t5 = load { ptr, i32, i32 }, ptr %m2, align 8
  %t6 = extractvalue { ptr, i32, i32 } %t5, 0
  %t7 = extractvalue { ptr, i32, i32 } %t5, 1
  %t8 = extractvalue { ptr, i32, i32 } %t5, 2
  %t9 = load ptr, ptr %v40, align 8
  %t10 = ashr exact i32 %t8, 2
  %t11 = getelementptr inbounds i32, ptr %t9, i32 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %v40, i32 %t12
  %t14 = getelementptr inbounds i8, ptr %t13, i32 %t7
  %t15 = call i32 %t6(ptr %t14, i32 2)
  %t16 = add nsw i32 %t4, %t15
  %t17 = call i64 @"?getd@@YAPEQA@@HXZ"()
  store i64 %t17, ptr %m3, align 4
  %t18 = load { i32, i32 }, ptr %m3, align 4
  %t19 = extractvalue { i32, i32 } %t18, 1
  %t20 = load ptr, ptr %v40, align 8
  %t21 = ashr exact i32 %t19, 2
  %t22 = getelementptr inbounds i32, ptr %t20, i32 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = getelementptr inbounds i8, ptr %v40, i32 %t23
  %t25 = extractvalue { i32, i32 } %t18, 0
  %t26 = getelementptr inbounds i8, ptr %t24, i32 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t16, %t27
  %t29 = load { ptr, i32, i32 }, ptr @"?gp@@3P8A@@EAAHH@ZEQ1@", align 8
  %t30 = extractvalue { ptr, i32, i32 } %t29, 0
  %t31 = extractvalue { ptr, i32, i32 } %t29, 1
  %t32 = extractvalue { ptr, i32, i32 } %t29, 2
  %t33 = load ptr, ptr %v40, align 8
  %t34 = ashr exact i32 %t32, 2
  %t35 = getelementptr inbounds i32, ptr %t33, i32 %t34
  %t36 = load i32, ptr %t35, align 4
  %t37 = getelementptr inbounds i8, ptr %v40, i32 %t36
  %t38 = getelementptr inbounds i8, ptr %t37, i32 %t31
  %t39 = call i32 %t30(ptr %t38, i32 3)
  %t40 = add nsw i32 %t28, %t39
  %t41 = load { i32, i32 }, ptr @"?gq@@3PEQA@@HEQ1@", align 4
  %t42 = extractvalue { i32, i32 } %t41, 1
  %t43 = load ptr, ptr %v40, align 8
  %t44 = ashr exact i32 %t42, 2
  %t45 = getelementptr inbounds i32, ptr %t43, i32 %t44
  %t46 = load i32, ptr %t45, align 4
  %t47 = getelementptr inbounds i8, ptr %v40, i32 %t46
  %t48 = extractvalue { i32, i32 } %t41, 0
  %t49 = getelementptr inbounds i8, ptr %t47, i32 %t48
  %t50 = load i32, ptr %t49, align 4
  %t51 = add nsw i32 %t40, %t50
  %t52 = load { ptr, i32, i32 }, ptr @"?gn@@3P8A@@EAAHH@ZEQ1@", align 8
  %t53 = extractvalue { ptr, i32, i32 } %t52, 0
  %t54 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 0
  %t55 = icmp eq ptr %t53, %t54
  %t56 = icmp eq ptr %t53, null
  %t57 = extractvalue { ptr, i32, i32 } %t52, 1
  %t58 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 1
  %t59 = icmp eq i32 %t57, %t58
  %t60 = extractvalue { ptr, i32, i32 } %t52, 2
  %t61 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 2
  %t62 = icmp eq i32 %t60, %t61
  %t63 = and i1 %t59, %t62
  %t64 = or i1 %t56, %t63
  %t65 = and i1 %t55, %t64
  %t66 = zext i1 %t65 to i32
  %t67 = add nsw i32 %t51, %t66
  %t68 = load { ptr, i32, i32 }, ptr %v42, align 8
  %t69 = extractvalue { ptr, i32, i32 } %t68, 0
  %t70 = extractvalue { ptr, i32, i32 } %t68, 1
  %t71 = extractvalue { ptr, i32, i32 } %t68, 2
  %t72 = load ptr, ptr %v40, align 8
  %t73 = ashr exact i32 %t71, 2
  %t74 = getelementptr inbounds i32, ptr %t72, i32 %t73
  %t75 = load i32, ptr %t74, align 4
  %t76 = getelementptr inbounds i8, ptr %v40, i32 %t75
  %t77 = getelementptr inbounds i8, ptr %t76, i32 %t70
  %t78 = call i32 %t69(ptr %t77, i32 4)
  %t79 = add nsw i32 %t67, %t78
  %t80 = getelementptr inbounds i8, ptr %v42, i64 16
  %t81 = load { i32, i32 }, ptr %t80, align 4
  %t82 = extractvalue { i32, i32 } %t81, 1
  %t83 = load ptr, ptr %v40, align 8
  %t84 = ashr exact i32 %t82, 2
  %t85 = getelementptr inbounds i32, ptr %t83, i32 %t84
  %t86 = load i32, ptr %t85, align 4
  %t87 = getelementptr inbounds i8, ptr %v40, i32 %t86
  %t88 = extractvalue { i32, i32 } %t81, 0
  %t89 = getelementptr inbounds i8, ptr %t87, i32 %t88
  %t90 = load i32, ptr %t89, align 4
  %t91 = add nsw i32 %t79, %t90
  ret i32 %t91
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

