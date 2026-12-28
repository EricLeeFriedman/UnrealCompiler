target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a@n5@@3PAHA" = dso_local global [1 x i32] zeroinitializer, align 4

@"?a@n6@@3PAHA" = dso_local global [4 x i32] zeroinitializer, align 4

@"?a@n7@@3PAHA" = dso_local global [4 x i32] zeroinitializer, align 4

@"?a@n8@@3PAHA" = dso_local global [216 x i32] zeroinitializer, align 4

@"?a@n19@@3PAHA" = dso_local global [81 x i32] zeroinitializer, align 4

@"?a@n20@@3PAHA" = dso_local global [1 x i32] zeroinitializer, align 4

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@H$01@n0@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@H$03@n1@@YAHH@Z"(i32 1)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$f@D$00@n1@@YAHD@Z"(i8 97)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@H$00@n3@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@D$00@n4@@YAHD@Z"(i8 99)
  ret i32 %t0
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %t0 = trunc i64 16 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %t0 = trunc i64 16 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  %t0 = trunc i64 864 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@n9@@YAHXZ"() {
L0:
  %v97 = alloca i32, align 4
  store i32 10110, ptr %v97, align 4
  %t0 = load i32, ptr %v97, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n10@@YAHXZ"() {
L0:
  %v109 = alloca i32, align 4
  store i32 911, ptr %v109, align 4
  %t0 = load i32, ptr %v109, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n11@@YAHXZ"() {
L0:
  %v116 = alloca i32, align 4
  store i32 55, ptr %v116, align 4
  %t0 = load i32, ptr %v116, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n12@@YAHXZ"() {
L0:
  %v123 = alloca i32, align 4
  store i32 13, ptr %v123, align 4
  %t0 = load i32, ptr %v123, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n13@@YAHXZ"() {
L0:
  %v129 = alloca i32, align 4
  store i32 184, ptr %v129, align 4
  %t0 = load i32, ptr %v129, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n14@@YAHXZ"() {
L0:
  %v137 = alloca i32, align 4
  store i32 108, ptr %v137, align 4
  %t0 = load i32, ptr %v137, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n15@@YAHXZ"() {
L0:
  ret i32 14
}

