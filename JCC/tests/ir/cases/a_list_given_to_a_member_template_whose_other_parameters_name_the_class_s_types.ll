target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %v63 = alloca [16 x i8], align 8
  %v64 = alloca i32, align 4
  %v65 = alloca i32, align 4
  %v66 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v63, i8 0, i64 16, i1 false)
  store i32 0, ptr %v64, align 4
  store i32 40, ptr %v65, align 4
  %t0 = call ptr @"??0Box@@QEAA@PEAH@Z"(ptr %v66, ptr %v64)
  %t1 = load i32, ptr %v65, align 4
  %t2 = call ptr @"??$mv@UBox@@@@YA$$QEAUBox@@AEAU0@@Z"(ptr %v66)
  %t3 = call ptr @"??0Item@@QEAA@PEAHI$$QEAUBox@@@Z"(ptr %m0, ptr %v64, i32 %t1, ptr %t2)
  %t4 = call i32 @"?Insert@?$Arr@UItem@@UAlloc@@@@QEAAH$$QEAUItem@@H@Z"(ptr %v63, ptr %m0, i32 2)
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0Box@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v45, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Box@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UBox@@@@YA$$QEAUBox@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  ret ptr %t0
}

$"??$mv@UBox@@@@YA$$QEAUBox@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Item@@QEAA@PEAHI$$QEAUBox@@@Z"(ptr %this, ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca i32, align 4
  %v57 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  store i32 %a1, ptr %v56, align 4
  store ptr %a2, ptr %v57, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v55, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v56, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 16
  %t6 = load ptr, ptr %v57, align 8
  %t7 = call ptr @"??$mv@UBox@@@@YA$$QEAUBox@@AEAU0@@Z"(ptr %t6)
  %t8 = call ptr @"??0Box@@QEAA@$$QEAU0@@Z"(ptr %t5, ptr %t7)
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Item@@QEAA@PEAHI$$QEAUBox@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Insert@?$Arr@UItem@@UAlloc@@@@QEAAH$$QEAUItem@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  store i32 %a1, ptr %v33, align 4
  %t0 = load ptr, ptr %v32, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v33, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?Insert@?$Arr@UItem@@UAlloc@@@@QEAAH$$QEAUItem@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Box@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v47, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %v47, align 8
  store ptr null, ptr %t4, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Box@@QEAA@$$QEAU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

