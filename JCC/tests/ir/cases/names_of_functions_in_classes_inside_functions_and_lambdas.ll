target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?total@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v69 = alloca [1 x i8], align 1
  %v70 = alloca i32, align 4
  %v71 = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  %v73 = alloca [1 x i8], align 1
  %v74 = alloca [1 x i8], align 1
  %v75 = alloca ptr, align 8
  %t0 = call ptr @"??0M@?1??run@@YAHXZ@QEAA@XZ"(ptr %v69)
  %t1 = call i32 @"??BM@?1??run@@YAHXZ@QEAAHXZ"(ptr %v69)
  store i32 %t1, ptr %v70, align 4
  %t2 = call ptr @"??BM@?1??run@@YAHXZ@QEAAPEBDXZ"(ptr %v69)
  store ptr %t2, ptr %v71, align 8
  call void @"?f@M@?1??run@@YAHXZ@QEBAXH@Z"(ptr %v69, i32 1)
  %t3 = call i32 @"?s@M@?1??run@@YAHXZ@SAHXZ"()
  %t4 = call i32 @"??HM@?1??run@@YAHXZ@QEAAHH@Z"(ptr %v69, i32 1)
  %t5 = call i32 @"??AM@?1??run@@YAHXZ@QEAAHH@Z"(ptr %v69, i32 2)
  %t6 = add nsw i32 %t4, %t5
  %t7 = load i32, ptr @"?total@@3HA", align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr @"?total@@3HA", align 4
  %t9 = call ptr @"??2M@?1??run@@YAHXZ@SAPEAX_K@Z"(i64 1)
  %t10 = call ptr @"??0M@?1??run@@YAHXZ@QEAA@XZ"(ptr %t9)
  store ptr %t9, ptr %v72, align 8
  %t11 = load ptr, ptr %v72, align 8
  %t12 = icmp ne ptr %t11, null
  br i1 %t12, label %L1, label %L2
L1:
  %t13 = call ptr @"??_GM@?1??run@@YAHXZ@UEAAPEAXI@Z"(ptr %t11, i32 1)
  br label %L2
L2:
  call void @"??1M@?1??run@@YAHXZ@QEAA@XZ"(ptr %v69)
  %t14 = call zeroext i1 @"??BS@@QEAA_NXZ"(ptr %v73)
  br i1 %t14, label %L3, label %L4
L3:
  call void @"?g@S@@QEAAXHD@Z"(ptr %v73, i32 1, i8 99)
  br label %L4
L4:
  %t15 = call ptr @"??B?$C@H@@QEAAPEAHXZ"(ptr %v74)
  store ptr %t15, ptr %v75, align 8
  %t16 = call i32 @"?h@@YAHN@Z"(double 0x4000000000000000)
  %t17 = load i32, ptr @"?total@@3HA", align 4
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??_GM@?1??run@@YAHXZ@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1M@?1??run@@YAHXZ@QEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3M@?1??run@@YAHXZ@SAXPEAX@Z"(ptr %this)
  br label %L2
L2:
  ret ptr %this
}

$"??_GM@?1??run@@YAHXZ@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@?1??run@@YAHXZ@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.0)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.1)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.2)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0M@?1??run@@YAHXZ@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??BM@?1??run@@YAHXZ@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.3)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.4)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.5)
  ret i32 1
}

$"??BM@?1??run@@YAHXZ@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BM@?1??run@@YAHXZ@QEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.6)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.7)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.8)
  ret ptr @.str.9
}

$"??BM@?1??run@@YAHXZ@QEAAPEBDXZ" = comdat any

define linkonce_odr dso_local void @"?f@M@?1??run@@YAHXZ@QEBAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v61, align 4
  call void @"?add@@YAXPEBD@Z"(ptr @.str.10)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.11)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.12)
  ret void
}

$"?f@M@?1??run@@YAHXZ@QEBAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@M@?1??run@@YAHXZ@SAHXZ"() comdat {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.13)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.14)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.15)
  ret i32 0
}

$"?s@M@?1??run@@YAHXZ@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??HM@?1??run@@YAHXZ@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v64, align 4
  call void @"?add@@YAXPEBD@Z"(ptr @.str.16)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.17)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.18)
  %t0 = load i32, ptr %v64, align 4
  ret i32 %t0
}

$"??HM@?1??run@@YAHXZ@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??AM@?1??run@@YAHXZ@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v66, align 4
  call void @"?add@@YAXPEBD@Z"(ptr @.str.19)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.20)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.21)
  %t0 = load i32, ptr %v66, align 4
  ret i32 %t0
}

$"??AM@?1??run@@YAHXZ@QEAAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??2M@?1??run@@YAHXZ@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v57 = alloca i64, align 8
  store i64 %a0, ptr %v57, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.22)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.23)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.24)
  ret ptr @"?b@?1???2M@?1??run@@YAHXZ@SAPEAX_K@Z@4PADA"
}

