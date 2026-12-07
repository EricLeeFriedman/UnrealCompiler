target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [1 x i8], align 1
  %v41 = alloca [1 x i8], align 1
  %t0 = call i32 @"?go@?$Multi@HD@@QEBAHHD@Z"(ptr %v40, i32 7, i8 97)
  %t1 = call i32 @"?go2@?$Multi@HD@@QEBAHHD@Z"(ptr %v40, i32 9, i8 98)
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?go@?$Multi@$$V@@QEBAHXZ"(ptr %v41)
  %t5 = add nsw i32 %t3, %t4
  %t6 = call i32 @"??$count@HDD@@YAHDD@Z"(i8 120, i8 121)
  %t7 = mul nsw i32 %t6, 100000
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"??$count@N$$V@@YAHXZ"()
  %t10 = mul nsw i32 %t9, 1000000
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"?go@?$Multi@HD@@QEBAHHD@Z"(ptr %this, i32 %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca i32, align 4
  %v44 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v43, align 4
  store i8 %a1, ptr %v44, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v43, align 4
  %t2 = load i8, ptr %v44, align 1
  %t3 = call i32 @"??$cast@_JHD@Base@@QEBAHHD@Z"(ptr %t0, i32 %t1, i8 %t2)
  ret i32 %t3
}

$"?go@?$Multi@HD@@QEBAHHD@Z" = comdat any

define linkonce_odr dso_local i32 @"?go2@?$Multi@HD@@QEBAHHD@Z"(ptr %this, i32 %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca i32, align 4
  %v44 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v43, align 4
  store i8 %a1, ptr %v44, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v43, align 4
  %t2 = load i8, ptr %v44, align 1
  %t3 = call i32 @"??$cast@FHD@Base@@QEBAHHD@Z"(ptr %t0, i32 %t1, i8 %t2)
  ret i32 %t3
}

$"?go2@?$Multi@HD@@QEBAHHD@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@?$Multi@$$V@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"??$cast@_J$$V@Base@@QEBAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?go@?$Multi@$$V@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$count@HDD@@YAHDD@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v43 = alloca i8, align 1
  %v44 = alloca i8, align 1
  store i8 %a0, ptr %v43, align 1
  store i8 %a1, ptr %v44, align 1
  %t0 = trunc i64 4 to i32
  %t1 = trunc i64 2 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$count@HDD@@YAHDD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@N$$V@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 8 to i32
  %t1 = trunc i64 0 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$count@N$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cast@_JHD@Base@@QEBAHHD@Z"(ptr %this, i32 %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca i32, align 4
  %v44 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v43, align 4
  store i8 %a1, ptr %v44, align 1
  %t0 = trunc i64 8 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 2 to i32
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v43, align 4
  %t6 = load i8, ptr %v44, align 1
  %t7 = call i32 @"??$first@HD@Base@@SAHHD@Z"(i32 %t5, i8 %t6)
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

$"??$cast@_JHD@Base@@QEBAHHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$cast@FHD@Base@@QEBAHHD@Z"(ptr %this, i32 %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca i32, align 4
  %v44 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v43, align 4
  store i8 %a1, ptr %v44, align 1
  %t0 = trunc i64 2 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 2 to i32
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v43, align 4
  %t6 = load i8, ptr %v44, align 1
  %t7 = call i32 @"??$first@HD@Base@@SAHHD@Z"(i32 %t5, i8 %t6)
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

$"??$cast@FHD@Base@@QEBAHHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$cast@_J$$V@Base@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 8 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 0 to i32
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?first@Base@@SAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"??$cast@_J$$V@Base@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$first@HD@Base@@SAHHD@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %v21 = alloca i32, align 4
  %v43 = alloca i8, align 1
  store i32 %a0, ptr %v21, align 4
  store i8 %a1, ptr %v43, align 1
  %t0 = load i32, ptr %v21, align 4
  ret i32 %t0
}

$"??$first@HD@Base@@SAHHD@Z" = comdat any

define linkonce_odr dso_local i32 @"?first@Base@@SAHXZ"() comdat {
L0:
  ret i32 0
}

$"?first@Base@@SAHXZ" = comdat any

