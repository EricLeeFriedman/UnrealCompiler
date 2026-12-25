target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?n@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?c_take@@YAHUE@@@Z"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local void @"?c_give@@YA?AUE@@AEAU1@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = call ptr @"??0E@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca [2 x [4 x i8]], align 4
  %v30 = alloca i32, align 4
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0E@@QEAA@XZ"(ptr %v27)
  %t1 = call ptr @"??0E@@QEAA@AEBU0@@Z"(ptr %v28, ptr %v27)
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 8, i1 false)
  %t2 = call ptr @"??0E@@QEAA@AEBU0@@Z"(ptr %v29, ptr %v27)
  %t3 = getelementptr inbounds i8, ptr %v29, i64 4
  %t4 = call ptr @"??0E@@QEAA@AEBU0@@Z"(ptr %t3, ptr %v27)
  %t5 = load i32, ptr %v28, align 4
  %t6 = call ptr @"??0E@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v27)
  %t7 = call i32 @"?c_take@@YAHUE@@@Z"(ptr %m0)
  %t8 = mul nsw i32 %t7, 3
  %t9 = add nsw i32 %t5, %t8
  call void @"?c_give@@YA?AUE@@AEAU1@@Z"(ptr sret([4 x i8]) align 4 %m1, ptr %v27)
  %t10 = load i32, ptr %m1, align 4
  %t11 = mul nsw i32 %t10, 5
  %t12 = add nsw i32 %t9, %t11
  %t13 = sext i32 0 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %v29, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 7
  %t18 = add nsw i32 %t12, %t17
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %v29, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 11
  %t24 = add nsw i32 %t18, %t23
  store i32 %t24, ptr %v30, align 4
  %t25 = call ptr @"??$?0UE@@@E@@QEAA@AEAU0@@Z"(ptr %v31, ptr %v27)
  %t26 = load i32, ptr %v30, align 4
  %t27 = mul nsw i32 %t26, 31
  %t28 = load i32, ptr %v31, align 4
  %t29 = add nsw i32 %t27, %t28
  store i32 %t29, ptr %v30, align 4
  %t30 = invoke ptr @"??0E@@QEAA@XZ"(ptr %m2)
          to label %L4 unwind label %L1
L4:
  invoke void @_CxxThrowException(ptr %m2, ptr @"_TI1?AUE@@")
          to label %L5 unwind label %L1
L5:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0?AUE@@@8", i32 0, ptr %v32]
  %t31 = load i32, ptr %v30, align 4
  %t32 = mul nsw i32 %t31, 31
  %t33 = load i32, ptr %v32, align 4
  %t34 = add nsw i32 %t32, %t33
  store i32 %t34, ptr %v30, align 4
  catchret from %cp3 to label %L2
L2:
  %t35 = load i32, ptr %v30, align 4
  %t36 = mul nsw i32 %t35, 1000
  %t37 = load i32, ptr @"?n@@3HA", align 4
  %t38 = srem i32 %t37, 1000
  %t39 = add nsw i32 %t36, %t38
  ret i32 %t39
}

define linkonce_odr dso_local ptr @"??0E@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?n@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?n@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0E@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0E@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0E@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UE@@@E@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 9, ptr %t1, align 4
  %t2 = load i32, ptr @"?n@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 2
  store i32 %t4, ptr @"?n@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0UE@@@E@@QEAA@AEAU0@@Z" = comdat any

declare i32 @__CxxFrameHandler3(...)

declare void @_CxxThrowException(ptr, ptr)

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

$"??_R0?AUE@@@8" = comdat any

@"??_R0?AUE@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUE@@\00" }, comdat

$"_CT??_R0?AUE@@@8??$?0UE@@@E@@QEAA@AEAU0@@Z4" = comdat any

@"_CT??_R0?AUE@@@8??$?0UE@@@E@@QEAA@AEAU0@@Z4" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUE@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??$?0UE@@@E@@QEAA@AEAU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"_CTA1?AUE@@" = comdat any

@"_CTA1?AUE@@" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUE@@@8??$?0UE@@@E@@QEAA@AEAU0@@Z4" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1?AUE@@" = comdat any

@"_TI1?AUE@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1?AUE@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

