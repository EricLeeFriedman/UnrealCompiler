target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??$pick@UQuiet@@@@YAHUQuiet@@@Z"(i32 %t0)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 4, ptr %m1, align 4
  %t2 = load i32, ptr %m1, align 4
  %t3 = call i32 @"??$pick@ULoud@@@@YAHULoud@@@Z"(i32 %t2)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 6, ptr %m2, align 4
  %t6 = load i32, ptr %m2, align 4
  %t7 = call i64 @"??$sum@HUQuiet@@@@YA_JHUQuiet@@@Z"(i32 5, i32 %t6)
  %t8 = trunc i64 %t7 to i32
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t5, %t9
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 7, ptr %m3, align 4
  %t11 = load i32, ptr %m3, align 4
  %t12 = call i32 @"??$pick@U?$Chosen@$00$0A@@@@@YAHU?$Chosen@$00$0A@@@@Z"(i32 %t11)
  %t13 = mul nsw i32 %t12, 10000
  %t14 = add nsw i32 %t10, %t13
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 4, i1 false)
  store i32 8, ptr %m4, align 4
  %t15 = load i32, ptr %m4, align 4
  %t16 = call i32 @"??$pick@U?$Chosen@$0A@$0A@@@@@YAHU?$Chosen@$0A@$0A@@@@Z"(i32 %t15)
  %t17 = mul nsw i32 %t16, 100000
  %t18 = add nsw i32 %t14, %t17
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 4, i1 false)
  store i32 9, ptr %m5, align 4
  %t19 = load i32, ptr %m5, align 4
  %t20 = call i64 @"??$sum@U?$Chosen@$00$0A@@@@@YA_JU?$Chosen@$00$0A@@@@Z"(i32 %t19)
  %t21 = trunc i64 %t20 to i32
  %t22 = mul nsw i32 %t21, 1000000
  %t23 = add nsw i32 %t18, %t22
  ret i32 %t23
}

define linkonce_odr dso_local i32 @"??$pick@UQuiet@@@@YAHUQuiet@@@Z"(i32 %a0) comdat {
L0:
  %v27 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v27, align 4
  ret i32 1
}

$"??$pick@UQuiet@@@@YAHUQuiet@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@ULoud@@@@YAHULoud@@@Z"(i32 %a0) comdat {
L0:
  %v31 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v31, align 4
  ret i32 2
}

$"??$pick@ULoud@@@@YAHULoud@@@Z" = comdat any

define linkonce_odr dso_local i64 @"??$sum@HUQuiet@@@@YA_JHUQuiet@@@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v40 = alloca i32, align 4
  %v41 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v40, align 4
  store i32 %a1, ptr %v41, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = add nsw i64 0, %t1
  %t3 = call i32 @"??BQuiet@@QEBAHXZ"(ptr %v41)
  %t4 = sext i32 %t3 to i64
  %t5 = add nsw i64 %t2, %t4
  ret i64 %t5
}

$"??$sum@HUQuiet@@@@YA_JHUQuiet@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@U?$Chosen@$00$0A@@@@@YAHU?$Chosen@$00$0A@@@@Z"(i32 %a0) comdat {
L0:
  %v27 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v27, align 4
  ret i32 1
}

$"??$pick@U?$Chosen@$00$0A@@@@@YAHU?$Chosen@$00$0A@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@U?$Chosen@$0A@$0A@@@@@YAHU?$Chosen@$0A@$0A@@@@Z"(i32 %a0) comdat {
L0:
  %v31 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v31, align 4
  ret i32 2
}

$"??$pick@U?$Chosen@$0A@$0A@@@@@YAHU?$Chosen@$0A@$0A@@@@Z" = comdat any

define linkonce_odr dso_local i64 @"??$sum@U?$Chosen@$00$0A@@@@@YA_JU?$Chosen@$00$0A@@@@Z"(i32 %a0) comdat {
L0:
  %v40 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v40, align 4
  %t0 = call i32 @"??B?$Chosen@$00$0A@@@QEBAHXZ"(ptr %v40)
  %t1 = sext i32 %t0 to i64
  %t2 = add nsw i64 0, %t1
  ret i64 %t2
}

$"??$sum@U?$Chosen@$00$0A@@@@@YA_JU?$Chosen@$00$0A@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BQuiet@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BQuiet@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??B?$Chosen@$00$0A@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??B?$Chosen@$00$0A@@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

