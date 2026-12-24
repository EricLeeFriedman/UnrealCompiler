target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?by_template_guide@@YAHXZ"() {
L0:
  %v27 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0?$Held@PEA$$T@@QEAA@PEA$$T@Z"(ptr %v27, ptr null)
  %t1 = trunc i64 8 to i32
  ret i32 %t1
}

define dso_local i32 @"?by_constructor@@YAHXZ"() {
L0:
  %v41 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0?$Kept@N@@QEAA@N@Z"(ptr %v41, double 0x4004000000000000)
  %t1 = trunc i64 8 to i32
  ret i32 %t1
}

define dso_local i32 @"?by_exact_guide@@YAHXZ"() {
L0:
  %v43 = alloca [16 x i8], align 8
  %t0 = trunc i32 1 to i16
  %t1 = sext i16 %t0 to i32
  %t2 = call ptr @"??0?$Kept@H@@QEAA@H@Z"(ptr %v43, i32 %t1)
  %t3 = trunc i64 4 to i32
  ret i32 %t3
}

define dso_local i32 @"?one_before_pack@@YAHXZ"() {
L0:
  %v58 = alloca i32, align 4
  store i32 1, ptr %v58, align 4
  %t0 = call i32 @"??$one_or_pack@H$$V@@YAHAEAH@Z"(ptr %v58)
  ret i32 %t0
}

define dso_local i32 @"?plain_function@@YAHH@Z"(i32 %a0) {
L0:
  %v71 = alloca i32, align 4
  store i32 %a0, ptr %v71, align 4
  %t0 = load i32, ptr %v71, align 4
  %t1 = add nsw i32 %t0, 4
  ret i32 %t1
}

define dso_local i32 @"?single_parameter@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$arity@HH@@YAHP6AHH@Z@Z"(ptr @"?plain_function@@YAHH@Z")
  ret i32 %t0
}

define dso_local i32 @"?through_deduced_pointer@@YAHXZ"() {
L0:
  %v76 = alloca ptr, align 8
  store ptr @"?plain_function@@YAHH@Z", ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?by_template_guide@@YAHXZ"()
  %t1 = call i32 @"?by_constructor@@YAHXZ"()
  %t2 = call i32 @"?by_exact_guide@@YAHXZ"()
  %t3 = call i32 @"?one_before_pack@@YAHXZ"()
  %t4 = call i32 @"?single_parameter@@YAHXZ"()
  %t5 = call i32 @"?through_deduced_pointer@@YAHXZ"()
  %t6 = mul nsw i32 10, %t5
  %t7 = add nsw i32 %t4, %t6
  %t8 = mul nsw i32 10, %t7
  %t9 = add nsw i32 %t3, %t8
  %t10 = mul nsw i32 10, %t9
  %t11 = add nsw i32 %t2, %t10
  %t12 = mul nsw i32 10, %t11
  %t13 = add nsw i32 %t1, %t12
  %t14 = mul nsw i32 10, %t13
  %t15 = add nsw i32 %t0, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0?$Held@PEA$$T@@QEAA@PEA$$T@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Held@PEA$$T@@QEAA@PEA$$T@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Kept@N@@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Kept@N@@QEAA@N@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Kept@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Kept@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$one_or_pack@H$$V@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  ret i32 1
}

$"??$one_or_pack@H$$V@@YAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$arity@HH@@YAHP6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  ret i32 1
}

$"??$arity@HH@@YAHP6AHH@Z@Z" = comdat any

