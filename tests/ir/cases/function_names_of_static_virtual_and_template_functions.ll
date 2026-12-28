target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?hash@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  %v13 = alloca i32, align 4
  store ptr %a0, ptr %v11, align 8
  store i32 0, ptr %v13, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr %v13, align 4
  %t4 = mul i32 %t3, 31
  %t5 = load ptr, ptr %v11, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v11, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = zext i8 %t7 to i32
  %t9 = add i32 %t4, %t8
  store i32 %t9, ptr %v13, align 4
  br label %L1
L3:
  %t10 = load i32, ptr %v13, align 4
  %t11 = urem i32 %t10, 100003
  ret i32 %t11
}

define dso_local i32 @"?converted@@YAHXZ"() {
L0:
  %v44 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  %t0 = call ptr @"??2Conv@v1@@SAPEAX_K@Z"(i64 8)
  store ptr %t0, ptr %v44, align 8
  %t1 = load ptr, ptr %v44, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t2)
  store i32 %t3, ptr %v45, align 4
  %t4 = load ptr, ptr %v44, align 8
  %t5 = call i32 @"??BConv@v1@@QEAAHXZ"(ptr %t4)
  store i32 %t5, ptr %v46, align 4
  %t6 = load i32, ptr %v45, align 4
  %t7 = load i32, ptr %v46, align 4
  %t8 = add nsw i32 %t6, %t7
  %t9 = load ptr, ptr %v44, align 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t10)
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

define dso_local ptr @"?outside@S@N@@SAPEBDXZ"() {
L0:
  ret ptr @.str.0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v64 = alloca [8 x i8], align 8
  %v65 = alloca [8 x i8], align 8
  %v66 = alloca ptr, align 8
  store ptr @"??_7Base@N@@6B@", ptr %v64, align 8
  store ptr @"??_7S@N@@6B@", ptr %v64, align 8
  store ptr @"??_7Base@N@@6B@", ptr %v65, align 8
  store ptr @"??_7Implicit@N@@6B@", ptr %v65, align 8
  store ptr %v64, ptr %v66, align 8
  %t0 = call ptr @"?make@S@N@@SAPEBDH@Z"(i32 1)
  %t1 = call i32 @"?length@@YAHPEBD@Z"(ptr %t0)
  %t2 = load ptr, ptr %v66, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 0
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call ptr %t5(ptr %t2)
  %t7 = call i32 @"?length@@YAHPEBD@Z"(ptr %t6)
  %t8 = mul nsw i32 %t7, 2
  %t9 = add nsw i32 %t1, %t8
  %t10 = call ptr @"?plain@S@N@@QEAAPEBDXZ"(ptr %v64)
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
  %t30 = call ptr @"?who@Implicit@N@@UEAAPEBDXZ"(ptr %v65)
  %t31 = call i32 @"?length@@YAHPEBD@Z"(ptr %t30)
  %t32 = mul nsw i32 %t31, 17
  %t33 = add nsw i32 %t29, %t32
  store i32 1, ptr %m0, align 4
  %t34 = call ptr @"??$named@H@@YAPEBDAEBH@Z"(ptr %m0)
  %t35 = call i32 @"?length@@YAHPEBD@Z"(ptr %t34)
  %t36 = mul nsw i32 %t35, 19
  %t37 = add nsw i32 %t33, %t36
  store i32 2, ptr %m1, align 4
  %t38 = call i32 @"??$logged@H@@YAHAEBH@Z"(ptr %m1)
  %t39 = mul nsw i32 %t38, 23
  %t40 = add nsw i32 %t37, %t39
  %t41 = call i32 @"?converted@@YAHXZ"()
  %t42 = mul nsw i32 %t41, 29
  %t43 = add nsw i32 %t40, %t42
  call void @"??1Base@N@@UEAA@XZ"(ptr %v65)
  call void @"??1Base@N@@UEAA@XZ"(ptr %v64)
  ret i32 %t43
}

define linkonce_odr dso_local ptr @"??2Conv@v1@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v40 = alloca i64, align 8
  store i64 %a0, ptr %v40, align 8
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
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  ret ptr @.str.3
}

$"?make@S@N@@SAPEBDH@Z" = comdat any

define internal i32 @"?length@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v61 = alloca ptr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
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
  %v29 = alloca double, align 8
  store double %a0, ptr %v29, align 8
  ret ptr @.str.7
}

$"??$tmpl@N@S@N@@SAPEBDN@Z" = comdat any

define linkonce_odr dso_local ptr @"?who@Implicit@N@@UEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.8
}

$"?who@Implicit@N@@UEAAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"??$named@H@@YAPEBDAEBH@Z"(ptr %a0) comdat {
L0:
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  ret ptr @.str.9
}

$"??$named@H@@YAPEBDAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$logged@H@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"??$take@H@@YAHPEBDH@Z"(ptr @.str.10, i32 %t1)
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
  %v49 = alloca ptr, align 8
  %v50 = alloca i32, align 4
  store ptr %a0, ptr %v49, align 8
  store i32 %a1, ptr %v50, align 4
  %t0 = load ptr, ptr %v49, align 8
  %t1 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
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
  ret ptr @.str.11
}

$"?who@Base@N@@UEAAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?who@S@N@@UEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.12
}

$"?who@S@N@@UEAAPEBDXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

@.str.0 = private unnamed_addr constant [21 x i8] c"static N::S::outside\00", align 1

@.str.1 = private unnamed_addr constant [26 x i8] c"static Conv::operator new\00", align 1

@.str.2 = private unnamed_addr constant [19 x i8] c"Conv::operator int\00", align 1

@.str.3 = private unnamed_addr constant [18 x i8] c"static N::S::make\00", align 1

@.str.4 = private unnamed_addr constant [12 x i8] c"N::S::plain\00", align 1

@.str.5 = private unnamed_addr constant [49 x i8] c"N::S::in_lambda()::(anonymous class)::operator()\00", align 1

@.str.6 = private unnamed_addr constant [11 x i8] c"short_name\00", align 1

@.str.7 = private unnamed_addr constant [18 x i8] c"static N::S::tmpl\00", align 1

@.str.8 = private unnamed_addr constant [25 x i8] c"virtual N::Implicit::who\00", align 1

@.str.9 = private unnamed_addr constant [6 x i8] c"named\00", align 1

@.str.10 = private unnamed_addr constant [7 x i8] c"logged\00", align 1

@.str.11 = private unnamed_addr constant [21 x i8] c"virtual N::Base::who\00", align 1

@.str.12 = private unnamed_addr constant [18 x i8] c"virtual N::S::who\00", align 1

$"?c@?1???2Conv@v1@@SAPEAX_K@Z@4U12@A" = comdat any

@"?c@?1???2Conv@v1@@SAPEAX_K@Z@4U12@A" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

