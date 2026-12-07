target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v68 = alloca [4 x i8], align 4
  %v70 = alloca [4 x i8], align 4
  %v74 = alloca [4 x i8], align 4
  %v78 = alloca [4 x i8], align 4
  %v79 = alloca [8 x i8], align 8
  %v80 = alloca [4 x i8], align 4
  %v81 = alloca i8, align 1
  store i32 0, ptr %v68, align 4
  store i32 0, ptr %v70, align 4
  store i32 0, ptr %v74, align 4
  store i32 0, ptr %v78, align 4
  %t0 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %v79, ptr @.str.0)
  call void @llvm.memset.p0.i64(ptr align 4 %v80, i8 0, i64 4, i1 false)
  store i32 5, ptr %v80, align 4
  %t1 = zext i1 false to i8
  store i8 %t1, ptr %v81, align 1
  call void @"?Broadcast@?$Multi@$$A6AXAEBUStr@@@ZUPol@@@@QEBAXAEBUStr@@@Z"(ptr %v68, ptr %v79)
  call void @"?Broadcast@?$Multi@$$A6AXAEBUActivity@@@ZUPol@@@@QEBAXAEBUActivity@@@Z"(ptr %v70, ptr %v80)
  call void @"?Broadcast@?$Multi@$$A6AXINAEBUActivity@@@ZUPol@@@@QEBAXINAEBUActivity@@@Z"(ptr %v74, i32 2, double 0x4008000000000000, ptr %v80)
  call void @"?Broadcast@?$Multi@$$A6AXAEBUStr@@HAEA_N@ZUPol@@@@QEBAXAEBUStr@@HAEA_N@Z"(ptr %v78, ptr %v79, i32 4, ptr %v81)
  %t2 = load i32, ptr %v68, align 4
  %t3 = load i32, ptr %v70, align 4
  %t4 = mul nsw i32 %t3, 1000
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr %v74, align 4
  %t7 = mul nsw i32 %t6, 10000
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr %v78, align 4
  %t10 = add nsw i32 %t8, %t9
  %t11 = load i8, ptr %v81, align 1
  %t12 = trunc i8 %t11 to i1
  br i1 %t12, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t13 = phi i32 [ 500000, %L1 ], [ 0, %L2 ]
  %t14 = add nsw i32 %t10, %t13
  call void @"??1Str@@QEAA@XZ"(ptr %v79)
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??0Str@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v14, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Str@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local void @"?Broadcast@?$Multi@$$A6AXAEBUStr@@@ZUPol@@@@QEBAXAEBUStr@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v83, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v83, align 8
  call void @"??$Broadcast@HAEBUStr@@@Base@@QEBAXAEBUStr@@@Z"(ptr %t0, ptr %t1)
  ret void
}

$"?Broadcast@?$Multi@$$A6AXAEBUStr@@@ZUPol@@@@QEBAXAEBUStr@@@Z" = comdat any

define linkonce_odr dso_local void @"?Broadcast@?$Multi@$$A6AXAEBUActivity@@@ZUPol@@@@QEBAXAEBUActivity@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v83, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v83, align 8
  call void @"??$Broadcast@HAEBUActivity@@@Base@@QEBAXAEBUActivity@@@Z"(ptr %t0, ptr %t1)
  ret void
}

$"?Broadcast@?$Multi@$$A6AXAEBUActivity@@@ZUPol@@@@QEBAXAEBUActivity@@@Z" = comdat any

define linkonce_odr dso_local void @"?Broadcast@?$Multi@$$A6AXINAEBUActivity@@@ZUPol@@@@QEBAXINAEBUActivity@@@Z"(ptr %this, i32 %a0, double %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v83 = alloca i32, align 4
  %v84 = alloca double, align 8
  %v85 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v83, align 4
  store double %a1, ptr %v84, align 8
  store ptr %a2, ptr %v85, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v83, align 4
  %t2 = load double, ptr %v84, align 8
  %t3 = load ptr, ptr %v85, align 8
  call void @"??$Broadcast@HINAEBUActivity@@@Base@@QEBAXINAEBUActivity@@@Z"(ptr %t0, i32 %t1, double %t2, ptr %t3)
  ret void
}

