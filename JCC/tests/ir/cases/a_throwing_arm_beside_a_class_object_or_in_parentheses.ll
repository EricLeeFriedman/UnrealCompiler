target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  store i32 0, ptr %v35, align 4
  %t0 = invoke i32 @"?checked@@YAH_N@Z"(i1 zeroext true)
          to label %L4 unwind label %L1
L4:
  %t1 = load i32, ptr %v35, align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr %v35, align 4
  %t3 = invoke i32 @"?checked@@YAH_N@Z"(i1 zeroext false)
          to label %L5 unwind label %L1
L5:
  %t4 = load i32, ptr %v35, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v35, align 4
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr %v36]
  %t6 = load i32, ptr %v36, align 4
  %t7 = load i32, ptr %v35, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v35, align 4
  catchret from %cp3 to label %L2
L2:
  %t9 = load i32, ptr %v35, align 4
  %t10 = load i32, ptr @"?ended@@3HA", align 4
  %t11 = mul nsw i32 %t10, 13
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define internal i32 @"?checked@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %v29 = alloca i8, align 1
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca i32, align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v29, align 1
  %t1 = load i8, ptr %v29, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call ptr @"??0C@@QEAA@H@Z"(ptr %v31, i32 2)
  br label %L3
L2:
  store i32 2, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L4:
  br label %L3
L3:
  %t4 = load i8, ptr %v29, align 1
  %t5 = trunc i8 %t4 to i1
  br i1 %t5, label %L5, label %L6
L5:
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 4, i1 false)
  store i32 3, ptr %v32, align 4
  br label %L7
L6:
  store i32 3, ptr %m1, align 4
  call void @_CxxThrowException(ptr %m1, ptr @"_TI1H")
  unreachable
L8:
  br label %L7
L7:
  %t6 = load i8, ptr %v29, align 1
  %t7 = trunc i8 %t6 to i1
  br i1 %t7, label %L9, label %L10
L9:
  %t8 = call ptr @"??0C@@QEAA@H@Z"(ptr %m2, i32 4)
  br label %L11
L10:
  store i32 4, ptr %m3, align 4
  call void @_CxxThrowException(ptr %m3, ptr @"_TI1H")
  unreachable
L12:
  br label %L11
L11:
  %t9 = load i32, ptr %m2, align 4
  store i32 %t9, ptr %v33, align 4
  call void @"??1C@@QEAA@XZ"(ptr %m2)
  %t10 = load i32, ptr %v31, align 4
  %t11 = load i32, ptr %v32, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  %t14 = load i32, ptr %v33, align 4
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t13, %t15
  %t17 = load i8, ptr %v29, align 1
  %t18 = trunc i8 %t17 to i1
  br i1 %t18, label %L13, label %L14
L13:
  %t19 = call ptr @"??0C@@QEAA@H@Z"(ptr %m4, i32 7)
  br label %L15
L14:
  store i32 5, ptr %m5, align 4
  call void @_CxxThrowException(ptr %m5, ptr @"_TI1H")
  unreachable
L16:
  br label %L15
L15:
  %t20 = load i32, ptr %m4, align 4
  %t21 = call i32 @"?taken@@YAHUC@@@Z"(i32 %t20)
  %t22 = mul nsw i32 %t21, 1000
  %t23 = add nsw i32 %t16, %t22
  %t24 = load i8, ptr %v29, align 1
  %t25 = trunc i8 %t24 to i1
  call void @"?returned@@YA?AUC@@_N@Z"(ptr sret([4 x i8]) align 4 %m6, i1 zeroext %t25)
  %t26 = load i32, ptr %m6, align 4
  %t27 = mul nsw i32 %t26, 10000
  %t28 = add nsw i32 %t23, %t27
  %t29 = load i8, ptr %v29, align 1
  %t30 = trunc i8 %t29 to i1
  %t31 = xor i1 %t30, true
  call void @"?parenthesized@@YA?AUC@@_N@Z"(ptr sret([4 x i8]) align 4 %m7, i1 zeroext %t31)
  %t32 = load i32, ptr %m7, align 4
  %t33 = mul nsw i32 %t32, 100000
  %t34 = add nsw i32 %t28, %t33
  %t35 = load i8, ptr %v29, align 1
  %t36 = trunc i8 %t35 to i1
  %t37 = call i32 @"?number@@YAH_N@Z"(i1 zeroext %t36)
  %t38 = mul nsw i32 %t37, 1000000
  %t39 = add nsw i32 %t34, %t38
  call void @"??1C@@QEAA@XZ"(ptr %m7)
  call void @"??1C@@QEAA@XZ"(ptr %m6)
  call void @"??1C@@QEAA@XZ"(ptr %v31)
  ret i32 %t39
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?ended@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1C@@QEAA@XZ" = comdat any

define internal i32 @"?taken@@YAHUC@@@Z"(i32 %a0) {
L0:
  %v21 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  call void @"??1C@@QEAA@XZ"(ptr %v21)
  ret i32 %t0
}

define internal void @"?returned@@YA?AUC@@_N@Z"(ptr sret([4 x i8]) align 4 %ret, i1 zeroext %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v23 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v23, align 1
  %t1 = load i8, ptr %v23, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call ptr @"??0C@@QEAA@H@Z"(ptr %ret, i32 6)
  br label %L3
L2:
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L4:
  br label %L3
L3:
  ret void
}

define internal void @"?parenthesized@@YA?AUC@@_N@Z"(ptr sret([4 x i8]) align 4 %ret, i1 zeroext %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v25 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v25, align 1
  %t1 = load i8, ptr %v25, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L4:
  br label %L3
L2:
  %t3 = call ptr @"??0C@@QEAA@H@Z"(ptr %ret, i32 5)
  br label %L3
L3:
  ret void
}

define internal i32 @"?number@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v27 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v27, align 1
  %t1 = load i8, ptr %v27, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L4:
  br label %L3
L3:
  %t3 = phi i32 [ 4, %L1 ], [ poison, %L4 ]
  ret i32 %t3
}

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

