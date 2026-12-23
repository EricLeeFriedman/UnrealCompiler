target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?converted@@YAHXZ"() {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  %t0 = call ptr @"??2Conv@v1@@SAPEAX_K@Z"(i64 8)
  store ptr %t0, ptr %v41, align 8
  %t1 = load ptr, ptr %v41, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = icmp ne i32 %t6, 0
  %t8 = zext i1 %t7 to i32
  store i32 %t8, ptr %v42, align 4
  %t9 = load ptr, ptr %v41, align 8
  %t10 = call i32 @"??BConv@v1@@QEAAHXZ"(ptr %t9)
  store i32 %t10, ptr %v43, align 4
  %t11 = load i32, ptr %v42, align 4
  %t12 = load i32, ptr %v43, align 4
  %t13 = add nsw i32 %t11, %t12
  %t14 = load ptr, ptr %v41, align 8
  %t15 = load ptr, ptr %t14, align 8
  %t16 = sext i32 0 to i64
  %t17 = getelementptr inbounds i8, ptr %t15, i64 %t16
  %t18 = load i8, ptr %t17, align 1
  %t19 = sext i8 %t18 to i32
  %t20 = icmp ne i32 %t19, 0
  %t21 = zext i1 %t20 to i32
  %t22 = add nsw i32 %t13, %t21
  ret i32 %t22
}

define dso_local ptr @"?outside@S@N@@SAPEBDXZ"() {
L0:
  ret ptr @.str.0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v61 = alloca [8 x i8], align 8
  %v62 = alloca [8 x i8], align 8
  %v63 = alloca ptr, align 8
  store ptr @"??_7Base@N@@6B@", ptr %v61, align 8
  store ptr @"??_7S@N@@6B@", ptr %v61, align 8
  store ptr @"??_7Base@N@@6B@", ptr %v62, align 8
  store ptr @"??_7Implicit@N@@6B@", ptr %v62, align 8
  store ptr %v61, ptr %v63, align 8
  %t0 = call ptr @"?make@S@N@@SAPEBDH@Z"(i32 1)
  %t1 = call i32 @"?length@@YAHPEBD@Z"(ptr %t0)
  %t2 = load ptr, ptr %v63, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 0
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call ptr %t5(ptr %t2)
  %t7 = call i32 @"?length@@YAHPEBD@Z"(ptr %t6)
  %t8 = mul nsw i32 %t7, 2
  %t9 = add nsw i32 %t1, %t8
  %t10 = call ptr @"?plain@S@N@@QEAAPEBDXZ"(ptr %v61)
  %t11 = call i32 @"?length@@YAHPEBD@Z"(ptr %t10)
  %t12 = mul nsw i32 %t11, 3
  %t13 = add nsw i32 %t9, %t12
  %t14 = call ptr @"?outside@S@N@@SAPEBDXZ"()
  %t15 = call i32 @"?length@@YAHPEBD@Z"(ptr %t14)
  %t16 = mul nsw i32 %t15, 5
  %t17 = add nsw i32 %t13, %t16
  %t18 = call ptr @"?in_lambda@S@N@@SAPEBDXZ"()
  %t19 = call i32 @"?length@@YAHPEBD@Z"(ptr %t18)
  %t20 = mul nsw i32 %t19, 7
  %t21 = add nsw i32 %t17, %t20
  %t22 = call ptr @"?short_name@S@N@@SAPEBDXZ"()
  %t23 = call i32 @"?length@@YAHPEBD@Z"(ptr %t22)
  %t24 = mul nsw i32 %t23, 11
  %t25 = add nsw i32 %t21, %t24
  %t26 = call ptr @"??$tmpl@N@S@N@@SAPEBDN@Z"(double 0x3FF0000000000000)
  %t27 = call i32 @"?length@@YAHPEBD@Z"(ptr %t26)
  %t28 = mul nsw i32 %t27, 13
  %t29 = add nsw i32 %t25, %t28
  %t30 = load ptr, ptr %v62, align 8
  %t31 = getelementptr inbounds ptr, ptr %t30, i64 0
  %t32 = load ptr, ptr %t31, align 8
  %t33 = call ptr %t32(ptr %v62)
  %t34 = call i32 @"?length@@YAHPEBD@Z"(ptr %t33)
  %t35 = mul nsw i32 %t34, 17
  %t36 = add nsw i32 %t29, %t35
  store i32 1, ptr %m0, align 4
  %t37 = call ptr @"??$named@H@@YAPEBDAEBH@Z"(ptr %m0)
  %t38 = call i32 @"?length@@YAHPEBD@Z"(ptr %t37)
  %t39 = mul nsw i32 %t38, 19
  %t40 = add nsw i32 %t36, %t39
  store i32 2, ptr %m1, align 4
  %t41 = call i32 @"??$logged@H@@YAHAEBH@Z"(ptr %m1)
  %t42 = mul nsw i32 %t41, 23
  %t43 = add nsw i32 %t40, %t42
  %t44 = call i32 @"?converted@@YAHXZ"()
  %t45 = mul nsw i32 %t44, 29
  %t46 = add nsw i32 %t43, %t45
  call void @"??1Base@N@@UEAA@XZ"(ptr %v62)
  call void @"??1Base@N@@UEAA@XZ"(ptr %v61)
  ret i32 %t46
}

