target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?plain@@YAHZZ"(...) {
L0:
  ret i32 2
}

define dso_local i32 @"?plain@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca i32, align 4
  %t0 = call i32 @"?plain@@YAHPEAH@Z"(ptr null)
  %t1 = icmp ne i32 %t0, 1
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = call i32 (...) @"?plain@@YAHZZ"(i32 1)
  %t3 = icmp ne i32 %t2, 2
  br label %L2
L2:
  %t4 = phi i1 [ true, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L4, label %L3
L3:
  %t5 = call i32 @"?plain@@YAHPEAH@Z"(ptr null)
  %t6 = icmp ne i32 %t5, 1
  br label %L4
L4:
  %t7 = phi i1 [ true, %L2 ], [ %t6, %L3 ]
  br i1 %t7, label %L6, label %L5
L5:
  %t8 = call i32 @"?plain@@YAHPEAH@Z"(ptr null)
  %t9 = icmp ne i32 %t8, 1
  br label %L6
L6:
  %t10 = phi i1 [ true, %L4 ], [ %t9, %L5 ]
  br i1 %t10, label %L7, label %L8
L7:
  ret i32 1
L8:
  %t11 = sub nsw i32 1, 1
  %t12 = call i32 @"?plain@@YAHPEAH@Z"(ptr null)
  %t13 = icmp ne i32 %t12, 1
  br i1 %t13, label %L10, label %L9
L9:
  %t14 = call i32 @"?plain@@YAHPEAH@Z"(ptr null)
  %t15 = icmp ne i32 %t14, 1
  br label %L10
L10:
  %t16 = phi i1 [ true, %L8 ], [ %t15, %L9 ]
  br i1 %t16, label %L12, label %L11
L11:
  %t17 = call i32 @"?plain@@YAHPEAH@Z"(ptr null)
  %t18 = icmp ne i32 %t17, 1
  br label %L12
L12:
  %t19 = phi i1 [ true, %L10 ], [ %t18, %L11 ]
  br i1 %t19, label %L13, label %L14
L13:
  ret i32 2
L14:
  %t20 = call i32 (...) @"?plain@@YAHZZ"(i32 0)
  %t21 = icmp ne i32 %t20, 2
  br i1 %t21, label %L15, label %L16
L15:
  ret i32 3
L16:
  %t22 = call ptr @"??0Made@@QEAA@PEAH@Z"(ptr %m0, ptr null)
  %t23 = load i32, ptr %m0, align 4
  %t24 = icmp ne i32 %t23, 1
  br i1 %t24, label %L18, label %L17
L17:
  %t25 = call ptr (ptr, ...) @"??0Made@@QEAA@ZZ"(ptr %m1, i32 1)
  %t26 = load i32, ptr %m1, align 4
  %t27 = icmp ne i32 %t26, 2
  br label %L18
L18:
  %t28 = phi i1 [ true, %L16 ], [ %t27, %L17 ]
  br i1 %t28, label %L19, label %L20
L19:
  ret i32 4
L20:
  %t29 = call ptr @"??0Made@@QEAA@PEAH@Z"(ptr %v35, ptr null)
  %t30 = load i32, ptr %v35, align 4
  %t31 = icmp ne i32 %t30, 1
  br i1 %t31, label %L21, label %L22
L21:
  ret i32 5
L22:
  %t32 = icmp ne i32 1121, 1121
  br i1 %t32, label %L23, label %L24
L23:
  ret i32 6
L24:
  %t33 = call i32 @"??$passed@$0A@@@YAHXZ"()
  %t34 = icmp ne i32 %t33, 2
  br i1 %t34, label %L25, label %L26
L25:
  ret i32 7
L26:
  store i32 0, ptr %v36, align 4
  %t35 = load i32, ptr %v36, align 4
  %t36 = call i32 (...) @"?plain@@YAHZZ"(i32 %t35)
  %t37 = icmp eq i32 %t36, 2
  br i1 %t37, label %L27, label %L28
L27:
  br label %L29
L28:
  br label %L29
L29:
  %t38 = phi i32 [ 0, %L27 ], [ 8, %L28 ]
  ret i32 %t38
}

define linkonce_odr dso_local ptr @"??0Made@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Made@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Made@@QEAA@ZZ"(ptr %this, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Made@@QEAA@ZZ" = comdat any

define linkonce_odr dso_local i32 @"??$passed@$0A@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 (...) @"?plain@@YAHZZ"(i32 0)
  ret i32 %t0
}

$"??$passed@$0A@@@YAHXZ" = comdat any

