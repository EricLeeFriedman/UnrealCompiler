target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"?r1@@YA_NAEBUPtr@@@Z"(ptr %a0) {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = call zeroext i1 @"??BBase@@QEBA_NXZ"(ptr %t0)
  %t2 = xor i1 %t1, true
  ret i1 %t2
}

define dso_local i32 @"?r2@@YAHPEBUPtr@@@Z"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = call i64 @"??BBase@@QEBA_JXZ"(ptr %t0)
  %t2 = trunc i64 %t1 to i32
  %t3 = load ptr, ptr %v22, align 8
  %t4 = call ptr @"??BPtr@@QEBAPEBHXZ"(ptr %t3)
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [8 x i8], align 4
  %v26 = alloca [8 x i8], align 4
  store i32 0, ptr %v25, align 4
  %t0 = getelementptr inbounds i8, ptr %v25, i64 4
  store i32 5, ptr %t0, align 4
  store i32 3, ptr %v26, align 4
  %t1 = getelementptr inbounds i8, ptr %v26, i64 4
  store i32 7, ptr %t1, align 4
  %t2 = call zeroext i1 @"?r1@@YA_NAEBUPtr@@@Z"(ptr %v25)
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t4 = call zeroext i1 @"?r1@@YA_NAEBUPtr@@@Z"(ptr %v26)
  br i1 %t4, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t5 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?r2@@YAHPEBUPtr@@@Z"(ptr %v26)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local zeroext i1 @"??BBase@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  ret i1 %t2
}

$"??BBase@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i64 @"??BBase@@QEBA_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul nsw i64 %t2, 2
  ret i64 %t3
}

$"??BBase@@QEBA_JXZ" = comdat any

define linkonce_odr dso_local ptr @"??BPtr@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  ret ptr %t1
}

$"??BPtr@@QEBAPEBHXZ" = comdat any

