target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?c_copied@@3HA" = dso_local global i32 0, align 4

@"?c_gone@@3HA" = dso_local global i32 0, align 4

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v43 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v43, align 8
  store i32 %a0, ptr %v45, align 4
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v45, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_bases@@YAHXZ"() {
L0:
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [4 x i8], align 4
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr %v43, i32 4)
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v44, ptr %v43)
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 4, i1 false)
  %t2 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v46, ptr %v44)
  %t3 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v47, ptr %v46)
  %t4 = call i32 @"lambda.0"(ptr %v46, i32 1)
  %t5 = mul nsw i32 %t4, 100
  %t6 = call i32 @"lambda.0"(ptr %v47, i32 2)
  %t7 = add nsw i32 %t5, %t6
  call void @"??1C@@QEAA@XZ"(ptr %v47)
  call void @"??1C@@QEAA@XZ"(ptr %v46)
  call void @"??1C@@QEAA@XZ"(ptr %v44)
  call void @"??1C@@QEAA@XZ"(ptr %v43)
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v49 = alloca i32, align 4
  %v50 = alloca i32, align 4
  store i32 9, ptr %v49, align 4
  %t0 = call i32 @"?c_bases@@YAHXZ"()
  store i32 %t0, ptr %v50, align 4
  %t1 = load i32, ptr %v50, align 4
  %t2 = mul nsw i32 %t1, 100000
  %t3 = load i32, ptr @"?c_gone@@3HA", align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr @"?c_copied@@3HA", align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr %v49, align 4
  %t10 = call i32 @"??$c_and@H@@YA?A_PH@Z"(i32 %t9)
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t8, %t11
  %t13 = call i32 @"??$c_or@H@@YA?A_PH@Z"(i32 3)
  %t14 = add nsw i32 %t12, %t13
  %t15 = call zeroext i1 @"??$c_and@HH@@YA?A_PHH@Z"(i32 2, i32 0)
  br i1 %t15, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t16 = phi i32 [ 7, %L1 ], [ 1, %L2 ]
  %t17 = add nsw i32 %t14, %t16
  %t18 = call i32 @"??$c_init@$$V@@YA?A_PXZ"()
  %t19 = mul nsw i32 %t18, 17
  %t20 = add nsw i32 %t17, %t19
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load i32, ptr @"?c_copied@@3HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?c_copied@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0C@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?c_gone@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?c_gone@@3HA", align 4
  br label %L1
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$c_and@H@@YA?A_PH@Z"(i32 %a0) comdat {
L0:
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  ret i32 %t0
}

$"??$c_and@H@@YA?A_PH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_or@H@@YA?A_PH@Z"(i32 %a0) comdat {
L0:
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  ret i32 %t0
}

$"??$c_or@H@@YA?A_PH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$c_and@HH@@YA?A_PHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v52 = alloca i32, align 4
  %v53 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  store i32 %a1, ptr %v53, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L2, label %L1
L2:
  %t2 = load i32, ptr %v53, align 4
  %t3 = icmp ne i32 %t2, 0
  br label %L1
L1:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L2 ]
  ret i1 %t4
}

$"??$c_and@HH@@YA?A_PHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_init@$$V@@YA?A_PXZ"() comdat {
L0:
  ret i32 3
}

$"??$c_init@$$V@@YA?A_PXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

