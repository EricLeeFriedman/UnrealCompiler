target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3UBo@@B" = internal constant <{ ptr, [8 x i8], ptr, [32 x i8] }> <{ ptr @"??_7Bo@@6BSide@@@", [8 x i8] c"\04\00\00\00\00\00\00\00", ptr @"??_7Bo@@6BRe@@@", [32 x i8] c"\01\00\00\00\00\00\00\00\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00\05\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?c_a@@YAHXZ"() {
L0:
  ret i32 53
}

define dso_local i32 @"?c_b@@YAHXZ"() {
L0:
  ret i32 113
}

define dso_local i32 @"?c_c@@YAHXZ"() {
L0:
  ret i32 25
}

define dso_local i32 @"?c_d@@YAHXZ"() {
L0:
  ret i32 3
}

define dso_local i32 @"?c_e@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?c_f@@YAHXZ"() {
L0:
  ret i32 4
}

define dso_local i32 @"?c_g@@YAHXZ"() {
L0:
  ret i32 5
}

define dso_local i32 @"?c_h@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?c_i@@YAHXZ"() {
L0:
  ret i32 91
}

define dso_local i32 @"?c_j@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?c_k@@YAHXZ"() {
L0:
  ret i32 3
}

define dso_local i32 @"?c_l@@YAHXZ"() {
L0:
  ret i32 11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v112 = alloca i32, align 4
  store i32 0, ptr %v112, align 4
  %t0 = load i32, ptr %v112, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_a@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v112, align 4
  %t4 = load i32, ptr %v112, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_b@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v112, align 4
  %t8 = load i32, ptr %v112, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_c@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v112, align 4
  %t12 = load i32, ptr %v112, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_d@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v112, align 4
  %t16 = load i32, ptr %v112, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_e@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v112, align 4
  %t20 = load i32, ptr %v112, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_f@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v112, align 4
  %t24 = load i32, ptr %v112, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_g@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v112, align 4
  %t28 = load i32, ptr %v112, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_h@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v112, align 4
  %t32 = load i32, ptr %v112, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_i@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v112, align 4
  %t36 = load i32, ptr %v112, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_j@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v112, align 4
  %t40 = load i32, ptr %v112, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_k@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v112, align 4
  %t44 = load i32, ptr %v112, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_l@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v112, align 4
  %t48 = load i32, ptr %v112, align 4
  %t49 = and i32 %t48, 2147483647
  ret i32 %t49
}

@"??_7Bo@@6BSide@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GBo@@UEAAPEAXI@Z", ptr @"?w@Side@@UEBAHXZ"], comdat, align 8

$"??_7Bo@@6BSide@@@" = comdat any

define linkonce_odr dso_local ptr @"??_EBo@@WBA@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -16
  %t1 = tail call ptr @"??_GBo@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EBo@@WBA@EAAPEAXI@Z" = comdat any

@"??_7Bo@@6BRe@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_EBo@@WBA@EAAPEAXI@Z"], comdat, align 8

$"??_7Bo@@6BRe@@@" = comdat any

define linkonce_odr dso_local ptr @"??_GBo@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1Sh@@UEAA@XZ"(ptr %t0)
  call void @"??1Side@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 56)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBo@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?w@Side@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?w@Side@@UEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Sh@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Sh@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Sh@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Side@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Side@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Side@@UEAA@XZ" = comdat any

@"??_7Sh@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GSh@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Sh@@6B@" = comdat any

@"??_7Side@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GSide@@UEAAPEAXI@Z", ptr @"?w@Side@@UEBAHXZ"], comdat, align 8

$"??_7Side@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GSh@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Sh@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GSh@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GSide@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Side@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GSide@@UEAAPEAXI@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

