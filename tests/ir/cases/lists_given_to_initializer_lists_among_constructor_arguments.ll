target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??0Def@@QEAA@UFName@@UFString@@V?$initializer_list@UInfo@Def@@@std@@_N@Z"(ptr %this, i32 %a0, i64 %a1, ptr %a2, i1 zeroext %a3) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v63 = alloca [4 x i8], align 4
  %v64 = alloca [8 x i8], align 8
  %v65 = alloca ptr, align 8
  %v66 = alloca i8, align 1
  %v68 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v63, align 4
  store i64 %a1, ptr %v64, align 8
  store ptr %a2, ptr %v65, align 8
  %t0 = zext i1 %a3 to i8
  store i8 %t0, ptr %v66, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t2, ptr align 4 %v63, i64 4, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t3, ptr align 8 %v64, i64 8, i1 false)
  %t4 = getelementptr inbounds i8, ptr %t2, i64 16
  store i32 0, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 20
  %t6 = load i8, ptr %v66, align 1
  %t7 = trunc i8 %t6 to i1
  %t8 = zext i1 %t7 to i8
  store i8 %t8, ptr %t5, align 1
  %t9 = load ptr, ptr %v65, align 8
  %t10 = call ptr @"?begin@?$initializer_list@UInfo@Def@@@std@@QEBAPEBUInfo@Def@@XZ"(ptr %t9)
  store ptr %t10, ptr %m0, align 8
  %t11 = call ptr @"?end@?$initializer_list@UInfo@Def@@@std@@QEBAPEBUInfo@Def@@XZ"(ptr %t9)
  store ptr %t11, ptr %m1, align 8
  br label %L1
L1:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = load ptr, ptr %m1, align 8
  %t14 = icmp ne ptr %t12, %t13
  br i1 %t14, label %L2, label %L4
L2:
  %t15 = load ptr, ptr %m0, align 8
  store ptr %t15, ptr %v68, align 8
  %t16 = load ptr, ptr %v68, align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = load ptr, ptr %this.addr, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 16
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t20, %t17
  store i32 %t21, ptr %t19, align 4
  br label %L3
L3:
  %t22 = load ptr, ptr %m0, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 16
  store ptr %t23, ptr %m0, align 8
  br label %L1