$"??2M@?1??run@@YAHXZ@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local void @"??1M@?1??run@@YAHXZ@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.25)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.26)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.27)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1M@?1??run@@YAHXZ@QEAA@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BS@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.28)
  ret i1 true
}

$"??BS@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local void @"?g@S@@QEAAXHD@Z"(ptr %this, i32 %a0, i8 %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  %v19 = alloca i8, align 1
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  store i8 %a1, ptr %v19, align 1
  call void @"?f@L@?1??g@S@@QEAAXHD@Z@QEAAXXZ"(ptr %m0)
  %t0 = call i32 @"??BN@L@?1??g@S@@QEAAXHD@Z@QEAAJXZ"(ptr %m1)
  store i32 %t0, ptr %v27, align 4
  %t1 = load i32, ptr %v27, align 4
  %t2 = load i32, ptr @"?total@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?total@@3HA", align 4
  ret void
}

$"?g@S@@QEAAXHD@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$C@H@@QEAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.29)
  ret ptr null
}

$"??B?$C@H@@QEAAPEAHXZ" = comdat any

define internal void @"lambda.1"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v36 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  call void @"?f@L@?1???R<lambda_1>@?1???R2?1??h@?A0x74C3D617@@YAHN@Z@QEBA@H@Z@QEBA@XZ@QEBAXXZ"(ptr %m0)
  ret void
}

define internal void @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v36 = alloca i32, align 4
  %v37 = alloca [4 x i8], align 4
  %v45 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v37, ptr align 4 %m0, i64 4, i1 false)
  call void @"lambda.1"(ptr %v37)
  %t1 = call ptr @"??0K@?1???R<lambda_1>@?1??h@?A0x74C3D617@@YAHN@Z@QEBA@H@Z@QEAA@XZ"(ptr %v45)
  call void @"??1K@?1???R<lambda_1>@?1??h@?A0x74C3D617@@YAHN@Z@QEBA@H@Z@QEAA@XZ"(ptr %v45)
  ret void
}

define internal i32 @"?h@@YAHN@Z"(double %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v33 = alloca double, align 8
  %v35 = alloca [1 x i8], align 1
  store double %a0, ptr %v33, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v35, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.0"(ptr %v35, i32 1)
  call void @"?z@B@?1??h@?A0x74C3D617@@YAHN@Z@SAXPEBD@Z"(ptr @.str.30)
  ret i32 0
}

define linkonce_odr dso_local void @"??3M@?1??run@@YAHXZ@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.31)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.32)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.33)
  ret void
}

$"??3M@?1??run@@YAHXZ@SAXPEAX@Z" = comdat any

define internal void @"?add@@YAXPEBD@Z"(ptr %a0) {
L0:
  %v12 = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %a0, ptr %v12, align 8
  store i32 0, ptr %v14, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v12, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr %v14, align 4
  %t4 = mul i32 %t3, 31
  %t5 = load ptr, ptr %v12, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v12, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = zext i8 %t7 to i32
  %t9 = add i32 %t4, %t8
  store i32 %t9, ptr %v14, align 4
  br label %L1
L3:
  %t10 = load i32, ptr @"?total@@3HA", align 4
  %t11 = mul nsw i32 %t10, 7
  %t12 = load i32, ptr %v14, align 4
  %t13 = urem i32 %t12, 100000
  %t14 = add nsw i32 %t11, %t13
  store i32 %t14, ptr @"?total@@3HA", align 4
  ret void
}

define linkonce_odr dso_local void @"?f@L@?1??g@S@@QEAAXHD@Z@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.34)
  ret void
}

$"?f@L@?1??g@S@@QEAAXHD@Z@QEAAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??BN@L@?1??g@S@@QEAAXHD@Z@QEAAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.35)
  ret i32 1
}

$"??BN@L@?1??g@S@@QEAAXHD@Z@QEAAJXZ" = comdat any

define linkonce_odr dso_local void @"?f@L@?1???R<lambda_1>@?1???R2?1??h@?A0x74C3D617@@YAHN@Z@QEBA@H@Z@QEBA@XZ@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.36)
  ret void
}

$"?f@L@?1???R<lambda_1>@?1???R2?1??h@?A0x74C3D617@@YAHN@Z@QEBA@H@Z@QEBA@XZ@QEBAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??0K@?1???R<lambda_1>@?1??h@?A0x74C3D617@@YAHN@Z@QEBA@H@Z@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.37)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0K@?1???R<lambda_1>@?1??h@?A0x74C3D617@@YAHN@Z@QEBA@H@Z@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1K@?1???R<lambda_1>@?1??h@?A0x74C3D617@@YAHN@Z@QEBA@H@Z@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.38)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1K@?1???R<lambda_1>@?1??h@?A0x74C3D617@@YAHN@Z@QEBA@H@Z@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?z@B@?1??h@?A0x74C3D617@@YAHN@Z@SAXPEBD@Z"(ptr %a0) comdat {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.39)
  ret void
}

