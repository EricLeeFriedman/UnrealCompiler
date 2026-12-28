target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?hash@@3HA" = dso_local global i32 7, align 4

define dso_local void @"?use@@YAXPEBD@Z"(ptr %a0) {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v12, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load i32, ptr @"?hash@@3HA", align 4
  %t5 = mul nsw i32 %t4, 31
  %t6 = load ptr, ptr %v12, align 8
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = add nsw i32 %t5, %t8
  %t10 = and i32 %t9, 16777215
  store i32 %t10, ptr @"?hash@@3HA", align 4
  br label %L3
L3:
  %t11 = load ptr, ptr %v12, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 1
  store ptr %t12, ptr %v12, align 8
  br label %L1
L4:
  ret void
}

define dso_local zeroext i1 @"?member@Named@Outer@@QEAA_NM@Z"(ptr %this, float %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v33, align 4
  call void @"?use@@YAXPEBD@Z"(ptr @.str.0)
  call void @"?use@@YAXPEBD@Z"(ptr @.str.1)
  call void @"?use@@YAXPEBD@Z"(ptr @.str.2)
  ret i1 true
}

define dso_local i32 @"?fixed@Named@Outer@@SAHXZ"() {
L0:
  call void @"?use@@YAXPEBD@Z"(ptr @.str.3)
  ret i32 0
}

define dso_local void @"?overridden@Named@Outer@@UEAAXXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?use@@YAXPEBD@Z"(ptr @.str.4)
  ret void
}

define internal void @"lambda.0"(ptr %closure) {
L0:
  call void @"?use@@YAXPEBD@Z"(ptr @.str.5)
  ret void
}

define dso_local void @"?f@Other@Outer@@QEAAXXZ"(ptr %this) {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"lambda.0"(ptr %m0)
  ret void
}

define internal void @"lambda.1"(ptr %closure) {
L0:
  call void @"?use@@YAXPEBD@Z"(ptr @.str.9)
  ret void
}

define dso_local zeroext i1 @"??$f@UShape@@@G@@SA_NAEBUShape@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v81 = alloca ptr, align 8
  %v82 = alloca i32, align 4
  store ptr %a0, ptr %v81, align 8
  store i32 %a1, ptr %v82, align 4
  call void @"?use@@YAXPEBD@Z"(ptr @.str.6)
  call void @"?use@@YAXPEBD@Z"(ptr @.str.7)
  call void @"?use@@YAXPEBD@Z"(ptr @.str.8)
  call void @"lambda.1"(ptr %m0)
  ret i1 true
}

define dso_local i32 @"??$g@UShape@@@G@@QEAAHUShape@@@Z"(ptr %this, i8 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v84 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v84, align 1
  call void @"?use@@YAXPEBD@Z"(ptr @.str.10)
  call void @"?use@@YAXPEBD@Z"(ptr @.str.11)
  ret i32 0
}

define dso_local void @"??$h@H$02@G@@QEAAXH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v86 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v86, align 4
  call void @"?use@@YAXPEBD@Z"(ptr @.str.12)
  ret void
}

define dso_local zeroext i1 @"??$?8UShape@@@G@@QEAA_NUShape@@@Z"(ptr %this, i8 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v88 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v88, align 1
  call void @"?use@@YAXPEBD@Z"(ptr @.str.13)
  ret i1 true
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v91 = alloca [8 x i8], align 8
  %v92 = alloca [1 x i8], align 1
  store ptr @"??_7Named@Outer@@6B@", ptr %v91, align 8
  %t0 = sitofp i32 1 to float
  %t1 = call zeroext i1 @"?member@Named@Outer@@QEAA_NM@Z"(ptr %v91, float %t0)
  %t2 = call i32 @"?fixed@Named@Outer@@SAHXZ"()
  call void @"?overridden@Named@Outer@@UEAAXXZ"(ptr %v91)
  call void @"??$of_template@H@Named@Outer@@QEAAXH@Z"(ptr %v91, i32 1)
  call void @"?with_a_lambda@Named@Outer@@QEAAXXZ"(ptr %v91)
  call void @"?f@Other@Outer@@QEAAXXZ"(ptr %m0)
  call void @"?f@?$Many@H@M@N@@QEAAXH@Z"(ptr %m1, i32 1)
  call void @"?f@In@One@M@N@@QEAAXXZ"(ptr %m2)
  %t3 = call zeroext i1 @"??$f@UShape@@@G@@SA_NAEBUShape@@H@Z"(ptr %m3, i32 1)
  %t4 = load i8, ptr %m4, align 1
  %t5 = call i32 @"??$g@UShape@@@G@@QEAAHUShape@@@Z"(ptr %v92, i8 %t4)
  call void @"??$h@H$02@G@@QEAAXH@Z"(ptr %v92, i32 1)
  %t6 = load i8, ptr %m5, align 1
  %t7 = call zeroext i1 @"??$?8UShape@@@G@@QEAA_NUShape@@@Z"(ptr %v92, i8 %t6)
  %t8 = load i32, ptr @"?hash@@3HA", align 4
  ret i32 %t8
}

define internal void @"lambda.2"(ptr %closure) {
L0:
  call void @"?use@@YAXPEBD@Z"(ptr @.str.15)
  ret void
}

define linkonce_odr dso_local void @"??$of_template@H@Named@Outer@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  call void @"?use@@YAXPEBD@Z"(ptr @.str.14)
  call void @"lambda.2"(ptr %m0)
  ret void
}

