target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v76 = alloca [4 x i8], align 4
  call void @"?Construct@?$STableRow@H@@QEAAXXZ"(ptr %v76)
  %t0 = load i32, ptr %v76, align 4
  ret i32 %t0
}

define linkonce_odr dso_local void @"?Construct@?$STableRow@H@@QEAAXXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [32 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??$?0U?$STableRow@H@@@?$TAttribute@PEBUFBrush@@@@QEAA@PEAU?$STableRow@H@@P81@EBAPEBUFBrush@@XZ@Z"(ptr %m0, ptr %t1, ptr @"?GetBorder@?$STableRow@H@@QEBAPEBUFBrush@@XZ")
  call void @"?SetBorderImage@?$STableRow@H@@QEAAXU?$TAttribute@PEBUFBrush@@@@@Z"(ptr %t0, ptr %m0)
  ret void
}

$"?Construct@?$STableRow@H@@QEAAXXZ" = comdat any

define linkonce_odr dso_local ptr @"?GetBorder@?$STableRow@H@@QEBAPEBUFBrush@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"?GetBorder@?$STableRow@H@@QEBAPEBUFBrush@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0U?$STableRow@H@@@?$TAttribute@PEBUFBrush@@@@QEAA@PEAU?$STableRow@H@@P81@EBAPEBUFBrush@@XZ@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  store ptr %a1, ptr %v57, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = zext i1 true to i8
  store i8 %t3, ptr %t2, align 1
  %t4 = getelementptr inbounds i8, ptr %t1, i64 16
  %t5 = load ptr, ptr %v56, align 8
  %t6 = load ptr, ptr %v57, align 8
  call void @"??$CreateSP@U?$STableRow@H@@@?$TDelegate@$$A6APEBUFBrush@@XZ@@SA?AV0@PEAU?$STableRow@H@@P81@EBAPEBUFBrush@@XZ@Z"(ptr sret([16 x i8]) align 8 %t4, ptr %t5, ptr %t6)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0U?$STableRow@H@@@?$TAttribute@PEBUFBrush@@@@QEAA@PEAU?$STableRow@H@@P81@EBAPEBUFBrush@@XZ@Z" = comdat any

define linkonce_odr dso_local void @"?SetBorderImage@?$STableRow@H@@QEAAXU?$TAttribute@PEBUFBrush@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = load ptr, ptr %v72, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = zext i1 %t3 to i32
  store i32 %t5, ptr %t4, align 4
  ret void
}

$"?SetBorderImage@?$STableRow@H@@QEAAXU?$TAttribute@PEBUFBrush@@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$CreateSP@U?$STableRow@H@@@?$TDelegate@$$A6APEBUFBrush@@XZ@@SA?AV0@PEAU?$STableRow@H@@P81@EBAPEBUFBrush@@XZ@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v45 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v41, align 8
  store ptr %a1, ptr %v42, align 8
  %t0 = load ptr, ptr %v41, align 8
  store ptr %t0, ptr %v45, align 8
  %t1 = getelementptr inbounds i8, ptr %v45, i64 8
  store i32 1, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v45, i64 16, i1 false)
  ret void
}

$"??$CreateSP@U?$STableRow@H@@@?$TDelegate@$$A6APEBUFBrush@@XZ@@SA?AV0@PEAU?$STableRow@H@@P81@EBAPEBUFBrush@@XZ@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

