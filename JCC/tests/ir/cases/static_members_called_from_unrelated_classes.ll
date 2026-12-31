target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 0, ptr %m0, align 4
  %t0 = trunc i32 1 to i16
  %t1 = call i32 @"??$call@F@?$S3@UA@n0@@@n0@@QEBAHF@Z"(ptr %m0, i16 %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 0, ptr %m0, align 4
  %t0 = call i32 @"??$call@H@?$S3@UA@n1@@@n1@@QEBAHH@Z"(ptr %m0, i32 0)
  ret i32 %t0
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 0, ptr %m0, align 4
  %t0 = trunc i32 1 to i16
  %t1 = call i32 @"??$call@F@?$S3@UA@n2@@@n2@@QEBAHF@Z"(ptr %m0, i16 %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 0, ptr %m0, align 4
  %t0 = trunc i32 1 to i16
  %t1 = sext i16 %t0 to i32
  %t2 = call i32 @"?call@S3@n3@@QEBAHH@Z"(ptr %m0, i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 0, ptr %m0, align 4
  %t0 = trunc i32 1 to i16
  %t1 = call i32 @"??$call@F@?$S3@UA@n4@@@n4@@QEBAHF@Z"(ptr %m0, i16 %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 0, ptr %m0, align 4
  %t0 = trunc i32 1 to i16
  %t1 = call i32 @"??$call@F@?$S3@UA@n5@@@n5@@QEBAHF@Z"(ptr %m0, i16 %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?call@S3@n6@@QEAAHXZ"(ptr %m0)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?c2@S3@n6@@QEAAHXZ"(ptr %m1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = call i32 @"?call@B@n7@@QEAAHXZ"(ptr %m0)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?c@I@D@n7@@QEAAHXZ"(ptr %m1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?c@I@C@n8@@QEAAHXZ"(ptr %m0)
  %t1 = call i32 @"?d@I@C@n8@@QEAAHXZ"(ptr %m1)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@n9@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = call i32 @"?c@?$C@UA@n9@@@n9@@QEAAHXZ"(ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  %t1 = call i32 @"?d@?$C@UA@n9@@@n9@@QEAAHXZ"(ptr %m1)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@n10@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = call i32 @"?c@?$C@UA@n10@@@n10@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@n11@@YAHXZ"() {
L0:
  %v209 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$C@UA@n11@@@n11@@QEAA@XZ"(ptr %v209)
  %t1 = load i32, ptr %v209, align 4
  %t2 = call i32 @"??B?$C@UA@n11@@@n11@@QEAAHXZ"(ptr %v209)
  %t3 = add nsw i32 %t1, %t2
  call void @"??1?$C@UA@n11@@@n11@@QEAA@XZ"(ptr %v209)
  ret i32 %t3
}

define dso_local i32 @"?run@n12@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?c@?$C@UA@n12@@@n12@@SAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?d@?$C@UA@n12@@@n12@@QEAAHXZ"(ptr %m0)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@n13@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?call@S3@n13@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@n14@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = call i32 (...) @"?m@A@n14@@SAHZZ"(i32 0)
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@n15@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@S3@n15@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@n16@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = call i32 @"?f@S3@n16@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@n17@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$f@H@S3@n17@@QEAAHH@Z"(ptr %m0, i32 0)
  ret i32 %t0
}

define dso_local i32 @"?run@n18@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@S3@n18@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@n19@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@S3@n19@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@n20@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@S3@n20@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v332 = alloca i32, align 4
  store i32 7, ptr %v332, align 4
  %t0 = load i32, ptr %v332, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v332, align 4
  %t4 = load i32, ptr %v332, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v332, align 4
  %t8 = load i32, ptr %v332, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v332, align 4
  %t12 = load i32, ptr %v332, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v332, align 4
  %t16 = load i32, ptr %v332, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v332, align 4
  %t20 = load i32, ptr %v332, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@n5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v332, align 4
  %t24 = load i32, ptr %v332, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@n6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v332, align 4
  %t28 = load i32, ptr %v332, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?run@n7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v332, align 4
  %t32 = load i32, ptr %v332, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@n8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v332, align 4
  %t36 = load i32, ptr %v332, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?run@n9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v332, align 4
  %t40 = load i32, ptr %v332, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@n10@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v332, align 4
  %t44 = load i32, ptr %v332, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?run@n11@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v332, align 4
  %t48 = load i32, ptr %v332, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?run@n12@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v332, align 4
  %t52 = load i32, ptr %v332, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?run@n13@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v332, align 4
  %t56 = load i32, ptr %v332, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?run@n14@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v332, align 4
  %t60 = load i32, ptr %v332, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?run@n15@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v332, align 4
  %t64 = load i32, ptr %v332, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?run@n16@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v332, align 4
  %t68 = load i32, ptr %v332, align 4
  %t69 = mul i32 %t68, 31
  %t70 = call i32 @"?run@n17@@YAHXZ"()
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v332, align 4
  %t72 = load i32, ptr %v332, align 4
  %t73 = mul i32 %t72, 31
  %t74 = call i32 @"?run@n18@@YAHXZ"()
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v332, align 4
  %t76 = load i32, ptr %v332, align 4
  %t77 = mul i32 %t76, 31
  %t78 = call i32 @"?run@n19@@YAHXZ"()
  %t79 = add i32 %t77, %t78
  store i32 %t79, ptr %v332, align 4
  %t80 = load i32, ptr %v332, align 4
  %t81 = mul i32 %t80, 31
  %t82 = call i32 @"?run@n20@@YAHXZ"()
  %t83 = add i32 %t81, %t82
  store i32 %t83, ptr %v332, align 4
  %t84 = load i32, ptr %v332, align 4
  ret i32 %t84
}

define linkonce_odr dso_local i32 @"??$call@F@?$S3@UA@n0@@@n0@@QEBAHF@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v26, align 2
  %t0 = call i32 (...) @"?m@A@n0@@SAHZZ"(i32 0)
  ret i32 %t0
}

$"??$call@F@?$S3@UA@n0@@@n0@@QEBAHF@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@H@?$S3@UA@n1@@@n1@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v43, align 4
  %t0 = load i32, ptr %v43, align 4
  %t1 = call i32 (...) @"?m@A@n1@@SAHZZ"(i32 %t0)
  ret i32 %t1
}

$"??$call@H@?$S3@UA@n1@@@n1@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@F@?$S3@UA@n2@@@n2@@QEBAHF@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v62 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v62, align 2
  %t0 = call i32 (...) @"?m@A@n2@@SAHZZ"(i32 0)
  ret i32 %t0
}

$"??$call@F@?$S3@UA@n2@@@n2@@QEBAHF@Z" = comdat any

define linkonce_odr dso_local i32 @"?call@S3@n3@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v78 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v78, align 4
  %t0 = call i32 (...) @"?m@A@n3@@SAHZZ"(i32 0)
  ret i32 %t0
}

$"?call@S3@n3@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@F@?$S3@UA@n4@@@n4@@QEBAHF@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v98 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v98, align 2
  %t0 = call i32 (...) @"?m@A@n4@@SAHZZ"(i32 0)
  ret i32 %t0
}

