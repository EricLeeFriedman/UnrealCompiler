target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?versioned@v1@N@@YAHXZ"() {
L0:
  %v37 = alloca ptr, align 8
  store ptr @.str.0, ptr %v37, align 8
  %t0 = load atomic volatile ptr, ptr %v37 acquire, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v64 = alloca [4 x i8], align 4
  %v65 = alloca [1 x i8], align 1
  %v66 = alloca [1 x i8], align 1
  %v67 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v64, i8 0, i64 4, i1 false)
  %t0 = call i32 @"?m@T@N@@QEBAHQEBHP6AXH@Z@Z"(ptr %v64, ptr null, ptr null)
  %t1 = call i32 @"?f@?$W@US@@@N@@QEAAHPEAUS@@@Z"(ptr %v65, ptr null)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?f@?$W@U?$W@H@N@@@N@@QEAAHPEAU?$W@H@2@@Z"(ptr %v66, ptr null)
  %t4 = add nsw i32 %t2, %t3
  store float 0x3FF0000000000000, ptr %m0, align 4
  %t5 = call i32 @"?anon@?A0x74C3D617@@YAH$$QEAM@Z"(ptr %m0)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?versioned@v1@N@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v67, align 4
  %t9 = call ptr @"??YT@N@@QEAAAEAU01@AEBU01@@Z"(ptr %v64, ptr %v64)
  %t10 = load i32, ptr %v67, align 4
  %t11 = load i32, ptr %v64, align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = load i8, ptr %m1, align 1
  %t14 = call i32 @"??$type@US@@@@YAHUS@@@Z"(i8 %t13)
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"??$type@W4F@@@@YAHW4F@@@Z"(i32 0)
  %t17 = add nsw i32 %t15, %t16
  %t18 = call i32 @"??$type@_K@@YAH_K@Z"(i64 1)
  %t19 = add nsw i32 %t17, %t18
  %t20 = load i8, ptr %m2, align 1
  %t21 = call i32 @"??$type@U?$Box@U?$Box@US@@U?$W@US@@@N@@@@U?$W@U?$Box@US@@U?$W@US@@@N@@@@@N@@@@@@YAHU?$Box@U?$Box@US@@U?$W@US@@@N@@@@U?$W@U?$Box@US@@U?$W@US@@@N@@@@@N@@@@@Z"(i8 %t20)
  %t22 = add nsw i32 %t19, %t21
  %t23 = call i32 @"??$values@$0?0$0A@$0HI@@@YAHXZ"()
  %t24 = add nsw i32 %t22, %t23
  %t25 = call i32 @"??$pack@$$V@@YAHXZ"()
  %t26 = add nsw i32 %t24, %t25
  %t27 = load i8, ptr %m3, align 1
  %t28 = call i32 @"??$pack@HUS@@N@@YAHHUS@@N@Z"(i32 1, i8 %t27, double 0x4000000000000000)
  %t29 = add nsw i32 %t26, %t28
  ret i32 %t29
}

define linkonce_odr dso_local i32 @"?m@T@N@@QEBAHQEBHP6AXH@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  store ptr %a1, ptr %v20, align 8
  store ptr @.str.1, ptr %v25, align 8
  %t0 = load atomic volatile ptr, ptr %v25 acquire, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"?m@T@N@@QEBAHQEBHP6AXH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$W@US@@@N@@QEAAHPEAUS@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr @.str.2, ptr %v33, align 8
  %t0 = load atomic volatile ptr, ptr %v33 acquire, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"?f@?$W@US@@@N@@QEAAHPEAUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$W@U?$W@H@N@@@N@@QEAAHPEAU?$W@H@2@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr @.str.3, ptr %v33, align 8
  %t0 = load atomic volatile ptr, ptr %v33 acquire, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"?f@?$W@U?$W@H@N@@@N@@QEAAHPEAU?$W@H@2@@Z" = comdat any

