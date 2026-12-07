target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v90 = alloca [4 x i8], align 4
  %v91 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v90, i8 0, i64 4, i1 false)
  store i32 7, ptr %v90, align 4
  call void @"??$Bind@UW@@$$V@?$TAttribute@H@@QEAAXPEAUW@@P81@EBAHXZ@Z"(ptr %v91, ptr %v90, ptr @"?get@W@@QEBAHXZ")
  %t0 = load i32, ptr %v91, align 4
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?get@W@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@W@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??$Bind@UW@@$$V@?$TAttribute@H@@QEAAXPEAUW@@P81@EBAHXZ@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  %v81 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v79, align 8
  store ptr %a1, ptr %v81, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v79, align 8
  %t2 = load ptr, ptr %v81, align 8
  call void @"??$BindSP@UW@@$$V@?$TReg@$$A6AHXZ@@QEAAXPEBUW@@P81@EBAHXZ@Z"(ptr %t0, ptr %t1, ptr %t2)
  ret void
}

$"??$Bind@UW@@$$V@?$TAttribute@H@@QEAAXPEAUW@@P81@EBAHXZ@Z" = comdat any

define linkonce_odr dso_local void @"??$BindSP@UW@@$$V@?$TReg@$$A6AHXZ@@QEAAXPEBUW@@P81@EBAHXZ@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v65, align 8
  store ptr %a1, ptr %v68, align 8
  %t0 = load ptr, ptr %v65, align 8
  %t1 = load ptr, ptr %v68, align 8
  %t2 = call i32 %t1(ptr %t0)
  %t3 = add nsw i32 2, %t2
  %t4 = load ptr, ptr %this.addr, align 8
  store i32 %t3, ptr %t4, align 4
  ret void
}

$"??$BindSP@UW@@$$V@?$TReg@$$A6AHXZ@@QEAAXPEBUW@@P81@EBAHXZ@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

