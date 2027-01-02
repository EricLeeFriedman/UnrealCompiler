target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @"??$f4@H@@YA?A_PXZ"(ptr sret([16 x i8]) align 8 %m0)
  %t0 = call i32 @"?area@L@?1???$f4@H@@YA?A_PXZ@UEBAHH@Z"(ptr %m0, i32 3)
  call void @"??1?$Shape@H@@UEAA@XZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @"??$f5@H@@YA?A_PXZ"(ptr sret([16 x i8]) align 8 %m0)
  %t0 = call i32 @"?area@L@?1???$f5@H@@YA?A_PXZ@UEBAHH@Z"(ptr %m0, i32 3)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  call void @"??1?$Shape@H@@UEAA@XZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @"??$make@US6@@$$V@@YA?AUS6@@XZ"(ptr sret([16 x i8]) align 8 %m0)
  %t0 = call i32 @"?area@S6@@UEBAHH@Z"(ptr %m0, i32 3)
  call void @"??1?$Shape@H@@UEAA@XZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  call void @"??$make@US7@@$$V@@YA?AUS7@@XZ"(ptr sret([16 x i8]) align 4 %m0)
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @"??$make0@US6@@@@YA?AUS6@@XZ"(ptr sret([16 x i8]) align 8 %m0)
  %t0 = call i32 @"?area@S6@@UEBAHH@Z"(ptr %m0, i32 3)
  call void @"??1?$Shape@H@@UEAA@XZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?c_12@@YAHXZ"() {
L0:
  %m0 = alloca [32 x i8], align 8
  call void @"??$make0@US11@@@@YA?AUS11@@XZ"(ptr sret([32 x i8]) align 8 %m0)
  %t0 = call i32 @"?area@S11@@UEBAHH@Z"(ptr %m0, i32 3)
  call void @"??1?$Shape@H@@UEAA@XZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v110 = alloca i32, align 4
  store i32 0, ptr %v110, align 4
  %t0 = load i32, ptr %v110, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_4@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v110, align 4
  %t4 = load i32, ptr %v110, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_5@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v110, align 4
  %t8 = load i32, ptr %v110, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_6@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v110, align 4
  %t12 = load i32, ptr %v110, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_7@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v110, align 4
  %t16 = load i32, ptr %v110, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_9@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v110, align 4
  %t20 = load i32, ptr %v110, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_10@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v110, align 4
  %t24 = load i32, ptr %v110, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_12@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v110, align 4
  %t28 = load i32, ptr %v110, align 4
  %t29 = and i32 %t28, 2147483647
  ret i32 %t29
}

define linkonce_odr dso_local void @"??$f4@H@@YA?A_PXZ"(ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  call void @"??$make@UL@?1???$f4@H@@YA?A_PXZ@$$V@@YA?AUL@?1???$f4@H@@YA?A_PXZ@XZ"(ptr sret([16 x i8]) align 8 %ret)
  ret void
}

$"??$f4@H@@YA?A_PXZ" = comdat any

define linkonce_odr dso_local i32 @"?area@L@?1???$f4@H@@YA?A_PXZ@UEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v58, align 4
  %t0 = load i32, ptr %v58, align 4
  ret i32 %t0
}

$"?area@L@?1???$f4@H@@YA?A_PXZ@UEBAHH@Z" = comdat any

define linkonce_odr dso_local void @"??1?$Shape@H@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7?$Shape@H@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Shape@H@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$f5@H@@YA?A_PXZ"(ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  call void @"??$make@UL@?1???$f5@H@@YA?A_PXZ@$$V@@YA?AUL@?1???$f5@H@@YA?A_PXZ@XZ"(ptr sret([16 x i8]) align 8 %ret)
  ret void
}

$"??$f5@H@@YA?A_PXZ" = comdat any

define linkonce_odr dso_local i32 @"?area@L@?1???$f5@H@@YA?A_PXZ@UEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v66, align 4
  %t0 = load i32, ptr %v66, align 4
  ret i32 %t0
}

$"?area@L@?1???$f5@H@@YA?A_PXZ@UEBAHH@Z" = comdat any

define linkonce_odr dso_local void @"??$make@US6@@$$V@@YA?AUS6@@XZ"(ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  store ptr @"??_7?$Shape@H@@6B@", ptr %ret, align 8
  %t0 = getelementptr inbounds i8, ptr %ret, i64 8
  store i32 0, ptr %t0, align 4
  store ptr @"??_7S6@@6B@", ptr %ret, align 8
  ret void
}

$"??$make@US6@@$$V@@YA?AUS6@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?area@S6@@UEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v73, align 4
  %t0 = load i32, ptr %v73, align 4
  ret i32 %t0
}

$"?area@S6@@UEBAHH@Z" = comdat any

