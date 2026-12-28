target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

@"?d@@3NA" = dso_local global double 0.0, align 8

define dso_local void @"?w0@@YA?AUW@@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %v28 = alloca i32, align 4
  store i32 3, ptr %v28, align 4
  %t0 = call ptr @"??$?0H@W@@QEAA@$$QEAH@Z"(ptr %ret, ptr %v28)
  ret void
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  ret i32 1
}

define dso_local void @"?w1@@YA?AUW@@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v30 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v30, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call ptr @"??$?0V<lambda_1>@?1??w1@@YA?AUW@@XZ@@W@@QEAA@$$QEAV<lambda_1>@?1??w1@@YA?AU0@XZ@@Z"(ptr %ret, ptr %v30)
  ret void
}

define dso_local void @"?w2@@YA?AUW@@W4E@@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = call ptr @"??$?0W4E@@@W@@QEAA@$$QEAW4E@@@Z"(ptr %ret, ptr %v31)
  ret void
}

define dso_local void @"?w3@@YA?AUW@@UA@@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v33 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = call ptr @"??$?0UA@@@W@@QEAA@$$QEAUA@@@Z"(ptr %ret, ptr %v33)
  ret void
}

define dso_local void @"?w4@@YA?AUW@@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %t0 = call ptr @"??$?0AEAH@W@@QEAA@AEAH@Z"(ptr %ret, ptr @"static.36.0")
  ret void
}

define dso_local void @"?w5@@YA?AUW@@AEAH@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call ptr @"??$?0AEAH@W@@QEAA@AEAH@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local void @"?w6@@YA?AUW@@$$QEAH@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = call ptr @"??$?0H@W@@QEAA@$$QEAH@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local void @"?w7@@YA?AUW@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = call ptr @"??$?0$$CBH@W@@QEAA@$$QEBH@Z"(ptr %ret, ptr %v41)
  ret void
}

define dso_local void @"?w8@@YA?AUW@@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %v44 = alloca ptr, align 8
  store ptr null, ptr %v44, align 8
  %t0 = call ptr @"??$?0PEAH@W@@QEAA@$$QEAPEAH@Z"(ptr %ret, ptr %v44)
  ret void
}

define dso_local void @"?w9@@YA?AUW@@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %v46 = alloca ptr, align 8
  store ptr @.str.0, ptr %v46, align 8
  %t0 = call ptr @"??$?0QEBD@W@@QEAA@$$QEBQEBD@Z"(ptr %ret, ptr %v46)
  ret void
}

define dso_local void @"?w10@@YA?AUW@@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %v48 = alloca i32, align 4
  store i32 0, ptr %v48, align 4
  %t0 = call ptr @"??$?0PEQA@@H@W@@QEAA@$$QEAPEQA@@H@Z"(ptr %ret, ptr %v48)
  ret void
}

define dso_local void @"?w11@@YA?AUW@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  %t0 = call ptr @"??$?0AECH@W@@QEAA@AECH@Z"(ptr %ret, ptr %v49)
  ret void
}

define dso_local void @"?w12@@YA?AUW@@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %v52 = alloca [2 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 8, i1 false)
  store i32 1, ptr %v52, align 4
  %t0 = getelementptr inbounds i8, ptr %v52, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = call ptr @"??$?0$$BY01H@W@@QEAA@$$QEAY01H@Z"(ptr %ret, ptr %v52)
  ret void
}

define dso_local void @"?w13@@YA?AUW@@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %t0 = call ptr @"??$?0AEAH@W@@QEAA@AEAH@Z"(ptr %ret, ptr @"?g@@3HA")
  ret void
}

define dso_local void @"?w14@@YA?AUW@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v55 = alloca i32, align 4
  store i32 %a0, ptr %v55, align 4
  %t0 = load i32, ptr %v55, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi ptr [ %v55, %L1 ], [ %v55, %L2 ]
  %t3 = call ptr @"??$?0AEAH@W@@QEAA@AEAH@Z"(ptr %ret, ptr %t2)
  ret void
}

