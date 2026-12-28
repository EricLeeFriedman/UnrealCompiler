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

define dso_local i32 @"?ops@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v83 = alloca [8 x i8], align 8
  %v84 = alloca i32, align 4
  %v85 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v83, i8 0, i64 8, i1 false)
  store i32 0, ptr %v84, align 4
  call void @"??K?$Op@H@@QEAA?AU0@AEBU0@@Z"(ptr %v83, ptr sret([8 x i8]) align 8 %m0, ptr %v83)
  %t0 = load ptr, ptr %v83, align 8
  %t1 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t0)
  %t2 = load i32, ptr %v84, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v84, align 4
  %t4 = call zeroext i1 @"??8?$Op@H@@QEAA_NAEBU0@@Z"(ptr %v83, ptr %v83)
  %t5 = load ptr, ptr %v83, align 8
  %t6 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t5)
  %t7 = load i32, ptr %v84, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v84, align 4
  %t9 = call i32 @"??R?$Op@H@@QEAAHH@Z"(ptr %v83, i32 1)
  %t10 = load ptr, ptr %v83, align 8
  %t11 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t10)
  %t12 = load i32, ptr %v84, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v84, align 4
  %t14 = call i32 @"??A?$Op@H@@QEAAHH@Z"(ptr %v83, i32 1)
  %t15 = load ptr, ptr %v83, align 8
  %t16 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t15)
  %t17 = load i32, ptr %v84, align 4
  %t18 = add nsw i32 %t17, %t16
  store i32 %t18, ptr %v84, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v85, i8 0, i64 8, i1 false)
  call void @"??GPlain@@QEAA?AU0@AEBU0@@Z"(ptr %v85, ptr sret([8 x i8]) align 8 %m1, ptr %v85)
  %t19 = load i32, ptr %v84, align 4
  %t20 = load ptr, ptr %v85, align 8
  %t21 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t20)
  %t22 = add nsw i32 %t19, %t21
  ret i32 %t22
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v87 = alloca [16 x i8], align 8
  %v88 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0?$Fit@M@gte@@QEAA@H@Z"(ptr %v87, i32 3)
  %t1 = getelementptr inbounds i8, ptr %v87, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t2)
  %t4 = call ptr @"?get@?$Fit@M@gte@@QEAAPEBDXZ"(ptr %v87)
  %t5 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t4)
  %t6 = add nsw i32 %t3, %t5
  %t7 = call ptr @"?st@?$Fit@M@gte@@SAPEBDXZ"()
  %t8 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t7)
  %t9 = add nsw i32 %t6, %t8
  %t10 = call ptr @"?v@?$Fit@M@gte@@UEAAPEBDXZ"(ptr %v87)
  %t11 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t10)
  %t12 = add nsw i32 %t9, %t11
  %t13 = call ptr @"??$tm@H@?$Fit@M@gte@@QEAAPEBDH@Z"(ptr %v87, i32 1)
  %t14 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t13)
  %t15 = add nsw i32 %t12, %t14
  %t16 = call ptr @"?fu@?$Fit@M@gte@@QEAAPEBDXZ"(ptr %v87)
  %t17 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t16)
  %t18 = add nsw i32 %t15, %t17
  %t19 = call ptr @"?get@?$Two@PEAU?$Fit@H@gte@@$02@gte@@QEAAPEBDXZ"(ptr %v88)
  %t20 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t19)
  %t21 = add nsw i32 %t18, %t20
  %t22 = call ptr @"?g@?$T1@U?$Q@U?$Q@_N@n@@@n@@@@QEAAPEBDXZ"(ptr %m0)
  %t23 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t22)
  %t24 = add nsw i32 %t21, %t23
  %t25 = call ptr @"?g@?$T1@PEBUP@n@@@@QEAAPEBDXZ"(ptr %m1)
  %t26 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t25)
  %t27 = add nsw i32 %t24, %t26
  %t28 = call ptr @"?g@?$T1@W4F@n@@@@QEAAPEBDXZ"(ptr %m2)
  %t29 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t28)
  %t30 = add nsw i32 %t27, %t29
  %t31 = call ptr @"?g@?$T3@$00H@@QEAAPEBDXZ"(ptr %m3)
  %t32 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t31)
  %t33 = add nsw i32 %t30, %t32
  %t34 = call ptr @"?g@?$T1@_K@@QEAAPEBDXZ"(ptr %m4)
  %t35 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t34)
  %t36 = add nsw i32 %t33, %t35
  %t37 = call ptr @"?g@?$Fwd@UP@n@@@@QEAAPEBDXZ"(ptr %m5)
  %t38 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t37)
  %t39 = add nsw i32 %t36, %t38
  %t40 = call i32 @"?ops@@YAHXZ"()
  %t41 = add nsw i32 %t39, %t40
  ret i32 %t41
}

