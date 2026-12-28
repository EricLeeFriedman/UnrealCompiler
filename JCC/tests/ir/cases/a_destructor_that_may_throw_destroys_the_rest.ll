target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seen@@3HA" = dso_local global i32 0, align 4

@"?bang@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?make@@YA?AUD@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = call ptr @"??0D@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %v40 = alloca i32, align 4
  %v41 = alloca [12 x i8], align 4
  %v42 = alloca i32, align 4
  %v43 = alloca [12 x i8], align 4
  %v44 = alloca i32, align 4
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca i32, align 4
  %v48 = alloca ptr, align 8
  %v49 = alloca i32, align 4
  store i32 0, ptr %v40, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v40, align 4
  %t1 = icmp slt i32 %t0, 8
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v40, align 4
  store i32 %t2, ptr @"?bang@@3HA", align 4
  %t3 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %v41, i32 1)
          to label %L19 unwind label %L5
L19:
  %t4 = getelementptr inbounds i8, ptr %v41, i64 4
  %t5 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %t4, i32 2)
          to label %L20 unwind label %L5
L20:
  %t6 = getelementptr inbounds i8, ptr %v41, i64 8
  %t7 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %t6, i32 3)
          to label %L21 unwind label %L5
L21:
  invoke void @"??1X@@QEAA@XZ"(ptr %v41)
          to label %L22 unwind label %L5
L22:
  br label %L6
L5:
  %cs5 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs5 [ptr @"??_R0H@8", i32 0, ptr %v42]
  %t8 = load i32, ptr %v42, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = load i32, ptr @"?seen@@3HA", align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr @"?seen@@3HA", align 4
  catchret from %cp7 to label %L6
L6:
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 12, i1 false)
  %t12 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %v43, i32 4)
          to label %L23 unwind label %L8
L23:
  %t13 = getelementptr inbounds i8, ptr %v43, i64 4
  %t14 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %t13, i32 5)
          to label %L24 unwind label %L8
L24:
  %t15 = getelementptr inbounds i8, ptr %v43, i64 8
  %t16 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %t15, i32 6)
          to label %L25 unwind label %L8
L25:
  invoke void @"??1Arr@@QEAA@XZ"(ptr %v43)
          to label %L26 unwind label %L8
L26:
  br label %L9
L8:
  %cs8 = catchswitch within none [label %L10] unwind to caller
L10:
  %cp10 = catchpad within %cs8 [ptr @"??_R0H@8", i32 0, ptr %v44]
  %t17 = load i32, ptr %v44, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = load i32, ptr @"?seen@@3HA", align 4
  %t20 = add nsw i32 %t19, %t18
  store i32 %t20, ptr @"?seen@@3HA", align 4
  catchret from %cp10 to label %L9
L9:
  %t21 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %v45, i32 2)
          to label %L27 unwind label %L11
L27:
  invoke void @"?make@@YA?AUD@@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 3)
          to label %L28 unwind label %L11
L28:
  invoke void @"??1D@@QEAA@XZ"(ptr %m0)
          to label %L29 unwind label %L11
L29:
  %t22 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %v46, i32 1)
          to label %L30 unwind label %L11
L30:
  invoke void @"??1D@@QEAA@XZ"(ptr %v46)
          to label %L31 unwind label %L11
L31:
  invoke void @"??1D@@QEAA@XZ"(ptr %v45)
          to label %L32 unwind label %L11
L32:
  br label %L12
L11:
  %cs11 = catchswitch within none [label %L13] unwind to caller
L13:
  %cp13 = catchpad within %cs11 [ptr @"??_R0H@8", i32 0, ptr %v47]
  %t23 = load i32, ptr %v47, align 4
  %t24 = mul nsw i32 %t23, 100
  %t25 = load i32, ptr @"?seen@@3HA", align 4
  %t26 = add nsw i32 %t25, %t24
  store i32 %t26, ptr @"?seen@@3HA", align 4
  catchret from %cp13 to label %L12
L12:
  %t27 = invoke noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
          to label %L33 unwind label %L14
L33:
  store i32 0, ptr %t27, align 4
  store ptr %t27, ptr %v48, align 8
  %t28 = load i32, ptr %v40, align 4
  %t29 = load ptr, ptr %v48, align 8
  store i32 %t28, ptr %t29, align 4
  %t30 = load ptr, ptr %v48, align 8
  %t31 = icmp ne ptr %t30, null
  br i1 %t31, label %L16, label %L17
L16:
  %t32 = invoke ptr @"??_GOwn@@UEAAPEAXI@Z"(ptr %t30, i32 1)
          to label %L34 unwind label %L14
L34:
  br label %L17
L17:
  br label %L15
L14:
  %cs14 = catchswitch within none [label %L18] unwind to caller
L18:
  %cp18 = catchpad within %cs14 [ptr @"??_R0H@8", i32 0, ptr %v49]
  %t33 = load i32, ptr %v49, align 4
  %t34 = mul nsw i32 %t33, 100
  %t35 = load i32, ptr @"?seen@@3HA", align 4
  %t36 = add nsw i32 %t35, %t34
  store i32 %t36, ptr @"?seen@@3HA", align 4
  catchret from %cp18 to label %L15
L15:
  br label %L3
L3:
  %t37 = load i32, ptr %v40, align 4
  %t38 = add nsw i32 %t37, 1
  store i32 %t38, ptr %v40, align 4
  br label %L1
L4:
  %t39 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t39
}

define linkonce_odr dso_local ptr @"??_GOwn@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Own@@QEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3Own@@SAXPEAX@Z"(ptr %this)
  br label %L2
L2:
  ret ptr %this
}

$"??_GOwn@@UEAAPEAXI@Z" = comdat any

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

define linkonce_odr dso_local void @"??1X@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  call void @"??1D@@QEAA@XZ"(ptr %t1)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @"??1D@@QEAA@XZ"(ptr %t2)
  call void @"??1D@@QEAA@XZ"(ptr %t0)
  ret void
}

$"??1X@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Arr@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  call void @"??1D@@QEAA@XZ"(ptr %t1)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @"??1D@@QEAA@XZ"(ptr %t2)
  call void @"??1D@@QEAA@XZ"(ptr %t0)
  ret void
}

$"??1Arr@@QEAA@XZ" = comdat any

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

define linkonce_odr dso_local void @"??1Own@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?bang@@3HA", align 4
  %t3 = icmp eq i32 %t1, %t2
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L3:
  br label %L1
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Own@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??3Own@@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = add nsw i32 %t1, 7
  store i32 %t2, ptr @"?seen@@3HA", align 4
  %t3 = load ptr, ptr %v35, align 8
  call void @"??3@YAXPEAX@Z"(ptr %t3)
  ret void
}

$"??3Own@@SAXPEAX@Z" = comdat any

declare i32 @__CxxFrameHandler3(...)

declare void @_CxxThrowException(ptr, ptr)

declare dso_local void @"??3@YAXPEAX@Z"(ptr)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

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

