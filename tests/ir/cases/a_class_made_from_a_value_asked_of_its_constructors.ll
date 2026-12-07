target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v63 = alloca [4 x i8], align 4
  %v64 = alloca i64, align 8
  %v65 = alloca [16 x i8], align 8
  %v66 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0Str@@QEAA@H@Z"(ptr %v63, i32 5)
  %t1 = sext i32 7 to i64
  store i64 %t1, ptr %v64, align 8
  %t2 = call ptr @"??$?0AEA_KAEAUStr@@$00@?$Pair2@_KUStr@@@@QEAA@AEA_KAEAUStr@@@Z"(ptr %v65, ptr %v64, ptr %v63)
  %t3 = call ptr @"??$?0AEA_KUStr@@$00@?$Pair2@_KUStr@@@@QEAA@AEA_K$$QEAUStr@@@Z"(ptr %v66, ptr %v64, ptr %v63)
  %t4 = call i32 @"?v@?$K@$00@@SAHXZ"()
  %t5 = call i32 @"?v@?$K@$00@@SAHXZ"()
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?v@?$K@$00@@SAHXZ"()
  %t9 = mul nsw i32 %t8, 9
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?v@?$K@$00@@SAHXZ"()
  %t12 = mul nsw i32 %t11, 27
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?v@?$K@$00@@SAHXZ"()
  %t15 = mul nsw i32 %t14, 81
  %t16 = add nsw i32 %t13, %t15
  %t17 = getelementptr inbounds i8, ptr %v65, i64 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 1000
  %t20 = add nsw i32 %t16, %t19
  %t21 = getelementptr inbounds i8, ptr %v66, i64 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = add nsw i32 %t20, %t23
  %t25 = call ptr @"?live@@YAAEAHXZ"()
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 100000
  %t28 = add nsw i32 %t24, %t27
  %t29 = getelementptr inbounds i8, ptr %v66, i64 8
  call void @"??1Str@@QEAA@XZ"(ptr %t29)
  %t30 = getelementptr inbounds i8, ptr %v65, i64 8
  call void @"??1Str@@QEAA@XZ"(ptr %t30)
  call void @"??1Str@@QEAA@XZ"(ptr %v63)
  ret i32 %t28
}

define linkonce_odr dso_local ptr @"??0Str@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v21, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = call ptr @"?live@@YAAEAHXZ"()
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Str@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEA_KAEAUStr@@$00@?$Pair2@_KUStr@@@@QEAA@AEA_KAEAUStr@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v58, align 8
  store ptr %a1, ptr %v59, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v58, align 8
  %t3 = load i64, ptr %t2, align 8
  store i64 %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v59, align 8
  %t6 = call ptr @"??0Str@@QEAA@AEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0AEA_KAEAUStr@@$00@?$Pair2@_KUStr@@@@QEAA@AEA_KAEAUStr@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEA_KUStr@@$00@?$Pair2@_KUStr@@@@QEAA@AEA_K$$QEAUStr@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v58, align 8
  store ptr %a1, ptr %v59, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v58, align 8
  %t3 = load i64, ptr %t2, align 8
  store i64 %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v59, align 8
  %t6 = call ptr @"??0Str@@QEAA@$$QEAU0@@Z"(ptr %t4, ptr %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0AEA_KUStr@@$00@?$Pair2@_KUStr@@@@QEAA@AEA_K$$QEAUStr@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?v@?$K@$00@@SAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"?v@?$K@$00@@SAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?live@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?n@?1??live@@YAAEAHXZ@4HA"
}

$"?live@@YAAEAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Str@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"?live@@YAAEAHXZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, -1
  store i32 %t2, ptr %t0, align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Str@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Str@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = call ptr @"?live@@YAAEAHXZ"()
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Str@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Str@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1000
  store i32 %t4, ptr %t1, align 4
  %t5 = call ptr @"?live@@YAAEAHXZ"()
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %t5, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Str@@QEAA@$$QEAU0@@Z" = comdat any

$"?n@?1??live@@YAAEAHXZ@4HA" = comdat any

@"?n@?1??live@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

