target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3PAHA" = internal global [64 x i32] zeroinitializer, align 16

@"?N@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call float @"?A@@YAMXZ"()
  %t1 = fptosi float %t0 to i32
  call void @"?put@@YAXH@Z"(i32 %t1)
  %t2 = call float @"?B@@YAMXZ"()
  %t3 = sitofp i32 100 to float
  %t4 = fmul float %t2, %t3
  %t5 = fptosi float %t4 to i32
  call void @"?put@@YAXH@Z"(i32 %t5)
  %t6 = call float @"?B@@YAMXZ"()
  %t7 = sitofp i32 100 to float
  %t8 = fmul float %t6, %t7
  %t9 = fptosi float %t8 to i32
  call void @"?put@@YAXH@Z"(i32 %t9)
  %t10 = call float @"?C@@YAMXZ"()
  %t11 = sitofp i32 100000 to float
  %t12 = fmul float %t10, %t11
  %t13 = fptosi float %t12 to i32
  call void @"?put@@YAXH@Z"(i32 %t13)
  %t14 = call double @"?D@@YANXZ"()
  %t15 = sitofp i32 2 to double
  %t16 = fmul double %t14, %t15
  %t17 = fptosi double %t16 to i32
  call void @"?put@@YAXH@Z"(i32 %t17)
  %t18 = call double @"?E@@YANXZ"()
  %t19 = fptosi double %t18 to i32
  call void @"?put@@YAXH@Z"(i32 %t19)
  %t20 = call i32 @"?digest@@YAHXZ"()
  ret i32 %t20
}

define linkonce_odr dso_local float @"?A@@YAMXZ"() comdat {
L0:
  %t0 = load float, ptr @"?X@?1??A@@YAMXZ@4MB", align 4
  ret float %t0
}

$"?A@@YAMXZ" = comdat any

define internal void @"?put@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?N@@3HA", align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v13, align 4
  %t3 = load i32, ptr @"?N@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?N@@3HA", align 4
  %t5 = sext i32 %t3 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t6
  store i32 %t2, ptr %t7, align 4
  br label %L2
L2:
  ret void
}

define linkonce_odr dso_local float @"?B@@YAMXZ"() comdat {
L0:
  %t0 = load float, ptr @"?Y@?1??B@@YAMXZ@4MA", align 4
  %t1 = fadd float %t0, 0x3FF0000000000000
  store float %t1, ptr @"?Y@?1??B@@YAMXZ@4MA", align 4
  %t2 = load float, ptr @"?Y@?1??B@@YAMXZ@4MA", align 4
  ret float %t2
}

$"?B@@YAMXZ" = comdat any

define linkonce_odr dso_local float @"?C@@YAMXZ"() comdat {
L0:
  %t0 = load float, ptr @"?Z@?1??C@@YAMXZ@4MB", align 4
  ret float %t0
}

$"?C@@YAMXZ" = comdat any

define linkonce_odr dso_local double @"?D@@YANXZ"() comdat {
L0:
  %t0 = load double, ptr @"?W@?1??D@@YANXZ@4NB", align 8
  ret double %t0
}

$"?D@@YANXZ" = comdat any

define linkonce_odr dso_local double @"?E@@YANXZ"() comdat {
L0:
  %t0 = load double, ptr @"?V@?1??E@@YANXZ@4NB", align 8
  ret double %t0
}

$"?E@@YANXZ" = comdat any

define internal i32 @"?digest@@YAHXZ"() {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 0, ptr %v16, align 4
  store i32 0, ptr %v17, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v17, align 4
  %t1 = load i32, ptr @"?N@@3HA", align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v16, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load i32, ptr %v17, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t4, %t9
  store i32 %t10, ptr %v16, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v17, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v17, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v16, align 4
  %t14 = load i32, ptr @"?N@@3HA", align 4
  %t15 = xor i32 %t13, %t14
  ret i32 %t15
}

$"?X@?1??A@@YAMXZ@4MB" = comdat any

@"?X@?1??A@@YAMXZ@4MB" = linkonce_odr dso_local constant float 0x4014000000000000, comdat, align 4

$"?Y@?1??B@@YAMXZ@4MA" = comdat any

@"?Y@?1??B@@YAMXZ@4MA" = linkonce_odr dso_local global float 0x401921FB60000000, comdat, align 4

$"?Z@?1??C@@YAMXZ@4MB" = comdat any

@"?Z@?1??C@@YAMXZ@4MB" = linkonce_odr dso_local constant float 0x3F91DF46A0000000, comdat, align 4

$"?W@?1??D@@YANXZ@4NB" = comdat any

@"?W@?1??D@@YANXZ@4NB" = linkonce_odr dso_local constant double 0x3FE0000000000000, comdat, align 8

$"?V@?1??E@@YANXZ@4NB" = comdat any

@"?V@?1??E@@YANXZ@4NB" = linkonce_odr dso_local constant double 0xC093880000000000, comdat, align 8

