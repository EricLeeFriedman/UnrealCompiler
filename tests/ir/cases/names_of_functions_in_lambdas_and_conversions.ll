target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?sum@@3HA" = dso_local global i32 0, align 4

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.0)
  ret i32 1
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.0"(ptr %m0)
  store i32 %t0, ptr @"?g1@ns@@3HA", align 4
  ret void
}

@"?g1@ns@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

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

define dso_local void @"?add@@YAXPEBD@Z"(ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %a0, ptr %v29, align 8
  store i32 5, ptr %v31, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v31, align 4
  %t4 = mul i32 %t3, 31
  %t5 = load ptr, ptr %v29, align 8
  %t6 = load i8, ptr %t5, align 1
  %t7 = zext i8 %t6 to i32
  %t8 = add i32 %t4, %t7
  store i32 %t8, ptr %v31, align 4
  br label %L3
L3:
  %t9 = load ptr, ptr %v29, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 1
  store ptr %t10, ptr %v29, align 8
  br label %L1
L4:
  %t11 = load i32, ptr @"?sum@@3HA", align 4
  %t12 = mul i32 %t11, 7
  %t13 = load i32, ptr %v31, align 4
  %t14 = add i32 %t12, %t13
  %t15 = urem i32 %t14, 100003
  store i32 %t15, ptr @"?sum@@3HA", align 4
  ret void
}

define dso_local void @"?at@@YAXUsource_location@std@@@Z"(i64 %a0) {
L0:
  %v32 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  call void @"?add@@YAXPEBD@Z"(ptr %t2)
  ret void
}

define linkonce_odr dso_local void @"??$fa@$MD09@@YAXXZ"() comdat {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.2)
  ret void
}

$"??$fa@$MD09@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$fa@$MD0A@@@YAXXZ"() comdat {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.3)
  ret void
}

$"??$fa@$MD0A@@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$fa@$M_W09@@YAXXZ"() comdat {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.4)
  ret void
}

$"??$fa@$M_W09@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$fa@$M_S0BAA@@@YAXXZ"() comdat {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.5)
  ret void
}

$"??$fa@$M_S0BAA@@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$fa@$M_U0BPGAA@@@YAXXZ"() comdat {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.6)
  ret void
}

$"??$fa@$M_U0BPGAA@@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$fa@$MW4Ec@@02@@YAXXZ"() comdat {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.7)
  ret void
}

$"??$fa@$MW4Ec@@02@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$fa@$MPEQS@@H0A@@@YAXXZ"() comdat {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.8)
  ret void
}

$"??$fa@$MPEQS@@H0A@@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$fa@$MPEQS@@H03@@YAXXZ"() comdat {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.9)
  ret void
}

$"??$fa@$MPEQS@@H03@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"?m@?$D@$MI01@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.10)
  ret void
}

$"?m@?$D@$MI01@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?m@?$A@$MI04@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.11)
  ret void
}

$"?m@?$A@$MI04@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?g@?$N@U?$A@$MI02@@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.12)
  ret void
}

$"?g@?$N@U?$A@$MI02@@@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?g@?$N@P8?$A@$MI00@@EAAXXZ@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.13)
  ret void
}

$"?g@?$N@P8?$A@$MI00@@EAAXXZ@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"??$k@U?$A@$MI01@@@@YAXXZ"() comdat {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.14)
  ret void
}

$"??$k@U?$A@$MI01@@@@YAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??B?$Z@J@@QEAAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.15)
  ret i32 0
}

$"??B?$Z@J@@QEAAJXZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$Z@J@@QEBAPEBJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.16)
  ret ptr null
}

$"??B?$Z@J@@QEBAPEBJXZ" = comdat any

define linkonce_odr dso_local ptr @"??BW@@QEAAPEAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.17)
  ret ptr null
}

$"??BW@@QEAAPEAIXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@?$B@F@@QEAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.18)
  ret ptr null
}

$"??$?BH@?$B@F@@QEAAPEAHXZ" = comdat any

define linkonce_odr dso_local i8 @"??$lam@$MI02@@YA?A_PXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$lam@$MI02@@YA?A_PXZ" = comdat any

