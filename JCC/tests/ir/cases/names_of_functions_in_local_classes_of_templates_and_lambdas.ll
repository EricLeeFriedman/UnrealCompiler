target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?total@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v90 = alloca [8 x i8], align 8
  store ptr @"??_7C@n@@6B@", ptr %v90, align 8
  call void @"?sc@C@n@@SAXHPEBU12@@Z"(i32 1, ptr %v90)
  %t0 = load ptr, ptr %v90, align 8
  %t1 = getelementptr inbounds ptr, ptr %t0, i64 0
  %t2 = load ptr, ptr %t1, align 8
  call void %t2(ptr %v90)
  %t3 = call ptr @"??4C@n@@QEAAAEAU01@AEBU01@@Z"(ptr %v90, ptr %v90)
  call void (i32, ...) @"?anonymous@?A0x74C3D617@@YAXHZZ"(i32 1)
  %t4 = load i8, ptr %m0, align 1
  %t5 = load i8, ptr %m1, align 1
  call void @"??$g@US@@$02@@YAXPEAUS@@U?$V@US@@@@U0@@Z"(ptr null, i8 %t5, i8 %t4)
  %t6 = load i8, ptr %m2, align 1
  %t7 = load i8, ptr %m3, align 1
  call void @"?s@?$B@US@@@@SAXUS@@0@Z"(i8 %t7, i8 %t6)
  call void @"?lambdas@@YAXXZ"()
  %t8 = load i32, ptr @"?total@@3HA", align 4
  ret i32 %t8
}

define linkonce_odr dso_local void @"?sc@C@n@@SAXHPEBU12@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v25 = alloca i32, align 4
  %v26 = alloca ptr, align 8
  store i32 %a0, ptr %v25, align 4
  store ptr %a1, ptr %v26, align 8
  call void @"?s@L@?1??sc@C@n@@SAXHPEBU34@@Z@SAXXZ"()
  call void @"?q@L@?1??sc@C@n@@SAXHPEBU34@@Z@QEBAXXZ"(ptr %m0)
  ret void
}

$"?sc@C@n@@SAXHPEBU12@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4C@n@@QEAAAEAU01@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  call void @"?q@L@?1???4C@n@@QEAAAEAU23@AEBU23@@Z@QEAAXXZ"(ptr %m0)
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??4C@n@@QEAAAEAU01@AEBU01@@Z" = comdat any

define internal void @"?anonymous@?A0x74C3D617@@YAXHZZ"(i32 %a0, ...) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  call void @"?q@N@M@?1??anonymous@?A0x74C3D617@@YAXHZZ@QEAAXXZ"(ptr %m0)
  call void @"?q@B@?1??anonymous@?A0x74C3D617@@YAXHZZ@QEAAXXZ"(ptr %m1)
  ret void
}

define linkonce_odr dso_local void @"??$g@US@@$02@@YAXPEAUS@@U?$V@US@@@@U0@@Z"(ptr %a0, i8 %a1, i8 %a2) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v60 = alloca ptr, align 8
  %v61 = alloca [1 x i8], align 1
  %v62 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v60, align 8
  store i8 %a1, ptr %v61, align 1
  store i8 %a2, ptr %v62, align 1
  %t0 = load i8, ptr %m1, align 1
  call void @"?q@L@?1???$g@US@@$02@@YAXPEAUS@@U?$V@US@@@@U2@@Z@QEAAX2@Z"(ptr %m0, i8 %t0)
  ret void
}

$"??$g@US@@$02@@YAXPEAUS@@U?$V@US@@@@U0@@Z" = comdat any

define linkonce_odr dso_local void @"?s@?$B@US@@@@SAXUS@@0@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v73 = alloca [1 x i8], align 1
  %v74 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v73, align 1
  store i8 %a1, ptr %v74, align 1
  call void @"?q@L@?1??s@?$B@US@@@@SAXUS@@0@Z@QEAAXXZ"(ptr %m0)
  ret void
}

$"?s@?$B@US@@@@SAXUS@@0@Z" = comdat any

