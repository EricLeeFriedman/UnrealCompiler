target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?numbers@@3QBHB" = internal constant [3 x i32] [i32 4, i32 5, i32 6], align 4

@"?initialized@@3HB" = dso_local constant i32 1, align 4

@"?added@@3HB" = dso_local constant i32 2, align 4

@"?named@@3HB" = dso_local constant i32 1, align 4

@"?cast@@3HB" = dso_local constant i32 2, align 4

@"?subsumed@@3HB" = dso_local constant i32 123, align 4

@"?condition@@3HB" = dso_local constant i32 1, align 4

@"?element@@3HB" = dso_local constant i32 5, align 4

@"?first@@3HB" = dso_local constant i32 4, align 4

@"?index@@3HB" = dso_local constant i32 6, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v59 = alloca [1 x i8], align 1
  %v60 = alloca [1 x i8], align 1
  %v61 = alloca [1 x i8], align 1
  %v62 = alloca i32, align 4
  %t0 = call i32 @"??B?$First@H@@QEBAHXZ"(ptr %v59)
  %t1 = add nsw i32 %t0, 0
  %t2 = icmp ne i32 %t1, 1
  br i1 %t2, label %L2, label %L1
L1:
  %t3 = call i32 @"??B?$Last@I@@QEBAHXZ"(ptr %v60)
  %t4 = add nsw i32 %t3, 0
  %t5 = icmp ne i32 %t4, 1
  br label %L2
L2:
  %t6 = phi i1 [ true, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L4, label %L3
L3:
  %t7 = call i32 @"??B?$Three@I@@QEBAHXZ"(ptr %v61)
  %t8 = add nsw i32 %t7, 0
  %t9 = icmp ne i32 %t8, 2
  br label %L4
L4:
  %t10 = phi i1 [ true, %L2 ], [ %t9, %L3 ]
  br i1 %t10, label %L5, label %L6
L5:
  ret i32 1
L6:
  %t11 = call i32 @"??B?$First@H@@QEBAHXZ"(ptr %v59)
  store i32 %t11, ptr %v62, align 4
  %t12 = load i32, ptr %v62, align 4
  %t13 = icmp ne i32 %t12, 1
  br i1 %t13, label %L8, label %L7
L7:
  %t14 = call i32 @"??B?$First@H@@QEBAHXZ"(ptr %v59)
  %t15 = icmp ne i32 %t14, 1
  br label %L8
L8:
  %t16 = phi i1 [ true, %L6 ], [ %t15, %L7 ]
  br i1 %t16, label %L10, label %L9
L9:
  %t17 = call i32 @"??B?$First@D@@QEBAHXZ"(ptr %m0)
  %t18 = icmp ne i32 %t17, 2
  br label %L10
L10:
  %t19 = phi i1 [ true, %L8 ], [ %t18, %L9 ]
  br i1 %t19, label %L11, label %L12
L11:
  ret i32 2
L12:
  %t20 = call zeroext i1 @"??B?$Truth@H@@QEBA_NXZ"(ptr %m1)
  %t21 = xor i1 %t20, true
  br i1 %t21, label %L14, label %L13
L13:
  %t22 = call zeroext i1 @"??B?$Truth@D@@QEBA_NXZ"(ptr %m2)
  br label %L14
L14:
  %t23 = phi i1 [ true, %L12 ], [ %t22, %L13 ]
  br i1 %t23, label %L15, label %L16
L15:
  ret i32 3
L16:
  %t24 = load i32, ptr @"?initialized@@3HB", align 4
  %t25 = icmp ne i32 %t24, 1
  br i1 %t25, label %L18, label %L17
L17:
  %t26 = load i32, ptr @"?added@@3HB", align 4
  %t27 = icmp ne i32 %t26, 2
  br label %L18
L18:
  %t28 = phi i1 [ true, %L16 ], [ %t27, %L17 ]
  br i1 %t28, label %L20, label %L19
L19:
  %t29 = load i32, ptr @"?named@@3HB", align 4
  %t30 = icmp ne i32 %t29, 1
  br label %L20
L20:
  %t31 = phi i1 [ true, %L18 ], [ %t30, %L19 ]
  br i1 %t31, label %L22, label %L21
L21:
  %t32 = load i32, ptr @"?cast@@3HB", align 4
  %t33 = icmp ne i32 %t32, 2
  br label %L22
L22:
  %t34 = phi i1 [ true, %L20 ], [ %t33, %L21 ]
  br i1 %t34, label %L24, label %L23
L23:
  %t35 = load i32, ptr @"?subsumed@@3HB", align 4
  %t36 = icmp ne i32 %t35, 123
  br label %L24
L24:
  %t37 = phi i1 [ true, %L22 ], [ %t36, %L23 ]
  br i1 %t37, label %L26, label %L25
L25:
  %t38 = load i32, ptr @"?condition@@3HB", align 4
  %t39 = icmp ne i32 %t38, 1
  br label %L26
L26:
  %t40 = phi i1 [ true, %L24 ], [ %t39, %L25 ]
  br i1 %t40, label %L27, label %L28
L27:
  ret i32 4
L28:
  %t41 = load i32, ptr @"?element@@3HB", align 4
  %t42 = icmp ne i32 %t41, 5
  br i1 %t42, label %L30, label %L29
L29:
  %t43 = load i32, ptr @"?first@@3HB", align 4
  %t44 = icmp ne i32 %t43, 4
  br label %L30
L30:
  %t45 = phi i1 [ true, %L28 ], [ %t44, %L29 ]
  br i1 %t45, label %L32, label %L31
L31:
  %t46 = load i32, ptr @"?index@@3HB", align 4
  %t47 = icmp ne i32 %t46, 6
  br label %L32
L32:
  %t48 = phi i1 [ true, %L30 ], [ %t47, %L31 ]
  br i1 %t48, label %L33, label %L34
L33:
  ret i32 5
L34:
  ret i32 0
}

define linkonce_odr dso_local i32 @"??B?$First@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??B?$First@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??B?$Last@I@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??B?$Last@I@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??B?$Three@I@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"??B?$Three@I@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??B?$First@D@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"??B?$First@D@@QEBAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??B?$Truth@H@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"??B?$Truth@H@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??B?$Truth@D@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"??B?$Truth@D@@QEBA_NXZ" = comdat any