define internal void @"lambda.4"(ptr %closure, i8 %a0) {
L0:
  %v84 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v84, align 1
  call void @"?add@@YAXPEBD@Z"(ptr @.str.19)
  ret void
}

define internal void @"lambda.5"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v117 = alloca ptr, align 8
  %v118 = alloca ptr, align 8
  store ptr %a0, ptr %v117, align 8
  store ptr %a1, ptr %v118, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.20)
  ret void
}

define internal void @"lambda.6"(ptr %closure) {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.21)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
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
  %v104 = alloca [1 x i8], align 1
  %v105 = alloca i32, align 4
  %v106 = alloca ptr, align 8
  %v107 = alloca [1 x i8], align 1
  %v108 = alloca ptr, align 8
  %v109 = alloca [1 x i8], align 1
  %v110 = alloca ptr, align 8
  %v111 = alloca [4 x i8], align 4
  %v112 = alloca [1 x i8], align 1
  %v114 = alloca i32, align 4
  %v115 = alloca [2 x ptr], align 8
  call void @"??$fa@$MD09@@YAXXZ"()
  call void @"??$fa@$MD0A@@@YAXXZ"()
  call void @"??$fa@$M_W09@@YAXXZ"()
  call void @"??$fa@$M_S0BAA@@@YAXXZ"()
  call void @"??$fa@$M_U0BPGAA@@@YAXXZ"()
  call void @"??$fa@$MW4Ec@@02@@YAXXZ"()
  call void @"??$fa@$MPEQS@@H0A@@@YAXXZ"()
  call void @"??$fa@$MPEQS@@H03@@YAXXZ"()
  call void @"?m@?$D@$MI01@@QEAAXXZ"(ptr %m0)
  call void @"?m@?$A@$MI04@@QEAAXXZ"(ptr %m1)
  call void @"?g@?$N@U?$A@$MI02@@@@QEAAXXZ"(ptr %m2)
  call void @"?g@?$N@P8?$A@$MI00@@EAAXXZ@@QEAAXXZ"(ptr %m3)
  call void @"??$k@U?$A@$MI01@@@@YAXXZ"()
  %t0 = call i32 @"??B?$Z@J@@QEAAJXZ"(ptr %v104)
  store i32 %t0, ptr %v105, align 4
  %t1 = call ptr @"??B?$Z@J@@QEBAPEBJXZ"(ptr %v104)
  store ptr %t1, ptr %v106, align 8
  %t2 = call ptr @"??BW@@QEAAPEAIXZ"(ptr %v107)
  store ptr %t2, ptr %v108, align 8
  %t3 = call ptr @"??$?BH@?$B@F@@QEAAPEAHXZ"(ptr %v109)
  store ptr %t3, ptr %v110, align 8
  %t4 = call i8 @"??$lam@$MI02@@YA?A_PXZ"()
  store i8 %t4, ptr %m4, align 1
  %t5 = load i8, ptr %m5, align 1
  call void @"lambda.4"(ptr %m4, i8 %t5)
  call void @"??$ft@J@@YAXJH@Z"(i32 1, i32 2)
  %t6 = call ptr @"??0M@ns@@QEAA@XZ"(ptr %v111)
  call void @"?f@M@ns@@QEAAXXZ"(ptr %v111)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v112, ptr align 1 %m6, i64 1, i1 false)
  store i32 1, ptr %v114, align 4
  store i8 99, ptr %m7, align 1
  call void @"lambda.5"(ptr %v112, ptr %v114, ptr %m7)
  call void @"lambda.6"(ptr %v112)
  call void @llvm.memset.p0.i64(ptr align 8 %v115, i8 0, i64 16, i1 false)
  call void @"?g@?$N@$$BY01QEAH@@QEAAXXZ"(ptr %m8)
  call void @"?g@?$N@AEAY01REAH@@QEAAXXZ"(ptr %m9)
  call void @"?g@?$N@P6AXX_E@@QEAAXXZ"(ptr %m10)
  call void @"?g@?$N@P8S@@EBAXX_E@@QEAAXXZ"(ptr %m11)
  %t7 = load i32, ptr @"?sum@@3HA", align 4
  ret i32 %t7
}