$"??$call@F@?$S3@UA@n4@@@n4@@QEBAHF@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@F@?$S3@UA@n5@@@n5@@QEBAHF@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v117 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v117, align 2
  %t0 = call i32 (...) @"?m@A@n5@@SAHZZ"(i32 0)
  ret i32 %t0
}

$"??$call@F@?$S3@UA@n5@@@n5@@QEBAHF@Z" = comdat any

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %t0 = call i32 (...) @"?m@A@n6@@SAHZZ"(i32 0)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?call@S3@n6@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"lambda.0"(ptr %m0)
  ret i32 %t0
}

$"?call@S3@n6@@QEAAHXZ" = comdat any

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %t0 = call i32 (...) @"?m@A@n6@@SAHZZ"(i32 0)
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?c2@S3@n6@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"lambda.1"(ptr %m0)
  ret i32 %t0
}

$"?c2@S3@n6@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?call@B@n7@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?m@A@n7@@QEBAHH@Z"(ptr %t0, i32 0)
  ret i32 %t1
}

$"?call@B@n7@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?c@I@D@n7@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 (...) @"?m@A@n7@@SAHZZ"(i32 0)
  ret i32 %t0
}

$"?c@I@D@n7@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?c@I@C@n8@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 (...) @"?m@A@n8@@SAHZZ"(i32 0)
  ret i32 %t0
}