define linkonce_odr dso_local void @"??$make@US7@@$$V@@YA?AUS7@@XZ"(ptr sret([16 x i8]) align 4 %ret) comdat {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 16, i1 false)
  store i32 4, ptr %ret, align 4
  %t0 = getelementptr inbounds i8, ptr %ret, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 12, i1 false)
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 2, ptr %t1, align 4
  ret void
}

$"??$make@US7@@$$V@@YA?AUS7@@XZ" = comdat any

define linkonce_odr dso_local i8 @"??$g9@H@@YA?A_PXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$g9@H@@YA?A_PXZ" = comdat any

define linkonce_odr dso_local void @"??$make0@US6@@@@YA?AUS6@@XZ"(ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  store ptr @"??_7?$Shape@H@@6B@", ptr %ret, align 8
  %t0 = getelementptr inbounds i8, ptr %ret, i64 8
  store i32 0, ptr %t0, align 4
  store ptr @"??_7S6@@6B@", ptr %ret, align 8
  ret void
}

$"??$make0@US6@@@@YA?AUS6@@XZ" = comdat any

define linkonce_odr dso_local void @"??$make0@US11@@@@YA?AUS11@@XZ"(ptr sret([32 x i8]) align 8 %ret) comdat {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 32, i1 false)
  store ptr @"??_7?$Shape@H@@6B@", ptr %ret, align 8
  %t0 = getelementptr inbounds i8, ptr %ret, i64 8
  store i32 0, ptr %t0, align 4
  store ptr @"??_7S11@@6B@", ptr %ret, align 8
  %t1 = getelementptr inbounds i8, ptr %ret, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 12, i1 false)
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t2, align 4
  ret void
}

$"??$make0@US11@@@@YA?AUS11@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?area@S11@@UEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v105 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v105, align 4
  %t0 = load i32, ptr %v105, align 4
  ret i32 %t0
}

$"?area@S11@@UEBAHH@Z" = comdat any

define linkonce_odr dso_local void @"??$make@UL@?1???$f4@H@@YA?A_PXZ@$$V@@YA?AUL@?1???$f4@H@@YA?A_PXZ@XZ"(ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  store ptr @"??_7?$Shape@H@@6B@", ptr %ret, align 8
  %t0 = getelementptr inbounds i8, ptr %ret, i64 8
  store i32 0, ptr %t0, align 4
  store ptr @"??_7L@?1???$f4@H@@YA?A_PXZ@6B@", ptr %ret, align 8
  ret void
}

$"??$make@UL@?1???$f4@H@@YA?A_PXZ@$$V@@YA?AUL@?1???$f4@H@@YA?A_PXZ@XZ" = comdat any

define linkonce_odr dso_local void @"??$make@UL@?1???$f5@H@@YA?A_PXZ@$$V@@YA?AUL@?1???$f5@H@@YA?A_PXZ@XZ"(ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  store ptr @"??_7?$Shape@H@@6B@", ptr %ret, align 8
  %t0 = getelementptr inbounds i8, ptr %ret, i64 8
  store i32 0, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 16
  store ptr @"??_7L@?1???$f5@H@@YA?A_PXZ@6B@", ptr %ret, align 8
  ret void
}

$"??$make@UL@?1???$f5@H@@YA?A_PXZ@$$V@@YA?AUL@?1???$f5@H@@YA?A_PXZ@XZ" = comdat any

@"??_7?$Shape@H@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"_purecall", ptr @"??_G?$Shape@H@@UEAAPEAXI@Z"], comdat, align 8

$"??_7?$Shape@H@@6B@" = comdat any

@"??_7S6@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?area@S6@@UEBAHH@Z", ptr @"??_GS6@@UEAAPEAXI@Z"], comdat, align 8

$"??_7S6@@6B@" = comdat any

@"??_7S11@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?area@S11@@UEBAHH@Z", ptr @"??_GS11@@UEAAPEAXI@Z"], comdat, align 8

$"??_7S11@@6B@" = comdat any

@"??_7L@?1???$f4@H@@YA?A_PXZ@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?area@L@?1???$f4@H@@YA?A_PXZ@UEBAHH@Z", ptr @"??_GL@?1???$f4@H@@YA?A_PXZ@UEAAPEAXI@Z"], comdat, align 8

$"??_7L@?1???$f4@H@@YA?A_PXZ@6B@" = comdat any

@"??_7L@?1???$f5@H@@YA?A_PXZ@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?area@L@?1???$f5@H@@YA?A_PXZ@UEBAHH@Z", ptr @"??_GL@?1???$f5@H@@YA?A_PXZ@UEAAPEAXI@Z"], comdat, align 8

