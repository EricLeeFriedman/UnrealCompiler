target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?pg@GG@@3P6AHH@ZEA" = dso_local global <{ ptr }> <{ ptr @"?gg@@YAHH@Z" }>, align 8

@"?ph@GG@@3P6AHH@ZEA" = dso_local global <{ ptr }> <{ ptr @"?gg@GG@@YAHH@Z" }>, align 8

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?f@N@V@U@@YAHUA@123@@Z"(i8 %a0) {
L0:
  %v16 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v16, align 1
  ret i32 1
}

define dso_local i32 @"?f@N@U@@YAHH@Z"(i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  ret i32 3
}

define dso_local i32 @"?h@N@U@@YAHUB@12@@Z"(i8 %a0) {
L0:
  %v25 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v25, align 1
  ret i32 5
}

define dso_local i32 @"?x1@D1@@YAHH@Z"(i32 %a0) {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  ret i32 1
}

define dso_local i32 @"?x2@D2@@YAHH@Z"(i32 %a0) {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  ret i32 2
}

define dso_local i32 @"?x1@D3@@YAHN@Z"(double %a0) {
L0:
  %v35 = alloca double, align 8
  store double %a0, ptr %v35, align 8
  ret i32 3
}

define dso_local i32 @"?c@D3@@YAHXZ"() {
L0:
  %t0 = sitofp i32 1 to double
  %t1 = call i32 @"?x1@D3@@YAHN@Z"(double %t0)
  ret i32 %t1
}

define dso_local i32 @"?c2@D3@@YAHXZ"() {
L0:
  %t0 = call i32 @"?x2@D2@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?y@O@@YAHH@Z"(i32 %a0) {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  ret i32 1
}

define dso_local i32 @"?y@J@I@O@@YAHN@Z"(double %a0) {
L0:
  %v45 = alloca double, align 8
  store double %a0, ptr %v45, align 8
  ret i32 2
}

define dso_local i32 @"?c@K@I@O@@YAHXZ"() {
L0:
  %t0 = sitofp i32 1 to double
  %t1 = call i32 @"?y@J@I@O@@YAHN@Z"(double %t0)
  ret i32 %t1
}

define dso_local i32 @"?z@P1@@YAHJ@Z"(i32 %a0) {
L0:
  %v51 = alloca i32, align 4
  store i32 %a0, ptr %v51, align 4
  ret i32 1
}

define dso_local i32 @"?z@P2@@YAHH@Z"(i32 %a0) {
L0:
  %v54 = alloca i32, align 4
  store i32 %a0, ptr %v54, align 4
  ret i32 2
}

define dso_local i32 @"?z3@@YAHXZ"() {
L0:
  %t0 = call i32 @"?z@P2@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?q@QI@Q@@YAHW4F@12@@Z"(i32 %a0) {
L0:
  %v71 = alloca i32, align 4
  store i32 %a0, ptr %v71, align 4
  ret i32 1
}

define dso_local i32 @"?q2@Q@@YAHW4F@QI@1@@Z"(i32 %a0) {
L0:
  %v73 = alloca i32, align 4
  store i32 %a0, ptr %v73, align 4
  ret i32 2
}

define dso_local i32 @"?q@Q@@YAHW4E@1@@Z"(i32 %a0) {
L0:
  %v75 = alloca i32, align 4
  store i32 %a0, ptr %v75, align 4
  ret i32 3
}

define dso_local i32 @"?q3@Q@@YAHW4G@S@QI@1@@Z"(i32 %a0) {
L0:
  %v77 = alloca i32, align 4
  store i32 %a0, ptr %v77, align 4
  ret i32 4
}

define dso_local i32 @"?ll@L@@YAHUZ@1@@Z"(i8 %a0) {
L0:
  %v118 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v118, align 1
  ret i32 1
}

define dso_local i32 @"?ov@@YAHN@Z"(double %a0) {
L0:
  %v120 = alloca double, align 8
  store double %a0, ptr %v120, align 8
  ret i32 1
}

define dso_local i32 @"?ov@@YAHH@Z"(i32 %a0) {
L0:
  %v126 = alloca i32, align 4
  store i32 %a0, ptr %v126, align 4
  ret i32 2
}

define dso_local i32 @"?oy@L2@@YAHAEBUY@1@@Z"(ptr %a0) {
L0:
  %v131 = alloca ptr, align 8
  store ptr %a0, ptr %v131, align 8
  ret i32 1
}

define dso_local i32 @"?oy@L2@@YAH$$QEAUY@1@@Z"(ptr %a0) {
L0:
  %v138 = alloca ptr, align 8
  store ptr %a0, ptr %v138, align 8
  ret i32 2
}

define dso_local i32 @"??HL3@@YAHAEBUY@0@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v143 = alloca ptr, align 8
  %v144 = alloca i32, align 4
  store ptr %a0, ptr %v143, align 8
  store i32 %a1, ptr %v144, align 4
  ret i32 1
}

define dso_local i32 @"??HL3@@YAH$$QEAUY@0@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v155 = alloca ptr, align 8
  %v156 = alloca i32, align 4
  store ptr %a0, ptr %v155, align 8
  store i32 %a1, ptr %v156, align 4
  ret i32 2
}

define dso_local i32 @"?gg@@YAHH@Z"(i32 %a0) {
L0:
  %v158 = alloca i32, align 4
  store i32 %a0, ptr %v158, align 4
  ret i32 1
}

define dso_local i32 @"?gg@GG@@YAHH@Z"(i32 %a0) {
L0:
  %v161 = alloca i32, align 4
  store i32 %a0, ptr %v161, align 4
  ret i32 2
}

