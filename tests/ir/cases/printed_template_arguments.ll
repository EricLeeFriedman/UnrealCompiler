target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?hash@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %a0, ptr %v25, align 8
  store i32 5, ptr %v27, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v27, align 4
  %t4 = mul i32 %t3, 31
  %t5 = load ptr, ptr %v25, align 8
  %t6 = load i8, ptr %t5, align 1
  %t7 = zext i8 %t6 to i32
  %t8 = add i32 %t4, %t7
  store i32 %t8, ptr %v27, align 4
  br label %L3
L3:
  %t9 = load ptr, ptr %v25, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 1
  store ptr %t10, ptr %v25, align 8
  br label %L1
L4:
  %t11 = load i32, ptr %v27, align 4
  %t12 = urem i32 %t11, 100003
  ret i32 %t12
}

define dso_local i32 @"?at@@YAHUsource_location@std@@@Z"(i64 %a0) {
L0:
  %v28 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t2)
  %t4 = load ptr, ptr %v28, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 16
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 7
  %t8 = add nsw i32 %t3, %t7
  %t9 = load ptr, ptr %v28, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 20
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

define internal void @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  %v97 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v94, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v95, align 8
  store i32 %a0, ptr %v97, align 4
  %t0 = load i32, ptr %v97, align 4
  %t1 = load ptr, ptr %v95, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr %t1, align 4
  %t5 = mul nsw i32 %t0, %t4
  %t6 = load ptr, ptr %v94, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, %t5
  store i32 %t8, ptr %t6, align 4
  %t9 = load ptr, ptr %v94, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = srem i32 %t10, 1000000
  store i32 %t11, ptr %t9, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [1 x i8], align 1
  %m12 = alloca [1 x i8], align 1
  %m13 = alloca [1 x i8], align 1
  %m14 = alloca [1 x i8], align 1
  %m15 = alloca [1 x i8], align 1
  %m16 = alloca [1 x i8], align 1
  %m17 = alloca [1 x i8], align 1
  %m18 = alloca [8 x i8], align 8
  %m19 = alloca [8 x i8], align 8
  %m20 = alloca [8 x i8], align 8
  %v94 = alloca i32, align 4
  %v95 = alloca i32, align 4
  %v96 = alloca [16 x i8], align 8
  %v98 = alloca [8 x i8], align 8
  %v99 = alloca [8 x i8], align 8
  %v100 = alloca [8 x i8], align 8
  %v101 = alloca [8 x i8], align 4
  %v102 = alloca [4 x i8], align 4
  store i32 0, ptr %v94, align 4
  store i32 0, ptr %v95, align 4
  store ptr %v94, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v95, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v96, ptr align 8 %m0, i64 16, i1 false)
  %t1 = call i32 @"?g@?$A@$MI01@@QEAAHXZ"(ptr %m1)
  call void @"lambda.0"(ptr %v96, i32 %t1)
  %t2 = call i32 @"?g@?$A@$MF03@@QEAAHXZ"(ptr %m2)
  call void @"lambda.0"(ptr %v96, i32 %t2)
  %t3 = call i32 @"?g@?$A@$M$$T0A@@@QEAAHXZ"(ptr %m3)
  call void @"lambda.0"(ptr %v96, i32 %t3)
  %t4 = call i32 @"?g@?$A@$M_K04@@QEAAHXZ"(ptr %m4)
  call void @"lambda.0"(ptr %v96, i32 %t4)
  %t5 = call i32 @"?g@?$A@$MNBEAAEAAAAAAAAAAAA@@@QEAAHXZ"(ptr %m5)
  call void @"lambda.0"(ptr %v96, i32 %t5)
  %t6 = call i32 @"?g@?$A@$MD0GD@@@QEAAHXZ"(ptr %m6)
  call void @"lambda.0"(ptr %v96, i32 %t6)
  %t7 = call i32 @"?g@?$A@$M_N00@@QEAAHXZ"(ptr %m7)
  call void @"lambda.0"(ptr %v96, i32 %t7)
  %t8 = call i32 @"?g@?$A@$MW4E@@0A@@@QEAAHXZ"(ptr %m8)
  call void @"lambda.0"(ptr %v96, i32 %t8)
  %t9 = call i32 @"?g@?$B@I$01@@QEAAHXZ"(ptr %m9)
  call void @"lambda.0"(ptr %v96, i32 %t9)
  %t10 = call i32 @"?g@?$B@F$03@@QEAAHXZ"(ptr %m10)
  call void @"lambda.0"(ptr %v96, i32 %t10)
  %t11 = call i32 @"?g@?$N@U?$A@$MI02@@@@QEAAHXZ"(ptr %m11)
  call void @"lambda.0"(ptr %v96, i32 %t11)
  %t12 = call i32 @"?g@?$N@U?$B@I$02@@@@QEAAHXZ"(ptr %m12)
  call void @"lambda.0"(ptr %v96, i32 %t12)
  %t13 = call i32 @"?g@?$N@U?$P@$MH00$MI01$M_J02@@@@QEAAHXZ"(ptr %m13)
  call void @"lambda.0"(ptr %v96, i32 %t13)
  %t14 = call i32 @"?g@?$P@$MH00$MI01@@QEAAHXZ"(ptr %m14)
  call void @"lambda.0"(ptr %v96, i32 %t14)
  %t15 = call i32 @"?g@?$S@$02@@QEAAHXZ"(ptr %m15)
  call void @"lambda.0"(ptr %v96, i32 %t15)
  %t16 = call i32 @"?g@?$N@U?$S@$02@@@@QEAAHXZ"(ptr %m16)
  call void @"lambda.0"(ptr %v96, i32 %t16)
  %t17 = call i32 @"?g@?$F@$BDPOAAAAAAAAAAAAA@@@QEAAHXZ"(ptr %m17)
  call void @"lambda.0"(ptr %v96, i32 %t17)
  %t18 = call i32 @"??$f@$06@@YAHXZ"()
  call void @"lambda.0"(ptr %v96, i32 %t18)
  %t19 = call i64 @"?current@source_location@std@@SA?AU12@PEBU__impl@12@@Z"(ptr @.srcloc.0)
  store i64 %t19, ptr %v98, align 8
  %t20 = call i64 @"?current@source_location@std@@SA?AU12@PEBU__impl@12@@Z"(ptr @.srcloc.1)
  store i64 %t20, ptr %v99, align 8
  %t21 = call i64 @"?current@source_location@std@@SA?AU12@PEBU__impl@12@@Z"(ptr @.srcloc.2)
  store i64 %t21, ptr %v100, align 8
  %t22 = call i32 @"?g@?$Sp@PEAH$02@@QEAAHXZ"(ptr %v98)
  call void @"lambda.0"(ptr %v96, i32 %t22)
  %t23 = call i32 @"?h@?$Sp@PEAH$02@@QEAAHPEAH@Z"(ptr %v98, ptr null)
  call void @"lambda.0"(ptr %v96, i32 %t23)
  %t24 = call i32 @"?g@?$Sp@D$00@@QEAAHXZ"(ptr %v99)
  call void @"lambda.0"(ptr %v96, i32 %t24)
  %t25 = call i32 @"?g@?$Sp@H$08@@QEAAHXZ"(ptr %v100)
  call void @"lambda.0"(ptr %v96, i32 %t25)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m18, ptr align 8 %v98, i64 8, i1 false)
  %t26 = load i64, ptr %m18, align 8
  %t27 = call i32 @"?at@@YAHUsource_location@std@@@Z"(i64 %t26)
  call void @"lambda.0"(ptr %v96, i32 %t27)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m19, ptr align 8 %v99, i64 8, i1 false)
  %t28 = load i64, ptr %m19, align 8
  %t29 = call i32 @"?at@@YAHUsource_location@std@@@Z"(i64 %t28)
  call void @"lambda.0"(ptr %v96, i32 %t29)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m20, ptr align 8 %v100, i64 8, i1 false)
  %t30 = load i64, ptr %m20, align 8
  %t31 = call i32 @"?at@@YAHUsource_location@std@@@Z"(i64 %t30)
  call void @"lambda.0"(ptr %v96, i32 %t31)
  store i32 18, ptr %v101, align 4
  %t32 = getelementptr inbounds i8, ptr %v101, i64 4
  store i32 20, ptr %t32, align 4
  store i32 17, ptr %v102, align 4
  %t33 = load i32, ptr %v101, align 4
  call void @"lambda.0"(ptr %v96, i32 %t33)
  %t34 = getelementptr inbounds i8, ptr %v101, i64 4
  %t35 = load i32, ptr %t34, align 4
  call void @"lambda.0"(ptr %v96, i32 %t35)
  %t36 = load i32, ptr %v102, align 4
  call void @"lambda.0"(ptr %v96, i32 %t36)
  %t37 = load i32, ptr %v94, align 4
  ret i32 %t37
}

