target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v59 = alloca i32, align 4
  store i32 0, ptr %v59, align 4
  %t0 = call i64 @"??$make@US@@@info@@SA?AU0@XZ"()
  store i64 %t0, ptr %m0, align 8
  %t1 = load ptr, ptr %m0, align 8
  call void %t1(ptr %v59)
  %t2 = call i64 @"??$make@UV@@@info@@SA?AU0@XZ"()
  store i64 %t2, ptr %m1, align 8
  %t3 = load ptr, ptr %m1, align 8
  call void %t3(ptr %v59)
  %t4 = load i32, ptr %v59, align 4
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = mul nsw i32 %t8, 20
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 true to i32
  %t12 = mul nsw i32 %t11, 40
  %t13 = add nsw i32 %t10, %t12
  %t14 = zext i1 true to i32
  %t15 = mul nsw i32 %t14, 80
  %t16 = add nsw i32 %t13, %t15
  %t17 = zext i1 false to i32
  %t18 = mul nsw i32 %t17, 1000
  %t19 = add nsw i32 %t16, %t18
  %t20 = zext i1 false to i32
  %t21 = mul nsw i32 %t20, 2000
  %t22 = add nsw i32 %t19, %t21
  %t23 = zext i1 true to i32
  %t24 = mul nsw i32 %t23, 4000
  %t25 = add nsw i32 %t22, %t24
  ret i32 %t25
}

define dso_local void @"?format@?$cls@US@@@@SAXAEAH@Z"(ptr %a0) {
L0:
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100000
  store i32 %t2, ptr %t0, align 4
  ret void
}

define linkonce_odr dso_local i64 @"??$make@US@@@info@@SA?AU0@XZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr @"?format@?$cls@US@@@@SAXAEAH@Z", ptr %m0, align 8
  %t0 = load i64, ptr %m0, align 8
  ret i64 %t0
}

$"??$make@US@@@info@@SA?AU0@XZ" = comdat any

define linkonce_odr dso_local i64 @"??$make@UV@@@info@@SA?AU0@XZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr @"?format@?$cls@UV@@@@SAXAEAH@Z", ptr %m0, align 8
  %t0 = load i64, ptr %m0, align 8
  ret i64 %t0
}

$"??$make@UV@@@info@@SA?AU0@XZ" = comdat any

define linkonce_odr dso_local void @"?format@?$cls@UV@@@@SAXAEAH@Z"(ptr %a0) comdat {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  ret void
}

$"?format@?$cls@UV@@@@SAXAEAH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

