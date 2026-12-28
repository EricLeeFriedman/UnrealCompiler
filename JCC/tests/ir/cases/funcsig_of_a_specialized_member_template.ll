target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??$get@H@info@@QEBAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr @"static.21.0", align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  ret i32 %t4
}

define dso_local ptr @"??$a@H@info@@QEBAPEBDXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.1
}

define dso_local ptr @"??$fr@H@@YAPEBDH@Z"(i32 %a0) {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  ret ptr @.str.2
}

define dso_local ptr @"??$s@PEBD$02@sinfo@@SAPEBDPEBD@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  ret ptr @.str.3
}

define dso_local ptr @"?z@?$in@H@sinfo@@QEAAPEBDXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.4
}

define dso_local ptr @"??$m@H@?$ct@H@@QEAAPEBDH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v54, align 4
  ret ptr @.str.5
}

define dso_local ptr @"?n@?$ct@H@@QEAAPEBDH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v56, align 4
  ret ptr @.str.6
}

define dso_local ptr @"??$m@H@?$cs@H@@SAPEBDH@Z"(i32 %a0) {
L0:
  %v71 = alloca i32, align 4
  store i32 %a0, ptr %v71, align 4
  ret ptr @.str.7
}

define dso_local ptr @"??$k@D@?$cs@PEAH@@QEBAPEBDDPEAH@Z"(ptr %this, i8 %a0, ptr %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca i8, align 1
  %v74 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v73, align 1
  store ptr %a1, ptr %v74, align 8
  ret ptr @.str.8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v80 = alloca [4 x i8], align 4
  %v81 = alloca [1 x i8], align 1
  %v82 = alloca [1 x i8], align 1
  %v83 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v80, i8 0, i64 4, i1 false)
  %t0 = call i32 @"??$get@H@info@@QEBAHXZ"(ptr %v80)
  %t1 = call ptr @"??$a@H@info@@QEBAPEBDXZ"(ptr %v80)
  %t2 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t1)
  %t3 = add nsw i32 %t0, %t2
  %t4 = call ptr @"??$fr@H@@YAPEBDH@Z"(i32 1)
  %t5 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t4)
  %t6 = add nsw i32 %t3, %t5
  %t7 = call ptr @"??$s@PEBD$02@sinfo@@SAPEBDPEBD@Z"(ptr @.str.9)
  %t8 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t7)
  %t9 = add nsw i32 %t6, %t8
  %t10 = call ptr @"?z@?$in@H@sinfo@@QEAAPEBDXZ"(ptr %v81)
  %t11 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t10)
  %t12 = add nsw i32 %t9, %t11
  %t13 = call ptr @"??$m@H@?$ct@H@@QEAAPEBDH@Z"(ptr %v82, i32 1)
  %t14 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t13)
  %t15 = add nsw i32 %t12, %t14
  %t16 = call ptr @"?n@?$ct@H@@QEAAPEBDH@Z"(ptr %v82, i32 1)
  %t17 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t16)
  %t18 = add nsw i32 %t15, %t17
  %t19 = call ptr @"??$m@H@?$cs@H@@SAPEBDH@Z"(i32 1)
  %t20 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t19)
  %t21 = add nsw i32 %t18, %t20
  %t22 = call ptr @"??$k@D@?$cs@PEAH@@QEBAPEBDDPEAH@Z"(ptr %v83, i8 97, ptr null)
  %t23 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t22)
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

define internal i32 @"?sum@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v76 = alloca ptr, align 8
  %v78 = alloca i32, align 4
  store ptr %a0, ptr %v76, align 8
  store i32 0, ptr %v78, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v76, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr %v78, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load ptr, ptr %v76, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v76, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = add nsw i32 %t4, %t8
  store i32 %t9, ptr %v78, align 4
  br label %L1
L3:
  %t10 = load i32, ptr %v78, align 4
  ret i32 %t10
}

@.str.0 = private unnamed_addr constant [34 x i8] c"int __cdecl info::get(void) const\00", align 1

@.str.1 = private unnamed_addr constant [40 x i8] c"const char *__cdecl info::a(void) const\00", align 1

@.str.2 = private unnamed_addr constant [28 x i8] c"const char *__cdecl fr(int)\00", align 1

@.str.3 = private unnamed_addr constant [50 x i8] c"static const char *__cdecl sinfo::s(const char *)\00", align 1

@.str.4 = private unnamed_addr constant [54 x i8] c"const char *__cdecl sinfo::in<int>::z(void) [T = int]\00", align 1

@.str.5 = private unnamed_addr constant [46 x i8] c"const char *__cdecl ct<int>::m(int) [T = int]\00", align 1

@.str.6 = private unnamed_addr constant [46 x i8] c"const char *__cdecl ct<int>::n(int) [T = int]\00", align 1

@.str.7 = private unnamed_addr constant [53 x i8] c"static const char *__cdecl cs<int>::m(int) [T = int]\00", align 1

@.str.8 = private unnamed_addr constant [64 x i8] c"const char *__cdecl cs<int *>::k(char, int *) const [T = int *]\00", align 1

@.str.9 = private unnamed_addr constant [1 x i8] c"\00", align 1

@"static.21.0" = internal global <{ ptr }> <{ ptr @.str.0 }>, align 8

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

