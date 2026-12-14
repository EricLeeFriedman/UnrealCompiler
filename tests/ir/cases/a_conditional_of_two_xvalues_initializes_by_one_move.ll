target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?moves@@3HA" = internal global i32 0, align 4

@"?copies@@3HA" = internal global i32 0, align 4

define dso_local void @"?steal@@YA?AUHolder@@AEAU1@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = call ptr @"??$move_it@AEAUHolder@@@@YA$$QEAUHolder@@AEAU0@@Z"(ptr %t0)
  %t2 = call ptr @"??0Counted@@QEAA@$$QEAU0@@Z"(ptr %ret, ptr %t1)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca [4 x i8], align 4
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca i32, align 4
  %v53 = alloca [4 x i8], align 4
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  %v56 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %v49, i32 1)
  %t1 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %v50, i32 20)
  store i32 0, ptr @"?moves@@3HA", align 4
  store i32 0, ptr @"?copies@@3HA", align 4
  %t2 = call ptr @"??$move_it@AEAUHolder@@@@YA$$QEAUHolder@@AEAU0@@Z"(ptr %v49)
  %t3 = call ptr @"??$move_it@AEAUCounted@@@@YA$$QEAUCounted@@AEAU0@@Z"(ptr %v50)
  %t4 = call ptr @"??0Attr@@QEAA@_N$$QEAUHolder@@$$QEAUCounted@@@Z"(ptr %v51, i1 zeroext false, ptr %t2, ptr %t3)
  %t5 = load i32, ptr @"?moves@@3HA", align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr @"?copies@@3HA", align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v52, align 4
  store i32 0, ptr @"?moves@@3HA", align 4
  %t10 = call ptr @"??$move_it@AEAUHolder@@@@YA$$QEAUHolder@@AEAU0@@Z"(ptr %v49)
  %t11 = call ptr @"??$move_it@AEAUCounted@@@@YA$$QEAUCounted@@AEAU0@@Z"(ptr %v50)
  %t12 = call ptr @"??0Attr@@QEAA@_N$$QEAUHolder@@$$QEAUCounted@@@Z"(ptr %v53, i1 zeroext true, ptr %t10, ptr %t11)
  store i32 1, ptr %v54, align 4
  store i32 2, ptr %v55, align 4
  %t13 = load i32, ptr %v53, align 4
  %t14 = icmp sgt i32 %t13, 0
  br i1 %t14, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t15 = phi ptr [ %v54, %L1 ], [ %v55, %L2 ]
  store ptr %t15, ptr %v56, align 8
  %t16 = load ptr, ptr %v56, align 8
  store i32 400000, ptr %t16, align 4
  %t17 = load i32, ptr %v52, align 4
  %t18 = load i32, ptr %v54, align 4
  %t19 = add nsw i32 %t17, %t18
  %t20 = load i32, ptr @"?moves@@3HA", align 4
  %t21 = mul nsw i32 %t20, 1000
  %t22 = add nsw i32 %t19, %t21
  %t23 = load i32, ptr @"?copies@@3HA", align 4
  %t24 = mul nsw i32 %t23, 10000
  %t25 = add nsw i32 %t22, %t24
  %t26 = load i32, ptr %v51, align 4
  %t27 = add nsw i32 %t25, %t26
  %t28 = load i32, ptr %v53, align 4
  %t29 = add nsw i32 %t27, %t28
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??$move_it@AEAUHolder@@@@YA$$QEAUHolder@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  ret ptr %t0
}

$"??$move_it@AEAUHolder@@@@YA$$QEAUHolder@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v33, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?moves@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?moves@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Counted@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v29, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Counted@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$move_it@AEAUCounted@@@@YA$$QEAUCounted@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  ret ptr %t0
}

$"??$move_it@AEAUCounted@@@@YA$$QEAUCounted@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Attr@@QEAA@_N$$QEAUHolder@@$$QEAUCounted@@@Z"(ptr %this, i1 zeroext %a0, ptr %a1, ptr %a2) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v44 = alloca i8, align 1
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v44, align 1
  store ptr %a1, ptr %v45, align 8
  store ptr %a2, ptr %v46, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i8, ptr %v44, align 1
  %t4 = trunc i8 %t3 to i1
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %v45, align 8
  call void @"?steal@@YA?AUHolder@@AEAU1@@Z"(ptr sret([4 x i8]) align 4 %m0, ptr %t5)
  %t6 = call ptr @"?get@Holder@@QEAAAEAUCounted@@XZ"(ptr %m0)
  %t7 = call ptr @"??$move_it@AEAUCounted@@@@YA$$QEAUCounted@@AEAU0@@Z"(ptr %t6)
  br label %L3
L2:
  %t8 = load ptr, ptr %v46, align 8
  %t9 = call ptr @"??$move_it@AEAUCounted@@@@YA$$QEAUCounted@@AEAU0@@Z"(ptr %t8)
  br label %L3
L3:
  %t10 = phi ptr [ %t7, %L1 ], [ %t9, %L2 ]
  %t11 = call ptr @"??0Counted@@QEAA@$$QEAU0@@Z"(ptr %t2, ptr %t10)
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0Attr@@QEAA@_N$$QEAUHolder@@$$QEAUCounted@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?get@Holder@@QEAAAEAUCounted@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?get@Holder@@QEAAAEAUCounted@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

