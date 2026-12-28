target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?c_n@@3HA" = dso_local global i32 0, align 4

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
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %v52 = alloca [4 x i8], align 4
  %v53 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0?$S@PEAH@c_ns@@QEAA@XZ"(ptr %v52)
  %t1 = call i32 @"??$c_f@H@@YAHH@Z"(i32 1)
  %t2 = call i32 @"??$c_g@H$02DJ@@YAHPEAHDJ@Z"(ptr null, i8 97, i32 2)
  %t3 = mul nsw i32 %t2, 3
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v52, align 4
  %t6 = mul nsw i32 %t5, 5
  %t7 = add nsw i32 %t4, %t6
  store ptr null, ptr %m0, align 8
  %t8 = call i32 @"?m@?$S@PEAH@c_ns@@QEBAHAEBQEAH@Z"(ptr %v52, ptr %m0)
  %t9 = mul nsw i32 %t8, 7
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?k@?$S@PEAH@c_ns@@SAHH@Z"(i32 1)
  %t12 = mul nsw i32 %t11, 11
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"??$n@N@?$S@PEAH@c_ns@@QEAAHN@Z"(ptr %v52, double 0x4000000000000000)
  %t15 = mul nsw i32 %t14, 13
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"?m@?$c_a@$02@@QEAAHXZ"(ptr %v53)
  %t18 = mul nsw i32 %t17, 17
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"?m@?$c_p@$1?c_n@@3HA@@QEAAHXZ"(ptr %m1)
  %t21 = mul nsw i32 %t20, 19
  %t22 = add nsw i32 %t19, %t21
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"??0?$S@PEAH@c_ns@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?c_sum@@YAHPEBD@Z"(ptr @.str.0)
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$S@PEAH@c_ns@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$c_f@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = call i32 @"?c_sum@@YAHPEBD@Z"(ptr @.str.1)
  ret i32 %t0
}

$"??$c_f@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_g@H$02DJ@@YAHPEAHDJ@Z"(ptr %a0, i8 %a1, i32 %a2) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v55 = alloca i8, align 1
  %v56 = alloca i32, align 4
  store ptr %a0, ptr %v21, align 8
  store i8 %a1, ptr %v55, align 1
  store i32 %a2, ptr %v56, align 4
  %t0 = call i32 @"?c_sum@@YAHPEBD@Z"(ptr @.str.2)
  ret i32 %t0
}

$"??$c_g@H$02DJ@@YAHPEAHDJ@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@?$S@PEAH@c_ns@@QEBAHAEBQEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = call i32 @"?c_sum@@YAHPEBD@Z"(ptr @.str.3)
  ret i32 %t0
}

$"?m@?$S@PEAH@c_ns@@QEBAHAEBQEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?k@?$S@PEAH@c_ns@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = call i32 @"?c_sum@@YAHPEBD@Z"(ptr @.str.4)
  ret i32 %t0
}

$"?k@?$S@PEAH@c_ns@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$n@N@?$S@PEAH@c_ns@@QEAAHN@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v37, align 8
  %t0 = call i32 @"?c_sum@@YAHPEBD@Z"(ptr @.str.5)
  ret i32 %t0
}

$"??$n@N@?$S@PEAH@c_ns@@QEAAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@?$c_a@$02@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?c_sum@@YAHPEBD@Z"(ptr @.str.6)
  ret i32 %t0
}

$"?m@?$c_a@$02@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?m@?$c_p@$1?c_n@@3HA@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?c_sum@@YAHPEBD@Z"(ptr @.str.7)
  ret i32 %t0
}

$"?m@?$c_p@$1?c_n@@3HA@@QEAAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [32 x i8] c"c_ns::S<int *>::S() [T = int *]\00", align 1

@.str.1 = private unnamed_addr constant [21 x i8] c"int c_f(T) [T = int]\00", align 1

@.str.2 = private unnamed_addr constant [54 x i8] c"int c_g(T *, R...) [T = int, N = 3, R = <char, long>]\00", align 1

@.str.3 = private unnamed_addr constant [51 x i8] c"int c_ns::S<int *>::m(const T &) const [T = int *]\00", align 1

@.str.4 = private unnamed_addr constant [46 x i8] c"static int c_ns::S<int *>::k(int) [T = int *]\00", align 1

@.str.5 = private unnamed_addr constant [49 x i8] c"int c_ns::S<int *>::n(U) [T = int *, U = double]\00", align 1

@.str.6 = private unnamed_addr constant [24 x i8] c"int c_a<3>::m() [X = 3]\00", align 1

@.str.7 = private unnamed_addr constant [30 x i8] c"int c_p<&c_n>::m() [P = &c_n]\00", align 1