define internal void @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v84 = alloca i32, align 4
  store i32 %a0, ptr %v84, align 4
  call void @"?add@@YAXPEBD@Z"(ptr @.str.0)
  call void @"?z@IL@?1???R<lambda_1>@?1??lambdas@?A0x74C3D617@@YAXXZ@QEBA@H@Z@QEAAXXZ"(ptr %m0)
  ret void
}

define internal void @"lambda.1"(ptr %closure) {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.1)
  ret void
}

define internal void @"?lambdas@@YAXXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v83 = alloca [1 x i8], align 1
  %v88 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v83, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.0"(ptr %v83, i32 1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v88, ptr align 1 %m1, i64 1, i1 false)
  call void @"lambda.1"(ptr %v88)
  ret void
}

define linkonce_odr dso_local void @"?s@L@?1??sc@C@n@@SAXHPEBU34@@Z@SAXXZ"() comdat {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.2)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.3)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.4)
  ret void
}

$"?s@L@?1??sc@C@n@@SAXHPEBU34@@Z@SAXXZ" = comdat any

define linkonce_odr dso_local void @"?q@L@?1??sc@C@n@@SAXHPEBU34@@Z@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.5)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.6)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.7)
  ret void
}

$"?q@L@?1??sc@C@n@@SAXHPEBU34@@Z@QEBAXXZ" = comdat any

define linkonce_odr dso_local void @"?q@L@?1???4C@n@@QEAAAEAU23@AEBU23@@Z@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.8)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.9)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.10)
  ret void
}

$"?q@L@?1???4C@n@@QEAAAEAU23@AEBU23@@Z@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?q@N@M@?1??anonymous@?A0x74C3D617@@YAXHZZ@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.11)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.12)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.13)
  ret void
}

$"?q@N@M@?1??anonymous@?A0x74C3D617@@YAXHZZ@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?q@B@?1??anonymous@?A0x74C3D617@@YAXHZZ@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.14)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.15)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.16)
  ret void
}

$"?q@B@?1??anonymous@?A0x74C3D617@@YAXHZZ@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?q@L@?1???$g@US@@$02@@YAXPEAUS@@U?$V@US@@@@U2@@Z@QEAAX2@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v67 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v67, align 1
  call void @"?add@@YAXPEBD@Z"(ptr @.str.17)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.18)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.19)
  ret void
}

$"?q@L@?1???$g@US@@$02@@YAXPEAUS@@U?$V@US@@@@U2@@Z@QEAAX2@Z" = comdat any

define linkonce_odr dso_local void @"?q@L@?1??s@?$B@US@@@@SAXUS@@0@Z@QEAAXXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.20)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.21)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.22)
  call void @"?r@R@?1??q@L@?1??s@?$B@US@@@@SAXUS@@0@Z@QEAAXXZ@QEAAXXZ"(ptr %m0)
  ret void
}

$"?q@L@?1??s@?$B@US@@@@SAXUS@@0@Z@QEAAXXZ" = comdat any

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

define linkonce_odr dso_local void @"?z@IL@?1???R<lambda_1>@?1??lambdas@?A0x74C3D617@@YAXXZ@QEBA@H@Z@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.23)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.24)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.25)
  ret void
}

$"?z@IL@?1???R<lambda_1>@?1??lambdas@?A0x74C3D617@@YAXXZ@QEBA@H@Z@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?r@R@?1??q@L@?1??s@?$B@US@@@@SAXUS@@0@Z@QEAAXXZ@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.26)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.27)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.28)
  ret void
}

$"?r@R@?1??q@L@?1??s@?$B@US@@@@SAXUS@@0@Z@QEAAXXZ@QEAAXXZ" = comdat any

@"??_7C@n@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?v@C@n@@UEAAXXZ"], comdat, align 8

$"??_7C@n@@6B@" = comdat any