define dso_local i32 @"?run@n16@@YAHXZ"() {
L0:
  %v158 = alloca i32, align 4
  %t0 = call i32 @"?f@n16@@YAHXZ"()
  store i32 %t0, ptr %v158, align 4
  %t1 = load i32, ptr %v158, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@n17@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@D@n17@@YAHD@Z"(i8 99)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"??$f@H@n17@@YAHH@Z"(i32 1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$g@D@n17@@YAHD@Z"(i8 99)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$g@H@n17@@YAHH@Z"(i32 1)
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@n18@@YAHXZ"() {
L0:
  %v194 = alloca i32, align 4
  %t0 = call i32 @"?f@n18@@YAHXZ"()
  store i32 %t0, ptr %v194, align 4
  %t1 = load i32, ptr %v194, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@n19@@YAHXZ"() {
L0:
  %t0 = trunc i64 324 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@n20@@YAHXZ"() {
L0:
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@n21@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@H$00@n21@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v218 = alloca i32, align 4
  store i32 0, ptr %v218, align 4
  %t0 = load i32, ptr %v218, align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v218, align 4
  %t4 = load i32, ptr %v218, align 4
  %t5 = mul nsw i32 %t4, 7
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v218, align 4
  %t8 = load i32, ptr %v218, align 4
  %t9 = mul nsw i32 %t8, 7
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v218, align 4
  %t12 = load i32, ptr %v218, align 4
  %t13 = mul nsw i32 %t12, 7
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v218, align 4
  %t16 = load i32, ptr %v218, align 4
  %t17 = mul nsw i32 %t16, 7
  %t18 = call i32 @"?run@n4@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v218, align 4
  %t20 = load i32, ptr %v218, align 4
  %t21 = mul nsw i32 %t20, 7
  %t22 = call i32 @"?run@n5@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v218, align 4
  %t24 = load i32, ptr %v218, align 4
  %t25 = mul nsw i32 %t24, 7
  %t26 = call i32 @"?run@n6@@YAHXZ"()
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v218, align 4
  %t28 = load i32, ptr %v218, align 4
  %t29 = mul nsw i32 %t28, 7
  %t30 = call i32 @"?run@n7@@YAHXZ"()
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v218, align 4
  %t32 = load i32, ptr %v218, align 4
  %t33 = mul nsw i32 %t32, 7
  %t34 = call i32 @"?run@n8@@YAHXZ"()
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v218, align 4
  %t36 = load i32, ptr %v218, align 4
  %t37 = mul nsw i32 %t36, 7
  %t38 = call i32 @"?run@n9@@YAHXZ"()
  %t39 = add nsw i32 %t37, %t38
  store i32 %t39, ptr %v218, align 4
  %t40 = load i32, ptr %v218, align 4
  %t41 = mul nsw i32 %t40, 7
  %t42 = call i32 @"?run@n10@@YAHXZ"()
  %t43 = add nsw i32 %t41, %t42
  store i32 %t43, ptr %v218, align 4
  %t44 = load i32, ptr %v218, align 4
  %t45 = mul nsw i32 %t44, 7
  %t46 = call i32 @"?run@n11@@YAHXZ"()
  %t47 = add nsw i32 %t45, %t46
  store i32 %t47, ptr %v218, align 4
  %t48 = load i32, ptr %v218, align 4
  %t49 = mul nsw i32 %t48, 7
  %t50 = call i32 @"?run@n12@@YAHXZ"()
  %t51 = add nsw i32 %t49, %t50
  store i32 %t51, ptr %v218, align 4
  %t52 = load i32, ptr %v218, align 4
  %t53 = mul nsw i32 %t52, 7
  %t54 = call i32 @"?run@n13@@YAHXZ"()
  %t55 = add nsw i32 %t53, %t54
  store i32 %t55, ptr %v218, align 4
  %t56 = load i32, ptr %v218, align 4
  %t57 = mul nsw i32 %t56, 7
  %t58 = call i32 @"?run@n14@@YAHXZ"()
  %t59 = add nsw i32 %t57, %t58
  store i32 %t59, ptr %v218, align 4
  %t60 = load i32, ptr %v218, align 4
  %t61 = mul nsw i32 %t60, 7
  %t62 = call i32 @"?run@n15@@YAHXZ"()
  %t63 = add nsw i32 %t61, %t62
  store i32 %t63, ptr %v218, align 4
  %t64 = load i32, ptr %v218, align 4
  %t65 = mul nsw i32 %t64, 7
  %t66 = call i32 @"?run@n16@@YAHXZ"()
  %t67 = add nsw i32 %t65, %t66
  store i32 %t67, ptr %v218, align 4
  %t68 = load i32, ptr %v218, align 4
  %t69 = mul nsw i32 %t68, 7
  %t70 = call i32 @"?run@n17@@YAHXZ"()
  %t71 = add nsw i32 %t69, %t70
  store i32 %t71, ptr %v218, align 4
  %t72 = load i32, ptr %v218, align 4
  %t73 = mul nsw i32 %t72, 7
  %t74 = call i32 @"?run@n18@@YAHXZ"()
  %t75 = add nsw i32 %t73, %t74
  store i32 %t75, ptr %v218, align 4
  %t76 = load i32, ptr %v218, align 4
  %t77 = mul nsw i32 %t76, 7
  %t78 = call i32 @"?run@n19@@YAHXZ"()
  %t79 = add nsw i32 %t77, %t78
  store i32 %t79, ptr %v218, align 4
  %t80 = load i32, ptr %v218, align 4
  %t81 = mul nsw i32 %t80, 7
  %t82 = call i32 @"?run@n20@@YAHXZ"()
  %t83 = add nsw i32 %t81, %t82
  store i32 %t83, ptr %v218, align 4
  %t84 = load i32, ptr %v218, align 4
  %t85 = mul nsw i32 %t84, 7
  %t86 = call i32 @"?run@n21@@YAHXZ"()
  %t87 = add nsw i32 %t85, %t86
  store i32 %t87, ptr %v218, align 4
  %t88 = load i32, ptr %v218, align 4
  ret i32 %t88
}

define linkonce_odr dso_local i32 @"??$f@H$01@n0@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  ret i32 2
}

