target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?sum@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v35 = alloca i32, align 4
  %t0 = call ptr @"??0M@?1??run@@YAHXZ@QEAA@XZ"(ptr %m0)
  %t1 = call i32 @"??RM@?1??run@@YAHXZ@QEAAHH@Z"(ptr %m0, i32 1)
  store i32 %t1, ptr %v35, align 4
  call void @"??1M@?1??run@@YAHXZ@QEAA@XZ"(ptr %m0)
  %t2 = load i32, ptr %v35, align 4
  %t3 = call i32 @"??$in_template@H@@YAHH@Z"(i32 1)
  %t4 = mul nsw i32 %t3, 7
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"??$in_template@N@@YAHN@Z"(double 0x4000000000000000)
  %t7 = mul nsw i32 %t6, 11
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr @"?sum@@3HA", align 4
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0M@?1??run@@YAHXZ@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.0)
  %t3 = mul nsw i32 %t2, 3
  %t4 = load i32, ptr @"?sum@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?sum@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0M@?1??run@@YAHXZ@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??RM@?1??run@@YAHXZ@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.1)
  %t1 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.2)
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??RM@?1??run@@YAHXZ@QEAAHH@Z" = comdat any

define linkonce_odr dso_local void @"??1M@?1??run@@YAHXZ@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.3)
  %t1 = mul nsw i32 %t0, 5
  %t2 = load i32, ptr @"?sum@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?sum@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1M@?1??run@@YAHXZ@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$in_template@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v16 = alloca i32, align 4
  %v27 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v16, align 4
  %t0 = call ptr @"??YM@?1???$in_template@H@@YAHH@Z@QEAAAEAU0?1???$in_template@H@@YAHH@Z@H@Z"(ptr %v27, i32 1)
  %t1 = load i32, ptr %v16, align 4
  %t2 = call i32 @"??RM@?1???$in_template@H@@YAHH@Z@QEAAHH@Z"(ptr %v27, i32 %t1)
  %t3 = call i32 @"??AM@?1???$in_template@H@@YAHH@Z@QEBAHH@Z"(ptr %v27, i32 1)
  %t4 = mul nsw i32 %t3, 2
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$in_template@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$in_template@N@@YAHN@Z"(double %a0) comdat {
L0:
  %v16 = alloca double, align 8
  %v27 = alloca [1 x i8], align 1
  store double %a0, ptr %v16, align 8
  %t0 = call ptr @"??YM@?1???$in_template@N@@YAHN@Z@QEAAAEAU0?1???$in_template@N@@YAHN@Z@H@Z"(ptr %v27, i32 1)
  %t1 = load double, ptr %v16, align 8
  %t2 = call i32 @"??RM@?1???$in_template@N@@YAHN@Z@QEAAHN@Z"(ptr %v27, double %t1)
  %t3 = call i32 @"??AM@?1???$in_template@N@@YAHN@Z@QEBAHH@Z"(ptr %v27, i32 1)
  %t4 = mul nsw i32 %t3, 2
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$in_template@N@@YAHN@Z" = comdat any

define internal i32 @"?hash@@YAHPEBD@Z"(ptr %a0) {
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
  %t11 = urem i32 %t10, 100000
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??YM@?1???$in_template@H@@YAHH@Z@QEAAAEAU0?1???$in_template@H@@YAHH@Z@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.4)
  %t1 = load i32, ptr @"?sum@@3HA", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?sum@@3HA", align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??YM@?1???$in_template@H@@YAHH@Z@QEAAAEAU0?1???$in_template@H@@YAHH@Z@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??RM@?1???$in_template@H@@YAHH@Z@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.5)
  %t1 = trunc i64 11 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??RM@?1???$in_template@H@@YAHH@Z@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??AM@?1???$in_template@H@@YAHH@Z@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.6)
  ret i32 %t0
}

$"??AM@?1???$in_template@H@@YAHH@Z@QEBAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??YM@?1???$in_template@N@@YAHN@Z@QEAAAEAU0?1???$in_template@N@@YAHN@Z@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.7)
  %t1 = load i32, ptr @"?sum@@3HA", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?sum@@3HA", align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??YM@?1???$in_template@N@@YAHN@Z@QEAAAEAU0?1???$in_template@N@@YAHN@Z@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??RM@?1???$in_template@N@@YAHN@Z@QEAAHN@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v21, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.8)
  %t1 = trunc i64 11 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??RM@?1???$in_template@N@@YAHN@Z@QEAAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??AM@?1???$in_template@N@@YAHN@Z@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.9)
  ret i32 %t0
}

$"??AM@?1???$in_template@N@@YAHN@Z@QEBAHH@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"M\00", align 1

@.str.1 = private unnamed_addr constant [11 x i8] c"operator()\00", align 1

@.str.2 = private unnamed_addr constant [11 x i8] c"operator()\00", align 1

@.str.3 = private unnamed_addr constant [3 x i8] c"~M\00", align 1

@.str.4 = private unnamed_addr constant [11 x i8] c"operator+=\00", align 1

@.str.5 = private unnamed_addr constant [11 x i8] c"operator()\00", align 1

@.str.6 = private unnamed_addr constant [11 x i8] c"operator[]\00", align 1

@.str.7 = private unnamed_addr constant [11 x i8] c"operator+=\00", align 1

@.str.8 = private unnamed_addr constant [11 x i8] c"operator()\00", align 1

@.str.9 = private unnamed_addr constant [11 x i8] c"operator[]\00", align 1

