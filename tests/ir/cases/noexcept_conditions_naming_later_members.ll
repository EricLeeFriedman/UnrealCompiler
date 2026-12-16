target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v37 = alloca i32, align 4
  store i32 0, ptr %v37, align 4
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 2, %L1 ], [ 0, %L2 ]
  %t1 = load i32, ptr %v37, align 4
  %t2 = or i32 %t1, %t0
  store i32 %t2, ptr %v37, align 4
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ 4, %L4 ], [ 0, %L5 ]
  %t4 = load i32, ptr %v37, align 4
  %t5 = or i32 %t4, %t3
  store i32 %t5, ptr %v37, align 4
  br i1 false, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ 8, %L7 ], [ 0, %L8 ]
  %t7 = load i32, ptr %v37, align 4
  %t8 = or i32 %t7, %t6
  store i32 %t8, ptr %v37, align 4
  br i1 true, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ 16, %L10 ], [ 0, %L11 ]
  %t10 = load i32, ptr %v37, align 4
  %t11 = or i32 %t10, %t9
  store i32 %t11, ptr %v37, align 4
  br i1 false, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t12 = phi i32 [ 32, %L13 ], [ 0, %L14 ]
  %t13 = load i32, ptr %v37, align 4
  %t14 = or i32 %t13, %t12
  store i32 %t14, ptr %v37, align 4
  %t15 = load i32, ptr %v37, align 4
  %t16 = call i32 @"?go@by_constant@@SAHH@Z"(i32 0)
  %t17 = add nsw i32 %t15, %t16
  store i32 0, ptr %m1, align 4
  %t18 = call i32 @"??$?RH@by_template@@QEBAH$$QEAH@Z"(ptr %m0, ptr %m1)
  %t19 = add nsw i32 %t17, %t18
  store i32 0, ptr %m2, align 4
  %t20 = call i32 @"??$go@H@?$in_template@H@@SAH$$QEAH@Z"(ptr %m2)
  %t21 = add nsw i32 %t19, %t20
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"?go@by_constant@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  ret i32 2
}

$"?go@by_constant@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RH@by_template@@QEBAH$$QEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  ret i32 3
}

$"??$?RH@by_template@@QEBAH$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$go@H@?$in_template@H@@SAH$$QEAH@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  ret i32 4
}

$"??$go@H@?$in_template@H@@SAH$$QEAH@Z" = comdat any

