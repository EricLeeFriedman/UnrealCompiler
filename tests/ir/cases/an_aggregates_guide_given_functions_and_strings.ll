target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?five@@YAHXZ"() {
L0:
  ret i32 5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v64 = alloca [16 x i8], align 8
  %v65 = alloca [16 x i8], align 8
  %v66 = alloca [16 x i8], align 8
  %v67 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v64, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v64, i8 0, i64 16, i1 false)
  store ptr @"?five@@YAHXZ", ptr %v64, align 8
  %t0 = getelementptr inbounds i8, ptr %v64, i64 8
  store ptr @"?five@@YAHXZ", ptr %t0, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v65, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v65, i8 0, i64 16, i1 false)
  store ptr @.str.0, ptr %v65, align 8
  %t1 = getelementptr inbounds i8, ptr %v65, i64 8
  store ptr @.str.1, ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v66, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v66, i8 0, i64 16, i1 false)
  %t2 = sext i32 1 to i64
  store i64 %t2, ptr %v66, align 8
  %t3 = getelementptr inbounds i8, ptr %v66, i64 8
  %t4 = sext i32 2 to i64
  store i64 %t4, ptr %t3, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v67, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v67, i8 0, i64 12, i1 false)
  store i32 1, ptr %v67, align 4
  %t5 = getelementptr inbounds i8, ptr %v67, i64 4
  store i32 2, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v67, i64 8
  store i32 3, ptr %t6, align 4
  %t7 = call i32 @"??$test@D@@YAHXZ"()
  %t8 = call i32 @"??$test@H@@YAHXZ"()
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t7, %t9
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 8
  %t13 = getelementptr inbounds i8, ptr %v64, i64 %t12
  %t14 = load ptr, ptr %t13, align 8
  %t15 = call i32 %t14()
  %t16 = add nsw i32 %t10, %t15
  %t17 = sext i32 1 to i64
  %t18 = mul i64 %t17, 8
  %t19 = getelementptr inbounds i8, ptr %v65, i64 %t18
  %t20 = load ptr, ptr %t19, align 8
  %t21 = sext i32 1 to i64
  %t22 = getelementptr inbounds i8, ptr %t20, i64 %t21
  %t23 = load i8, ptr %t22, align 1
  %t24 = sext i8 %t23 to i32
  %t25 = mul nsw i32 %t24, 1000000
  %t26 = add nsw i32 %t16, %t25
  %t27 = trunc i64 16 to i32
  %t28 = add nsw i32 %t26, %t27
  %t29 = trunc i64 12 to i32
  %t30 = add nsw i32 %t28, %t29
  %t31 = trunc i64 16 to i32
  %t32 = add nsw i32 %t30, %t31
  ret i32 %t32
}

define linkonce_odr dso_local i32 @"??$test@D@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v59 = alloca [24 x i8], align 8
  %v60 = alloca i32, align 4
  %v61 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v59, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v59, i8 0, i64 24, i1 false)
  store ptr @"??$call@DUFirst@@@@YAHXZ", ptr %v59, align 8
  %t0 = getelementptr inbounds i8, ptr %v59, i64 8
  store ptr @"??$call@DUSecond@@@@YAHXZ", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v59, i64 16
  store ptr @"??$other@D@@YAHXZ", ptr %t1, align 8
  store i32 0, ptr %v60, align 4
  store ptr %v59, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %v59, i64 24
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load ptr, ptr %t6, align 8
  store ptr %t7, ptr %v61, align 8
  %t8 = load ptr, ptr %v61, align 8
  %t9 = call i32 %t8()
  %t10 = load i32, ptr %v60, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v60, align 4
  br label %L3
L3:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  store ptr %t13, ptr %m0, align 8
  br label %L1
L4:
  %t14 = load i32, ptr %v60, align 4
  ret i32 %t14
}

$"??$test@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$test@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v59 = alloca [24 x i8], align 8
  %v60 = alloca i32, align 4
  %v61 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v59, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v59, i8 0, i64 24, i1 false)
  store ptr @"??$call@HUFirst@@@@YAHXZ", ptr %v59, align 8
  %t0 = getelementptr inbounds i8, ptr %v59, i64 8
  store ptr @"??$call@HUSecond@@@@YAHXZ", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v59, i64 16
  store ptr @"??$other@H@@YAHXZ", ptr %t1, align 8
  store i32 0, ptr %v60, align 4
  store ptr %v59, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %v59, i64 24
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load ptr, ptr %t6, align 8
  store ptr %t7, ptr %v61, align 8
  %t8 = load ptr, ptr %v61, align 8
  %t9 = call i32 %t8()
  %t10 = load i32, ptr %v60, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v60, align 4
  br label %L3
L3:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  store ptr %t13, ptr %m0, align 8
  br label %L1
L4:
  %t14 = load i32, ptr %v60, align 4
  ret i32 %t14
}

$"??$test@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@DUFirst@@@@YAHXZ"() comdat {
L0:
  %v52 = alloca [1 x i8], align 1
  %t0 = call i32 @"??R?$First@D@@QEAAHXZ"(ptr %v52)
  ret i32 %t0
}

$"??$call@DUFirst@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@DUSecond@@@@YAHXZ"() comdat {
L0:
  %v52 = alloca [1 x i8], align 1
  %t0 = call i32 @"??R?$Second@D@@QEAAHXZ"(ptr %v52)
  ret i32 %t0
}

$"??$call@DUSecond@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$other@D@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 100 to i64
  %t1 = mul i64 %t0, 1
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$other@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@HUFirst@@@@YAHXZ"() comdat {
L0:
  %v52 = alloca [1 x i8], align 1
  %t0 = call i32 @"??R?$First@H@@QEAAHXZ"(ptr %v52)
  ret i32 %t0
}

$"??$call@HUFirst@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@HUSecond@@@@YAHXZ"() comdat {
L0:
  %v52 = alloca [1 x i8], align 1
  %t0 = call i32 @"??R?$Second@H@@QEAAHXZ"(ptr %v52)
  ret i32 %t0
}

$"??$call@HUSecond@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$other@H@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 100 to i64
  %t1 = mul i64 %t0, 4
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$other@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??R?$First@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??R?$First@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??R?$Second@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 %t0, 1
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??R?$Second@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??R?$First@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??R?$First@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??R?$Second@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 %t0, 4
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??R?$Second@H@@QEAAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"bc\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

