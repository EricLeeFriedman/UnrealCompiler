target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seen@@3HA" = dso_local global i32 0, align 4

define dso_local ptr @"??2@YAPEAX_K@Z"(i64 %a0) {
L0:
  %v17 = alloca i64, align 8
  store i64 %a0, ptr %v17, align 8
  %t0 = load i64, ptr %v17, align 8
  %t1 = call ptr @"malloc"(i64 %t0)
  ret ptr %t1
}

define dso_local ptr @"??_U@YAPEAX_K@Z"(i64 %a0) {
L0:
  %v19 = alloca i64, align 8
  store i64 %a0, ptr %v19, align 8
  %t0 = load i64, ptr %v19, align 8
  %t1 = call ptr @"malloc"(i64 %t0)
  ret ptr %t1
}

define dso_local void @"??3@YAXPEAX@Z"(ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?seen@@3HA", align 4
  %t3 = load ptr, ptr %v21, align 8
  call void @"free"(ptr %t3)
  ret void
}

define dso_local void @"??3@YAXPEAX_K@Z"(ptr %a0, i64 %a1) {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca i64, align 8
  store ptr %a0, ptr %v23, align 8
  store i64 %a1, ptr %v24, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load i64, ptr %v24, align 8
  %t3 = trunc i64 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?seen@@3HA", align 4
  %t5 = load ptr, ptr %v23, align 8
  call void @"free"(ptr %t5)
  ret void
}

define dso_local void @"??_V@YAXPEAX@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?seen@@3HA", align 4
  %t3 = load ptr, ptr %v26, align 8
  call void @"free"(ptr %t3)
  ret void
}

define dso_local void @"??_V@YAXPEAX_K@Z"(ptr %a0, i64 %a1) {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca i64, align 8
  store ptr %a0, ptr %v28, align 8
  store i64 %a1, ptr %v29, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load i64, ptr %v29, align 8
  %t3 = trunc i64 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?seen@@3HA", align 4
  %t5 = load ptr, ptr %v28, align 8
  call void @"free"(ptr %t5)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  %v44 = alloca i32, align 4
  %t0 = invoke noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
          to label %L19 unwind label %L1
L19:
  %t1 = invoke ptr @"??0Tr@@QEAA@XZ"(ptr %t0)
          to label %L20 unwind label %L1
L20:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  catchret from %cp3 to label %L2
L2:
  %t2 = sext i32 3 to i64
  %t3 = mul i64 %t2, 4
  %t4 = invoke noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t3)
          to label %L21 unwind label %L4
L21:
  store i64 0, ptr %m0, align 8
  br label %L6
L6:
  %t5 = load i64, ptr %m0, align 8
  %t6 = icmp ult i64 %t5, %t2
  br i1 %t6, label %L7, label %L8
L7:
  %t7 = getelementptr inbounds [4 x i8], ptr %t4, i64 %t5
  %t8 = invoke ptr @"??0Tr@@QEAA@XZ"(ptr %t7)
          to label %L22 unwind label %L4
L22:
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
  %t10 = invoke noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
          to label %L23 unwind label %L10
L23:
  %t11 = invoke ptr @"??0Nt@@QEAA@XZ"(ptr %t10)
          to label %L24 unwind label %L10
L24:
  br label %L11
L10:
  %cs10 = catchswitch within none [label %L12] unwind to caller
L12:
  %cp12 = catchpad within %cs10 [ptr @"??_R0H@8", i32 0, ptr null]
  catchret from %cp12 to label %L11
L11:
  %t12 = sext i32 3 to i64
  %t13 = mul i64 %t12, 8
  %t14 = add i64 %t13, 8
  %t15 = invoke noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t14)
          to label %L25 unwind label %L13
L25:
  store i64 %t12, ptr %t15, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  store i64 0, ptr %m1, align 8
  br label %L15
L15:
  %t17 = load i64, ptr %m1, align 8
  %t18 = icmp ult i64 %t17, %t12
  br i1 %t18, label %L16, label %L17
L16:
  %t19 = getelementptr inbounds [8 x i8], ptr %t16, i64 %t17
  %t20 = invoke ptr @"??0Nt@@QEAA@XZ"(ptr %t19)
          to label %L26 unwind label %L13
L26:
  %t21 = add i64 %t17, 1
  store i64 %t21, ptr %m1, align 8
  br label %L15
L17:
  br label %L14
L13:
  %cs13 = catchswitch within none [label %L18] unwind to caller
L18:
  %cp18 = catchpad within %cs13 [ptr @"??_R0H@8", i32 0, ptr null]
  catchret from %cp18 to label %L14
L14:
  %t22 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"??0Tr@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
}

$"??0Tr@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Nt@@QEAA@XZ"(ptr %this) comdat {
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

$"??0Nt@@QEAA@XZ" = comdat any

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

declare dso_local ptr @"malloc"(i64)

declare dso_local void @"free"(ptr)

