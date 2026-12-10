target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [12 x i8], align 4
  %v47 = alloca [1 x i8], align 1
  %v48 = alloca [12 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 12, i1 false)
  %t0 = call ptr @"??0?$Counted@J@@QEAA@XZ"(ptr %v49)
  %t1 = call ptr @"??0?$Counted@H@@QEAA@H@Z"(ptr %v50, i32 7)
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t2 = load i8, ptr %m0, align 1
  %t3 = call i32 @"??$sort_pair@U?$Less@X@@@@YAHHHU?$Less@X@@@Z"(i32 4, i32 2, i8 %t2)
  store double 0x3FF8000000000000, ptr %m1, align 8
  store i32 2, ptr %m2, align 4
  %t4 = call zeroext i1 @"??$?RNH@?$Less@X@@QEBA_N$$QEAN$$QEAH@Z"(ptr %v47, ptr %m1, ptr %m2)
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t6 = add nsw i32 %t3, %t5
  %t7 = trunc i64 12 to i32
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 12, i1 false)
  %t10 = sext i32 2 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %m3, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t9, %t13
  %t15 = load i32, ptr %v49, align 4
  %t16 = load i32, ptr %v50, align 4
  %t17 = add nsw i32 %t15, %t16
  %t18 = mul nsw i32 %t17, 10000
  %t19 = add nsw i32 %t14, %t18
  %t20 = trunc i64 4 to i32
  %t21 = mul nsw i32 %t20, 100000
  %t22 = add nsw i32 %t19, %t21
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"??0?$Counted@J@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Counted@J@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Counted@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v38, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Counted@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sort_pair@U?$Less@X@@@@YAHHHU?$Less@X@@@Z"(i32 %a0, i32 %a1, i8 %a2) comdat {
L0:
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  %v43 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v41, align 4
  store i32 %a1, ptr %v42, align 4
  store i8 %a2, ptr %v43, align 1
  %t0 = call zeroext i1 @"??$?RAEAHAEAH@?$Less@X@@QEBA_NAEAH0@Z"(ptr %v43, ptr %v42, ptr %v41)
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr %v42, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v41, align 4
  %t4 = add nsw i32 %t2, %t3
  br label %L3
L2:
  %t5 = load i32, ptr %v41, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = load i32, ptr %v42, align 4
  %t8 = add nsw i32 %t6, %t7
  br label %L3
L3:
  %t9 = phi i32 [ %t4, %L1 ], [ %t8, %L2 ]
  ret i32 %t9
}

$"??$sort_pair@U?$Less@X@@@@YAHHHU?$Less@X@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?RNH@?$Less@X@@QEBA_N$$QEAN$$QEAH@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  store ptr %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = load ptr, ptr %v23, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sitofp i32 %t3 to double
  %t5 = fcmp olt double %t1, %t4
  ret i1 %t5
}

$"??$?RNH@?$Less@X@@QEBA_N$$QEAN$$QEAH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?RAEAHAEAH@?$Less@X@@QEBA_NAEAH0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  store ptr %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v23, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t1, %t3
  ret i1 %t4
}

$"??$?RAEAHAEAH@?$Less@X@@QEBA_NAEAH0@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

