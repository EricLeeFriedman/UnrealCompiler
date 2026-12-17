target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?thrower@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v11, align 4
  store i32 %t2, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  ret i32 0
}

define internal double @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = call i32 @"?thrower@@YAHH@Z"(i32 %t0)
  %t2 = sitofp i32 %t1 to double
  ret double %t2
}

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [64 x i8], align 32
  %v14 = alloca [1 x i8], align 1
  %v16 = alloca double, align 8
  %v17 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v14, ptr align 1 %m0, i64 1, i1 false)
  %t0 = invoke double @"lambda.0"(ptr %v14, i32 7)
          to label %L5 unwind label %L1
L5:
  store double %t0, ptr %v16, align 8
  %t1 = load double, ptr %v16, align 8
  %t2 = fptosi double %t1 to i32
  %t3 = add nsw i32 %t2, 100
  ret i32 %t3
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr %v17]
  %t4 = load i32, ptr %v17, align 4
  store i32 %t4, ptr %m1
  catchret from %cp3 to label %L4
L4:
  %t5 = load i32, ptr %m1
  ret i32 %t5
L2:
  unreachable
}

declare void @_CxxThrowException(ptr, ptr)

declare i32 @__CxxFrameHandler3(...)

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

