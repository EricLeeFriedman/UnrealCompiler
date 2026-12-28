target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 4
  %v58 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call ptr @"??$one@H@@YAPEBDU?$stored@H$00$03@@@Z"(i32 %t0)
  %t2 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t1)
  store i32 %t2, ptr %v58, align 4
  %t3 = load i32, ptr %v58, align 4
  %t4 = mul nsw i32 %t3, 3
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 8, i1 false)
  %t5 = load i64, ptr %m1, align 8
  %t6 = call ptr @"??$in_a_list@H@@YAPEBDHU?$view@$$CBU?$stored@H$00$03@@@@_N@Z"(i32 1, i64 %t5, i1 zeroext true)
  %t7 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t6)
  %t8 = add nsw i32 %t4, %t7
  store i32 %t8, ptr %v58, align 4
  %t9 = load i32, ptr %v58, align 4
  %t10 = mul nsw i32 %t9, 3
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 8, i1 false)
  %t11 = call ptr @"??$by_reference@H@@YAPEBDAEBU?$view@U?$view@U?$stored@H$00$03@@@@@@PEAU?$stored@H$00$03@@@Z"(ptr %m2, ptr null)
  %t12 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t11)
  %t13 = add nsw i32 %t10, %t12
  store i32 %t13, ptr %v58, align 4
  %t14 = load i32, ptr %v58, align 4
  %t15 = mul nsw i32 %t14, 3
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  %t16 = load i64, ptr %m3, align 4
  %t17 = call ptr @"??$of_two@H@@YAPEBDU?$both@U?$stored@H$00$03@@H@@@Z"(i64 %t16)
  %t18 = call i32 @"?sum@@YAHPEBD@Z"(ptr %t17)
  %t19 = add nsw i32 %t15, %t18
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??$one@H@@YAPEBDU?$stored@H$00$03@@@Z"(i32 %a0) comdat {
L0:
  %v36 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v36, align 4
  ret ptr @.str.0
}

$"??$one@H@@YAPEBDU?$stored@H$00$03@@@Z" = comdat any

define internal i32 @"?sum@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v54 = alloca ptr, align 8
  %v56 = alloca i32, align 4
  store ptr %a0, ptr %v54, align 8
  store i32 0, ptr %v56, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load i32, ptr %v56, align 4
  %t5 = mul nsw i32 %t4, 31
  %t6 = srem i32 %t5, 100003
  %t7 = load ptr, ptr %v54, align 8
  %t8 = load i8, ptr %t7, align 1
  %t9 = sext i8 %t8 to i32
  %t10 = add nsw i32 %t6, %t9
  store i32 %t10, ptr %v56, align 4
  br label %L3
L3:
  %t11 = load ptr, ptr %v54, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 1
  store ptr %t12, ptr %v54, align 8
  br label %L1
L4:
  %t13 = load i32, ptr %v56, align 4
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??$in_a_list@H@@YAPEBDHU?$view@$$CBU?$stored@H$00$03@@@@_N@Z"(i32 %a0, i64 %a1, i1 zeroext %a2) comdat {
L0:
  %v40 = alloca i32, align 4
  %v41 = alloca [8 x i8], align 8
  %v42 = alloca i8, align 1
  store i32 %a0, ptr %v40, align 4
  store i64 %a1, ptr %v41, align 8
  %t0 = zext i1 %a2 to i8
  store i8 %t0, ptr %v42, align 1
  ret ptr @.str.1
}

$"??$in_a_list@H@@YAPEBDHU?$view@$$CBU?$stored@H$00$03@@@@_N@Z" = comdat any

define linkonce_odr dso_local ptr @"??$by_reference@H@@YAPEBDAEBU?$view@U?$view@U?$stored@H$00$03@@@@@@PEAU?$stored@H$00$03@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v46 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  store ptr %a1, ptr %v47, align 8
  ret ptr @.str.2
}

$"??$by_reference@H@@YAPEBDAEBU?$view@U?$view@U?$stored@H$00$03@@@@@@PEAU?$stored@H$00$03@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$of_two@H@@YAPEBDU?$both@U?$stored@H$00$03@@H@@@Z"(i64 %a0) comdat {
L0:
  %v51 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v51, align 4
  ret ptr @.str.3
}

$"??$of_two@H@@YAPEBDU?$both@U?$stored@H$00$03@@H@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [42 x i8] c"const char *__cdecl one(big<T>) [T = int]\00", align 1

@.str.1 = private unnamed_addr constant [69 x i8] c"const char *__cdecl in_a_list(T, view<const big<T>>, bool) [T = int]\00", align 1

@.str.2 = private unnamed_addr constant [81 x i8] c"const char *__cdecl by_reference(const view<view<big<T>>> &, big<T> *) [T = int]\00", align 1

@.str.3 = private unnamed_addr constant [54 x i8] c"const char *__cdecl of_two(both<big<T>, T>) [T = int]\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