$"?Broadcast@?$Multi@$$A6AXINAEBUActivity@@@ZUPol@@@@QEBAXINAEBUActivity@@@Z" = comdat any

define linkonce_odr dso_local void @"?Broadcast@?$Multi@$$A6AXAEBUStr@@HAEA_N@ZUPol@@@@QEBAXAEBUStr@@HAEA_N@Z"(ptr %this, ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  %v84 = alloca i32, align 4
  %v85 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v83, align 8
  store i32 %a1, ptr %v84, align 4
  store ptr %a2, ptr %v85, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v83, align 8
  %t2 = load i32, ptr %v84, align 4
  %t3 = load ptr, ptr %v85, align 8
  call void @"??$Broadcast@HAEBUStr@@HAEA_N@Base@@QEBAXAEBUStr@@HAEA_N@Z"(ptr %t0, ptr %t1, i32 %t2, ptr %t3)
  ret void
}

$"?Broadcast@?$Multi@$$A6AXAEBUStr@@HAEA_N@ZUPol@@@@QEBAXAEBUStr@@HAEA_N@Z" = comdat any

define linkonce_odr dso_local void @"??1Str@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Str@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$Broadcast@HAEBUStr@@@Base@@QEBAXAEBUStr@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = call i32 @"??$Sum@$$CBUStr@@@Base@@SAHAEBUStr@@@Z"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

$"??$Broadcast@HAEBUStr@@@Base@@QEBAXAEBUStr@@@Z" = comdat any

define linkonce_odr dso_local void @"??$Broadcast@HAEBUActivity@@@Base@@QEBAXAEBUActivity@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = call i32 @"??$Sum@$$CBUActivity@@@Base@@SAHAEBUActivity@@@Z"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

$"??$Broadcast@HAEBUActivity@@@Base@@QEBAXAEBUActivity@@@Z" = comdat any