define linkonce_odr dso_local void @"?v@C@n@@UEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0L@?1??v@C@n@@UEAAXXZ@QEAA@XZ"(ptr %v43)
  %t1 = load ptr, ptr %v43, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  call void %t3(ptr %v43)
  %t4 = call ptr @"??YL@?1??v@C@n@@UEAAXXZ@QEAAAEAU0?1??123@UEAAXXZ@H@Z"(ptr %v43, i32 1)
  %t5 = call i32 @"??BL@?1??v@C@n@@UEAAXXZ@QEAAHXZ"(ptr %v43)
  %t6 = load i32, ptr @"?total@@3HA", align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr @"?total@@3HA", align 4
  call void @"??1L@?1??v@C@n@@UEAAXXZ@QEAA@XZ"(ptr %v43)
  ret void
}

$"?v@C@n@@UEAAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??0L@?1??v@C@n@@UEAAXXZ@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7L@?1??v@C@n@@UEAAXXZ@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.29)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.30)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.31)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0L@?1??v@C@n@@UEAAXXZ@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??YL@?1??v@C@n@@UEAAXXZ@QEAAAEAU0?1??123@UEAAXXZ@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  call void @"?add@@YAXPEBD@Z"(ptr @.str.32)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.33)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.34)
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??YL@?1??v@C@n@@UEAAXXZ@QEAAAEAU0?1??123@UEAAXXZ@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??BL@?1??v@C@n@@UEAAXXZ@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.35)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.36)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.37)
  ret i32 1
}

$"??BL@?1??v@C@n@@UEAAXXZ@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??1L@?1??v@C@n@@UEAAXXZ@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7L@?1??v@C@n@@UEAAXXZ@6B@", ptr %t0, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.38)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.39)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.40)
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1L@?1??v@C@n@@UEAAXXZ@QEAA@XZ" = comdat any

@"??_7L@?1??v@C@n@@UEAAXXZ@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?q@L@?1??v@C@n@@UEAAXXZ@UEAAXXZ"], comdat, align 8

$"??_7L@?1??v@C@n@@UEAAXXZ@6B@" = comdat any

define linkonce_odr dso_local void @"?q@L@?1??v@C@n@@UEAAXXZ@UEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.41)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.42)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.43)
  ret void
}

$"?q@L@?1??v@C@n@@UEAAXXZ@UEAAXXZ" = comdat any

@.str.0 = private unnamed_addr constant [65 x i8] c"auto __cdecl lambdas()::(anonymous class)::operator()(int) const\00", align 1

@.str.1 = private unnamed_addr constant [66 x i8] c"auto __cdecl lambdas()::(anonymous class)::operator()(void) const\00", align 1

@.str.2 = private unnamed_addr constant [36 x i8] c"static n::C::sc(I, const C *)::L::s\00", align 1

@.str.3 = private unnamed_addr constant [55 x i8] c"static void __cdecl n::C::sc(I, const C *)::L::s(void)\00", align 1

@.str.4 = private unnamed_addr constant [43 x i8] c"static void n::C::sc(I, const C *)::L::s()\00", align 1

@.str.5 = private unnamed_addr constant [29 x i8] c"n::C::sc(I, const C *)::L::q\00", align 1

@.str.6 = private unnamed_addr constant [54 x i8] c"void __cdecl n::C::sc(I, const C *)::L::q(void) const\00", align 1

@.str.7 = private unnamed_addr constant [42 x i8] c"void n::C::sc(I, const C *)::L::q() const\00", align 1

@.str.8 = private unnamed_addr constant [33 x i8] c"n::C::operator=(const C &)::L::q\00", align 1

@.str.9 = private unnamed_addr constant [52 x i8] c"void __cdecl n::C::operator=(const C &)::L::q(void)\00", align 1

@.str.10 = private unnamed_addr constant [40 x i8] c"void n::C::operator=(const C &)::L::q()\00", align 1

@.str.11 = private unnamed_addr constant [52 x i8] c"(anonymous namespace)::anonymous(int, ...)::M::N::q\00", align 1

@.str.12 = private unnamed_addr constant [71 x i8] c"void __cdecl (anonymous namespace)::anonymous(int, ...)::M::N::q(void)\00", align 1

@.str.13 = private unnamed_addr constant [59 x i8] c"void (anonymous namespace)::anonymous(int, ...)::M::N::q()\00", align 1

