target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?outside@S@N@@SAPEBDXZ"() {
L0:
  ret ptr @.str.0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v50 = alloca [8 x i8], align 8
  %v51 = alloca [8 x i8], align 8
  %v52 = alloca ptr, align 8
  store ptr @"??_7Base@N@@6B@", ptr %v50, align 8
  store ptr @"??_7S@N@@6B@", ptr %v50, align 8
  store ptr @"??_7Base@N@@6B@", ptr %v51, align 8
  store ptr @"??_7Implicit@N@@6B@", ptr %v51, align 8
  store ptr %v50, ptr %v52, align 8
  %t0 = call ptr @"?make@S@N@@SAPEBDH@Z"(i32 1)
  %t1 = call i32 @"?length@@YAHPEBD@Z"(ptr %t0)
  %t2 = load ptr, ptr %v52, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 0
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call ptr %t5(ptr %t2)
  %t7 = call i32 @"?length@@YAHPEBD@Z"(ptr %t6)
  %t8 = mul nsw i32 %t7, 2
  %t9 = add nsw i32 %t1, %t8
  %t10 = call ptr @"?plain@S@N@@QEAAPEBDXZ"(ptr %v50)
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
  %t30 = load ptr, ptr %v51, align 8
  %t31 = getelementptr inbounds ptr, ptr %t30, i64 0
  %t32 = load ptr, ptr %t31, align 8
  %t33 = call ptr %t32(ptr %v51)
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
  call void @"??1Base@N@@UEAA@XZ"(ptr %v51)
  call void @"??1Base@N@@UEAA@XZ"(ptr %v50)
  ret i32 %t43
}

define linkonce_odr dso_local ptr @"?make@S@N@@SAPEBDH@Z"(i32 %a0) comdat {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  ret ptr @.str.1
}

$"?make@S@N@@SAPEBDH@Z" = comdat any

define internal i32 @"?length@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v46 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  store ptr %a0, ptr %v46, align 8
  store i32 0, ptr %v48, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load i32, ptr %v48, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = icmp ne i8 %t4, 0
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = load i32, ptr %v48, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v48, align 4
  br label %L1
L3:
  %t8 = load i32, ptr %v48, align 4
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"?plain@S@N@@QEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.2
}

$"?plain@S@N@@QEAAPEBDXZ" = comdat any

define internal ptr @"lambda.0"(ptr %closure) {
L0:
  ret ptr @.str.3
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
  ret ptr @.str.4
}

$"?short_name@S@N@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"??$tmpl@N@S@N@@SAPEBDN@Z"(double %a0) comdat {
L0:
  %v26 = alloca double, align 8
  store double %a0, ptr %v26, align 8
  ret ptr @.str.5
}

$"??$tmpl@N@S@N@@SAPEBDN@Z" = comdat any

define linkonce_odr dso_local ptr @"??$named@H@@YAPEBDAEBH@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  ret ptr @.str.6
}

$"??$named@H@@YAPEBDAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$logged@H@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"??$take@H@@YAHPEBDH@Z"(ptr @.str.7, i32 %t1)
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
  %v34 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %a0, ptr %v34, align 8
  store i32 %a1, ptr %v35, align 4
  %t0 = load ptr, ptr %v34, align 8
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
  ret ptr @.str.8
}

$"?who@Base@N@@UEAAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?who@S@N@@UEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.9
}

$"?who@S@N@@UEAAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?who@Implicit@N@@UEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.10
}

$"?who@Implicit@N@@UEAAPEBDXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

@.str.0 = private unnamed_addr constant [21 x i8] c"static N::S::outside\00", align 1

@.str.1 = private unnamed_addr constant [18 x i8] c"static N::S::make\00", align 1

@.str.2 = private unnamed_addr constant [12 x i8] c"N::S::plain\00", align 1

@.str.3 = private unnamed_addr constant [49 x i8] c"N::S::in_lambda()::(anonymous class)::operator()\00", align 1

@.str.4 = private unnamed_addr constant [11 x i8] c"short_name\00", align 1

@.str.5 = private unnamed_addr constant [18 x i8] c"static N::S::tmpl\00", align 1

@.str.6 = private unnamed_addr constant [6 x i8] c"named\00", align 1

@.str.7 = private unnamed_addr constant [7 x i8] c"logged\00", align 1

@.str.8 = private unnamed_addr constant [21 x i8] c"virtual N::Base::who\00", align 1

@.str.9 = private unnamed_addr constant [18 x i8] c"virtual N::S::who\00", align 1

@.str.10 = private unnamed_addr constant [25 x i8] c"virtual N::Implicit::who\00", align 1