$"??$of_template@H@Named@Outer@@QEAAXH@Z" = comdat any

define internal void @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  call void @"?use@@YAXPEBD@Z"(ptr @.str.16)
  call void @"?use@@YAXPEBD@Z"(ptr @.str.17)
  ret void
}

define linkonce_odr dso_local void @"?with_a_lambda@Named@Outer@@QEAAXXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"lambda.3"(ptr %m0, i32 1)
  call void @"?f@Local@?1??with_a_lambda@Named@Outer@@QEAAXXZ@QEAAXXZ"(ptr %m1)
  ret void
}

$"?with_a_lambda@Named@Outer@@QEAAXXZ" = comdat any

define internal void @"lambda.4"(ptr %closure) {
L0:
  call void @"?use@@YAXPEBD@Z"(ptr @.str.19)
  ret void
}

define linkonce_odr dso_local void @"?f@?$Many@H@M@N@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v51, align 4
  call void @"?use@@YAXPEBD@Z"(ptr @.str.18)
  call void @"lambda.4"(ptr %m0)
  ret void
}

$"?f@?$Many@H@M@N@@QEAAXH@Z" = comdat any

define internal void @"lambda.5"(ptr %closure) {
L0:
  call void @"?use@@YAXPEBD@Z"(ptr @.str.21)
  call void @"?use@@YAXPEBD@Z"(ptr @.str.22)
  ret void
}

define linkonce_odr dso_local void @"?f@In@One@M@N@@QEAAXXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?use@@YAXPEBD@Z"(ptr @.str.20)
  call void @"lambda.5"(ptr %m0)
  ret void
}

$"?f@In@One@M@N@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?f@Local@?1??with_a_lambda@Named@Outer@@QEAAXXZ@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?use@@YAXPEBD@Z"(ptr @.str.23)
  ret void
}

$"?f@Local@?1??with_a_lambda@Named@Outer@@QEAAXXZ@QEAAXXZ" = comdat any

@"??_7Named@Outer@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?overridden@Named@Outer@@UEAAXXZ"], comdat, align 8

$"??_7Named@Outer@@6B@" = comdat any

@.str.0 = private unnamed_addr constant [41 x i8] c"bool __cdecl Outer::Named::member(float)\00", align 1

@.str.1 = private unnamed_addr constant [33 x i8] c"bool Outer::Named::member(float)\00", align 1

@.str.2 = private unnamed_addr constant [21 x i8] c"Outer::Named::member\00", align 1

@.str.3 = private unnamed_addr constant [45 x i8] c"static int __cdecl Outer::Named::fixed(void)\00", align 1

@.str.4 = private unnamed_addr constant [52 x i8] c"virtual void __cdecl Outer::Named::overridden(void)\00", align 1

@.str.5 = private unnamed_addr constant [49 x i8] c"Outer::Other::f()::(anonymous class)::operator()\00", align 1

@.str.6 = private unnamed_addr constant [45 x i8] c"static bool __cdecl G::f(const Shape &, int)\00", align 1

@.str.7 = private unnamed_addr constant [37 x i8] c"static bool G::f(const Shape &, int)\00", align 1

@.str.8 = private unnamed_addr constant [12 x i8] c"static G::f\00", align 1

@.str.9 = private unnamed_addr constant [81 x i8] c"auto __cdecl G::f(const Shape &, int)::(anonymous class)::operator()(void) const\00", align 1

@.str.10 = private unnamed_addr constant [24 x i8] c"int __cdecl G::g(Shape)\00", align 1

@.str.11 = private unnamed_addr constant [5 x i8] c"G::g\00", align 1

@.str.12 = private unnamed_addr constant [23 x i8] c"void __cdecl G::h(int)\00", align 1

@.str.13 = private unnamed_addr constant [34 x i8] c"bool __cdecl G::operator==(Shape)\00", align 1

@.str.14 = private unnamed_addr constant [52 x i8] c"void __cdecl Outer::Named::of_template(U) [U = int]\00", align 1

@.str.15 = private unnamed_addr constant [87 x i8] c"auto __cdecl Outer::Named::of_template(int)::(anonymous class)::operator()(void) const\00", align 1

@.str.16 = private unnamed_addr constant [85 x i8] c"auto __cdecl Outer::Named::with_a_lambda()::(anonymous class)::operator()(int) const\00", align 1

@.str.17 = private unnamed_addr constant [61 x i8] c"Outer::Named::with_a_lambda()::(anonymous class)::operator()\00", align 1

@.str.18 = private unnamed_addr constant [47 x i8] c"void __cdecl N::M::Many<int>::f(int) [T = int]\00", align 1

@.str.19 = private unnamed_addr constant [90 x i8] c"auto __cdecl N::M::Many<int>::f(int)::(anonymous class)::operator()(void) const [T = int]\00", align 1

@.str.20 = private unnamed_addr constant [36 x i8] c"void __cdecl N::M::One::In::f(void)\00", align 1

@.str.21 = private unnamed_addr constant [50 x i8] c"N::M::One::In::f()::(anonymous class)::operator()\00", align 1

@.str.22 = private unnamed_addr constant [75 x i8] c"auto __cdecl N::M::One::In::f()::(anonymous class)::operator()(void) const\00", align 1

@.str.23 = private unnamed_addr constant [59 x i8] c"void __cdecl Outer::Named::with_a_lambda()::Local::f(void)\00", align 1

