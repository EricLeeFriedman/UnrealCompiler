target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@strong_ordering@std@@2U12@B" = comdat any

@"?less@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [4 x i8] c"\FF\FF\FF\FF", comdat, align 4

$"?equal@strong_ordering@std@@2U12@B" = comdat any

@"?equal@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [4 x i8] c"\00\00\00\00", comdat, align 4

$"?greater@strong_ordering@std@@2U12@B" = comdat any

@"?greater@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [4 x i8] c"\01\00\00\00", comdat, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 0, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??$f@UA@@@@YAHUA@@@Z"(i32 %t0)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 0, ptr %m1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = load i64, ptr %m1, align 4
  %t4 = call i32 @"??$f@UC@@@@YAHUC@@@Z"(i64 %t3)
  %t5 = mul nsw i32 16, %t4
  %t6 = add nsw i32 %t1, %t5
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 0, ptr %m2, align 4
  %t7 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 0, ptr %t7, align 4
  %t8 = load i64, ptr %m2, align 4
  %t9 = call i32 @"??$f@UD@@@@YAHUD@@@Z"(i64 %t8)
  %t10 = mul nsw i32 256, %t9
  %t11 = add nsw i32 %t6, %t10
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 0, ptr %m3, align 4
  %t12 = load i32, ptr %m3, align 4
  %t13 = call i32 @"??$f@UE@@@@YAHUE@@@Z"(i32 %t12)
  %t14 = mul nsw i32 4096, %t13
  %t15 = add nsw i32 %t11, %t14
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 4, i1 false)
  store i32 0, ptr %m4, align 4
  %t16 = getelementptr inbounds i8, ptr %m4, i64 4
  %t17 = load i32, ptr %m4, align 4
  %t18 = call i32 @"??$f@UH@@@@YAHUH@@@Z"(i32 %t17)
  %t19 = mul nsw i32 65536, %t18
  %t20 = add nsw i32 %t15, %t19
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 4, i1 false)
  store i32 0, ptr %m5, align 4
  %t21 = getelementptr inbounds i8, ptr %m5, i64 4
  %t22 = load i32, ptr %m5, align 4
  %t23 = call i32 @"??$f@UI@@@@YAHUI@@@Z"(i32 %t22)
  %t24 = mul nsw i32 1048576, %t23
  %t25 = add nsw i32 %t20, %t24
  ret i32 %t25
}

define linkonce_odr dso_local i32 @"??$f@UA@@@@YAHUA@@@Z"(i32 %a0) comdat {
L0:
  %v58 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v58, align 4
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$f@UA@@@@YAHUA@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UC@@@@YAHUC@@@Z"(i64 %a0) comdat {
L0:
  %v58 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v58, align 4
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$f@UC@@@@YAHUC@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UD@@@@YAHUD@@@Z"(i64 %a0) comdat {
L0:
  %v58 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v58, align 4
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$f@UD@@@@YAHUD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UE@@@@YAHUE@@@Z"(i32 %a0) comdat {
L0:
  %v58 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v58, align 4
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$f@UE@@@@YAHUE@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UH@@@@YAHUH@@@Z"(i32 %a0) comdat {
L0:
  %v58 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v58, align 4
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$f@UH@@@@YAHUH@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UI@@@@YAHUI@@@Z"(i32 %a0) comdat {
L0:
  %v58 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v58, align 4
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$f@UI@@@@YAHUI@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

