target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?none@@YAHXZ"() {
L0:
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v129 = alloca [4 x i8], align 4
  %v130 = alloca ptr, align 8
  %t0 = icmp ne i32 1, 1
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = icmp ne i32 1, 1
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  %t3 = icmp ne i32 2, 2
  br label %L4
L4:
  %t4 = phi i1 [ true, %L2 ], [ %t3, %L3 ]
  br i1 %t4, label %L6, label %L5
L5:
  %t5 = icmp ne i32 3, 3
  br label %L6
L6:
  %t6 = phi i1 [ true, %L4 ], [ %t5, %L5 ]
  br i1 %t6, label %L8, label %L7
L7:
  %t7 = icmp ne i32 4, 4
  br label %L8
L8:
  %t8 = phi i1 [ true, %L6 ], [ %t7, %L7 ]
  br i1 %t8, label %L9, label %L10
L9:
  ret i32 1
L10:
  %t9 = icmp ne i32 1, 1
  br i1 %t9, label %L12, label %L11
L11:
  %t10 = icmp ne i32 2, 2
  br label %L12
L12:
  %t11 = phi i1 [ true, %L10 ], [ %t10, %L11 ]
  br i1 %t11, label %L13, label %L14
L13:
  ret i32 2
L14:
  %t12 = icmp ne i32 17, 17
  br i1 %t12, label %L16, label %L15
L15:
  %t13 = icmp ne i32 0, 0
  br label %L16
L16:
  %t14 = phi i1 [ true, %L14 ], [ %t13, %L15 ]
  br i1 %t14, label %L17, label %L18
L17:
  ret i32 3
L18:
  %t15 = icmp ne i32 20, 20
  br i1 %t15, label %L20, label %L19
L19:
  %t16 = icmp ne i32 22, 22
  br label %L20
L20:
  %t17 = phi i1 [ true, %L18 ], [ %t16, %L19 ]
  br i1 %t17, label %L22, label %L21
L21:
  %t18 = icmp ne i32 0, 0
  br label %L22
L22:
  %t19 = phi i1 [ true, %L20 ], [ %t18, %L21 ]
  br i1 %t19, label %L23, label %L24
L23:
  ret i32 4
L24:
  %t20 = call ptr @"??0M@@QEAA@XZ"(ptr %v129)
  %t21 = call i32 @"?none@@YAHXZ"()
  %t22 = icmp ne i32 %t21, 3
  br i1 %t22, label %L26, label %L25
L25:
  %t23 = call i32 @"?get@M@@QEBAHXZ"(ptr %v129)
  %t24 = icmp ne i32 %t23, 4
  br label %L26
L26:
  %t25 = phi i1 [ true, %L24 ], [ %t24, %L25 ]
  br i1 %t25, label %L27, label %L28
L27:
  ret i32 5
L28:
  store ptr @"?none@@YAHXZ", ptr %v130, align 8
  %t26 = load ptr, ptr %v130, align 8
  %t27 = call i32 %t26()
  %t28 = icmp ne i32 %t27, 3
  br i1 %t28, label %L30, label %L29
L29:
  %t29 = icmp ne i32 1, 1
  br label %L30
L30:
  %t30 = phi i1 [ true, %L28 ], [ %t29, %L29 ]
  br i1 %t30, label %L32, label %L31
L31:
  %t31 = icmp ne i32 1, 1
  br label %L32
L32:
  %t32 = phi i1 [ true, %L30 ], [ %t31, %L31 ]
  br i1 %t32, label %L34, label %L33
L33:
  %t33 = icmp ne i32 2, 2
  br label %L34
L34:
  %t34 = phi i1 [ true, %L32 ], [ %t33, %L33 ]
  br i1 %t34, label %L35, label %L36
L35:
  ret i32 6
L36:
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0M@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0M@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?get@M@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@M@@QEBAHXZ" = comdat any

