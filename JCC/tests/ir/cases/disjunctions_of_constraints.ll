target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@H@n0@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?f@n1@@YAHZZ"(...) {
L0:
  ret i32 3
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$f@N@n1@@YAHN@Z"(double 0x3FF0000000000000)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"??$f@UV@n1@@@n1@@YAHUV@0@@Z"(i8 %t1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  %t5 = sext i8 97 to i32
  %t6 = call i32 (...) @"?f@n1@@YAHZZ"(i32 %t5)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define dso_local i32 @"?f@n2@@YAHZZ"(...) {
L0:
  ret i32 3
}

define dso_local i32 @"?g@n2@@YAHZZ"(...) {
L0:
  ret i32 3
}

define dso_local i32 @"?k@n2@@YAHZZ"(...) {
L0:
  ret i32 3
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@N@n2@@YAHN@Z"(double 0x3FF0000000000000)
  %t1 = sext i8 97 to i32
  %t2 = call i32 (...) @"?f@n2@@YAHZZ"(i32 %t1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  %t5 = call i32 @"??$g@N@n2@@YAHN@Z"(double 0x3FF0000000000000)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 (...) @"?g@n2@@YAHZZ"(i32 1)
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 (...) @"?k@n2@@YAHZZ"(i32 1)
  %t12 = mul nsw i32 %t11, 10000
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?m@?$A@H@n4@@QEAAHXZ"(ptr %m0)
  %t1 = call i32 @"?m@?$A@D@n4@@QEAAHXZ"(ptr %m1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = mul nsw i32 1, 100
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 1, 1000
  %t7 = add nsw i32 %t5, %t6
  %t8 = mul nsw i32 0, 10000
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?e@n5@@YAHZZ"(...) {
L0:
  ret i32 5
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v78 = alloca i32, align 4
  store i32 %a0, ptr %v78, align 4
  ret i32 1
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %t0 = call i32 @"lambda.1"(ptr @"??$l@H@n5@@3V<lambda_1>@?$l@H@0@A", i32 1)
  %t1 = call i32 (...) @"??$f@H@n5@@YAHZZ"(i32 0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$e@H@n5@@YAHH@Z"(i32 1)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = sext i8 97 to i32
  %t8 = call i32 (...) @"?e@n5@@YAHZZ"(i32 %t7)
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?run@n0@@YAHXZ"()
  %t1 = call i32 @"?run@n1@@YAHXZ"()
  %t2 = xor i32 %t0, %t1
  %t3 = call i32 @"?run@n2@@YAHXZ"()
  %t4 = xor i32 %t2, %t3
  %t5 = call i32 @"?run@n3@@YAHXZ"()
  %t6 = xor i32 %t4, %t5
  %t7 = call i32 @"?run@n4@@YAHXZ"()
  %t8 = xor i32 %t6, %t7
  %t9 = call i32 @"?run@n5@@YAHXZ"()
  %t10 = xor i32 %t8, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"??$f@H@n0@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  ret i32 1
}

$"??$f@H@n0@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@N@n1@@YAHN@Z"(double %a0) comdat {
L0:
  %v19 = alloca double, align 8
  store double %a0, ptr %v19, align 8
  ret i32 1
}

$"??$f@N@n1@@YAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UV@n1@@@n1@@YAHUV@0@@Z"(i8 %a0) comdat {
L0:
  %v23 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v23, align 1
  ret i32 2
}

$"??$f@UV@n1@@@n1@@YAHUV@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@N@n2@@YAHN@Z"(double %a0) comdat {
L0:
  %v33 = alloca double, align 8
  store double %a0, ptr %v33, align 8
  ret i32 1
}

$"??$f@N@n2@@YAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@N@n2@@YAHN@Z"(double %a0) comdat {
L0:
  %v38 = alloca double, align 8
  store double %a0, ptr %v38, align 8
  ret i32 1
}

$"??$g@N@n2@@YAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@?$A@H@n4@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?m@?$A@H@n4@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?m@?$A@D@n4@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?m@?$A@D@n4@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@n5@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$f@H@n5@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$e@H@n5@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v88 = alloca i32, align 4
  store i32 %a0, ptr %v88, align 4
  ret i32 1
}

$"??$e@H@n5@@YAHH@Z" = comdat any

@"??$l@H@n5@@3V<lambda_1>@?$l@H@0@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"??$l@H@n5@@3V<lambda_1>@?$l@H@0@A" = comdat any

