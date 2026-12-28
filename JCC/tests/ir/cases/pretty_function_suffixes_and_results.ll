target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?c_all@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?c_sum@@YAHPEBD@Z"(ptr %a0) {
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
  %t4 = mul nsw i32 %t3, 31
  %t5 = load ptr, ptr %v11, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v11, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = add nsw i32 %t4, %t8
  store i32 %t9, ptr %v13, align 4
  br label %L1
L3:
  %t10 = load i32, ptr %v13, align 4
  ret i32 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v52 = alloca [1 x i8], align 1
  call void @"??$c_values@$06$0?8$02$03$0GB@$0A@$0A@@@YAXXZ"()
  call void @"??$c_auto@$MK02@@YAXXZ"()
  call void @"??$c_auto@$MD0HI@@@YAXXZ"()
  call void @"??$c_auto@$M$$T0A@@@YAXXZ"()
  %t0 = call ptr @"??$c_pointer@H@@YAPEAXXZ"()
  %t1 = call ptr @"??$c_reference@H@@YAAEBQEAHXZ"()
  %t2 = call ptr @"??$c_function@H@@YAP6AHH@ZXZ"()
  %t3 = call i32 @"??$c_decltype@H@@YA?A_TH@Z"(i32 1)
  %t4 = call ptr @"?self@?$c_s@H$02@@QEAAPEAU1@XZ"(ptr %v52)
  %t5 = call ptr @"?part@?$c_s@H$02@@QEAAPEAHXZ"(ptr %v52)
  call void @"?c_friend@@YAXAEAU?$c_s@H$02@@@Z"(ptr %v52)
  %t6 = load i32, ptr @"?c_all@@3HA", align 4
  ret i32 %t6
}

define linkonce_odr dso_local void @"??$c_values@$06$0?8$02$03$0GB@$0A@$0A@@@YAXXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?c_all@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?c_sum@@YAHPEBD@Z"(ptr @.str.0)
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?c_all@@3HA", align 4
  ret void
}

$"??$c_values@$06$0?8$02$03$0GB@$0A@$0A@@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$c_auto@$MK02@@YAXXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?c_all@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?c_sum@@YAHPEBD@Z"(ptr @.str.1)
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?c_all@@3HA", align 4
  ret void
}

$"??$c_auto@$MK02@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$c_auto@$MD0HI@@@YAXXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?c_all@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?c_sum@@YAHPEBD@Z"(ptr @.str.2)
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?c_all@@3HA", align 4
  ret void
}

$"??$c_auto@$MD0HI@@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$c_auto@$M$$T0A@@@YAXXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?c_all@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?c_sum@@YAHPEBD@Z"(ptr @.str.3)
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?c_all@@3HA", align 4
  ret void
}

$"??$c_auto@$M$$T0A@@@YAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??$c_pointer@H@@YAPEAXXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?c_all@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?c_sum@@YAHPEBD@Z"(ptr @.str.4)
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?c_all@@3HA", align 4
  ret ptr null
}

$"??$c_pointer@H@@YAPEAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??$c_reference@H@@YAAEBQEAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?c_all@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?c_sum@@YAHPEBD@Z"(ptr @.str.5)
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?c_all@@3HA", align 4
  ret ptr @"?x@?1???$c_reference@H@@YAAEBQEAHXZ@4PEAHEA"
}

$"??$c_reference@H@@YAAEBQEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$c_function@H@@YAP6AHH@ZXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?c_all@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?c_sum@@YAHPEBD@Z"(ptr @.str.6)
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?c_all@@3HA", align 4
  ret ptr null
}

$"??$c_function@H@@YAP6AHH@ZXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c_decltype@H@@YA?A_TH@Z"(i32 %a0) comdat {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr @"?c_all@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?c_sum@@YAHPEBD@Z"(ptr @.str.7)
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?c_all@@3HA", align 4
  %t4 = load i32, ptr %v39, align 4
  ret i32 %t4
}

$"??$c_decltype@H@@YA?A_TH@Z" = comdat any

define linkonce_odr dso_local ptr @"?self@?$c_s@H$02@@QEAAPEAU1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?c_all@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?c_sum@@YAHPEBD@Z"(ptr @.str.8)
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?c_all@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"?self@?$c_s@H$02@@QEAAPEAU1@XZ" = comdat any

define linkonce_odr dso_local ptr @"?part@?$c_s@H$02@@QEAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?c_all@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?c_sum@@YAHPEBD@Z"(ptr @.str.9)
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?c_all@@3HA", align 4
  ret ptr null
}

$"?part@?$c_s@H$02@@QEAAPEAHXZ" = comdat any

define linkonce_odr dso_local void @"?c_friend@@YAXAEAU?$c_s@H$02@@@Z"(ptr %a0) comdat {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load i32, ptr @"?c_all@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = call i32 @"?c_sum@@YAHPEBD@Z"(ptr @.str.10)
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?c_all@@3HA", align 4
  ret void
}

$"?c_friend@@YAXAEAU?$c_s@H$02@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [112 x i8] c"void c_values() [u = 7U, l = -9LL, h = (short)3, c = (unsigned char)'\5Cx04', w = L'a', n = nullptr, p = nullptr]\00", align 1

@.str.1 = private unnamed_addr constant [24 x i8] c"void c_auto() [V = 3UL]\00", align 1

@.str.2 = private unnamed_addr constant [24 x i8] c"void c_auto() [V = 'x']\00", align 1

@.str.3 = private unnamed_addr constant [28 x i8] c"void c_auto() [V = nullptr]\00", align 1

@.str.4 = private unnamed_addr constant [28 x i8] c"void *c_pointer() [T = int]\00", align 1

@.str.5 = private unnamed_addr constant [34 x i8] c"T *const &c_reference() [T = int]\00", align 1

@.str.6 = private unnamed_addr constant [35 x i8] c"int (*c_function() [T = int])(int)\00", align 1

@.str.7 = private unnamed_addr constant [39 x i8] c"decltype(auto) c_decltype(T) [T = int]\00", align 1

@.str.8 = private unnamed_addr constant [48 x i8] c"c_s<T, N> *c_s<int, 3>::self() [T = int, N = 3]\00", align 1

@.str.9 = private unnamed_addr constant [40 x i8] c"T *c_s<int, 3>::part() [T = int, N = 3]\00", align 1

@.str.10 = private unnamed_addr constant [27 x i8] c"void c_friend(c_s<T, N> &)\00", align 1

$"?x@?1???$c_reference@H@@YAAEBQEAHXZ@4PEAHEA" = comdat any

@"?x@?1???$c_reference@H@@YAAEBQEAHXZ@4PEAHEA" = linkonce_odr dso_local global ptr null, comdat, align 8

