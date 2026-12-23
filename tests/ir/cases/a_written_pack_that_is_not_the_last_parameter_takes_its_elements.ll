target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 4, i1 false)
  store i32 7, ptr %v32, align 4
  store ptr @"??$sized@HD@@YAHPEBD0H@Z", ptr %v33, align 8
  store ptr @"??$sized@HD@@YAHPEBD0H@Z", ptr %v38, align 8
  %t0 = load ptr, ptr %v33, align 8
  store ptr %t0, ptr %v39, align 8
  %t1 = call i32 @"??$metric@HPEBD@@YAHPEBD0AEBUBase@@@Z"(ptr @.str.0, ptr @.str.1, ptr %v32)
  %t2 = call i32 @"??$metric@H$$V@@YAHPEBDAEBUBase@@@Z"(ptr @.str.2, ptr %v32)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"??$metric@HHJ@@YAHPEBD00AEBUBase@@@Z"(ptr @.str.3, ptr @.str.4, ptr @.str.5, ptr %v32)
  %t5 = add nsw i32 %t3, %t4
  %t6 = call i32 @"??$sized@HH@@YAHPEBD0H@Z"(ptr @.str.6, ptr @.str.7, i32 5)
  %t7 = add nsw i32 %t5, %t6
  %t8 = call i32 @"??$sized@$$V@@YAHH@Z"(i32 3)
  %t9 = add nsw i32 %t7, %t8
  %t10 = load ptr, ptr %v33, align 8
  %t11 = call i32 %t10(ptr @.str.8, ptr @.str.9, i32 1)
  %t12 = add nsw i32 %t9, %t11
  %t13 = load ptr, ptr %v38, align 8
  %t14 = call i32 %t13(ptr @.str.10, ptr @.str.11, i32 2)
  %t15 = add nsw i32 %t12, %t14
  %t16 = load ptr, ptr %v39, align 8
  %t17 = call i32 %t16(ptr @.str.12, ptr @.str.13, i32 3)
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

define linkonce_odr dso_local i32 @"??$sized@HD@@YAHPEBD0H@Z"(ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %a0, ptr %v41, align 8
  store ptr %a1, ptr %v42, align 8
  store i32 %a2, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = trunc i64 2 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$sized@HD@@YAHPEBD0H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$metric@HPEBD@@YAHPEBD0AEBUBase@@@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  store ptr %a1, ptr %v41, align 8
  store ptr %a2, ptr %v23, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = trunc i64 1 to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = sext i8 %t3 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = load ptr, ptr %v23, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

$"??$metric@HPEBD@@YAHPEBD0AEBUBase@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$metric@H$$V@@YAHPEBDAEBUBase@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  store ptr %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = trunc i64 0 to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = sext i8 %t3 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = load ptr, ptr %v23, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

$"??$metric@H$$V@@YAHPEBDAEBUBase@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$metric@HHJ@@YAHPEBD00AEBUBase@@@Z"(ptr %a0, ptr %a1, ptr %a2, ptr %a3) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  store ptr %a1, ptr %v41, align 8
  store ptr %a2, ptr %v42, align 8
  store ptr %a3, ptr %v23, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = trunc i64 2 to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = sext i8 %t3 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = load ptr, ptr %v23, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

$"??$metric@HHJ@@YAHPEBD00AEBUBase@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sized@HH@@YAHPEBD0H@Z"(ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %a0, ptr %v41, align 8
  store ptr %a1, ptr %v42, align 8
  store i32 %a2, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = trunc i64 2 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$sized@HH@@YAHPEBD0H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sized@$$V@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = trunc i64 0 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$sized@$$V@@YAHH@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"b\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"c\00", align 1

@.str.3 = private unnamed_addr constant [2 x i8] c"d\00", align 1

@.str.4 = private unnamed_addr constant [2 x i8] c"e\00", align 1

@.str.5 = private unnamed_addr constant [2 x i8] c"f\00", align 1

@.str.6 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.7 = private unnamed_addr constant [2 x i8] c"y\00", align 1

@.str.8 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.9 = private unnamed_addr constant [2 x i8] c"b\00", align 1

@.str.10 = private unnamed_addr constant [2 x i8] c"c\00", align 1

@.str.11 = private unnamed_addr constant [2 x i8] c"d\00", align 1

@.str.12 = private unnamed_addr constant [2 x i8] c"e\00", align 1

@.str.13 = private unnamed_addr constant [2 x i8] c"f\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

