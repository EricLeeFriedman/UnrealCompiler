target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v61 = alloca [4 x i8], align 4
  %v62 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v61, i8 0, i64 4, i1 false)
  store float 0x4010000000000000, ptr %v62, align 4
  call void @"??$Add@UCol@@@S@@QEAAXH$$QEAUCol@@@Z"(ptr %v61, i32 3, ptr %v62)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  call void @"??$Add@UDyn@@@S@@QEAAXH$$QEAUDyn@@@Z"(ptr %v61, i32 2, ptr %m0)
  call void @"??$Add@W4Kind@@@S@@QEAAXHW4Kind@@@Z"(ptr %v61, i32 1, i32 5)
  %t0 = load i32, ptr %v61, align 4
  ret i32 %t0
}

define linkonce_odr dso_local void @"??$Add@UCol@@@S@@QEAAXH$$QEAUCol@@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca i32, align 4
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v46, align 4
  store ptr %a1, ptr %v47, align 8
  %t0 = load i32, ptr %v46, align 4
  %t1 = load ptr, ptr %v47, align 8
  %t2 = load float, ptr %t1, align 4
  %t3 = fptosi float %t2 to i32
  %t4 = add nsw i32 %t0, %t3
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, %t4
  store i32 %t7, ptr %t5, align 4
  ret void
}

$"??$Add@UCol@@@S@@QEAAXH$$QEAUCol@@@Z" = comdat any

define linkonce_odr dso_local void @"??$Add@UDyn@@@S@@QEAAXH$$QEAUDyn@@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %v52 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v51, align 4
  store ptr %a1, ptr %v52, align 8
  %t0 = load i32, ptr %v51, align 4
  %t1 = mul nsw i32 100, %t0
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

$"??$Add@UDyn@@@S@@QEAAXH$$QEAUDyn@@@Z" = comdat any

define linkonce_odr dso_local void @"??$Add@W4Kind@@@S@@QEAAXHW4Kind@@@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v56, align 4
  store i32 %a1, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  %t1 = mul nsw i32 10000, %t0
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

$"??$Add@W4Kind@@@S@@QEAAXHW4Kind@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

