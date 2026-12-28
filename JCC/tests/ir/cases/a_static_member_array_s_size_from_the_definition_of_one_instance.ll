target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?i@?$S@H@@2PAHA" = comdat any

@"?i@?$S@H@@2PAHA" = weak_odr dso_local global [8 x i8] c"\01\00\00\00\02\00\00\00", comdat, align 4

$"?j@?$S@J@@2PAHA" = comdat any

@"?j@?$S@J@@2PAHA" = weak_odr dso_local global [4 x i8] c"\05\00\00\00", comdat, align 4

$"?names@?$S@H@@2PAPEBDA" = comdat any

@"?names@?$S@H@@2PAPEBDA" = weak_odr dso_local global <{ ptr, ptr, ptr }> <{ ptr @.str.0, ptr @.str.1, ptr @.str.2 }>, comdat, align 16

$"?a@?$R@H@@2PAHA" = comdat any

@"?a@?$R@H@@2PAHA" = weak_odr dso_local global [8 x i8] c"\00\00\00\00\00\00\00\00", comdat, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %t0 = call i32 @"?sum@?$S@H@@QEAAHXZ"(ptr %m0)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?sum@?$S@D@@QEAAHXZ"(ptr %m1)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"??$count@H@?$S@J@@QEAAHXZ"(ptr %m2)
  %t5 = mul nsw i32 %t4, 7
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$count@H@?$S@D@@QEAAHXZ"(ptr %m3)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"?count@?$R@H@@QEAAHXZ"(ptr %m4)
  %t10 = mul nsw i32 %t9, 13
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"?count@?$R@D@@QEAAHXZ"(ptr %m5)
  %t13 = mul nsw i32 %t12, 31
  %t14 = add nsw i32 %t11, %t13
  %t15 = sext i32 %t14 to i64
  %t16 = add i64 %t15, 8
  %t17 = trunc i64 %t16 to i32
  ret i32 %t17
}

define linkonce_odr dso_local i32 @"?sum@?$S@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v22, align 4
  store ptr @"?i@?$S@H@@2PAHA", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr @"?i@?$S@H@@2PAHA", i64 8
  store ptr %t0, ptr %m1, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %m0, align 8
  %t2 = load ptr, ptr %m1, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %v23, align 4
  %t6 = load i32, ptr %v22, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load i32, ptr %v23, align 4
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v22, align 4
  br label %L3
L3:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  store ptr %t11, ptr %m0, align 8
  br label %L1
L4:
  %t12 = load i32, ptr %v22, align 4
  %t13 = udiv i64 24, 8
  %t14 = sext i32 1000 to i64
  %t15 = mul i64 %t13, %t14
  %t16 = sext i32 %t12 to i64
  %t17 = add i64 %t16, %t15
  %t18 = trunc i64 %t17 to i32
  ret i32 %t18
}

$"?sum@?$S@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?sum@?$S@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v22, align 4
  store ptr @"?i@?$S@D@@2PAHA", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr @"?i@?$S@D@@2PAHA", i64 4
  store ptr %t0, ptr %m1, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %m0, align 8
  %t2 = load ptr, ptr %m1, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %v23, align 4
  %t6 = load i32, ptr %v22, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load i32, ptr %v23, align 4
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v22, align 4
  br label %L3
L3:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  store ptr %t11, ptr %m0, align 8
  br label %L1
L4:
  %t12 = load i32, ptr %v22, align 4
  %t13 = udiv i64 8, 8
  %t14 = sext i32 1000 to i64
  %t15 = mul i64 %t13, %t14
  %t16 = sext i32 %t12 to i64
  %t17 = add i64 %t16, %t15
  %t18 = trunc i64 %t17 to i32
  ret i32 %t18
}

$"?sum@?$S@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$count@H@?$S@J@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = udiv i64 4, 4
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

$"??$count@H@?$S@J@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$count@H@?$S@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = udiv i64 12, 4
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

$"??$count@H@?$S@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?count@?$R@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = udiv i64 8, 4
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

$"?count@?$R@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?count@?$R@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = udiv i64 4, 4
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

$"?count@?$R@D@@QEAAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"y\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"z\00", align 1

$"?i@?$S@D@@2PAHA" = comdat any

@"?i@?$S@D@@2PAHA" = linkonce_odr dso_local global [4 x i8] c"\01\00\00\00", comdat, align 4