define linkonce_odr dso_local i32 @"?g@?$A@$MI01@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.6)
  ret i32 %t0
}

$"?g@?$A@$MI01@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$A@$MF03@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.7)
  ret i32 %t0
}

$"?g@?$A@$MF03@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$A@$M$$T0A@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.8)
  ret i32 %t0
}

$"?g@?$A@$M$$T0A@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$A@$M_K04@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.9)
  ret i32 %t0
}

$"?g@?$A@$M_K04@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$A@$MNBEAAEAAAAAAAAAAAA@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.10)
  ret i32 %t0
}

$"?g@?$A@$MNBEAAEAAAAAAAAAAAA@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$A@$MD0GD@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.11)
  ret i32 %t0
}

$"?g@?$A@$MD0GD@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$A@$M_N00@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.12)
  ret i32 %t0
}

$"?g@?$A@$M_N00@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$A@$MW4E@@0A@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.13)
  ret i32 %t0
}

$"?g@?$A@$MW4E@@0A@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$B@I$01@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.14)
  ret i32 %t0
}

$"?g@?$B@I$01@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$B@F$03@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.15)
  ret i32 %t0
}

$"?g@?$B@F$03@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$N@U?$A@$MI02@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.16)
  ret i32 %t0
}

$"?g@?$N@U?$A@$MI02@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$N@U?$B@I$02@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.17)
  ret i32 %t0
}

