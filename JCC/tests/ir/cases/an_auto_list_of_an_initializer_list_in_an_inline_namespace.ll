target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %v22 = alloca [16 x i8], align 8
  %v23 = alloca i32, align 4
  %v24 = alloca ptr, align 8
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t1, align 4
  store ptr %m0, ptr %v22, align 8
  %t2 = getelementptr inbounds i8, ptr %v22, i64 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 12
  store ptr %t3, ptr %t2, align 8
  store i32 0, ptr %v23, align 4
  %t4 = call ptr @"?begin@?$initializer_list@H@__1@std@@QEBAPEBHXZ"(ptr %v22)
  store ptr %t4, ptr %v24, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %v24, align 8
  %t6 = call ptr @"?end@?$initializer_list@H@__1@std@@QEBAPEBHXZ"(ptr %v22)
  %t7 = icmp ne ptr %t5, %t6
  br i1 %t7, label %L2, label %L4
L2:
  %t8 = load i32, ptr %v23, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = load ptr, ptr %v24, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t9, %t11
  store i32 %t12, ptr %v23, align 4
  br label %L3
L3:
  %t13 = load ptr, ptr %v24, align 8
  %t14 = mul i64 1, 4
  %t15 = getelementptr inbounds i8, ptr %t13, i64 %t14
  store ptr %t15, ptr %v24, align 8
  br label %L1
L4:
  %t16 = load i32, ptr %v23, align 4
  ret i32 %t16
}

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@H@__1@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@H@__1@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@H@__1@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@H@__1@std@@QEBAPEBHXZ" = comdat any