define linkonce_odr dso_local void @"??K?$Op@H@@QEAA?AU0@AEBU0@@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v69, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @.str.0, ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t1, i64 8, i1 false)
  ret void
}

$"??K?$Op@H@@QEAA?AU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8?$Op@H@@QEAA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v71 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v71, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @.str.1, ptr %t0, align 8
  ret i1 true
}

$"??8?$Op@H@@QEAA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$Op@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v73, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @.str.2, ptr %t0, align 8
  ret i32 0
}

$"??R?$Op@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??A?$Op@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v75, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @.str.3, ptr %t0, align 8
  ret i32 0
}

$"??A?$Op@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local void @"??GPlain@@QEAA?AU0@AEBU0@@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v80, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @.str.4, ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t1, i64 8, i1 false)
  ret void
}

$"??GPlain@@QEAA?AU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Fit@M@gte@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7?$Fit@M@gte@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store ptr @.str.5, ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Fit@M@gte@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"?get@?$Fit@M@gte@@QEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.6
}

$"?get@?$Fit@M@gte@@QEAAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?st@?$Fit@M@gte@@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.7
}

$"?st@?$Fit@M@gte@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?v@?$Fit@M@gte@@UEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.8
}

$"?v@?$Fit@M@gte@@UEAAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"??$tm@H@?$Fit@M@gte@@QEAAPEBDH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  ret ptr @.str.9
}

$"??$tm@H@?$Fit@M@gte@@QEAAPEBDH@Z" = comdat any

define linkonce_odr dso_local ptr @"?fu@?$Fit@M@gte@@QEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.10
}

$"?fu@?$Fit@M@gte@@QEAAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?get@?$Two@PEAU?$Fit@H@gte@@$02@gte@@QEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.11
}

$"?get@?$Two@PEAU?$Fit@H@gte@@$02@gte@@QEAAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?g@?$T1@U?$Q@U?$Q@_N@n@@@n@@@@QEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.12
}

$"?g@?$T1@U?$Q@U?$Q@_N@n@@@n@@@@QEAAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?g@?$T1@PEBUP@n@@@@QEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.13
}

$"?g@?$T1@PEBUP@n@@@@QEAAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?g@?$T1@W4F@n@@@@QEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.14
}

$"?g@?$T1@W4F@n@@@@QEAAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?g@?$T3@$00H@@QEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.15
}

$"?g@?$T3@$00H@@QEAAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?g@?$T1@_K@@QEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.16
}

$"?g@?$T1@_K@@QEAAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?g@?$Fwd@UP@n@@@@QEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.17
}

$"?g@?$Fwd@UP@n@@@@QEAAPEBDXZ" = comdat any

@"??_7?$Fit@M@gte@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?v@?$Fit@M@gte@@UEAAPEBDXZ"], comdat, align 8

$"??_7?$Fit@M@gte@@6B@" = comdat any

@.str.0 = private unnamed_addr constant [19 x i8] c"Op<int>::operator/\00", align 1

@.str.1 = private unnamed_addr constant [20 x i8] c"Op<int>::operator==\00", align 1

@.str.2 = private unnamed_addr constant [20 x i8] c"Op<int>::operator()\00", align 1

@.str.3 = private unnamed_addr constant [11 x i8] c"operator[]\00", align 1

@.str.4 = private unnamed_addr constant [17 x i8] c"Plain::operator-\00", align 1

@.str.5 = private unnamed_addr constant [21 x i8] c"gte::Fit<float>::Fit\00", align 1

@.str.6 = private unnamed_addr constant [21 x i8] c"gte::Fit<float>::get\00", align 1

@.str.7 = private unnamed_addr constant [27 x i8] c"static gte::Fit<float>::st\00", align 1

@.str.8 = private unnamed_addr constant [27 x i8] c"virtual gte::Fit<float>::v\00", align 1

@.str.9 = private unnamed_addr constant [20 x i8] c"gte::Fit<float>::tm\00", align 1

@.str.10 = private unnamed_addr constant [3 x i8] c"fu\00", align 1

@.str.11 = private unnamed_addr constant [41 x i8] c"gte::Two<struct gte::Fit<int> *, 3>::get\00", align 1

@.str.12 = private unnamed_addr constant [38 x i8] c"T1<struct n::Q<struct n::Q<bool>>>::g\00", align 1

@.str.13 = private unnamed_addr constant [27 x i8] c"T1<const struct n::P *>::g\00", align 1

@.str.14 = private unnamed_addr constant [17 x i8] c"T1<enum n::F>::g\00", align 1

@.str.15 = private unnamed_addr constant [12 x i8] c"T3<true>::g\00", align 1

@.str.16 = private unnamed_addr constant [26 x i8] c"T1<unsigned long long>::g\00", align 1

@.str.17 = private unnamed_addr constant [20 x i8] c"Fwd<struct n::P>::g\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