define internal void @"lambda.8"(ptr %closure) {
L0:
  %v86 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v86, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.22)
  ret void
}

define internal void @"lambda.9"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v91 = alloca i32, align 4
  %v92 = alloca i32, align 4
  store i32 %a0, ptr %v91, align 4
  store i32 %a1, ptr %v92, align 4
  call void @"?add@@YAXPEBD@Z"(ptr @.str.23)
  ret void
}

define internal void @"lambda.11"(ptr %closure) {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.24)
  ret void
}

define internal void @"lambda.10"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @"lambda.11"(ptr %m0)
  ret void
}

define linkonce_odr dso_local void @"??$ft@J@@YAXJH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v86 = alloca i32, align 4
  %v87 = alloca i32, align 4
  %v90 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v86, align 4
  store i32 %a1, ptr %v87, align 4
  %t0 = load i32, ptr %v86, align 4
  store i32 %t0, ptr %m0, align 4
  call void @"lambda.8"(ptr %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v90, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i32, ptr %v86, align 4
  call void @"lambda.9"(ptr %v90, i32 1, i32 %t1)
  call void @"lambda.10"(ptr %m2)
  ret void
}

$"??$ft@J@@YAXJH@Z" = comdat any

define internal i32 @"lambda.12"(ptr %closure) {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.25)
  ret i32 1
}

define linkonce_odr dso_local ptr @"??0M@ns@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"lambda.12"(ptr %m0)
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0M@ns@@QEAA@XZ" = comdat any

define internal void @"lambda.13"(ptr %closure, i32 %a0, ptr %a1) {
L0:
  %v101 = alloca i32, align 4
  %v102 = alloca ptr, align 8
  store i32 %a0, ptr %v101, align 4
  store ptr %a1, ptr %v102, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.26)
  ret void
}

define internal void @"lambda.14"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call i64 @"?current@source_location@std@@SA?AU12@PEBU__impl@12@@Z"(ptr @.srcloc.1)
  store i64 %t0, ptr %m0, align 8
  %t1 = load i64, ptr %m0, align 8
  call void @"?at@@YAXUsource_location@std@@@Z"(i64 %t1)
  ret void
}

define linkonce_odr dso_local void @"?f@M@ns@@QEAAXXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"lambda.13"(ptr %m0, i32 1, ptr @.str.27)
  call void @"lambda.14"(ptr %m1)
  ret void
}

$"?f@M@ns@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?g@?$N@$$BY01QEAH@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.30)
  ret void
}

$"?g@?$N@$$BY01QEAH@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?g@?$N@AEAY01REAH@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.31)
  ret void
}

$"?g@?$N@AEAY01REAH@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?g@?$N@P6AXX_E@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.32)
  ret void
}

$"?g@?$N@P6AXX_E@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?g@?$N@P8S@@EBAXX_E@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.33)
  ret void
}

$"?g@?$N@P8S@@EBAXX_E@@QEAAXXZ" = comdat any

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

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?a@M@ns@@2HA@@YAXXZ", ptr @"?a@M@ns@@2HA" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@llvm.used = appending global [1 x ptr] [ptr @"?a@M@ns@@2HA"], section "llvm.metadata"

@.str.0 = private unnamed_addr constant [47 x i8] c"auto ns::(anonymous class)::operator()() const\00", align 1

@.str.1 = private unnamed_addr constant [50 x i8] c"auto ns::M::(anonymous class)::operator()() const\00", align 1

@.str.2 = private unnamed_addr constant [21 x i8] c"void fa() [V = '\5Cn']\00", align 1

@.str.3 = private unnamed_addr constant [23 x i8] c"void fa() [V = '\5Cx00']\00", align 1

@.str.4 = private unnamed_addr constant [22 x i8] c"void fa() [V = L'\5Cn']\00", align 1

@.str.5 = private unnamed_addr constant [26 x i8] c"void fa() [V = u'\5Cu0100']\00", align 1

@.str.6 = private unnamed_addr constant [30 x i8] c"void fa() [V = U'\5CU0001f600']\00", align 1

@.str.7 = private unnamed_addr constant [22 x i8] c"void fa() [V = (Ec)3]\00", align 1