define dso_local i32 @"?a@GG@@YAHXZ"() {
L0:
  %t0 = call i32 @"?gg@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?w@a1@inl@@YAHH@Z"(i32 %a0) {
L0:
  %v170 = alloca i32, align 4
  store i32 %a0, ptr %v170, align 4
  ret i32 1
}

define dso_local i32 @"?w@a2@inl@@YAHH@Z"(i32 %a0) {
L0:
  %v173 = alloca i32, align 4
  store i32 %a0, ptr %v173, align 4
  ret i32 2
}

define dso_local i32 @"?w@inl@@YAHD@Z"(i8 %a0) {
L0:
  %v176 = alloca i8, align 1
  store i8 %a0, ptr %v176, align 1
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define internal void @"?part0@@YAXXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?f@N@V@U@@YAHUA@123@@Z"(i8 %t0)
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"?g@N@V@U@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"?f@N@U@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"?f@N@U@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = load i8, ptr %m1, align 1
  %t6 = call i32 @"?h@N@U@@YAHUB@12@@Z"(i8 %t5)
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"?c@D3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"?c2@D3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 @"?c@K@I@O@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"?z3@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"?q@QI@Q@@YAHW4F@12@@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"?q2@Q@@YAHW4F@QI@1@@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = call i32 @"?q@Q@@YAHW4E@1@@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = call i32 @"?q3@Q@@YAHW4G@S@QI@1@@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t14)
  %t15 = call i32 @"?fr@QI@Q@@YAHW4G@S@12@@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = load i8, ptr %m2, align 1
  %t17 = call i32 @"??$r@U?$W@UTm@R@@@R2@@@R@@YAHU?$W@UTm@R@@@R2@@@Z"(i8 %t16)
  call void @"?told@@YAXH@Z"(i32 %t17)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 %m3, i64 1, i1 false)
  %t18 = load i8, ptr %m4, align 1
  %t19 = call i32 (...) @"?rf@R@@YAHZZ"(i8 %t18)
  call void @"?told@@YAXH@Z"(i32 %t19)
  %t20 = load i8, ptr %m5, align 1
  %t21 = call i32 @"?mf@M@@YAHUIn@Ou@1@@Z"(i8 %t20)
  call void @"?told@@YAXH@Z"(i32 %t21)
  %t22 = load i8, ptr %m6, align 1
  %t23 = call i32 @"??$late@UZ@L@@@@YAHUZ@L@@@Z"(i8 %t22)
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = call i32 @"??$ti@H@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t24)
  %t25 = call i32 @"??$tn@H@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t25)
  %t26 = call i32 @"??$to@H@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t26)
  %t27 = call i32 @"??$to2@H@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t27)
  %t28 = call i32 @"?a@GG@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t28)
  %t29 = load ptr, ptr @"?pg@GG@@3P6AHH@ZEA", align 8
  %t30 = call i32 %t29(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t30)
  %t31 = load ptr, ptr @"?ph@GG@@3P6AHH@ZEA", align 8
  %t32 = call i32 %t31(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t32)
  %t33 = call i32 @"?w@inl@@YAHD@Z"(i8 99)
  call void @"?told@@YAXH@Z"(i32 %t33)
  ret void
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v179 = alloca i32, align 4
  store i32 %a0, ptr %v179, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v179, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"?g@N@V@U@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"?g@N@V@U@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?fr@QI@Q@@YAHW4G@S@12@@Z"(i32 %a0) comdat {
L0:
  %v69 = alloca i32, align 4
  store i32 %a0, ptr %v69, align 4
  ret i32 9
}

$"?fr@QI@Q@@YAHW4G@S@12@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$r@U?$W@UTm@R@@@R2@@@R@@YAHU?$W@UTm@R@@@R2@@@Z"(i8 %a0) comdat {
L0:
  %v85 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v85, align 1
  ret i32 6
}

$"??$r@U?$W@UTm@R@@@R2@@@R@@YAHU?$W@UTm@R@@@R2@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?rf@R@@YAHZZ"(...) comdat {
L0:
  ret i32 7
}

$"?rf@R@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"?mf@M@@YAHUIn@Ou@1@@Z"(i8 %a0) comdat {
L0:
  %v106 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v106, align 1
  ret i32 8
}

$"?mf@M@@YAHUIn@Ou@1@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$late@UZ@L@@@@YAHUZ@L@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v112 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v112, align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?ll@L@@YAHUZ@1@@Z"(i8 %t0)
  ret i32 %t1
}

$"??$late@UZ@L@@@@YAHUZ@L@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ti@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v123 = alloca i32, align 4
  store i32 %a0, ptr %v123, align 4
  %t0 = sitofp i32 1 to double
  %t1 = call i32 @"?ov@@YAHN@Z"(double %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v123, align 4
  %t4 = sitofp i32 %t3 to double
  %t5 = call i32 @"?ov@@YAHN@Z"(double %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"??$ti@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tn@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v134 = alloca i32, align 4
  store i32 %a0, ptr %v134, align 4
  %t0 = call i32 @"?oy@L2@@YAHAEBUY@1@@Z"(ptr %m0)
  ret i32 %t0
}

$"??$tn@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$to@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v147 = alloca i32, align 4
  store i32 %a0, ptr %v147, align 4
  %t0 = call i32 @"??HL3@@YAHAEBUY@0@H@Z"(ptr %m0, i32 1)
  ret i32 %t0
}

$"??$to@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$to2@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v151 = alloca i32, align 4
  store i32 %a0, ptr %v151, align 4
  %t0 = call i32 @"??HL3@@YAH$$QEAUY@0@H@Z"(ptr %m0, i32 1)
  ret i32 %t0
}

$"??$to2@H@@YAHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