define internal i32 @"?anon@?A0x74C3D617@@YAH$$QEAM@Z"(ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr @.str.4, ptr %v41, align 8
  %t0 = load atomic volatile ptr, ptr %v41 acquire, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??YT@N@@QEAAAEAU01@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  store ptr @.str.5, ptr %v26, align 8
  %t0 = load atomic volatile ptr, ptr %v26 acquire, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = zext i1 %t1 to i32
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t2, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??YT@N@@QEAAAEAU01@AEBU01@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$type@US@@@@YAHUS@@@Z"(i8 %a0) comdat {
L0:
  %v43 = alloca [1 x i8], align 1
  %v46 = alloca ptr, align 8
  store i8 %a0, ptr %v43, align 1
  store ptr @.str.6, ptr %v46, align 8
  %t0 = load atomic volatile ptr, ptr %v46 acquire, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"??$type@US@@@@YAHUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$type@W4F@@@@YAHW4F@@@Z"(i32 %a0) comdat {
L0:
  %v43 = alloca i32, align 4
  %v46 = alloca ptr, align 8
  store i32 %a0, ptr %v43, align 4
  store ptr @.str.7, ptr %v46, align 8
  %t0 = load atomic volatile ptr, ptr %v46 acquire, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"??$type@W4F@@@@YAHW4F@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$type@_K@@YAH_K@Z"(i64 %a0) comdat {
L0:
  %v43 = alloca i64, align 8
  %v46 = alloca ptr, align 8
  store i64 %a0, ptr %v43, align 8
  store ptr @.str.8, ptr %v46, align 8
  %t0 = load atomic volatile ptr, ptr %v46 acquire, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"??$type@_K@@YAH_K@Z" = comdat any

define linkonce_odr dso_local i32 @"??$type@U?$Box@U?$Box@US@@U?$W@US@@@N@@@@U?$W@U?$Box@US@@U?$W@US@@@N@@@@@N@@@@@@YAHU?$Box@U?$Box@US@@U?$W@US@@@N@@@@U?$W@U?$Box@US@@U?$W@US@@@N@@@@@N@@@@@Z"(i8 %a0) comdat {
L0:
  %v43 = alloca [1 x i8], align 1
  %v46 = alloca ptr, align 8
  store i8 %a0, ptr %v43, align 1
  store ptr @.str.9, ptr %v46, align 8
  %t0 = load atomic volatile ptr, ptr %v46 acquire, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"??$type@U?$Box@U?$Box@US@@U?$W@US@@@N@@@@U?$W@U?$Box@US@@U?$W@US@@@N@@@@@N@@@@@@YAHU?$Box@U?$Box@US@@U?$W@US@@@N@@@@U?$W@U?$Box@US@@U?$W@US@@@N@@@@@N@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$values@$0?0$0A@$0HI@@@YAHXZ"() comdat {
L0:
  %v57 = alloca ptr, align 8
  store ptr @.str.10, ptr %v57, align 8
  %t0 = load atomic volatile ptr, ptr %v57 acquire, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"??$values@$0?0$0A@$0HI@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pack@$$V@@YAHXZ"() comdat {
L0:
  %v62 = alloca ptr, align 8
  store ptr @.str.11, ptr %v62, align 8
  %t0 = load atomic volatile ptr, ptr %v62 acquire, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"??$pack@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pack@HUS@@N@@YAHHUS@@N@Z"(i32 %a0, i8 %a1, double %a2) comdat {
L0:
  %v69 = alloca i32, align 4
  %v70 = alloca [1 x i8], align 1
  %v71 = alloca double, align 8
  %v62 = alloca ptr, align 8
  store i32 %a0, ptr %v69, align 4
  store i8 %a1, ptr %v70, align 1
  store double %a2, ptr %v71, align 8
  store ptr @.str.12, ptr %v62, align 8
  %t0 = load atomic volatile ptr, ptr %v62 acquire, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"??$pack@HUS@@N@@YAHHUS@@N@Z" = comdat any

@.str.0 = private unnamed_addr constant [35 x i8] c"int __cdecl N::v1::versioned(void)\00", align 1

@.str.1 = private unnamed_addr constant [67 x i8] c"int __cdecl N::T::m(const int *const ,void (__cdecl *)(int)) const\00", align 1

@.str.2 = private unnamed_addr constant [42 x i8] c"int __cdecl N::W<struct S>::f(struct S *)\00", align 1

@.str.3 = private unnamed_addr constant [59 x i8] c"int __cdecl N::W<struct N::W<int> >::f(struct N::W<int> *)\00", align 1

@.str.4 = private unnamed_addr constant [59 x i8] c"int __cdecl `anonymous-namespace'::anon(float &&) noexcept\00", align 1

@.str.5 = private unnamed_addr constant [29 x i8] c"??YT@N@@QEAAAEAU01@AEBU01@@Z\00", align 1

@.str.6 = private unnamed_addr constant [37 x i8] c"int __cdecl type<struct S>(struct S)\00", align 1

@.str.7 = private unnamed_addr constant [33 x i8] c"int __cdecl type<enum F>(enum F)\00", align 1

@.str.8 = private unnamed_addr constant [53 x i8] c"int __cdecl type<unsigned __int64>(unsigned __int64)\00", align 1

@.str.9 = private unnamed_addr constant [249 x i8] c"int __cdecl type<struct Box<struct Box<struct S,struct N::W<struct S> >,struct N::W<struct Box<struct S,struct N::W<struct S> > > >>(struct Box<struct Box<struct S,struct N::W<struct S> >,struct N::W<struct Box<struct S,struct N::W<struct S> > > >)\00", align 1

@.str.10 = private unnamed_addr constant [56 x i8] c"int __cdecl values<0xffffffffffffffff,false,0x78>(void)\00", align 1

@.str.11 = private unnamed_addr constant [25 x i8] c"int __cdecl pack<>(void)\00", align 1

@.str.12 = private unnamed_addr constant [59 x i8] c"int __cdecl pack<int,struct S,double>(int,struct S,double)\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