$"?c@I@C@n8@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?d@I@C@n8@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 (...) @"?m@A@n8@@SAHZZ"(i32 0)
  ret i32 %t0
}

$"?d@I@C@n8@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?c@?$C@UA@n9@@@n9@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?m@A@n9@@QEBAHH@Z"(ptr %t0, i32 0)
  ret i32 %t1
}

$"?c@?$C@UA@n9@@@n9@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?d@?$C@UA@n9@@@n9@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?m@A@n9@@QEBAHH@Z"(ptr %t0, i32 0)
  ret i32 %t1
}

$"?d@?$C@UA@n9@@@n9@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?c@?$C@UA@n10@@@n10@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?m@A@n10@@QEBAHH@Z"(ptr %t0, i32 0)
  ret i32 %t1
}

$"?c@?$C@UA@n10@@@n10@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$C@UA@n11@@@n11@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 (...) @"?m@A@n11@@SAHZZ"(i32 0)
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$C@UA@n11@@@n11@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??B?$C@UA@n11@@@n11@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 (...) @"?m@A@n11@@SAHZZ"(i32 0)
  ret i32 %t0
}

$"??B?$C@UA@n11@@@n11@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??1?$C@UA@n11@@@n11@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 (...) @"?m@A@n11@@SAHZZ"(i32 0)
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$C@UA@n11@@@n11@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?c@?$C@UA@n12@@@n12@@SAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"?c@?$C@UA@n12@@@n12@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?d@?$C@UA@n12@@@n12@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"?d@?$C@UA@n12@@@n12@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?call@S3@n13@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?g@L@?1??call@S3@n13@@QEAAHXZ@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

$"?call@S3@n13@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?m@A@n14@@SAHZZ"(...) comdat {
L0:
  ret i32 400
}

$"?m@A@n14@@SAHZZ" = comdat any

define linkonce_odr dso_local i32 @"?f@S3@n15@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v259 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 300, ptr %v259, align 4
  %t0 = load i32, ptr %v259, align 4
  ret i32 %t0
}

$"?f@S3@n15@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@S3@n16@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 (...) @"?m@?$A@D@n16@@SAHZZ"(i32 0)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?m@?$A@H@n16@@QEBAHH@Z"(ptr %t1, i32 1)
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"?f@S3@n16@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@S3@n17@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v284 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v284, align 4
  %t0 = load i32, ptr %v284, align 4
  %t1 = call i32 (...) @"?m@A@n17@@SAHZZ"(i32 %t0)
  ret i32 %t1
}

$"??$f@H@S3@n17@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@S3@n18@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?m@Z@n18@@QEBAHH@Z"(ptr %t0, i32 0)
  ret i32 %t1
}

$"?f@S3@n18@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@S3@n19@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 (...) @"??$m@H@A@n19@@SAHZZ"(i32 0)
  ret i32 %t0
}

$"?f@S3@n19@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@S3@n20@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i32 0 to i16
  %t1 = call i32 @"?m@A@n20@@SAHF@Z"(i16 %t0)
  %t2 = trunc i32 1 to i16
  %t3 = call i32 @"?m@A@n20@@SAHF@Z"(i16 %t2)
  %t4 = add nsw i32 %t1, %t3
  %t5 = trunc i32 2 to i16
  %t6 = call i32 @"?m@A@n20@@SAHF@Z"(i16 %t5)
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"?f@S3@n20@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?m@A@n0@@SAHZZ"(...) comdat {
L0:
  ret i32 400
}

