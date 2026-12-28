target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?where@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = call i32 @"?len@@YAHPEBD@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"cfun"(i32 %a0) {
L0:
  %v61 = alloca i32, align 4
  store i32 %a0, ptr %v61, align 4
  %t0 = call i32 @"?where@@YAHPEBD@Z"(ptr @.str.0)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %v68 = alloca [4 x i8], align 4
  %v69 = alloca [24 x i8], align 8
  %v70 = alloca [3 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr %v68, ptr %m0, align 8
  %t0 = call ptr @"??0file_view@lv2_file@@QEAA@AEBU?$ptr@Ulv2_file@@@@@Z"(ptr %v69, ptr %m0)
  %t1 = load ptr, ptr %v69, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 2
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i64 %t3(ptr %v69)
  %t5 = load ptr, ptr %v69, align 8
  %t6 = getelementptr inbounds ptr, ptr %t5, i64 1
  %t7 = load ptr, ptr %t6, align 8
  call void %t7(ptr %v69, ptr sret([8 x i8]) align 8 %m1)
  %t8 = load i64, ptr %m1, align 8
  %t9 = add i64 %t4, %t8
  %t10 = getelementptr inbounds i8, ptr %v69, i64 16
  %t11 = load i64, ptr %t10, align 8
  %t12 = add i64 %t9, %t11
  %t13 = call i64 @"?seek@file_view@lv2_file@@QEAA_KW4seek_mode@fs@@@Z"(ptr %v69, i32 0)
  %t14 = add i64 %t12, %t13
  %t15 = trunc i64 %t14 to i32
  %t16 = getelementptr inbounds i8, ptr %v69, i64 8
  %t17 = call i32 @"?n@?$ptr@Ulv2_file@@@@QEBAHXZ"(ptr %t16)
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"?hidden@?A0x74C3D617@@YAHH@Z"(i32 1)
  %t20 = add nsw i32 %t18, %t19
  %t21 = call i32 @"?f@Hid@?A0x74C3D617@@QEAAHXZ"(ptr %m2)
  %t22 = add nsw i32 %t20, %t21
  %t23 = call i32 (ptr, ptr, ptr, ...) @"?st@@YAHP6AHH@ZAEAY02HPEBDZZ"(ptr @"?hidden@?A0x74C3D617@@YAHH@Z", ptr %v70, ptr @.str.1)
  %t24 = add nsw i32 %t22, %t23
  %t25 = call i32 @"cfun"(i32 1)
  %t26 = add nsw i32 %t24, %t25
  %t27 = call i32 @"??$call@A6AHH@Z@@YAHA6AHH@Z@Z"(ptr @"?hidden@?A0x74C3D617@@YAHH@Z")
  %t28 = add nsw i32 %t26, %t27
  call void @"??1file_view@lv2_file@@UEAA@XZ"(ptr %v69)
  ret i32 %t28
}

define linkonce_odr dso_local i32 @"?len@@YAHPEBD@Z"(ptr %a0) comdat {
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
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v13, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load ptr, ptr %v11, align 8
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = add nsw i32 %t4, %t7
  %t9 = srem i32 %t8, 100003
  store i32 %t9, ptr %v13, align 4
  br label %L3
L3:
  %t10 = load ptr, ptr %v11, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 1
  store ptr %t11, ptr %v11, align 8
  br label %L1
L4:
  %t12 = load i32, ptr %v13, align 4
  ret i32 %t12
}

$"?len@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0file_view@lv2_file@@QEAA@AEBU?$ptr@Ulv2_file@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7file_base@fs@@6B@", ptr %t0, align 8
  store ptr @"??_7file_view@lv2_file@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %v43, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t2, ptr align 8 %t3, i64 8, i1 false)
  %t4 = call i32 @"?where@@YAHPEBD@Z"(ptr @.str.2)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 16
  %t7 = sext i32 %t4 to i64
  store i64 %t7, ptr %t6, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0file_view@lv2_file@@QEAA@AEBU?$ptr@Ulv2_file@@@@@Z" = comdat any

define linkonce_odr dso_local i64 @"?seek@file_view@lv2_file@@QEAA_KW4seek_mode@fs@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v48, align 4
  %t0 = call i32 @"?where@@YAHPEBD@Z"(ptr @.str.3)
  %t1 = sext i32 %t0 to i64
  ret i64 %t1
}

$"?seek@file_view@lv2_file@@QEAA_KW4seek_mode@fs@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?n@?$ptr@Ulv2_file@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?where@@YAHPEBD@Z"(ptr @.str.4)
  ret i32 %t0
}

$"?n@?$ptr@Ulv2_file@@@@QEBAHXZ" = comdat any

