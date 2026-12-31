target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 3, align 4

@"?arr@@3PAHA" = dso_local global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 16

@"?der@@3UDerived@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define dso_local ptr @"?plain@@YA@XZ"() {
L0:
  ret ptr @"?g@@3HA"
}

define dso_local ptr @"?decayed@@YA@XZ"() {
L0:
  ret ptr @"?arr@@3PAHA"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store i32 5, ptr @"?der@@3UDerived@@A", align 4
  %t0 = call ptr @"??$via@UX@@@@YAPEA_PXZ"()
  store ptr %t0, ptr %v46, align 8
  %t1 = call ptr @"??$as_const@UX@@@@YAPEB_PXZ"()
  store ptr %t1, ptr %v47, align 8
  %t2 = call ptr @"?plain@@YA@XZ"()
  store ptr %t2, ptr %v48, align 8
  %t3 = call ptr @"?decayed@@YA@XZ"()
  store ptr %t3, ptr %v49, align 8
  %t4 = load ptr, ptr %v46, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v47, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t5, %t8
  %t10 = load ptr, ptr %v48, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t9, %t12
  %t14 = load ptr, ptr %v49, align 8
  %t15 = sext i32 2 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 1000
  %t20 = add nsw i32 %t13, %t19
  %t21 = call i32 @"??$index@UX@@@?$Bits@UBase@@@@SAHXZ"()
  %t22 = mul nsw i32 %t21, 10000
  %t23 = add nsw i32 %t20, %t22
  ret i32 %t23
}

define linkonce_odr dso_local ptr @"??$via@UX@@@@YAPEA_PXZ"() comdat {
L0:
  %t0 = call ptr @"?S@X@@SAPEAHXZ"()
  ret ptr %t0
}

$"??$via@UX@@@@YAPEA_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$as_const@UX@@@@YAPEB_PXZ"() comdat {
L0:
  %t0 = call ptr @"?S@X@@SAPEAHXZ"()
  ret ptr %t0
}

$"??$as_const@UX@@@@YAPEB_PXZ" = comdat any

define linkonce_odr dso_local i32 @"??$index@UX@@@?$Bits@UBase@@@@SAHXZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$index@UX@@@?$Bits@UBase@@@@SAHXZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$index@UX@@@?$Bits@UBase@@@@SAHXZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$index@UX@@@?$Bits@UBase@@@@SAHXZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v44 = getelementptr inbounds i8, ptr @"?I@?1???$index@UX@@@?$Bits@UBase@@@@SAHXZ@4HB", i64 0
  %t6 = call ptr @"??$derived@UX@@@@YAPEA_PXZ"()
  %t7 = call i32 @"?index@?$Bits@UBase@@@@SAHPEBUBase@@@Z"(ptr %t6)
  store i32 %t7, ptr %v44, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$index@UX@@@?$Bits@UBase@@@@SAHXZ@4HA")
  br label %L3
L3:
  %t8 = load i32, ptr @"?I@?1???$index@UX@@@?$Bits@UBase@@@@SAHXZ@4HB", align 4
  ret i32 %t8
}

$"??$index@UX@@@?$Bits@UBase@@@@SAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?S@X@@SAPEAHXZ"() comdat {
L0:
  ret ptr @"?g@@3HA"
}

$"?S@X@@SAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$derived@UX@@@@YAPEA_PXZ"() comdat {
L0:
  %t0 = call ptr @"?D@X@@SAPEAUDerived@@XZ"()
  ret ptr %t0
}

$"??$derived@UX@@@@YAPEA_PXZ" = comdat any

define linkonce_odr dso_local i32 @"?index@?$Bits@UBase@@@@SAHPEBUBase@@@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?index@?$Bits@UBase@@@@SAHPEBUBase@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?D@X@@SAPEAUDerived@@XZ"() comdat {
L0:
  ret ptr @"?der@@3UDerived@@A"
}

$"?D@X@@SAPEAUDerived@@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?I@?1???$index@UX@@@?$Bits@UBase@@@@SAHXZ@4HB" = comdat any

@"?I@?1???$index@UX@@@?$Bits@UBase@@@@SAHXZ@4HB" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?$TSS0@?1???$index@UX@@@?$Bits@UBase@@@@SAHXZ@4HA" = comdat any

@"?$TSS0@?1???$index@UX@@@?$Bits@UBase@@@@SAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

