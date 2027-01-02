target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a1@@3HA" = dso_local global i32 4, section ".mine", align 4

@"?a3@@3PAHA" = dso_local global [3 x i32] zeroinitializer, section ".mine", align 4

@"?d1@@3HA" = dso_local global i32 1, section ".d1", align 4

@"?d0@@3HA" = dso_local global i32 0, section ".d1", align 4

@"?arr@@3PAHA" = dso_local global [3 x i32] [i32 1, i32 2, i32 3], section ".d1", align 4

@"?d2@@3HA" = dso_local global i32 2, section ".d2", align 4

@"?d3@@3HA" = dso_local global i32 3, section ".d1", align 4

@"?d4@@3HA" = dso_local global i32 4, align 4

@"?b1@@3HA" = dso_local global i32 0, section ".b1", align 4

@"?b2@@3PAHA" = dso_local global [8 x i32] zeroinitializer, section ".b1", align 16

@"?c1@@3HB" = dso_local constant i32 7, section ".c1", align 4

define dso_local i32 @"?fa@@YAHXZ"() section ".t1" {
L0:
  ret i32 1
}

define dso_local i32 @"?fb@@YAHXZ"() {
L0:
  ret i32 3
}

define dso_local i32 @"?fc@@YAHXZ"() section ".t2" {
L0:
  ret i32 4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i32, ptr @"?a1@@3HA", align 4
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr @"?a3@@3PAHA", i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t0, %t4
  %t6 = load i32, ptr @"?d1@@3HA", align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load i32, ptr @"?d0@@3HA", align 4
  %t9 = add nsw i32 %t7, %t8
  %t10 = sext i32 2 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t9, %t13
  %t15 = load i32, ptr @"?d2@@3HA", align 4
  %t16 = add nsw i32 %t14, %t15
  %t17 = load i32, ptr @"?d3@@3HA", align 4
  %t18 = add nsw i32 %t16, %t17
  %t19 = load i32, ptr @"?d4@@3HA", align 4
  %t20 = add nsw i32 %t18, %t19
  %t21 = load i32, ptr @"?b1@@3HA", align 4
  %t22 = add nsw i32 %t20, %t21
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr @"?b2@@3PAHA", i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t22, %t26
  %t28 = load i32, ptr @"?c1@@3HB", align 4
  %t29 = add nsw i32 %t27, %t28
  %t30 = call i32 @"?fa@@YAHXZ"()
  %t31 = add nsw i32 %t29, %t30
  %t32 = call i32 @"?m@S@@QEAAHXZ"(ptr %m0)
  %t33 = add nsw i32 %t31, %t32
  %t34 = call i32 @"?fb@@YAHXZ"()
  %t35 = add nsw i32 %t33, %t34
  %t36 = call i32 @"?fc@@YAHXZ"()
  %t37 = add nsw i32 %t35, %t36
  ret i32 %t37
}

define linkonce_odr dso_local i32 @"?m@S@@QEAAHXZ"(ptr %this) section ".t1" comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?m@S@@QEAAHXZ" = comdat any