$"?g@?$N@U?$B@I$02@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$N@U?$P@$MH00$MI01$M_J02@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.18)
  ret i32 %t0
}

$"?g@?$N@U?$P@$MH00$MI01$M_J02@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$P@$MH00$MI01@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.19)
  ret i32 %t0
}

$"?g@?$P@$MH00$MI01@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$S@$02@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.20)
  ret i32 %t0
}

$"?g@?$S@$02@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$N@U?$S@$02@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.21)
  ret i32 %t0
}

$"?g@?$N@U?$S@$02@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$F@$BDPOAAAAAAAAAAAAA@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.22)
  ret i32 %t0
}

$"?g@?$F@$BDPOAAAAAAAAAAAAA@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@$06@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.23)
  ret i32 %t0
}

$"??$f@$06@@YAHXZ" = comdat any

define linkonce_odr dso_local i64 @"?current@source_location@std@@SA?AU12@PEBU__impl@12@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v21 = alloca ptr, align 8
  %v23 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  store ptr %t0, ptr %v23, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v23, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"?current@source_location@std@@SA?AU12@PEBU__impl@12@@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$Sp@PEAH$02@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.24)
  ret i32 %t0
}

$"?g@?$Sp@PEAH$02@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@?$Sp@PEAH$02@@QEAAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v78, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.25)
  ret i32 %t0
}

$"?h@?$Sp@PEAH$02@@QEAAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$Sp@D$00@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.26)
  ret i32 %t0
}

$"?g@?$Sp@D$00@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$Sp@H$08@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.27)
  ret i32 %t0
}