$"?z@B@?1??h@?A0x74C3D617@@YAHN@Z@SAXPEBD@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"M\00", align 1

@.str.1 = private unnamed_addr constant [12 x i8] c"run()::M::M\00", align 1

@.str.2 = private unnamed_addr constant [14 x i8] c"run()::M::M()\00", align 1

@.str.3 = private unnamed_addr constant [13 x i8] c"operator int\00", align 1

@.str.4 = private unnamed_addr constant [23 x i8] c"run()::M::operator int\00", align 1

@.str.5 = private unnamed_addr constant [29 x i8] c"int run()::M::operator int()\00", align 1

@.str.6 = private unnamed_addr constant [22 x i8] c"operator const char *\00", align 1

@.str.7 = private unnamed_addr constant [32 x i8] c"run()::M::operator const char *\00", align 1

@.str.8 = private unnamed_addr constant [46 x i8] c"const char *run()::M::operator const char *()\00", align 1

@.str.9 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.10 = private unnamed_addr constant [2 x i8] c"f\00", align 1

@.str.11 = private unnamed_addr constant [12 x i8] c"run()::M::f\00", align 1

@.str.12 = private unnamed_addr constant [28 x i8] c"void run()::M::f(int) const\00", align 1

@.str.13 = private unnamed_addr constant [2 x i8] c"s\00", align 1

@.str.14 = private unnamed_addr constant [19 x i8] c"static run()::M::s\00", align 1

@.str.15 = private unnamed_addr constant [25 x i8] c"static int run()::M::s()\00", align 1

@.str.16 = private unnamed_addr constant [10 x i8] c"operator+\00", align 1

@.str.17 = private unnamed_addr constant [20 x i8] c"run()::M::operator+\00", align 1

@.str.18 = private unnamed_addr constant [29 x i8] c"int run()::M::operator+(int)\00", align 1

@.str.19 = private unnamed_addr constant [11 x i8] c"operator[]\00", align 1

@.str.20 = private unnamed_addr constant [21 x i8] c"run()::M::operator[]\00", align 1

@.str.21 = private unnamed_addr constant [30 x i8] c"int run()::M::operator[](int)\00", align 1

@.str.22 = private unnamed_addr constant [13 x i8] c"operator new\00", align 1

@.str.23 = private unnamed_addr constant [30 x i8] c"static run()::M::operator new\00", align 1

@.str.24 = private unnamed_addr constant [56 x i8] c"static void *run()::M::operator new(unsigned long long)\00", align 1

@.str.25 = private unnamed_addr constant [3 x i8] c"~M\00", align 1

@.str.26 = private unnamed_addr constant [13 x i8] c"run()::M::~M\00", align 1

@.str.27 = private unnamed_addr constant [15 x i8] c"run()::M::~M()\00", align 1

@.str.28 = private unnamed_addr constant [14 x i8] c"operator bool\00", align 1

@.str.29 = private unnamed_addr constant [15 x i8] c"operator int *\00", align 1

@.str.30 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.31 = private unnamed_addr constant [16 x i8] c"operator delete\00", align 1

@.str.32 = private unnamed_addr constant [33 x i8] c"static run()::M::operator delete\00", align 1

@.str.33 = private unnamed_addr constant [46 x i8] c"static void run()::M::operator delete(void *)\00", align 1

@.str.34 = private unnamed_addr constant [29 x i8] c"void S::g(int, char)::L::f()\00", align 1

@.str.35 = private unnamed_addr constant [44 x i8] c"long S::g(int, char)::L::N::operator long()\00", align 1

@.str.36 = private unnamed_addr constant [98 x i8] c"void h(double)::(anonymous class)::operator()(int)::(anonymous class)::operator()()::L::f() const\00", align 1

@.str.37 = private unnamed_addr constant [54 x i8] c"h(double)::(anonymous class)::operator()(int)::K::K()\00", align 1

@.str.38 = private unnamed_addr constant [55 x i8] c"h(double)::(anonymous class)::operator()(int)::K::~K()\00", align 1

@.str.39 = private unnamed_addr constant [42 x i8] c"static void h(double)::B::z(const char *)\00", align 1

$"?b@?1???2M@?1??run@@YAHXZ@SAPEAX_K@Z@4PADA" = comdat any

@"?b@?1???2M@?1??run@@YAHXZ@SAPEAX_K@Z@4PADA" = linkonce_odr dso_local global [64 x i8] zeroinitializer, comdat, align 16

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

