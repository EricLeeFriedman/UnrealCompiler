target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?through_noexcept@@3P6AXX_EEA" = dso_local global ptr null, align 8

@"?through_plain@@3P6AXXZEA" = dso_local global ptr null, align 8

@"?member_pointer@@3P8S@@EAAXX_EEQ1@" = dso_local global ptr null, align 8

@"?other_pointer@@3P8S@@EAAXXZEQ1@" = dso_local global ptr null, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [1 x i8], align 1
  %v26 = alloca i32, align 4
  store i32 0, ptr %v26, align 4
  %t0 = zext i1 true to i32
  %t1 = shl i32 %t0, 0
  %t2 = load i32, ptr %v26, align 4
  %t3 = or i32 %t2, %t1
  store i32 %t3, ptr %v26, align 4
  %t4 = zext i1 true to i32
  %t5 = shl i32 %t4, 1
  %t6 = load i32, ptr %v26, align 4
  %t7 = or i32 %t6, %t5
  store i32 %t7, ptr %v26, align 4
  %t8 = zext i1 false to i32
  %t9 = shl i32 %t8, 2
  %t10 = load i32, ptr %v26, align 4
  %t11 = or i32 %t10, %t9
  store i32 %t11, ptr %v26, align 4
  %t12 = zext i1 true to i32
  %t13 = shl i32 %t12, 3
  %t14 = load i32, ptr %v26, align 4
  %t15 = or i32 %t14, %t13
  store i32 %t15, ptr %v26, align 4
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 4
  %t18 = load i32, ptr %v26, align 4
  %t19 = or i32 %t18, %t17
  store i32 %t19, ptr %v26, align 4
  %t20 = zext i1 true to i32
  %t21 = shl i32 %t20, 5
  %t22 = load i32, ptr %v26, align 4
  %t23 = or i32 %t22, %t21
  store i32 %t23, ptr %v26, align 4
  %t24 = zext i1 true to i32
  %t25 = shl i32 %t24, 6
  %t26 = load i32, ptr %v26, align 4
  %t27 = or i32 %t26, %t25
  store i32 %t27, ptr %v26, align 4
  %t28 = zext i1 true to i32
  %t29 = shl i32 %t28, 7
  %t30 = load i32, ptr %v26, align 4
  %t31 = or i32 %t30, %t29
  store i32 %t31, ptr %v26, align 4
  %t32 = zext i1 false to i32
  %t33 = shl i32 %t32, 8
  %t34 = load i32, ptr %v26, align 4
  %t35 = or i32 %t34, %t33
  store i32 %t35, ptr %v26, align 4
  %t36 = zext i1 true to i32
  %t37 = shl i32 %t36, 9
  %t38 = load i32, ptr %v26, align 4
  %t39 = or i32 %t38, %t37
  store i32 %t39, ptr %v26, align 4
  %t40 = zext i1 false to i32
  %t41 = shl i32 %t40, 10
  %t42 = load i32, ptr %v26, align 4
  %t43 = or i32 %t42, %t41
  store i32 %t43, ptr %v26, align 4
  %t44 = load i32, ptr %v26, align 4
  ret i32 %t44
}

define dso_local i32 @"?copies@@YAHXZ"() {
L0:
  %v32 = alloca i32, align 4
  store i32 0, ptr %v32, align 4
  %t0 = zext i1 true to i32
  %t1 = shl i32 %t0, 0
  %t2 = load i32, ptr %v32, align 4
  %t3 = or i32 %t2, %t1
  store i32 %t3, ptr %v32, align 4
  %t4 = zext i1 false to i32
  %t5 = shl i32 %t4, 1
  %t6 = load i32, ptr %v32, align 4
  %t7 = or i32 %t6, %t5
  store i32 %t7, ptr %v32, align 4
  %t8 = zext i1 false to i32
  %t9 = shl i32 %t8, 2
  %t10 = load i32, ptr %v32, align 4
  %t11 = or i32 %t10, %t9
  store i32 %t11, ptr %v32, align 4
  %t12 = zext i1 false to i32
  %t13 = shl i32 %t12, 3
  %t14 = load i32, ptr %v32, align 4
  %t15 = or i32 %t14, %t13
  store i32 %t15, ptr %v32, align 4
  %t16 = load i32, ptr %v32, align 4
  ret i32 %t16
}

define dso_local i32 @"?qualifiers@@YAHXZ"() {
L0:
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca [4 x i8], align 4
  %t0 = call i32 @"?plain@Qualified@@QEAAHXZ"(ptr %v42)
  %t1 = call i32 @"?vol@Qualified@@QECAHXZ"(ptr %v43)
  %t2 = shl i32 %t1, 1
  %t3 = or i32 %t0, %t2
  %t4 = call i32 @"?cv@Qualified@@QEDAHXZ"(ptr %v43)
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = call i32 @"?in_lambda@Qualified@@QEBAHXZ"(ptr %v42)
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?plain@Qualified@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"?plain@Qualified@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?vol@Qualified@@QECAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"?vol@Qualified@@QECAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?cv@Qualified@@QEDAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"?cv@Qualified@@QEDAHXZ" = comdat any

define internal void @"lambda.0"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v40, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 true to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 true to i32
  %t3 = or i32 %t2, %t1
  %t4 = load ptr, ptr %v40, align 8
  store i32 %t3, ptr %t4, align 4
  ret void
}

define linkonce_odr dso_local i32 @"?in_lambda@Qualified@@QEBAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v40, align 4
  store ptr %v40, ptr %m0, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t0, ptr %t1, align 8
  call void @"lambda.0"(ptr %m0)
  %t2 = load i32, ptr %v40, align 4
  ret i32 %t2
}

$"?in_lambda@Qualified@@QEBAHXZ" = comdat any

