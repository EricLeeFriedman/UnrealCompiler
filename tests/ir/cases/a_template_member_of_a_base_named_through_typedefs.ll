target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [1 x i8], align 1
  %t0 = call i32 @"?g1@?$Multi@UPol@@@@QEBAHXZ"(ptr %v40)
  %t1 = call i32 @"?g2@?$Multi@UPol@@@@QEBAHXZ"(ptr %v40)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?g3@?$Multi@UPol@@@@QEBAHXZ"(ptr %v40)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?g4@?$Multi@UPol@@@@QEBAHXZ"(ptr %v40)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?g1@?$Multi@UPol@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?plain@?$Base@UPol@@@@QEBAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?g1@?$Multi@UPol@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g2@?$Multi@UPol@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"??$cast@_JH@?$Base@UPol@@@@QEBAHH@Z"(ptr %t0, i32 1)
  ret i32 %t1
}

$"?g2@?$Multi@UPol@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g3@?$Multi@UPol@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?plain@?$Base@UPol@@@@QEBAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?g3@?$Multi@UPol@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g4@?$Multi@UPol@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr null, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t2
}

$"?g4@?$Multi@UPol@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?plain@?$Base@UPol@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"?plain@?$Base@UPol@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cast@_JH@?$Base@UPol@@@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v42, align 4
  %t0 = trunc i64 8 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 1 to i32
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$cast@_JH@?$Base@UPol@@@@QEBAHH@Z" = comdat any

