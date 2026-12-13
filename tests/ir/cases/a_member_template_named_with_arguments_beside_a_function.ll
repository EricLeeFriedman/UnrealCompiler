target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [16 x i8], align 8
  %v43 = alloca [4 x i8], align 4
  store i32 7, ptr %v41, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v42, i8 0, i64 16, i1 false)
  call void @"??$Bind@H@@YAXPEAUDI@@AEAU?$Del@UDI@@@@@Z"(ptr %v41, ptr %v42)
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  store i32 0, ptr %v43, align 4
  %t0 = getelementptr inbounds i8, ptr %v42, i64 8
  %t1 = load ptr, ptr %t0, align 8
  call void %t1(ptr %v41, ptr %v43)
  %t2 = load i32, ptr %v43, align 4
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$Bind@H@@YAXPEAUDI@@AEAU?$Del@UDI@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load ptr, ptr %v36, align 8
  call void @"??$BindU@UDI@@@?$Del@UDI@@@@QEAAXPEAUDI@@P81@EAAXAEAUCtx@@@Z@Z"(ptr %t0, ptr %t1, ptr @"??$GetSolverTime@H@DI@@QEAAXAEAUCtx@@@Z")
  ret void
}

$"??$Bind@H@@YAXPEAUDI@@AEAU?$Del@UDI@@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$GetSolverTime@H@DI@@QEAAXAEAUCtx@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 %t2, 4
  %t4 = load ptr, ptr %v31, align 8
  %t5 = trunc i64 %t3 to i32
  store i32 %t5, ptr %t4, align 4
  ret void
}

$"??$GetSolverTime@H@DI@@QEAAXAEAUCtx@@@Z" = comdat any

define linkonce_odr dso_local void @"??$BindU@UDI@@@?$Del@UDI@@@@QEAAXPEAUDI@@P81@EAAXAEAUCtx@@@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %t1, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store ptr %t2, ptr %t4, align 8
  ret void
}

$"??$BindU@UDI@@@?$Del@UDI@@@@QEAAXPEAUDI@@P81@EAAXAEAUCtx@@@Z@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