define internal i32 @"?hidden@?A0x74C3D617@@YAHH@Z"(i32 %a0) {
L0:
  %v51 = alloca i32, align 4
  store i32 %a0, ptr %v51, align 4
  %t0 = call i32 @"?where@@YAHPEBD@Z"(ptr @.str.5)
  ret i32 %t0
}

define internal i32 @"?f@Hid@?A0x74C3D617@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?where@@YAHPEBD@Z"(ptr @.str.6)
  ret i32 %t0
}

define internal i32 @"?st@@YAHP6AHH@ZAEAY02HPEBDZZ"(ptr %a0, ptr %a1, ptr %a2, ...) {
L0:
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  store ptr %a1, ptr %v58, align 8
  store ptr %a2, ptr %v59, align 8
  %t0 = call i32 @"?where@@YAHPEBD@Z"(ptr @.str.7)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$call@A6AHH@Z@@YAHA6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v64, align 8
  %t0 = call i32 @"?where@@YAHPEBD@Z"(ptr @.str.8)
  %t1 = load ptr, ptr %v64, align 8
  %t2 = call i32 %t1(i32 1)
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$call@A6AHH@Z@@YAHA6AHH@Z@Z" = comdat any

define linkonce_odr dso_local void @"??1file_view@lv2_file@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7file_view@lv2_file@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??1file_base@fs@@UEAA@XZ"(ptr %t1)
  ret void
}

$"??1file_view@lv2_file@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1file_base@fs@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7file_base@fs@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1file_base@fs@@UEAA@XZ" = comdat any

@"??_7file_base@fs@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_Gfile_base@fs@@UEAAPEAXI@Z", ptr @"?get_stat@file_base@fs@@UEAA?AUstat_t@2@XZ", ptr @"_purecall"], comdat, align 8

$"??_7file_base@fs@@6B@" = comdat any

@"??_7file_view@lv2_file@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_Gfile_view@lv2_file@@UEAAPEAXI@Z", ptr @"?get_stat@file_view@lv2_file@@UEAA?AUstat_t@fs@@XZ", ptr @"?size@file_view@lv2_file@@UEAA_KXZ"], comdat, align 8

$"??_7file_view@lv2_file@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_Gfile_base@fs@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1file_base@fs@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_Gfile_base@fs@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_Gfile_view@lv2_file@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1file_view@lv2_file@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_Gfile_view@lv2_file@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local void @"?get_stat@file_base@fs@@UEAA?AUstat_t@2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  ret void
}

$"?get_stat@file_base@fs@@UEAA?AUstat_t@2@XZ" = comdat any

define linkonce_odr dso_local void @"?get_stat@file_view@lv2_file@@UEAA?AUstat_t@fs@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = call i32 @"?where@@YAHPEBD@Z"(ptr @.str.9)
  %t1 = sext i32 %t0 to i64
  store i64 %t1, ptr %ret, align 8
  ret void
}

$"?get_stat@file_view@lv2_file@@UEAA?AUstat_t@fs@@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@file_view@lv2_file@@UEAA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?where@@YAHPEBD@Z"(ptr @.str.10)
  %t1 = sext i32 %t0 to i64
  ret i64 %t1
}

$"?size@file_view@lv2_file@@UEAA_KXZ" = comdat any

declare dso_local void @_purecall()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

@.str.0 = private unnamed_addr constant [22 x i8] c"int __cdecl cfun(int)\00", align 1

@.str.1 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.2 = private unnamed_addr constant [62 x i8] c"__cdecl lv2_file::file_view::file_view(const ptr<lv2_file> &)\00", align 1

@.str.3 = private unnamed_addr constant [68 x i8] c"unsigned long long __cdecl lv2_file::file_view::seek(fs::seek_mode)\00", align 1

@.str.4 = private unnamed_addr constant [56 x i8] c"int __cdecl ptr<lv2_file>::n(void) const [T = lv2_file]\00", align 1

@.str.5 = private unnamed_addr constant [47 x i8] c"int __cdecl (anonymous namespace)::hidden(int)\00", align 1

@.str.6 = private unnamed_addr constant [48 x i8] c"int __cdecl (anonymous namespace)::Hid::f(void)\00", align 1

@.str.7 = private unnamed_addr constant [60 x i8] c"int __cdecl st(int (*)(int), int (&)[3], const char *, ...)\00", align 1

@.str.8 = private unnamed_addr constant [42 x i8] c"int __cdecl call(F &&) [F = int (&)(int)]\00", align 1

@.str.9 = private unnamed_addr constant [63 x i8] c"virtual fs::stat_t __cdecl lv2_file::file_view::get_stat(void)\00", align 1

@.str.10 = private unnamed_addr constant [67 x i8] c"virtual unsigned long long __cdecl lv2_file::file_view::size(void)\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

