target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v50 = alloca [8 x i8], align 4
  %v51 = alloca i32, align 4
  %t0 = call ptr @"??0Payload@@QEAA@HI@Z"(ptr %v50, i32 3, i32 4)
  %t1 = zext i1 true to i32
  %t2 = mul nsw i32 %t1, 2
  %t3 = zext i1 true to i32
  %t4 = add nsw i32 %t3, %t2
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = mul nsw i32 %t8, 8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 true to i32
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  %t14 = zext i1 true to i32
  %t15 = mul nsw i32 %t14, 32
  %t16 = add nsw i32 %t13, %t15
  %t17 = zext i1 false to i32
  %t18 = mul nsw i32 %t17, 64
  %t19 = add nsw i32 %t16, %t18
  %t20 = zext i1 false to i32
  %t21 = mul nsw i32 %t20, 128
  %t22 = add nsw i32 %t19, %t21
  %t23 = zext i1 false to i32
  %t24 = mul nsw i32 %t23, 256
  %t25 = add nsw i32 %t22, %t24
  store i32 %t25, ptr %v51, align 4
  %t26 = load i32, ptr %v51, align 4
  %t27 = call i32 @"?how@?$Pass@UPayload@@$00@@SAHAEBUPayload@@@Z"(ptr %v50)
  %t28 = mul nsw i32 %t27, 1000
  %t29 = add nsw i32 %t26, %t28
  %t30 = call ptr @"??0NoDefault@@QEAA@H@Z"(ptr %m0, i32 1)
  %t31 = call i32 @"?how@?$Pass@UNoDefault@@$0A@@@SAHAEBUNoDefault@@@Z"(ptr %m0)
  %t32 = mul nsw i32 %t31, 10000
  %t33 = add nsw i32 %t29, %t32
  %t34 = load i32, ptr %v50, align 4
  %t35 = mul nsw i32 %t34, 100000
  %t36 = add nsw i32 %t33, %t35
  ret i32 %t36
}

define linkonce_odr dso_local ptr @"??0Payload@@QEAA@HI@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  store i32 %a1, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v15, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Payload@@QEAA@HI@Z" = comdat any

define linkonce_odr dso_local i32 @"?how@?$Pass@UPayload@@$00@@SAHAEBUPayload@@@Z"(ptr %a0) comdat {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  ret i32 1
}

$"?how@?$Pass@UPayload@@$00@@SAHAEBUPayload@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0NoDefault@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0NoDefault@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?how@?$Pass@UNoDefault@@$0A@@@SAHAEBUNoDefault@@@Z"(ptr %a0) comdat {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  ret i32 2
}

$"?how@?$Pass@UNoDefault@@$0A@@@SAHAEBUNoDefault@@@Z" = comdat any