@.str.14 = private unnamed_addr constant [49 x i8] c"(anonymous namespace)::anonymous(int, ...)::B::q\00", align 1

@.str.15 = private unnamed_addr constant [68 x i8] c"void __cdecl (anonymous namespace)::anonymous(int, ...)::B::q(void)\00", align 1

@.str.16 = private unnamed_addr constant [56 x i8] c"void (anonymous namespace)::anonymous(int, ...)::B::q()\00", align 1

@.str.17 = private unnamed_addr constant [29 x i8] c"g(struct S *, V<S>, S)::L::q\00", align 1

@.str.18 = private unnamed_addr constant [38 x i8] c"void __cdecl g(S *, V<S>, S)::L::q(T)\00", align 1

@.str.19 = private unnamed_addr constant [30 x i8] c"void g(S *, V<S>, S)::L::q(T)\00", align 1

@.str.20 = private unnamed_addr constant [34 x i8] c"B<struct S>::s(struct S, S)::L::q\00", align 1

@.str.21 = private unnamed_addr constant [47 x i8] c"void __cdecl B<S>::s(S, S)::L::q(void) [T = S]\00", align 1

@.str.22 = private unnamed_addr constant [35 x i8] c"void B<S>::s(S, S)::L::q() [T = S]\00", align 1

@.str.23 = private unnamed_addr constant [53 x i8] c"lambdas()::(anonymous class)::operator()(int)::IL::z\00", align 1

@.str.24 = private unnamed_addr constant [72 x i8] c"void __cdecl lambdas()::(anonymous class)::operator()(int)::IL::z(void)\00", align 1

@.str.25 = private unnamed_addr constant [60 x i8] c"void lambdas()::(anonymous class)::operator()(int)::IL::z()\00", align 1

@.str.26 = private unnamed_addr constant [42 x i8] c"B<struct S>::s(struct S, S)::L::q()::R::r\00", align 1

@.str.27 = private unnamed_addr constant [55 x i8] c"void __cdecl B<S>::s(S, S)::L::q()::R::r(void) [T = S]\00", align 1

@.str.28 = private unnamed_addr constant [43 x i8] c"void B<S>::s(S, S)::L::q()::R::r() [T = S]\00", align 1

@.str.29 = private unnamed_addr constant [16 x i8] c"n::C::v()::L::L\00", align 1

@.str.30 = private unnamed_addr constant [30 x i8] c"__cdecl n::C::v()::L::L(void)\00", align 1

@.str.31 = private unnamed_addr constant [18 x i8] c"n::C::v()::L::L()\00", align 1

@.str.32 = private unnamed_addr constant [25 x i8] c"n::C::v()::L::operator+=\00", align 1

@.str.33 = private unnamed_addr constant [41 x i8] c"L &__cdecl n::C::v()::L::operator+=(int)\00", align 1

@.str.34 = private unnamed_addr constant [33 x i8] c"L &n::C::v()::L::operator+=(int)\00", align 1

@.str.35 = private unnamed_addr constant [27 x i8] c"n::C::v()::L::operator int\00", align 1

@.str.36 = private unnamed_addr constant [45 x i8] c"int __cdecl n::C::v()::L::operator int(void)\00", align 1

@.str.37 = private unnamed_addr constant [33 x i8] c"int n::C::v()::L::operator int()\00", align 1

@.str.38 = private unnamed_addr constant [17 x i8] c"n::C::v()::L::~L\00", align 1

@.str.39 = private unnamed_addr constant [31 x i8] c"__cdecl n::C::v()::L::~L(void)\00", align 1

@.str.40 = private unnamed_addr constant [19 x i8] c"n::C::v()::L::~L()\00", align 1

@.str.41 = private unnamed_addr constant [24 x i8] c"virtual n::C::v()::L::q\00", align 1

@.str.42 = private unnamed_addr constant [43 x i8] c"virtual void __cdecl n::C::v()::L::q(void)\00", align 1

@.str.43 = private unnamed_addr constant [31 x i8] c"virtual void n::C::v()::L::q()\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