define linkonce_odr dso_local void @"??$Broadcast@HINAEBUActivity@@@Base@@QEBAXINAEBUActivity@@@Z"(ptr %this, i32 %a0, double %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v83 = alloca i32, align 4
  %v84 = alloca double, align 8
  %v85 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v83, align 4
  store double %a1, ptr %v84, align 8
  store ptr %a2, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
  %t1 = call i32 @"??$Sum@IN$$CBUActivity@@@Base@@SAHAEAIAEANAEBUActivity@@@Z"(ptr %v83, ptr %v84, ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

$"??$Broadcast@HINAEBUActivity@@@Base@@QEBAXINAEBUActivity@@@Z" = comdat any

define linkonce_odr dso_local void @"??$Broadcast@HAEBUStr@@HAEA_N@Base@@QEBAXAEBUStr@@HAEA_N@Z"(ptr %this, ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  %v84 = alloca i32, align 4
  %v85 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v83, align 8
  store i32 %a1, ptr %v84, align 4
  store ptr %a2, ptr %v85, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load ptr, ptr %v85, align 8
  %t2 = call i32 @"??$Sum@$$CBUStr@@H_N@Base@@SAHAEBUStr@@AEAHAEA_N@Z"(ptr %t0, ptr %v84, ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret void
}

$"??$Broadcast@HAEBUStr@@HAEA_N@Base@@QEBAXAEBUStr@@HAEA_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Sum@$$CBUStr@@@Base@@SAHAEBUStr@@@Z"(ptr %a0) comdat {
L0:
  %v83 = alloca ptr, align 8
  %v46 = alloca i32, align 4
  store ptr %a0, ptr %v83, align 8
  store i32 0, ptr %v46, align 4
  %t0 = load ptr, ptr %v83, align 8
  %t1 = call i32 @"?One@Base@@SAHAEBUStr@@@Z"(ptr %t0)
  %t2 = load i32, ptr %v46, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v46, align 4
  %t4 = load i32, ptr %v46, align 4
  ret i32 %t4
}

$"??$Sum@$$CBUStr@@@Base@@SAHAEBUStr@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Sum@$$CBUActivity@@@Base@@SAHAEBUActivity@@@Z"(ptr %a0) comdat {
L0:
  %v83 = alloca ptr, align 8
  %v46 = alloca i32, align 4
  store ptr %a0, ptr %v83, align 8
  store i32 0, ptr %v46, align 4
  %t0 = load ptr, ptr %v83, align 8
  %t1 = call i32 @"?One@Base@@SAHAEBUActivity@@@Z"(ptr %t0)
  %t2 = load i32, ptr %v46, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v46, align 4
  %t4 = load i32, ptr %v46, align 4
  ret i32 %t4
}

$"??$Sum@$$CBUActivity@@@Base@@SAHAEBUActivity@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Sum@IN$$CBUActivity@@@Base@@SAHAEAIAEANAEBUActivity@@@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v83 = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  %v46 = alloca i32, align 4
  store ptr %a0, ptr %v83, align 8
  store ptr %a1, ptr %v84, align 8
  store ptr %a2, ptr %v85, align 8
  store i32 0, ptr %v46, align 4
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"?One@Base@@SAHI@Z"(i32 %t1)
  %t3 = load i32, ptr %v46, align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr %v46, align 4
  %t5 = load ptr, ptr %v84, align 8
  %t6 = load double, ptr %t5, align 8
  %t7 = call i32 @"?One@Base@@SAHN@Z"(double %t6)
  %t8 = load i32, ptr %v46, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v46, align 4
  %t10 = load ptr, ptr %v85, align 8
  %t11 = call i32 @"?One@Base@@SAHAEBUActivity@@@Z"(ptr %t10)
  %t12 = load i32, ptr %v46, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v46, align 4
  %t14 = load i32, ptr %v46, align 4
  ret i32 %t14
}

$"??$Sum@IN$$CBUActivity@@@Base@@SAHAEAIAEANAEBUActivity@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Sum@$$CBUStr@@H_N@Base@@SAHAEBUStr@@AEAHAEA_N@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v83 = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  %v46 = alloca i32, align 4
  store ptr %a0, ptr %v83, align 8
  store ptr %a1, ptr %v84, align 8
  store ptr %a2, ptr %v85, align 8
  store i32 0, ptr %v46, align 4
  %t0 = load ptr, ptr %v83, align 8
  %t1 = call i32 @"?One@Base@@SAHAEBUStr@@@Z"(ptr %t0)
  %t2 = load i32, ptr %v46, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v46, align 4
  %t4 = load ptr, ptr %v84, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = call i32 @"?One@Base@@SAHH@Z"(i32 %t5)
  %t7 = load i32, ptr %v46, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v46, align 4
  %t9 = load ptr, ptr %v85, align 8
  %t10 = call i32 @"?One@Base@@SAHAEA_N@Z"(ptr %t9)
  %t11 = load i32, ptr %v46, align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr %v46, align 4
  %t13 = load i32, ptr %v46, align 4
  ret i32 %t13
}

$"??$Sum@$$CBUStr@@H_N@Base@@SAHAEBUStr@@AEAHAEA_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?One@Base@@SAHAEBUStr@@@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = sext i32 0 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  ret i32 %t5
}

$"?One@Base@@SAHAEBUStr@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?One@Base@@SAHAEBUActivity@@@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?One@Base@@SAHAEBUActivity@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?One@Base@@SAHI@Z"(i32 %a0) comdat {
L0:
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"?One@Base@@SAHI@Z" = comdat any

define linkonce_odr dso_local i32 @"?One@Base@@SAHN@Z"(double %a0) comdat {
L0:
  %v36 = alloca double, align 8
  store double %a0, ptr %v36, align 8
  %t0 = load double, ptr %v36, align 8
  %t1 = fptosi double %t0 to i32
  ret i32 %t1
}

$"?One@Base@@SAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"?One@Base@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  ret i32 %t0
}

$"?One@Base@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?One@Base@@SAHAEA_N@Z"(ptr %a0) comdat {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = zext i1 true to i8
  store i8 %t1, ptr %t0, align 1
  ret i32 1
}

$"?One@Base@@SAHAEA_N@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

