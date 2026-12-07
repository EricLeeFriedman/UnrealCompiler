target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v52 = alloca i32, align 4
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  store i32 %t0, ptr %v52, align 4
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t1 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  store i32 %t1, ptr %v53, align 4
  br i1 true, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t2 = phi i32 [ 1, %L7 ], [ 0, %L8 ]
  store i32 %t2, ptr %v54, align 4
  %t3 = call i32 @"??$pick@UWithFactory@@@@YAHXZ"()
  %t4 = call i32 @"??$pick@UPlain@@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$pick@UDerived@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 16
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$choose@UPlain@@@@YAHPEAUPlain@@@Z"(ptr null)
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$choose@UWithFactory@@@@YAHPEAUWithFactory@@@Z"(ptr null)
  %t14 = mul nsw i32 %t13, 1000
  %t15 = add nsw i32 %t12, %t14
  %t16 = load i32, ptr %v52, align 4
  %t17 = mul nsw i32 %t16, 10000
  %t18 = add nsw i32 %t15, %t17
  %t19 = load i32, ptr %v53, align 4
  %t20 = mul nsw i32 %t19, 20000
  %t21 = add nsw i32 %t18, %t20
  %t22 = load i32, ptr %v54, align 4
  %t23 = mul nsw i32 %t22, 40000
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

define linkonce_odr dso_local i32 @"??$pick@UWithFactory@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$pick@UWithFactory@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pick@UPlain@@@@YAHXZ"() comdat {
L0:
  ret i32 3
}

$"??$pick@UPlain@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pick@UDerived@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$pick@UDerived@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$choose@UPlain@@@@YAHPEAUPlain@@@Z"(ptr %a0) comdat {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  ret i32 20
}

$"??$choose@UPlain@@@@YAHPEAUPlain@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$choose@UWithFactory@@@@YAHPEAUWithFactory@@@Z"(ptr %a0) comdat {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  ret i32 10
}

$"??$choose@UWithFactory@@@@YAHPEAUWithFactory@@@Z" = comdat any

