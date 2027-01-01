target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?bad@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?is@@YAXHPEBD0@Z"(i32 %a0, ptr %a1, ptr %a2) {
L0:
  %v43 = alloca i32, align 4
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store i32 %a0, ptr %v43, align 4
  store ptr %a1, ptr %v44, align 8
  store ptr %a2, ptr %v45, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L5, label %L6
L5:
  %t4 = load ptr, ptr %v44, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = load ptr, ptr %v45, align 8
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t5 to i32
  %t9 = sext i8 %t7 to i32
  %t10 = icmp eq i32 %t8, %t9
  br label %L6
L6:
  %t11 = phi i1 [ false, %L1 ], [ %t10, %L5 ]
  br i1 %t11, label %L2, label %L4
L2:
  %t12 = load ptr, ptr %v45, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 1
  store ptr %t13, ptr %v45, align 8
  br label %L3
L3:
  %t14 = load ptr, ptr %v44, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 1
  store ptr %t15, ptr %v44, align 8
  br label %L1
L4:
  %t16 = load ptr, ptr %v44, align 8
  %t17 = load i8, ptr %t16, align 1
  %t18 = load ptr, ptr %v45, align 8
  %t19 = load i8, ptr %t18, align 1
  %t20 = sext i8 %t17 to i32
  %t21 = sext i8 %t19 to i32
  %t22 = icmp ne i32 %t20, %t21
  br i1 %t22, label %L7, label %L8
L7:
  %t23 = load i32, ptr %v43, align 4
  store i32 %t23, ptr @"?bad@@3HA", align 4
  br label %L8
L8:
  ret void
}

define dso_local ptr @"?caller@@YAPEBDPEBD@Z"(ptr %a0) {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  ret ptr %t0
}

define dso_local ptr @"?one@@YAPEAPEAU?$Arr@U?$Tpl@UBox@@@@$02@@PEBQEQPlain@@IPEAU?$Box@_J@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  store ptr %a1, ptr %v63, align 8
  call void @"?is@@YAXHPEBD0@Z"(i32 5, ptr @.str.0, ptr @.str.0)
  ret ptr null
}

define dso_local void @"?two@@YAXPEAP8Plain@@EBA?AU?$Box@_N@@D@ZPEAU?$In@U?$Val@$MI06@@@?$Arr@F$0BA@@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v66 = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  store ptr %a0, ptr %v66, align 8
  store ptr %a1, ptr %v67, align 8
  call void @"?is@@YAXHPEBD0@Z"(i32 6, ptr @.str.1, ptr @.str.1)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v84 = alloca [1 x i8], align 1
  %t0 = call i32 @"??RO@@QEBAHH@Z"(ptr %v84, i32 1)
  %t1 = call ptr @"??YO@@QEAAAEAU0@H@Z"(ptr %v84, i32 1)
  %t2 = call ptr @"??BO@@QEAAPEBDXZ"(ptr %v84)
  %t3 = call i32 @"??$depends@HD@@YAHHD@Z"(i32 1, i8 99)
  %t4 = call ptr @"?one@@YAPEAPEAU?$Arr@U?$Tpl@UBox@@@@$02@@PEBQEQPlain@@IPEAU?$Box@_J@@@Z"(ptr null, ptr null)
  call void @"?two@@YAXPEAP8Plain@@EBA?AU?$Box@_N@@D@ZPEAU?$In@U?$Val@$MI06@@@?$Arr@F$0BA@@@@Z"(ptr null, ptr null)
  call void @"?s@?$M@U?$Val@$MW4New@@08@@@@SAXXZ"()
  call void @"??$around@H@@YAXXZ"()
  %t5 = load i32, ptr @"?bad@@3HA", align 4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??RO@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v51, align 4
  %t0 = call ptr @"?caller@@YAPEBDPEBD@Z"(ptr @.str.2)
  call void @"?is@@YAXHPEBD0@Z"(i32 1, ptr %t0, ptr @.str.2)
  ret i32 1
}

