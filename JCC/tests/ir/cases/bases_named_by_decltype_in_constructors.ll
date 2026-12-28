target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0A@c0@@QEAA@H@Z"(ptr @"?g@c0@@3UA@1@A", i32 1)
  ret void
}

@"?g@c0@@3UA@1@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?g@c5@@3V<lambda_1>@0?A0x74C3D617@1@A" = internal global [1 x i8] zeroinitializer, align 1

@"?n@c6@@3UN@1@A" = dso_local global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?run@c0@@YAHXZ"() {
L0:
  %v23 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0S@c0@@QEAA@H@Z"(ptr %v23, i32 4)
  %t1 = load i32, ptr %v23, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@c1@@YAHXZ"() {
L0:
  %v31 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0A@c1@@QEAA@H@Z"(ptr %v31, i32 1)
  %t1 = call ptr @"??0S@?1??run@c1@@YAHXZ@QEAA@H@Z"(ptr %v36, i32 4)
  %t2 = load i32, ptr %v36, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@c2@@YAHXZ"() {
L0:
  %v50 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0S@c2@@QEAA@H@Z"(ptr %v50, i32 4)
  %t1 = load i32, ptr %v50, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@c3@@YAHXZ"() {
L0:
  %v64 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0S@c3@@QEAA@XZ"(ptr %v64)
  %t1 = load i32, ptr %v64, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@c4@@YAHXZ"() {
L0:
  %v78 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$S@UA@c4@@@c4@@QEAA@H@Z"(ptr %v78, i32 4)
  %t1 = load i32, ptr %v78, align 4
  ret i32 %t1
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v81 = alloca i32, align 4
  store i32 %a0, ptr %v81, align 4
  %t0 = load i32, ptr %v81, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@c5@@YAHXZ"() {
L0:
  %v87 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0S@c5@@QEAA@H@Z"(ptr %v87, i32 4)
  %t1 = call i32 @"lambda.0"(ptr %v87, i32 6)
  ret i32 %t1
}

define dso_local i32 @"?run@c6@@YAHXZ"() {
L0:
  %v103 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0S@c6@@QEAA@H@Z"(ptr %v103, i32 4)
  %t1 = load i32, ptr %v103, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v105 = alloca i32, align 4
  store i32 0, ptr %v105, align 4
  %t0 = load i32, ptr %v105, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@c0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v105, align 4
  %t4 = load i32, ptr %v105, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@c1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v105, align 4
  %t8 = load i32, ptr %v105, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@c2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v105, align 4
  %t12 = load i32, ptr %v105, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@c3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v105, align 4
  %t16 = load i32, ptr %v105, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@c4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v105, align 4
  %t20 = load i32, ptr %v105, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@c5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v105, align 4
  %t24 = load i32, ptr %v105, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@c6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v105, align 4
  %t28 = load i32, ptr %v105, align 4
  ret i32 %t28
}

define linkonce_odr dso_local ptr @"??0A@c0@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A@c0@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@c0@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v20, align 4
  %t2 = call ptr @"??0A@c0@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0S@c0@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@c1@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v28, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A@c1@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@?1??run@c1@@YAHXZ@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v34, align 4
  %t2 = call ptr @"??0A@c1@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0S@?1??run@c1@@YAHXZ@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@c2@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v47, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v47, align 4
  %t2 = call ptr @"??0A@c2@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0S@c2@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@c3@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0A@c3@@QEAA@H@Z"(ptr %m0, i32 4)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call ptr @"??0S@c3@@QEAA@UA@1@@Z"(ptr %t0, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0S@c3@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$S@UA@c4@@@c4@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v75, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v75, align 4
  %t2 = call ptr @"??0A@c4@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$S@UA@c4@@@c4@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@c5@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v84 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v84, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0S@c5@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@c6@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v100 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v100, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v100, align 4
  %t2 = call ptr @"??0A@c6@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0S@c6@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@c2@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v41, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A@c2@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@c3@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v55, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v55, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A@c3@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@c3@@QEAA@UA@1@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v61, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v61, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@c3@@QEAA@UA@1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@c4@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v69 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v69, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v69, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A@c4@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@c6@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v92 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v92, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v92, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A@c6@@QEAA@H@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