$"?g@?$Sp@H$08@@QEAAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.1 = private unnamed_addr constant [38 x i8] c"Sp<int *, 3>::Sp() [T = int *, U = 3]\00", align 1

@.str.2 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.3 = private unnamed_addr constant [18 x i8] c"Sp<char, 1>::Sp()\00", align 1

@.str.4 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.5 = private unnamed_addr constant [34 x i8] c"Sp<int, 9>::Sp() [T = int, U = 9]\00", align 1

@.str.6 = private unnamed_addr constant [24 x i8] c"int A<2U>::g() [V = 2U]\00", align 1

@.str.7 = private unnamed_addr constant [36 x i8] c"int A<(short)4>::g() [V = (short)4]\00", align 1

@.str.8 = private unnamed_addr constant [34 x i8] c"int A<nullptr>::g() [V = nullptr]\00", align 1

@.str.9 = private unnamed_addr constant [28 x i8] c"int A<5ULL>::g() [V = 5ULL]\00", align 1

@.str.10 = private unnamed_addr constant [44 x i8] c"int A<2.500000e+00>::g() [V = 2.500000e+00]\00", align 1

@.str.11 = private unnamed_addr constant [26 x i8] c"int A<'c'>::g() [V = 'c']\00", align 1

@.str.12 = private unnamed_addr constant [28 x i8] c"int A<true>::g() [V = true]\00", align 1

@.str.13 = private unnamed_addr constant [24 x i8] c"int A<e1>::g() [V = e1]\00", align 1

@.str.14 = private unnamed_addr constant [54 x i8] c"int B<unsigned int, 2>::g() [T = unsigned int, V = 2]\00", align 1

@.str.15 = private unnamed_addr constant [40 x i8] c"int B<short, 4>::g() [T = short, V = 4]\00", align 1

@.str.16 = private unnamed_addr constant [30 x i8] c"int N<A<3U>>::g() [T = A<3U>]\00", align 1

@.str.17 = private unnamed_addr constant [56 x i8] c"int N<B<unsigned int, 3>>::g() [T = B<unsigned int, 3>]\00", align 1

@.str.18 = private unnamed_addr constant [46 x i8] c"int N<P<1, 2U, 3LL>>::g() [T = P<1, 2U, 3LL>]\00", align 1

@.str.19 = private unnamed_addr constant [33 x i8] c"int P<1, 2U>::g() [Vs = <1, 2U>]\00", align 1

@.str.20 = private unnamed_addr constant [21 x i8] c"int S<>::g() [U = 3]\00", align 1

@.str.21 = private unnamed_addr constant [26 x i8] c"int N<S<>>::g() [T = S<>]\00", align 1

@.str.22 = private unnamed_addr constant [44 x i8] c"int F<5.000000e-01>::g() [D = 5.000000e-01]\00", align 1

@.str.23 = private unnamed_addr constant [17 x i8] c"int f() [U = 7U]\00", align 1

@.str.24 = private unnamed_addr constant [41 x i8] c"int Sp<int *, 3>::g() [T = int *, U = 3]\00", align 1

@.str.25 = private unnamed_addr constant [44 x i8] c"int Sp<int *, 3>::h(T *) [T = int *, U = 3]\00", align 1

@.str.26 = private unnamed_addr constant [21 x i8] c"int Sp<char, 1>::g()\00", align 1

@.str.27 = private unnamed_addr constant [37 x i8] c"int Sp<int, 9>::g() [T = int, U = 9]\00", align 1

@.srcloc.0 = private unnamed_addr constant { ptr, ptr, i32, i32 } { ptr @.str.0, ptr @.str.1, i32 15, i32 27 }

@.srcloc.1 = private unnamed_addr constant { ptr, ptr, i32, i32 } { ptr @.str.2, ptr @.str.3, i32 16, i32 20 }

@.srcloc.2 = private unnamed_addr constant { ptr, ptr, i32, i32 } { ptr @.str.4, ptr @.str.5, i32 14, i32 39 }

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