define internal void @"lambda.1"(ptr %closure, ptr sret([4 x i8]) align 4 %ret) {
L0:
  %v58 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = call ptr @"??$?0AEBH@W@@QEAA@AEBH@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local i32 @"?w15@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v58 = alloca i32, align 4
  %v59 = alloca [4 x i8], align 4
  store i32 4, ptr %v58, align 4
  %t0 = load i32, ptr %v58, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v59, ptr align 4 %m0, i64 4, i1 false)
  call void @"lambda.1"(ptr %v59, ptr sret([4 x i8]) align 4 %m1)
  %t1 = load i32, ptr %m1, align 4
  ret i32 %t1
}

define internal void @"lambda.3"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v62 = alloca i32, align 4
  store i32 %a0, ptr %v62, align 4
  %t0 = call ptr @"??$?0H@W@@QEAA@$$QEAH@Z"(ptr %ret, ptr %v62)
  ret void
}

define dso_local i32 @"?w16@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v61 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v61, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.3"(ptr %v61, ptr sret([4 x i8]) align 4 %m1, i32 3)
  %t0 = load i32, ptr %m1, align 4
  ret i32 %t0
}

define dso_local void @"?w19@@YA?AUW@@N@Z"(ptr sret([4 x i8]) align 4 %ret, double %a0) {
L0:
  %v76 = alloca double, align 8
  %v78 = alloca double, align 8
  store double %a0, ptr %v76, align 8
  %t0 = load double, ptr %v76, align 8
  store double %t0, ptr %v78, align 8
  %t1 = call ptr @"??$?0AEAN@W@@QEAA@AEAN@Z"(ptr %ret, ptr %v78)
  ret void
}

