target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %v37 = alloca [1 x i8], align 1
  %v38 = alloca [4 x i8], align 4
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 4, i1 false)
  store i32 10, ptr %v38, align 4
  %t0 = call ptr @"??BC@@QEAAP6AHHAEAUR@@@ZXZ"(ptr %v37)
  %t1 = call i32 %t0(i32 1, ptr %v38)
  store i32 %t1, ptr %v39, align 4
  store i32 2, ptr %m0, align 4
  %t2 = call i32 @"??$call@AEAUC@@HAEAUR@@@@YAHAEAUC@@$$QEAHAEAUR@@@Z"(ptr %v37, ptr %m0, ptr %v38)
  store i32 %t2, ptr %v40, align 4
  store i32 3, ptr %m1, align 4
  %t3 = call i32 @"??$call@UC@@HAEAUR@@@@YAH$$QEAUC@@$$QEAHAEAUR@@@Z"(ptr %m2, ptr %m1, ptr %v38)
  store i32 %t3, ptr %v41, align 4
  %t4 = load i32, ptr %v39, align 4
  %t5 = load i32, ptr %v40, align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = load i32, ptr %v41, align 4
  %t8 = add nsw i32 %t6, %t7
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t9 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t10 = add nsw i32 %t8, %t9
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t11 = phi i32 [ 5000, %L4 ], [ 0, %L5 ]
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??BC@@QEAAP6AHHAEAUR@@@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?twice@C@@SAHHAEAUR@@@Z"
}

$"??BC@@QEAAP6AHHAEAUR@@@ZXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@AEAUC@@HAEAUR@@@@YAHAEAUC@@$$QEAHAEAUR@@@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v25 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v43, align 8
  store ptr %a2, ptr %v44, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = call ptr @"??BC@@QEAAP6AHHAEAUR@@@ZXZ"(ptr %t0)
  %t2 = load ptr, ptr %v44, align 8
  %t3 = load ptr, ptr %v43, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 %t1(i32 %t4, ptr %t2)
  ret i32 %t5
}

$"??$call@AEAUC@@HAEAUR@@@@YAHAEAUC@@$$QEAHAEAUR@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@UC@@HAEAUR@@@@YAH$$QEAUC@@$$QEAHAEAUR@@@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v25 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v43, align 8
  store ptr %a2, ptr %v44, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = call ptr @"??BC@@QEAAP6AHHAEAUR@@@ZXZ"(ptr %t0)
  %t2 = load ptr, ptr %v44, align 8
  %t3 = load ptr, ptr %v43, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 %t1(i32 %t4, ptr %t2)
  ret i32 %t5
}

$"??$call@UC@@HAEAUR@@@@YAH$$QEAUC@@$$QEAHAEAUR@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?twice@C@@SAHHAEAUR@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v19 = alloca i32, align 4
  %v20 = alloca ptr, align 8
  store i32 %a0, ptr %v19, align 4
  store ptr %a1, ptr %v20, align 8
  %t0 = load i32, ptr %v19, align 4
  %t1 = load ptr, ptr %v20, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

$"?twice@C@@SAHHAEAUR@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