$"??RO@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??YO@@QEAAAEAU0@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v53, align 4
  %t0 = call ptr @"?caller@@YAPEBDPEBD@Z"(ptr @.str.3)
  call void @"?is@@YAXHPEBD0@Z"(i32 2, ptr %t0, ptr @.str.3)
  %t1 = load ptr, ptr %this.addr, align 8
  ret ptr %t1
}

$"??YO@@QEAAAEAU0@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??BO@@QEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"?caller@@YAPEBDPEBD@Z"(ptr @.str.4)
  call void @"?is@@YAXHPEBD0@Z"(i32 3, ptr %t0, ptr @.str.4)
  ret ptr null
}

$"??BO@@QEAAPEBDXZ" = comdat any

define linkonce_odr dso_local i32 @"??$depends@HD@@YAHHD@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %v58 = alloca i32, align 4
  %v59 = alloca i8, align 1
  store i32 %a0, ptr %v58, align 4
  store i8 %a1, ptr %v59, align 1
  call void @"?is@@YAXHPEBD0@Z"(i32 4, ptr @.str.5, ptr @.str.5)
  %t0 = load i32, ptr %v58, align 4
  ret i32 %t0
}

$"??$depends@HD@@YAHHD@Z" = comdat any

define linkonce_odr dso_local void @"?s@?$M@U?$Val@$MW4New@@08@@@@SAXXZ"() comdat {
L0:
  call void @"?is@@YAXHPEBD0@Z"(i32 7, ptr @.str.6, ptr @.str.6)
  ret void
}

$"?s@?$M@U?$Val@$MW4New@@08@@@@SAXXZ" = comdat any

define internal void @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v78 = alloca i32, align 4
  store i32 %a0, ptr %v78, align 4
  call void @"?f@In@?1???$?RH@<lambda_1>@?1???$around@H@@YAXXZ@QEBA@H@Z@QEAAXXZ"(ptr %m0)
  call void @"?g@In@?1???$?RH@<lambda_1>@?1???$around@H@@YAXXZ@QEBA@H@Z@QEAAXXZ"(ptr %m1)
  ret void
}

define linkonce_odr dso_local void @"??$around@H@@YAXXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v77 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v77, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.1"(ptr %v77, i32 0)
  ret void
}

$"??$around@H@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"?f@In@?1???$?RH@<lambda_1>@?1???$around@H@@YAXXZ@QEBA@H@Z@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?is@@YAXHPEBD0@Z"(i32 8, ptr @.str.7, ptr @.str.7)
  ret void
}

$"?f@In@?1???$?RH@<lambda_1>@?1???$around@H@@YAXXZ@QEBA@H@Z@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?g@In@?1???$?RH@<lambda_1>@?1???$around@H@@YAXXZ@QEBA@H@Z@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?is@@YAXHPEBD0@Z"(i32 9, ptr @.str.8, ptr @.str.8)
  ret void
}

$"?g@In@?1???$?RH@<lambda_1>@?1???$around@H@@YAXXZ@QEBA@H@Z@QEAAXXZ" = comdat any

@.str.0 = private unnamed_addr constant [78 x i8] c"Id<Arr<Tpl<Box>> *> *one(const Id<unsigned int Plain::*> *, Box<long long> *)\00", align 1

@.str.1 = private unnamed_addr constant [88 x i8] c"void __cdecl two(Id<Box<bool> (Plain::*)(char) const> *, Arr<short, 16>::In<Val<7U>> *)\00", align 1

@.str.2 = private unnamed_addr constant [11 x i8] c"operator()\00", align 1

@.str.3 = private unnamed_addr constant [11 x i8] c"operator+=\00", align 1

@.str.4 = private unnamed_addr constant [22 x i8] c"operator const char *\00", align 1

@.str.5 = private unnamed_addr constant [59 x i8] c"<dependent type> __cdecl depends(T, U) [T = int, U = char]\00", align 1

@.str.6 = private unnamed_addr constant [37 x i8] c"static M<struct Val<(enum New)9>>::s\00", align 1

@.str.7 = private unnamed_addr constant [71 x i8] c"void __cdecl around()::(anonymous class)::operator()(int)::In::f(void)\00", align 1

@.str.8 = private unnamed_addr constant [52 x i8] c"around()::(anonymous class)::operator()(int)::In::g\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