define dso_local i32 @"t0"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?w0@@YA?AUW@@XZ"(ptr sret([4 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"t1"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?w1@@YA?AUW@@XZ"(ptr sret([4 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"t2"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?w2@@YA?AUW@@W4E@@@Z"(ptr sret([4 x i8]) align 4 %m0, i32 0)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"t3"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  call void @"?w3@@YA?AUW@@UA@@@Z"(ptr sret([4 x i8]) align 4 %m1, i32 %t0)
  %t1 = load i32, ptr %m1, align 4
  ret i32 %t1
}

define dso_local i32 @"t4"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?w4@@YA?AUW@@XZ"(ptr sret([4 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"t5"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v85 = alloca i32, align 4
  store i32 1, ptr %v85, align 4
  call void @"?w5@@YA?AUW@@AEAH@Z"(ptr sret([4 x i8]) align 4 %m0, ptr %v85)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"t6"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  store i32 1, ptr %m0, align 4
  call void @"?w6@@YA?AUW@@$$QEAH@Z"(ptr sret([4 x i8]) align 4 %m1, ptr %m0)
  %t0 = load i32, ptr %m1, align 4
  ret i32 %t0
}

define dso_local i32 @"t7"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?w7@@YA?AUW@@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 1)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"t8"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?w8@@YA?AUW@@XZ"(ptr sret([4 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"t9"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?w9@@YA?AUW@@XZ"(ptr sret([4 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"t10"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?w10@@YA?AUW@@XZ"(ptr sret([4 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"t11"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?w11@@YA?AUW@@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 1)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"t12"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?w12@@YA?AUW@@XZ"(ptr sret([4 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"t13"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?w13@@YA?AUW@@XZ"(ptr sret([4 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"t14"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?w14@@YA?AUW@@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 1)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"t15"() {
L0:
  %t0 = call i32 @"?w15@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"t16"() {
L0:
  %t0 = call i32 @"?w16@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"t17"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"??$w17@H@@YA?AUW@@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 1)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"t18"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  store i32 1, ptr %m0, align 4
  call void @"??$w18@H@@YA?AUW@@$$QEAH@Z"(ptr sret([4 x i8]) align 4 %m1, ptr %m0)
  %t0 = load i32, ptr %m1, align 4
  ret i32 %t0
}

define dso_local i32 @"t19"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = sitofp i32 1 to double
  call void @"?w19@@YA?AUW@@N@Z"(ptr sret([4 x i8]) align 4 %m0, double %t0)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"t20"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  call void @"?f@F@@QEAA?AUW@@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 %m1)
  %t0 = load i32, ptr %m1, align 4
  ret i32 %t0
}

define dso_local i32 @"t21"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v102 = alloca i32, align 4
  store i32 1, ptr %v102, align 4
  call void @"??$w18@AEAH@@YA?AUW@@AEAH@Z"(ptr sret([4 x i8]) align 4 %m0, ptr %v102)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v104 = alloca i32, align 4
  store i32 0, ptr %v104, align 4
  %t0 = load i32, ptr %v104, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"t0"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v104, align 4
  %t4 = load i32, ptr %v104, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"t1"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v104, align 4
  %t8 = load i32, ptr %v104, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"t2"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v104, align 4
  %t12 = load i32, ptr %v104, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"t3"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v104, align 4
  %t16 = load i32, ptr %v104, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"t4"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v104, align 4
  %t20 = load i32, ptr %v104, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"t5"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v104, align 4
  %t24 = load i32, ptr %v104, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"t6"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v104, align 4
  %t28 = load i32, ptr %v104, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"t7"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v104, align 4
  %t32 = load i32, ptr %v104, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"t8"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v104, align 4
  %t36 = load i32, ptr %v104, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"t9"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v104, align 4
  %t40 = load i32, ptr %v104, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"t10"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v104, align 4
  %t44 = load i32, ptr %v104, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"t11"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v104, align 4
  %t48 = load i32, ptr %v104, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"t12"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v104, align 4
  %t52 = load i32, ptr %v104, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"t13"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v104, align 4
  %t56 = load i32, ptr %v104, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"t14"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v104, align 4
  %t60 = load i32, ptr %v104, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"t15"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v104, align 4
  %t64 = load i32, ptr %v104, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"t16"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v104, align 4
  %t68 = load i32, ptr %v104, align 4
  %t69 = mul i32 %t68, 31
  %t70 = call i32 @"t17"()
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v104, align 4
  %t72 = load i32, ptr %v104, align 4
  %t73 = mul i32 %t72, 31
  %t74 = call i32 @"t18"()
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v104, align 4
  %t76 = load i32, ptr %v104, align 4
  %t77 = mul i32 %t76, 31
  %t78 = call i32 @"t19"()
  %t79 = add i32 %t77, %t78
  store i32 %t79, ptr %v104, align 4
  %t80 = load i32, ptr %v104, align 4
  %t81 = mul i32 %t80, 31
  %t82 = call i32 @"t20"()
  %t83 = add i32 %t81, %t82
  store i32 %t83, ptr %v104, align 4
  %t84 = load i32, ptr %v104, align 4
  %t85 = mul i32 %t84, 31
  %t86 = call i32 @"t21"()
  %t87 = add i32 %t85, %t86
  store i32 %t87, ptr %v104, align 4
  %t88 = load i32, ptr %v104, align 4
  %t89 = lshr i32 %t88, 1
  ret i32 %t89
}

define linkonce_odr dso_local ptr @"??$?0H@W@@QEAA@$$QEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 4, %t2
  %t4 = zext i1 false to i64
  %t5 = add i64 %t3, %t4
  %t6 = trunc i64 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??$?0H@W@@QEAA@$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?1??w1@@YA?AUW@@XZ@@W@@QEAA@$$QEAV<lambda_1>@?1??w1@@YA?AU0@XZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 1, %t2
  %t4 = zext i1 false to i64
  %t5 = add i64 %t3, %t4
  %t6 = trunc i64 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??$?0V<lambda_1>@?1??w1@@YA?AUW@@XZ@@W@@QEAA@$$QEAV<lambda_1>@?1??w1@@YA?AU0@XZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0W4E@@@W@@QEAA@$$QEAW4E@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 4, %t2
  %t4 = zext i1 false to i64
  %t5 = add i64 %t3, %t4
  %t6 = trunc i64 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??$?0W4E@@@W@@QEAA@$$QEAW4E@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UA@@@W@@QEAA@$$QEAUA@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 4, %t2
  %t4 = zext i1 false to i64
  %t5 = add i64 %t3, %t4
  %t6 = trunc i64 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??$?0UA@@@W@@QEAA@$$QEAUA@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAH@W@@QEAA@AEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 4, %t2
  %t4 = zext i1 true to i64
  %t5 = add i64 %t3, %t4
  %t6 = trunc i64 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??$?0AEAH@W@@QEAA@AEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0$$CBH@W@@QEAA@$$QEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 4, %t2
  %t4 = zext i1 false to i64
  %t5 = add i64 %t3, %t4
  %t6 = trunc i64 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??$?0$$CBH@W@@QEAA@$$QEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0PEAH@W@@QEAA@$$QEAPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 8, %t2
  %t4 = zext i1 false to i64
  %t5 = add i64 %t3, %t4
  %t6 = trunc i64 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??$?0PEAH@W@@QEAA@$$QEAPEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0QEBD@W@@QEAA@$$QEBQEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 8, %t2
  %t4 = zext i1 false to i64
  %t5 = add i64 %t3, %t4
  %t6 = trunc i64 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??$?0QEBD@W@@QEAA@$$QEBQEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0PEQA@@H@W@@QEAA@$$QEAPEQA@@H@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 4, %t2
  %t4 = zext i1 false to i64
  %t5 = add i64 %t3, %t4
  %t6 = trunc i64 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??$?0PEQA@@H@W@@QEAA@$$QEAPEQA@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AECH@W@@QEAA@AECH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 4, %t2
  %t4 = zext i1 true to i64
  %t5 = add i64 %t3, %t4
  %t6 = trunc i64 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??$?0AECH@W@@QEAA@AECH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0$$BY01H@W@@QEAA@$$QEAY01H@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 8, %t2
  %t4 = zext i1 false to i64
  %t5 = add i64 %t3, %t4
  %t6 = trunc i64 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??$?0$$BY01H@W@@QEAA@$$QEAY01H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEBH@W@@QEAA@AEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 4, %t2
  %t4 = zext i1 true to i64
  %t5 = add i64 %t3, %t4
  %t6 = trunc i64 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??$?0AEBH@W@@QEAA@AEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAN@W@@QEAA@AEAN@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 8, %t2
  %t4 = zext i1 true to i64
  %t5 = add i64 %t3, %t4
  %t6 = trunc i64 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??$?0AEAN@W@@QEAA@AEAN@Z" = comdat any

define linkonce_odr dso_local void @"??$w17@H@@YA?AUW@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %v64 = alloca i32, align 4
  store i32 %a0, ptr %v64, align 4
  %t0 = call ptr @"??$?0H@W@@QEAA@$$QEAH@Z"(ptr %ret, ptr %v64)
  ret void
}

$"??$w17@H@@YA?AUW@@H@Z" = comdat any

define linkonce_odr dso_local void @"??$w18@H@@YA?AUW@@$$QEAH@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %v68, align 8
  %t1 = call ptr @"??$?0H@W@@QEAA@$$QEAH@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$w18@H@@YA?AUW@@$$QEAH@Z" = comdat any

define linkonce_odr dso_local void @"?f@F@@QEAA?AUW@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$?0AEAH@W@@QEAA@AEAH@Z"(ptr %ret, ptr %t0)
  ret void
}

$"?f@F@@QEAA?AUW@@XZ" = comdat any

define linkonce_odr dso_local void @"??$w18@AEAH@@YA?AUW@@AEAH@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %v68, align 8
  %t1 = call ptr @"??$?0AEAH@W@@QEAA@AEAH@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$w18@AEAH@@YA?AUW@@AEAH@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@"static.36.0" = internal global i32 3, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

