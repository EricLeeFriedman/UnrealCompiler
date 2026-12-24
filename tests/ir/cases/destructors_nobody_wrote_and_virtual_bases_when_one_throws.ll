target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seen@@3HA" = dso_local global i32 0, align 4

@"?bang@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v47 = alloca [24 x i8], align 4
  %v48 = alloca i32, align 4
  %v49 = alloca [24 x i8], align 8
  %v50 = alloca i32, align 4
  %v51 = alloca ptr, align 8
  %v52 = alloca i32, align 4
  store i32 0, ptr @"?bang@@3HA", align 4
  br label %L1
L1:
  %t0 = load i32, ptr @"?bang@@3HA", align 4
  %t1 = icmp slt i32 %t0, 10
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = invoke ptr @"??0N@@QEAA@H@Z"(ptr %v47, i32 1)
          to label %L14 unwind label %L5
L14:
  %t3 = getelementptr inbounds i8, ptr %v47, i64 4
  %t4 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %t3, i32 2)
          to label %L15 unwind label %L5
L15:
  %t5 = getelementptr inbounds i8, ptr %v47, i64 8
  %t6 = invoke ptr @"??0N@@QEAA@H@Z"(ptr %t5, i32 3)
          to label %L16 unwind label %L5
L16:
  %t7 = getelementptr inbounds i8, ptr %v47, i64 12
  %t8 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %t7, i32 4)
          to label %L17 unwind label %L5
L17:
  %t9 = getelementptr inbounds i8, ptr %v47, i64 16
  %t10 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %t9, i32 5)
          to label %L18 unwind label %L5
L18:
  %t11 = getelementptr inbounds i8, ptr %v47, i64 20
  %t12 = invoke ptr @"??0N@@QEAA@H@Z"(ptr %t11, i32 6)
          to label %L19 unwind label %L5
L19:
  %t13 = getelementptr inbounds i8, ptr %v47, i64 20
  call void @"??1N@@QEAA@XZ"(ptr %t13)
  %t14 = getelementptr inbounds i8, ptr %v47, i64 16
  invoke void @"??1D@@QEAA@XZ"(ptr %t14)
          to label %L20 unwind label %L5
L20:
  %t15 = getelementptr inbounds i8, ptr %v47, i64 12
  invoke void @"??1D@@QEAA@XZ"(ptr %t15)
          to label %L21 unwind label %L5
L21:
  %t16 = getelementptr inbounds i8, ptr %v47, i64 8
  call void @"??1N@@QEAA@XZ"(ptr %t16)
  %t17 = getelementptr inbounds i8, ptr %v47, i64 4
  invoke void @"??1D@@QEAA@XZ"(ptr %t17)
          to label %L22 unwind label %L5
L22:
  call void @"??1N@@QEAA@XZ"(ptr %v47)
  br label %L6
L5:
  %cs5 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs5 [ptr @"??_R0H@8", i32 0, ptr %v48]
  %t18 = load i32, ptr %v48, align 4
  %t19 = mul nsw i32 %t18, 100
  %t20 = load i32, ptr @"?seen@@3HA", align 4
  %t21 = add nsw i32 %t20, %t19
  store i32 %t21, ptr @"?seen@@3HA", align 4
  catchret from %cp7 to label %L6
L6:
  %t22 = invoke ptr @"??0C@@QEAA@XZ"(ptr %v49, i32 1)
          to label %L23 unwind label %L8
L23:
  invoke void @"??1C@@QEAA@XZ"(ptr %v49)
          to label %L24 unwind label %L8
L24:
  %t23 = getelementptr inbounds i8, ptr %v49, i64 16
  invoke void @"??1D@@QEAA@XZ"(ptr %t23)
          to label %L25 unwind label %L8
L25:
  br label %L9
L8:
  %cs8 = catchswitch within none [label %L10] unwind to caller
L10:
  %cp10 = catchpad within %cs8 [ptr @"??_R0H@8", i32 0, ptr %v50]
  %t24 = load i32, ptr %v50, align 4
  %t25 = mul nsw i32 %t24, 100
  %t26 = load i32, ptr @"?seen@@3HA", align 4
  %t27 = add nsw i32 %t26, %t25
  store i32 %t27, ptr @"?seen@@3HA", align 4
  catchret from %cp10 to label %L9
L9:
  %t28 = invoke noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 16)
          to label %L26 unwind label %L11
L26:
  store ptr @"??_7P@@6B@", ptr %t28, align 8
  %t29 = getelementptr inbounds i8, ptr %t28, i64 8
  %t30 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %t29, i32 1)
          to label %L27 unwind label %L11
L27:
  store ptr %t28, ptr %v51, align 8
  %t31 = load ptr, ptr %v51, align 8
  %t32 = load ptr, ptr %t31, align 8
  %t33 = getelementptr inbounds ptr, ptr %t32, i64 0
  %t34 = load ptr, ptr %t33, align 8
  %t35 = invoke ptr %t34(ptr %t31, i32 0)
          to label %L28 unwind label %L11
L28:
  %t36 = load ptr, ptr %v51, align 8
  invoke void @"??3@YAXPEAX@Z"(ptr %t36)
          to label %L29 unwind label %L11
L29:
  br label %L12
L11:
  %cs11 = catchswitch within none [label %L13] unwind to caller
L13:
  %cp13 = catchpad within %cs11 [ptr @"??_R0H@8", i32 0, ptr %v52]
  %t37 = load i32, ptr %v52, align 4
  %t38 = mul nsw i32 %t37, 100
  %t39 = load i32, ptr @"?seen@@3HA", align 4
  %t40 = add nsw i32 %t39, %t38
  store i32 %t40, ptr @"?seen@@3HA", align 4
  catchret from %cp13 to label %L12
L12:
  br label %L3
L3:
  %t41 = load i32, ptr @"?bang@@3HA", align 4
  %t42 = add nsw i32 %t41, 1
  store i32 %t42, ptr @"?bang@@3HA", align 4
  br label %L1
L4:
  %t43 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t43
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8C@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  %t1 = call ptr @"??0D@@QEAA@H@Z"(ptr %t0, i32 7)
  br label %L2
L2:
  %t2 = getelementptr inbounds i8, ptr %this, i64 8
  %t3 = call ptr @"??0N@@QEAA@H@Z"(ptr %t2, i32 8)
  ret ptr %this
}

$"??0C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0N@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v22, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0N@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0D@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1N@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?seen@@3HA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1N@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?seen@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load i32, ptr @"?bang@@3HA", align 4
  %t8 = icmp eq i32 %t6, %t7
  br i1 %t8, label %L2, label %L3
L2:
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L3:
  br label %L1
L1:
  %t11 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?bang@@3HA", align 4
  %t1 = icmp eq i32 %t0, 9
  br i1 %t1, label %L2, label %L3
L2:
  store i32 9, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L3:
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  call void @"??1N@@QEAA@XZ"(ptr %t3)
  ret void
}

$"??1C@@QEAA@XZ" = comdat any

@"??_7P@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GP@@UEAAPEAXI@Z"], comdat, align 8

$"??_7P@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GP@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1P@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GP@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local void @"??1P@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7P@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  call void @"??1D@@QEAA@XZ"(ptr %t2)
  ret void
}

$"??1P@@UEAA@XZ" = comdat any

declare i32 @__CxxFrameHandler3(...)

declare void @_CxxThrowException(ptr, ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local void @"??3@YAXPEAX@Z"(ptr)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@"??_7type_info@@6B@" = external constant ptr

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

$"??_8C@@7B@" = comdat any

@"??_8C@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

@__ImageBase = external dso_local constant i8

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