L4:
  %t24 = load ptr, ptr %this.addr, align 8
  ret ptr %t24
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [24 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [24 x i8], align 8
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [8 x i8], align 8
  %m11 = alloca [16 x i8], align 8
  %m12 = alloca [32 x i8], align 8
  %v77 = alloca [4 x i8], align 4
  %v78 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 4, i1 false)
  store i32 0, ptr %v77, align 4
  %t0 = call ptr @"??0FName@@QEAA@H@Z"(ptr %v78, i32 3)
  %t1 = call ptr @"??0FName@@QEAA@PEBD@Z"(ptr %m1, ptr @.str.0)
  %t2 = load i32, ptr %m1, align 4
  %t3 = call ptr @"??0FString@@QEAA@PEBD@Z"(ptr %m2, ptr @.str.1)
  %t4 = load i64, ptr %m2, align 8
  %t5 = call ptr @"??0Def@@QEAA@UFName@@UFString@@_N@Z"(ptr %m0, i32 %t2, i64 %t4, i1 zeroext false)
  call void @"?Add@Arr@@QEAAX$$QEAUDef@@@Z"(ptr %v77, ptr %m0)
  %t6 = call ptr @"??0FName@@QEAA@PEBD@Z"(ptr %m4, ptr @.str.2)
  %t7 = load i32, ptr %m4, align 4
  %t8 = call ptr @"??0FString@@QEAA@PEBD@Z"(ptr %m5, ptr @.str.3)
  %t9 = load i64, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m6, ptr align 4 %v78, i64 4, i1 false)
  %t10 = load i32, ptr %m6, align 4
  %t11 = call ptr @"??0FString@@QEAA@PEBD@Z"(ptr %m7, ptr @.str.4)
  %t12 = load i64, ptr %m7, align 8
  %t13 = call ptr @"??0Def@@QEAA@UFName@@UFString@@01_N@Z"(ptr %m3, i32 %t7, i64 %t9, i32 %t10, i64 %t12, i1 zeroext false)
  call void @"?Add@Arr@@QEAAX$$QEAUDef@@@Z"(ptr %v77, ptr %m3)
  %t14 = call ptr @"??0FName@@QEAA@PEBD@Z"(ptr %m9, ptr @.str.5)
  %t15 = load i32, ptr %m9, align 4
  %t16 = call ptr @"??0FString@@QEAA@PEBD@Z"(ptr %m10, ptr @.str.6)
  %t17 = load i64, ptr %m10, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m12, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m12, ptr align 4 %v78, i64 4, i1 false)
  %t18 = getelementptr inbounds i8, ptr %m12, i64 8
  %t19 = call ptr @"??0FString@@QEAA@PEBD@Z"(ptr %t18, ptr @.str.7)
  %t20 = getelementptr inbounds i8, ptr %m12, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t20, i8 0, i64 16, i1 false)
  %t21 = call ptr @"??0FName@@QEAA@H@Z"(ptr %t20, i32 5)
  %t22 = getelementptr inbounds i8, ptr %t20, i64 8
  %t23 = call ptr @"??0FString@@QEAA@PEBD@Z"(ptr %t22, ptr @.str.8)
  store ptr %m12, ptr %m11, align 8
  %t24 = getelementptr inbounds i8, ptr %m11, i64 8
  %t25 = getelementptr inbounds i8, ptr %m12, i64 32
  store ptr %t25, ptr %t24, align 8
  %t26 = call ptr @"??0Def@@QEAA@UFName@@UFString@@V?$initializer_list@UInfo@Def@@@std@@_N@Z"(ptr %m8, i32 %t15, i64 %t17, ptr %m11, i1 zeroext false)
  call void @"?Add@Arr@@QEAAX$$QEAUDef@@@Z"(ptr %v77, ptr %m8)
  %t27 = load i32, ptr %v77, align 4
  ret i32 %t27
}

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UInfo@Def@@@std@@QEBAPEBUInfo@Def@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UInfo@Def@@@std@@QEBAPEBUInfo@Def@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@UInfo@Def@@@std@@QEBAPEBUInfo@Def@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@UInfo@Def@@@std@@QEBAPEBUInfo@Def@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0FName@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v28, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0FName@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FName@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v30, align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0FName@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FString@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v35, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0FString@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Def@@QEAA@UFName@@UFString@@_N@Z"(ptr %this, i32 %a0, i64 %a1, i1 zeroext %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca [8 x i8], align 8
  %v42 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  store i64 %a1, ptr %v41, align 8
  %t0 = zext i1 %a2 to i8
  store i8 %t0, ptr %v42, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t2, ptr align 4 %v40, i64 4, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t3, ptr align 8 %v41, i64 8, i1 false)
  %t4 = getelementptr inbounds i8, ptr %t2, i64 16
  store i32 0, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 20
  %t6 = load i8, ptr %v42, align 1
  %t7 = trunc i8 %t6 to i1
  %t8 = zext i1 %t7 to i8
  store i8 %t8, ptr %t5, align 1
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Def@@QEAA@UFName@@UFString@@_N@Z" = comdat any

define linkonce_odr dso_local void @"?Add@Arr@@QEAAX$$QEAUDef@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = load ptr, ptr %v72, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v72, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 20
  %t5 = load i8, ptr %t4, align 1
  %t6 = trunc i8 %t5 to i1
  br i1 %t6, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t7 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t8 = add nsw i32 %t2, %t7
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t10, %t8
  store i32 %t11, ptr %t9, align 4
  ret void
}

$"?Add@Arr@@QEAAX$$QEAUDef@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Def@@QEAA@UFName@@UFString@@01_N@Z"(ptr %this, i32 %a0, i64 %a1, i32 %a2, i64 %a3, i1 zeroext %a4) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca [4 x i8], align 4
  %v45 = alloca [8 x i8], align 8
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca [8 x i8], align 8
  %v48 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  store i64 %a1, ptr %v45, align 8
  store i32 %a2, ptr %v46, align 4
  store i64 %a3, ptr %v47, align 8
  %t0 = zext i1 %a4 to i8
  store i8 %t0, ptr %v48, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t2, ptr align 4 %v44, i64 4, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t3, ptr align 8 %v45, i64 8, i1 false)
  %t4 = getelementptr inbounds i8, ptr %t2, i64 16
  store i32 1, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 20
  %t6 = load i8, ptr %v48, align 1
  %t7 = trunc i8 %t6 to i1
  %t8 = zext i1 %t7 to i8
  store i8 %t8, ptr %t5, align 1
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Def@@QEAA@UFName@@UFString@@01_N@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"N\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"R\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"P\00", align 1

@.str.3 = private unnamed_addr constant [2 x i8] c"R\00", align 1

@.str.4 = private unnamed_addr constant [2 x i8] c"C\00", align 1

@.str.5 = private unnamed_addr constant [3 x i8] c"UV\00", align 1

@.str.6 = private unnamed_addr constant [2 x i8] c"R\00", align 1

@.str.7 = private unnamed_addr constant [2 x i8] c"C\00", align 1

@.str.8 = private unnamed_addr constant [2 x i8] c"D\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