$"??_7L@?1???$f5@H@@YA?A_PXZ@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_G?$Shape@H@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1?$Shape@H@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$Shape@H@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GS6@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1?$Shape@H@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GS6@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GS11@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1?$Shape@H@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_GS11@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GL@?1???$f4@H@@YA?A_PXZ@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1?$Shape@H@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GL@?1???$f4@H@@YA?A_PXZ@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GL@?1???$f5@H@@YA?A_PXZ@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1?$Shape@H@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GL@?1???$f5@H@@YA?A_PXZ@UEAAPEAXI@Z" = comdat any

define internal void @"lambda.1"(ptr %closure, ptr sret([24 x i8]) align 8 %ret, i8 %a0) {
L0:
  %v95 = alloca i8, align 1
  store i8 %a0, ptr %v95, align 1
  call void @"??$make@UL@?1???$?RD@<lambda_1>@?1???$g9@H@@YA?A_PXZ@QEBA@D@Z@$$V@@YA?AUL@?1???$?RD@<lambda_1>@?1???$g9@H@@YA?A_PXZ@QEBA@D@Z@XZ"(ptr sret([24 x i8]) align 8 %ret)
  ret void
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [24 x i8], align 8
  %t0 = call i8 @"??$g9@H@@YA?A_PXZ"()
  store i8 %t0, ptr %m0, align 1
  call void @"lambda.1"(ptr %m0, ptr sret([24 x i8]) align 8 %m1, i8 99)
  %t1 = call i32 @"?area@L@?1???$?RD@<lambda_1>@?1???$g9@H@@YA?A_PXZ@QEBA@D@Z@UEBAHH@Z"(ptr %m1, i32 3)
  call void @"??1?$Shape@D@@UEAA@XZ"(ptr %m1)
  ret i32 %t1
}

define linkonce_odr dso_local void @"??$make@UL@?1???$?RD@<lambda_1>@?1???$g9@H@@YA?A_PXZ@QEBA@D@Z@$$V@@YA?AUL@?1???$?RD@<lambda_1>@?1???$g9@H@@YA?A_PXZ@QEBA@D@Z@XZ"(ptr sret([24 x i8]) align 8 %ret) comdat {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 24, i1 false)
  store ptr @"??_7?$Shape@D@@6B@", ptr %ret, align 8
  %t0 = getelementptr inbounds i8, ptr %ret, i64 8
  store i8 0, ptr %t0, align 1
  store ptr @"??_7L@?1???$?RD@<lambda_1>@?1???$g9@H@@YA?A_PXZ@QEBA@D@Z@6B@", ptr %ret, align 8
  %t1 = getelementptr inbounds i8, ptr %ret, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 3, ptr %t2, align 4
  ret void
}

$"??$make@UL@?1???$?RD@<lambda_1>@?1???$g9@H@@YA?A_PXZ@QEBA@D@Z@$$V@@YA?AUL@?1???$?RD@<lambda_1>@?1???$g9@H@@YA?A_PXZ@QEBA@D@Z@XZ" = comdat any

define linkonce_odr dso_local i32 @"?area@L@?1???$?RD@<lambda_1>@?1???$g9@H@@YA?A_PXZ@QEBA@D@Z@UEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v98 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v98, align 4
  %t0 = load i32, ptr %v98, align 4
  ret i32 %t0
}

$"?area@L@?1???$?RD@<lambda_1>@?1???$g9@H@@YA?A_PXZ@QEBA@D@Z@UEBAHH@Z" = comdat any

define linkonce_odr dso_local void @"??1?$Shape@D@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7?$Shape@D@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Shape@D@@UEAA@XZ" = comdat any

@"??_7?$Shape@D@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"_purecall", ptr @"??_G?$Shape@D@@UEAAPEAXI@Z"], comdat, align 8

$"??_7?$Shape@D@@6B@" = comdat any

@"??_7L@?1???$?RD@<lambda_1>@?1???$g9@H@@YA?A_PXZ@QEBA@D@Z@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?area@L@?1???$?RD@<lambda_1>@?1???$g9@H@@YA?A_PXZ@QEBA@D@Z@UEBAHH@Z", ptr @"??_GL@?1???$?RD@<lambda_1>@?1???$g9@H@@YA?A_PXZ@QEBA@D@Z@UEAAPEAXI@Z"], comdat, align 8

$"??_7L@?1???$?RD@<lambda_1>@?1???$g9@H@@YA?A_PXZ@QEBA@D@Z@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_G?$Shape@D@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1?$Shape@D@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$Shape@D@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GL@?1???$?RD@<lambda_1>@?1???$g9@H@@YA?A_PXZ@QEBA@D@Z@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1?$Shape@D@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GL@?1???$?RD@<lambda_1>@?1???$g9@H@@YA?A_PXZ@QEBA@D@Z@UEAAPEAXI@Z" = comdat any

declare dso_local void @_purecall()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