$"??$f@H$01@n0@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H$03@n1@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  ret i32 4
}

$"??$f@H$03@n1@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@D$00@n1@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v23 = alloca i8, align 1
  store i8 %a0, ptr %v23, align 1
  ret i32 1
}

$"??$f@D$00@n1@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H$00@n3@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  ret i32 1
}

$"??$f@H$00@n3@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@D$00@n4@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v50 = alloca i8, align 1
  store i8 %a0, ptr %v50, align 1
  ret i32 1
}

$"??$f@D$00@n4@@YAHD@Z" = comdat any

define internal void @"lambda.1"(ptr %closure, ptr sret([1 x i8]) align 1 %ret, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v155 = alloca i8, align 1
  store i8 %a0, ptr %v155, align 1
  %t0 = load i8, ptr %v155, align 1
  store i8 %t0, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 1, i1 false)
  ret void
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v155 = alloca ptr, align 8
  %v156 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v155, align 8
  store i32 %a0, ptr %v156, align 4
  %t0 = load ptr, ptr %v155, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v156, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = trunc i64 1 to i32
  %t7 = add nsw i32 %t5, %t6
  %t8 = trunc i64 4 to i32
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define internal void @"lambda.4"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v155 = alloca i32, align 4
  store i32 %a0, ptr %v155, align 4
  %t0 = load i32, ptr %v155, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define internal i32 @"lambda.6"(ptr %closure, i8 %a0) {
L0:
  %v155 = alloca ptr, align 8
  %v156 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v155, align 8
  store i8 %a0, ptr %v156, align 1
  %t0 = load ptr, ptr %v155, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i8, ptr %v156, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = add nsw i32 %t2, %t4
  %t6 = trunc i64 4 to i32
  %t7 = add nsw i32 %t5, %t6
  %t8 = trunc i64 1 to i32
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?f@n16@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %v154 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v154, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.1"(ptr %v154, ptr sret([1 x i8]) align 1 %m1, i8 1)
  %t0 = call i32 @"lambda.3"(ptr %m1, i32 2)
  %t1 = mul nsw i32 %t0, 1000
  call void @"lambda.4"(ptr %v154, ptr sret([4 x i8]) align 4 %m2, i32 3)
  %t2 = call i32 @"lambda.6"(ptr %m2, i8 4)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?f@n16@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@D@n17@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v166 = alloca i8, align 1
  store i8 %a0, ptr %v166, align 1
  ret i32 1
}

$"??$f@D@n17@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@n17@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v170 = alloca i32, align 4
  store i32 %a0, ptr %v170, align 4
  ret i32 2
}

$"??$f@H@n17@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@D@n17@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v174 = alloca i8, align 1
  store i8 %a0, ptr %v174, align 1
  ret i32 1
}

$"??$g@D@n17@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@n17@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v178 = alloca i32, align 4
  store i32 %a0, ptr %v178, align 4
  ret i32 2
}

$"??$g@H@n17@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@n18@@YAHXZ"() comdat {
L0:
  %v192 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$?RN@Fn@n18@@QEBAHN@Z"(ptr %v192, double 0x3FF0000000000000)
  %t1 = call i32 @"??RFn@n18@@QEBAHD@Z"(ptr %v192, i8 99)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$?RH@Fn@n18@@QEBAHH@Z"(ptr %v192, i32 2)
  %t4 = add nsw i32 %t2, %t3
  %t5 = trunc i32 3 to i16
  %t6 = call i32 @"??$?RF@Fn@n18@@QEBAHF@Z"(ptr %v192, i16 %t5)
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"?f@n18@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@H$00@n21@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v213 = alloca i32, align 4
  store i32 %a0, ptr %v213, align 4
  ret i32 1
}

$"??$f@H$00@n21@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RN@Fn@n18@@QEBAHN@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v186 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v186, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$?RN@Fn@n18@@QEBAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??RFn@n18@@QEBAHD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v189 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v189, align 1
  ret i32 50
}

$"??RFn@n18@@QEBAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RH@Fn@n18@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v186 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v186, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$?RH@Fn@n18@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RF@Fn@n18@@QEBAHF@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v186 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v186, align 2
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$?RF@Fn@n18@@QEBAHF@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