define linkonce_odr dso_local ptr @"??2Conv@v1@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v37 = alloca i64, align 8
  store i64 %a0, ptr %v37, align 8
  store ptr @.str.1, ptr @"?c@?1???2Conv@v1@@SAPEAX_K@Z@4U12@A", align 8
  ret ptr @"?c@?1???2Conv@v1@@SAPEAX_K@Z@4U12@A"
}

$"??2Conv@v1@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local i32 @"??BConv@v1@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @.str.2, ptr %t0, align 8
  ret i32 1
}

$"??BConv@v1@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?make@S@N@@SAPEBDH@Z"(i32 %a0) comdat {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  ret ptr @.str.3
}

$"?make@S@N@@SAPEBDH@Z" = comdat any

define internal i32 @"?length@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = icmp ne i32 %t4, 0
  %t6 = zext i1 %t5 to i32
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"?plain@S@N@@QEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.4
}

$"?plain@S@N@@QEAAPEBDXZ" = comdat any

define internal ptr @"lambda.0"(ptr %closure) {
L0:
  ret ptr @.str.5
}

define linkonce_odr dso_local ptr @"?in_lambda@S@N@@SAPEBDXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call ptr @"lambda.0"(ptr %m0)
  ret ptr %t0
}

$"?in_lambda@S@N@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?short_name@S@N@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.6
}

$"?short_name@S@N@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"??$tmpl@N@S@N@@SAPEBDN@Z"(double %a0) comdat {
L0:
  %v26 = alloca double, align 8
  store double %a0, ptr %v26, align 8
  ret ptr @.str.7
}

$"??$tmpl@N@S@N@@SAPEBDN@Z" = comdat any

define linkonce_odr dso_local ptr @"??$named@H@@YAPEBDAEBH@Z"(ptr %a0) comdat {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  ret ptr @.str.8
}

$"??$named@H@@YAPEBDAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$logged@H@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"??$take@H@@YAHPEBDH@Z"(ptr @.str.9, i32 %t1)
  %t3 = trunc i64 7 to i32
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$logged@H@@YAHAEBH@Z" = comdat any

define linkonce_odr dso_local void @"??1Base@N@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Base@N@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Base@N@@UEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$take@H@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v46 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  store ptr %a0, ptr %v46, align 8
  store i32 %a1, ptr %v47, align 4
  %t0 = load ptr, ptr %v46, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  ret i32 %t4
}

$"??$take@H@@YAHPEBDH@Z" = comdat any

@"??_7Base@N@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?who@Base@N@@UEAAPEBDXZ", ptr @"??_GBase@N@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Base@N@@6B@" = comdat any

@"??_7S@N@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?who@S@N@@UEAAPEBDXZ", ptr @"??_GS@N@@UEAAPEAXI@Z"], comdat, align 8

$"??_7S@N@@6B@" = comdat any

@"??_7Implicit@N@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?who@Implicit@N@@UEAAPEBDXZ", ptr @"??_GImplicit@N@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Implicit@N@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GBase@N@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@N@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBase@N@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GS@N@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@N@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GS@N@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GImplicit@N@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@N@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GImplicit@N@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"?who@Base@N@@UEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.10
}

$"?who@Base@N@@UEAAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?who@S@N@@UEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.11
}

$"?who@S@N@@UEAAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?who@Implicit@N@@UEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.12
}

$"?who@Implicit@N@@UEAAPEBDXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

@.str.0 = private unnamed_addr constant [14 x i8] c"N::S::outside\00", align 1

@.str.1 = private unnamed_addr constant [23 x i8] c"v1::Conv::operator new\00", align 1

@.str.2 = private unnamed_addr constant [23 x i8] c"v1::Conv::operator int\00", align 1

@.str.3 = private unnamed_addr constant [11 x i8] c"N::S::make\00", align 1

@.str.4 = private unnamed_addr constant [12 x i8] c"N::S::plain\00", align 1

@.str.5 = private unnamed_addr constant [49 x i8] c"N::S::in_lambda()::(anonymous class)::operator()\00", align 1

@.str.6 = private unnamed_addr constant [11 x i8] c"short_name\00", align 1

@.str.7 = private unnamed_addr constant [11 x i8] c"N::S::tmpl\00", align 1

@.str.8 = private unnamed_addr constant [6 x i8] c"named\00", align 1

@.str.9 = private unnamed_addr constant [7 x i8] c"logged\00", align 1

@.str.10 = private unnamed_addr constant [13 x i8] c"N::Base::who\00", align 1

@.str.11 = private unnamed_addr constant [10 x i8] c"N::S::who\00", align 1

@.str.12 = private unnamed_addr constant [17 x i8] c"N::Implicit::who\00", align 1

$"?c@?1???2Conv@v1@@SAPEAX_K@Z@4U12@A" = comdat any

@"?c@?1???2Conv@v1@@SAPEAX_K@Z@4U12@A" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

