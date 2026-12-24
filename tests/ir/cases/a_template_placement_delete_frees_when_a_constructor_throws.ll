target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seen@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 8
  %v75 = alloca [4 x i8], align 4
  %v76 = alloca i32, align 4
  %v77 = alloca i32, align 4
  %v78 = alloca i32, align 4
  %v79 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v75, i8 0, i64 4, i1 false)
  store i32 2, ptr %v75, align 4
  %t0 = invoke ptr @"??$?2UPool@@@@YAPEAX_KAEAUPool@@H@Z"(i64 4, ptr %v75, i32 3)
          to label %L16 unwind label %L1
L16:
  %t1 = invoke ptr @"??0W@@QEAA@XZ"(ptr %t0)
          to label %L17 unwind label %L1
L17:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  catchret from %cp3 to label %L2
L2:
  %t2 = sext i32 2 to i64
  %t3 = mul i64 %t2, 4
  %t4 = invoke ptr @"??$?_UUPool@@@@YAPEAX_KAEAUPool@@H@Z"(i64 %t3, ptr %v75, i32 3)
          to label %L18 unwind label %L4
L18:
  store i64 0, ptr %m0, align 8
  br label %L6
L6:
  %t5 = load i64, ptr %m0, align 8
  %t6 = icmp ult i64 %t5, %t2
  br i1 %t6, label %L7, label %L8
L7:
  %t7 = getelementptr inbounds [4 x i8], ptr %t4, i64 %t5
  %t8 = invoke ptr @"??0W@@QEAA@XZ"(ptr %t7)
          to label %L19 unwind label %L4
L19:
  %t9 = add i64 %t5, 1
  store i64 %t9, ptr %m0, align 8
  br label %L6
L8:
  br label %L5
L4:
  %cs4 = catchswitch within none [label %L9] unwind to caller
L9:
  %cp9 = catchpad within %cs4 [ptr @"??_R0H@8", i32 0, ptr null]
  catchret from %cp9 to label %L5
L5:
  %t10 = invoke ptr @"??$?2H@C@@SAPEAX_KH@Z"(i64 1, i32 4)
          to label %L20 unwind label %L10
L20:
  %t11 = invoke ptr @"??0C@@QEAA@XZ"(ptr %t10)
          to label %L21 unwind label %L10
L21:
  br label %L11
L10:
  %cs10 = catchswitch within none [label %L12] unwind to caller
L12:
  %cp12 = catchpad within %cs10 [ptr @"??_R0H@8", i32 0, ptr null]
  catchret from %cp12 to label %L11
L11:
  %t12 = invoke ptr @"??$?2HN@M@@SAPEAX_KHN@Z"(i64 1, i32 1, double 0x4000000000000000)
          to label %L22 unwind label %L13
L22:
  %t13 = invoke ptr @"??0M@@QEAA@XZ"(ptr %t12)
          to label %L23 unwind label %L13
L23:
  br label %L14
L13:
  %cs13 = catchswitch within none [label %L15] unwind to caller
L15:
  %cp15 = catchpad within %cs13 [ptr @"??_R0H@8", i32 0, ptr null]
  catchret from %cp15 to label %L14
L14:
  %t14 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??$?2UPool@@@@YAPEAX_KAEAUPool@@H@Z"(i64 %a0, ptr %a1, i32 %a2) comdat {
L0:
  %v21 = alloca i64, align 8
  %v22 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store i64 %a0, ptr %v21, align 8
  store ptr %a1, ptr %v22, align 8
  store i32 %a2, ptr %v23, align 4
  %t0 = load i64, ptr %v21, align 8
  %t1 = call ptr @"malloc"(i64 %t0)
  ret ptr %t1
}

$"??$?2UPool@@@@YAPEAX_KAEAUPool@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0W@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
}

$"??0W@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?_UUPool@@@@YAPEAX_KAEAUPool@@H@Z"(i64 %a0, ptr %a1, i32 %a2) comdat {
L0:
  %v33 = alloca i64, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store i64 %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  store i32 %a2, ptr %v35, align 4
  %t0 = load i64, ptr %v33, align 8
  %t1 = call ptr @"malloc"(i64 %t0)
  ret ptr %t1
}

$"??$?_UUPool@@@@YAPEAX_KAEAUPool@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?2H@C@@SAPEAX_KH@Z"(i64 %a0, i32 %a1) comdat {
L0:
  %v48 = alloca i64, align 8
  %v49 = alloca i32, align 4
  store i64 %a0, ptr %v48, align 8
  store i32 %a1, ptr %v49, align 4
  %t0 = load i64, ptr %v48, align 8
  %t1 = call ptr @"malloc"(i64 %t0)
  ret ptr %t1
}

$"??$?2H@C@@SAPEAX_KH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
}

$"??0C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?2HN@M@@SAPEAX_KHN@Z"(i64 %a0, i32 %a1, double %a2) comdat {
L0:
  %v61 = alloca i64, align 8
  %v81 = alloca i32, align 4
  %v82 = alloca double, align 8
  store i64 %a0, ptr %v61, align 8
  store i32 %a1, ptr %v81, align 4
  store double %a2, ptr %v82, align 8
  %t0 = load i64, ptr %v61, align 8
  %t1 = call ptr @"malloc"(i64 %t0)
  ret ptr %t1
}

$"??$?2HN@M@@SAPEAX_KHN@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
}

$"??0M@@QEAA@XZ" = comdat any

declare i32 @__CxxFrameHandler3(...)

declare void @_CxxThrowException(ptr, ptr)

@"??_7type_info@@6B@" = external constant ptr

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

@__ImageBase = external dso_local constant i8

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local ptr @"malloc"(i64)