$"?m@A@n0@@SAHZZ" = comdat any

define linkonce_odr dso_local i32 @"?m@A@n1@@SAHZZ"(...) comdat {
L0:
  ret i32 400
}

$"?m@A@n1@@SAHZZ" = comdat any

define linkonce_odr dso_local i32 @"?m@A@n2@@SAHZZ"(...) comdat {
L0:
  ret i32 400
}

$"?m@A@n2@@SAHZZ" = comdat any

define linkonce_odr dso_local i32 @"?m@A@n3@@SAHZZ"(...) comdat {
L0:
  ret i32 400
}

$"?m@A@n3@@SAHZZ" = comdat any

define linkonce_odr dso_local i32 @"?m@A@n4@@SAHZZ"(...) comdat {
L0:
  ret i32 400
}

$"?m@A@n4@@SAHZZ" = comdat any

define linkonce_odr dso_local i32 @"?m@A@n5@@SAHZZ"(...) comdat {
L0:
  ret i32 400
}

$"?m@A@n5@@SAHZZ" = comdat any

define linkonce_odr dso_local i32 @"?m@A@n6@@SAHZZ"(...) comdat {
L0:
  ret i32 400
}

$"?m@A@n6@@SAHZZ" = comdat any

define linkonce_odr dso_local i32 @"?m@A@n7@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v139 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v139, align 4
  ret i32 100
}

$"?m@A@n7@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@A@n7@@SAHZZ"(...) comdat {
L0:
  ret i32 400
}

$"?m@A@n7@@SAHZZ" = comdat any

define linkonce_odr dso_local i32 @"?m@A@n8@@SAHZZ"(...) comdat {
L0:
  ret i32 400
}

$"?m@A@n8@@SAHZZ" = comdat any

define linkonce_odr dso_local i32 @"?m@A@n9@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v170 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v170, align 4
  ret i32 100
}

$"?m@A@n9@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@A@n10@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v184 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v184, align 4
  ret i32 100
}

$"?m@A@n10@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@A@n11@@SAHZZ"(...) comdat {
L0:
  ret i32 400
}

$"?m@A@n11@@SAHZZ" = comdat any

define linkonce_odr dso_local i32 @"?g@L@?1??call@S3@n13@@QEAAHXZ@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 (...) @"?m@A@n13@@SAHZZ"(i32 0)
  ret i32 %t0
}

$"?g@L@?1??call@S3@n13@@QEAAHXZ@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?m@?$A@D@n16@@SAHZZ"(...) comdat {
L0:
  ret i32 400
}

$"?m@?$A@D@n16@@SAHZZ" = comdat any

define linkonce_odr dso_local i32 @"?m@?$A@H@n16@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v267 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v267, align 4
  ret i32 100
}

$"?m@?$A@H@n16@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@A@n17@@SAHZZ"(...) comdat {
L0:
  ret i32 400
}

$"?m@A@n17@@SAHZZ" = comdat any

define linkonce_odr dso_local i32 @"?m@Z@n18@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v291 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v291, align 4
  ret i32 100
}

$"?m@Z@n18@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@H@A@n19@@SAHZZ"(...) comdat {
L0:
  ret i32 400
}

$"??$m@H@A@n19@@SAHZZ" = comdat any

define linkonce_odr dso_local i32 @"?m@A@n20@@SAHF@Z"(i16 %a0) comdat {
L0:
  %v325 = alloca i16, align 2
  store i16 %a0, ptr %v325, align 2
  ret i32 5
}

$"?m@A@n20@@SAHF@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@A@n13@@SAHZZ"(...) comdat {
L0:
  ret i32 400
}

$"?m@A@n13@@SAHZZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

