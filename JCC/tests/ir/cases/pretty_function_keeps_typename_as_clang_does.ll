target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?total@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?add@@YAXPEBD@Z"(ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr @"?total@@3HA", align 4
  %t4 = mul nsw i32 %t3, 7
  %t5 = load ptr, ptr %v29, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v29, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = add nsw i32 %t4, %t8
  store i32 %t9, ptr @"?total@@3HA", align 4
  br label %L1
L3:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v73 = alloca [1 x i8], align 1
  call void @"??$a@H@@YAXH@Z"(i32 1)
  store i32 1, ptr %m0, align 4
  call void @"??$b@H@@YAXAEBH@Z"(ptr %m0)
  %t0 = call i32 @"??$d@UX@@@@YAHXZ"()
  %t1 = call i32 @"??$e@UX@@@@YAHXZ"()
  call void @"??$f@UX@@@@YAXH@Z"(i32 1)
  %t2 = load i8, ptr %m1, align 1
  call void @"??$g@UX@@@@YAXU?$Id@H@@@Z"(i8 %t2)
  %t3 = load i8, ptr %m2, align 1
  call void @"??$h@UX@@@@YAXU?$Sz@$00@@P6AXH@Z@Z"(i8 %t3, ptr null)
  call void @"?m@?$S@UX@@@@QEAAXH@Z"(ptr %v73, i32 1)
  %t4 = call i32 @"?n@?$S@UX@@@@QEAAHH@Z"(ptr %v73, i32 1)
  call void @"??$q@UX@@@?$S@UX@@@@QEAAXHH@Z"(ptr %v73, i32 1, i32 1)
  %t5 = load i32, ptr @"?total@@3HA", align 4
  ret i32 %t5
}

define linkonce_odr dso_local void @"??$a@H@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  call void @"?add@@YAXPEBD@Z"(ptr @.str.0)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.1)
  ret void
}

$"??$a@H@@YAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$b@H@@YAXAEBH@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.2)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.3)
  ret void
}

$"??$b@H@@YAXAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$d@UX@@@@YAHXZ"() comdat {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.4)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.5)
  ret i32 0
}

$"??$d@UX@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e@UX@@@@YAHXZ"() comdat {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.6)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.7)
  ret i32 0
}

$"??$e@UX@@@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"??$f@UX@@@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  call void @"?add@@YAXPEBD@Z"(ptr @.str.8)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.9)
  ret void
}

$"??$f@UX@@@@YAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$g@UX@@@@YAXU?$Id@H@@@Z"(i8 %a0) comdat {
L0:
  %v50 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v50, align 1
  call void @"?add@@YAXPEBD@Z"(ptr @.str.10)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.11)
  ret void
}

$"??$g@UX@@@@YAXU?$Id@H@@@Z" = comdat any

define linkonce_odr dso_local void @"??$h@UX@@@@YAXU?$Sz@$00@@P6AXH@Z@Z"(i8 %a0, ptr %a1) comdat {
L0:
  %v54 = alloca [1 x i8], align 1
  %v56 = alloca ptr, align 8
  store i8 %a0, ptr %v54, align 1
  store ptr %a1, ptr %v56, align 8
  call void @"?add@@YAXPEBD@Z"(ptr @.str.12)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.13)
  ret void
}

$"??$h@UX@@@@YAXU?$Sz@$00@@P6AXH@Z@Z" = comdat any

define linkonce_odr dso_local void @"?m@?$S@UX@@@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v63 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v63, align 4
  call void @"?add@@YAXPEBD@Z"(ptr @.str.14)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.15)
  ret void
}

$"?m@?$S@UX@@@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?n@?$S@UX@@@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v65, align 4
  call void @"?add@@YAXPEBD@Z"(ptr @.str.16)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.17)
  ret i32 0
}

$"?n@?$S@UX@@@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local void @"??$q@UX@@@?$S@UX@@@@QEAAXHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v68 = alloca i32, align 4
  %v69 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v68, align 4
  store i32 %a1, ptr %v69, align 4
  call void @"?add@@YAXPEBD@Z"(ptr @.str.18)
  call void @"?add@@YAXPEBD@Z"(ptr @.str.19)
  ret void
}

$"??$q@UX@@@?$S@UX@@@@QEAAXHH@Z" = comdat any

@.str.0 = private unnamed_addr constant [39 x i8] c"void a(typename Id<T>::type) [T = int]\00", align 1

@.str.1 = private unnamed_addr constant [47 x i8] c"void __cdecl a(typename Id<T>::type) [T = int]\00", align 1

@.str.2 = private unnamed_addr constant [47 x i8] c"void b(const typename Id<T>::type &) [T = int]\00", align 1

@.str.3 = private unnamed_addr constant [55 x i8] c"void __cdecl b(const typename Id<T>::type &) [T = int]\00", align 1

@.str.4 = private unnamed_addr constant [29 x i8] c"typename T::type d() [T = X]\00", align 1

@.str.5 = private unnamed_addr constant [41 x i8] c"typename T::type __cdecl d(void) [T = X]\00", align 1

@.str.6 = private unnamed_addr constant [29 x i8] c"typename T::type e() [T = X]\00", align 1

@.str.7 = private unnamed_addr constant [41 x i8] c"typename T::type __cdecl e(void) [T = X]\00", align 1

@.str.8 = private unnamed_addr constant [50 x i8] c"void f(typename T::template R<int>::type) [T = X]\00", align 1

@.str.9 = private unnamed_addr constant [58 x i8] c"void __cdecl f(typename T::template R<int>::type) [T = X]\00", align 1

@.str.10 = private unnamed_addr constant [37 x i8] c"void g(Id<typename T::type>) [T = X]\00", align 1

@.str.11 = private unnamed_addr constant [45 x i8] c"void __cdecl g(Id<typename T::type>) [T = X]\00", align 1

@.str.12 = private unnamed_addr constant [50 x i8] c"void h(Sz<1>, void (*)(typename T::type)) [T = X]\00", align 1

@.str.13 = private unnamed_addr constant [58 x i8] c"void __cdecl h(Sz<1>, void (*)(typename T::type)) [T = X]\00", align 1

@.str.14 = private unnamed_addr constant [39 x i8] c"void S<X>::m(typename T::type) [T = X]\00", align 1

@.str.15 = private unnamed_addr constant [47 x i8] c"void __cdecl S<X>::m(typename T::type) [T = X]\00", align 1

@.str.16 = private unnamed_addr constant [38 x i8] c"typename T::type S<X>::n(int) [T = X]\00", align 1

@.str.17 = private unnamed_addr constant [46 x i8] c"typename T::type __cdecl S<X>::n(int) [T = X]\00", align 1

@.str.18 = private unnamed_addr constant [64 x i8] c"void S<X>::q(typename U::type, typename T::type) [T = X, U = X]\00", align 1

@.str.19 = private unnamed_addr constant [72 x i8] c"void __cdecl S<X>::q(typename U::type, typename T::type) [T = X, U = X]\00", align 1