@.str.8 = private unnamed_addr constant [22 x i8] c"void fa() [V = &S::a]\00", align 1

@.str.9 = private unnamed_addr constant [22 x i8] c"void fa() [V = &S::b]\00", align 1

@.str.10 = private unnamed_addr constant [25 x i8] c"void D<2U>::m() [V = 2U]\00", align 1

@.str.11 = private unnamed_addr constant [16 x i8] c"void A<5U>::m()\00", align 1

@.str.12 = private unnamed_addr constant [31 x i8] c"void N<A<3U>>::g() [T = A<3U>]\00", align 1

@.str.13 = private unnamed_addr constant [55 x i8] c"void N<void (A<1U>::*)()>::g() [T = void (A<1U>::*)()]\00", align 1

@.str.14 = private unnamed_addr constant [21 x i8] c"void k() [V = A<2U>]\00", align 1

@.str.15 = private unnamed_addr constant [38 x i8] c"T Z<long>::operator long() [T = long]\00", align 1

@.str.16 = private unnamed_addr constant [59 x i8] c"const T *Z<long>::operator const long *() const [T = long]\00", align 1

@.str.17 = private unnamed_addr constant [43 x i8] c"unsigned int *W::operator unsigned int *()\00", align 1

@.str.18 = private unnamed_addr constant [51 x i8] c"T *B<short>::operator int *() [Q = short, T = int]\00", align 1

@.str.19 = private unnamed_addr constant [71 x i8] c"auto lam()::(anonymous class)::operator()(auto) const [x:auto = A<2U>]\00", align 1

@.str.20 = private unnamed_addr constant [85 x i8] c"auto run()::(anonymous class)::operator()(auto &&...) const [v:auto = <int &, char>]\00", align 1

@.str.21 = private unnamed_addr constant [74 x i8] c"auto run()::(anonymous class)::operator()(auto &&...) const [v:auto = <>]\00", align 1

@.str.22 = private unnamed_addr constant [52 x i8] c"auto ft(long, int)::(anonymous class)::operator()()\00", align 1

@.str.23 = private unnamed_addr constant [92 x i8] c"auto ft(long, int)::(anonymous class)::operator()(auto, long) const [x:auto = unsigned int]\00", align 1

@.str.24 = private unnamed_addr constant [91 x i8] c"auto ft(long, int)::(anonymous class)::operator()()::(anonymous class)::operator()() const\00", align 1

@.str.25 = private unnamed_addr constant [50 x i8] c"auto ns::M::(anonymous class)::operator()() const\00", align 1

@.str.26 = private unnamed_addr constant [70 x i8] c"auto ns::M::f()::(anonymous class)::operator()(U, const char *) const\00", align 1

@.str.27 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.28 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.29 = private unnamed_addr constant [55 x i8] c"auto ns::M::f()::(anonymous class)::operator()() const\00", align 1

@.str.30 = private unnamed_addr constant [47 x i8] c"void N<int *const[2]>::g() [T = int *const[2]]\00", align 1

@.str.31 = private unnamed_addr constant [61 x i8] c"void N<int *volatile (&)[2]>::g() [T = int *volatile (&)[2]]\00", align 1

@.str.32 = private unnamed_addr constant [59 x i8] c"void N<void (*)() noexcept>::g() [T = void (*)() noexcept]\00", align 1

@.str.33 = private unnamed_addr constant [77 x i8] c"void N<void (S::*)() const noexcept>::g() [T = void (S::*)() const noexcept]\00", align 1

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.1)
  ret i32 1
}

define linkonce_odr dso_local void @"??__E?a@M@ns@@2HA@@YAXXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.1"(ptr %m0)
  store i32 %t0, ptr @"?a@M@ns@@2HA", align 4
  ret void
}

$"??__E?a@M@ns@@2HA@@YAXXZ" = comdat any

$"?a@M@ns@@2HA" = comdat any

@"?a@M@ns@@2HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

@.srcloc.1 = private unnamed_addr constant { ptr, ptr, i32, i32 } { ptr @.str.28, ptr @.str.29, i32 22, i32 200 }

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

