target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  %v59 = alloca [8 x i8], align 8
  %v60 = alloca [4 x i8], align 4
  %t0 = call i32 @"??$test@UTrigger@@AEBUSettings@@M@@YAHXZ"()
  %t1 = call i32 @"??$test@UTrigger@@AEBUSettings@@H@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$test@MAEBUSettings@@H@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %v57, align 4
  %t7 = call i32 @"??$test@_NUPtr@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = call i32 @"??$test@MUPtr@@@@YAHXZ"()
  %t10 = mul nsw i32 %t9, 10000
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"??$test@HAEBUHandle@@@@YAHXZ"()
  %t13 = mul nsw i32 %t12, 100000
  %t14 = add nsw i32 %t11, %t13
  %t15 = call i32 @"??$test@JUHandle@@@@YAHXZ"()
  %t16 = mul nsw i32 %t15, 1000000
  %t17 = add nsw i32 %t14, %t16
  %t18 = load i32, ptr %v57, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v57, align 4
  %t20 = call i32 @"??$test@UTime@@_N@@YAHXZ"()
  %t21 = mul nsw i32 %t20, 0
  %t22 = call i32 @"??$test@UTime@@_N@@YAHXZ"()
  %t23 = icmp eq i32 %t22, 2
  br i1 %t23, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t24 = phi i32 [ 7, %L1 ], [ 0, %L2 ]
  %t25 = add nsw i32 %t21, %t24
  %t26 = call i32 @"??$test@UTime@@M@@YAHXZ"()
  %t27 = icmp eq i32 %t26, 1
  br i1 %t27, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t28 = phi i32 [ 70, %L4 ], [ 0, %L5 ]
  %t29 = add nsw i32 %t25, %t28
  %t30 = load i32, ptr %v57, align 4
  %t31 = add nsw i32 %t30, %t29
  store i32 %t31, ptr %v57, align 4
  store i32 3, ptr %v58, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v59, i8 0, i64 8, i1 false)
  store ptr %v58, ptr %v59, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 4, i1 false)
  store i32 4, ptr %v60, align 4
  %t32 = load i32, ptr %v57, align 4
  %t33 = call zeroext i1 @"??$made_from@_NUPtr@@@@YA_NAEBUPtr@@@Z"(ptr %v59)
  %t34 = zext i1 %t33 to i32
  %t35 = mul nsw i32 %t34, 10000000
  %t36 = add nsw i32 %t32, %t35
  %t37 = call i32 @"??$made_from@HUHandle@@@@YAHAEBUHandle@@@Z"(ptr %v60)
  %t38 = mul nsw i32 %t37, 100000000
  %t39 = add nsw i32 %t36, %t38
  ret i32 %t39
}

define linkonce_odr dso_local i32 @"??$test@UTrigger@@AEBUSettings@@M@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$test@UTrigger@@AEBUSettings@@M@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$test@UTrigger@@AEBUSettings@@H@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$test@UTrigger@@AEBUSettings@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$test@MAEBUSettings@@H@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$test@MAEBUSettings@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$test@_NUPtr@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$test@_NUPtr@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$test@MUPtr@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$test@MUPtr@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$test@HAEBUHandle@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$test@HAEBUHandle@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$test@JUHandle@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$test@JUHandle@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$test@UTime@@_N@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$test@UTime@@_N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$test@UTime@@M@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$test@UTime@@M@@YAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$made_from@_NUPtr@@@@YA_NAEBUPtr@@@Z"(ptr %a0) comdat {
L0:
  %v52 = alloca ptr, align 8
  %v55 = alloca i8, align 1
  store ptr %a0, ptr %v52, align 8
  %t0 = zext i1 false to i8
  store i8 %t0, ptr %v55, align 1
  %t1 = load ptr, ptr %v52, align 8
  %t2 = call zeroext i1 @"??BPtr@@QEBA_NXZ"(ptr %t1)
  %t3 = zext i1 %t2 to i8
  store i8 %t3, ptr %v55, align 1
  %t4 = load i8, ptr %v55, align 1
  %t5 = trunc i8 %t4 to i1
  ret i1 %t5
}

$"??$made_from@_NUPtr@@@@YA_NAEBUPtr@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$made_from@HUHandle@@@@YAHAEBUHandle@@@Z"(ptr %a0) comdat {
L0:
  %v52 = alloca ptr, align 8
  %v55 = alloca i32, align 4
  store ptr %a0, ptr %v52, align 8
  store i32 0, ptr %v55, align 4
  %t0 = load ptr, ptr %v52, align 8
  %t1 = call i32 @"??BHandle@@QEBAHXZ"(ptr %t0)
  store i32 %t1, ptr %v55, align 4
  %t2 = load i32, ptr %v55, align 4
  ret i32 %t2
}

$"??$made_from@HUHandle@@@@YAHAEBUHandle@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BPtr@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  ret i1 %t2
}

$"??BPtr@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??BHandle@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BHandle@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

