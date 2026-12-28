target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?g@@YAHH@Z"(i32 %a0) {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  ret i32 %t0
}

define dso_local i32 @"?g@@YAHZZ"(...) {
L0:
  ret i32 100
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v36 = alloca [1 x i8], align 1
  %v37 = alloca i32, align 4
  %v38 = alloca [1 x i8], align 1
  %v39 = alloca i32, align 4
  %v40 = alloca [1 x i8], align 1
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  %t0 = call i32 @"??B?$S@$0A@@@QEBAHXZ"(ptr %v36)
  store i32 %t0, ptr %v37, align 4
  %t1 = call i32 @"??$?BH@?$T@$0A@@@QEBAHXZ"(ptr %v38)
  store i32 %t1, ptr %v39, align 4
  %t2 = call i32 @"??BA@@QEBAHXZ"(ptr %v40)
  store i32 %t2, ptr %v41, align 4
  %t3 = load i32, ptr %v37, align 4
  %t4 = load i32, ptr %v39, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr %v41, align 4
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v42, align 4
  %t8 = load i32, ptr %v42, align 4
  %t9 = mul nsw i32 %t8, 8
  %t10 = call i32 @"??$k@U?$S@$00@@@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v42, align 4
  %t12 = load i32, ptr %v42, align 4
  %t13 = mul nsw i32 %t12, 8
  %t14 = call i32 @"??$k@U?$S@$0A@@@@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v42, align 4
  %t16 = load i32, ptr %v42, align 4
  %t17 = mul nsw i32 %t16, 8
  %t18 = call i32 @"??$k@U?$T@$00@@@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v42, align 4
  %t20 = load i32, ptr %v42, align 4
  %t21 = mul nsw i32 %t20, 8
  %t22 = call i32 @"??$k@U?$T@$0A@@@@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v42, align 4
  %t24 = load i32, ptr %v42, align 4
  %t25 = mul nsw i32 %t24, 8
  %t26 = call i32 @"??$k@UA@@@@YAHXZ"()
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v42, align 4
  %t28 = load i32, ptr %v42, align 4
  %t29 = mul nsw i32 %t28, 8
  %t30 = call i32 @"??$k@UB@@@@YAHXZ"()
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v42, align 4
  %t32 = load i32, ptr %v42, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m0, i64 1, i1 false)
  %t33 = load i8, ptr %m1, align 1
  %t34 = call i32 (...) @"?g@@YAHZZ"(i8 %t33)
  %t35 = add nsw i32 %t32, %t34
  %t36 = call i32 @"??B?$S@$0A@@@QEBAHXZ"(ptr %m2)
  %t37 = call i32 @"?g@@YAHH@Z"(i32 %t36)
  %t38 = mul nsw i32 %t37, 3
  %t39 = add nsw i32 %t35, %t38
  ret i32 %t39
}

define linkonce_odr dso_local i32 @"??B?$S@$0A@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"??B?$S@$0A@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?BH@?$T@$0A@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 9
}

$"??$?BH@?$T@$0A@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BA@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"??BA@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@U?$S@$00@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@U?$S@$00@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@U?$S@$0A@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@U?$S@$0A@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@U?$T@$00@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@U?$T@$00@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@U?$T@$0A@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@U?$T@$0A@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@UA@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@UA@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@UB@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@UB@@@@YAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

