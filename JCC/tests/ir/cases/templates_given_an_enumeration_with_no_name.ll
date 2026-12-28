target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca i32, align 4
  %v30 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [4 x i8], align 4
  store i32 4294967295, ptr %v29, align 4
  %t0 = call ptr @"??0?$T@H@@QEAA@H@Z"(ptr %v30, i32 3)
  %t1 = call ptr @"??0?$T@W4<unnamed-enum-INDEX_NONE>@?A0x74C3D617@@@@QEAA@W4<unnamed-enum-INDEX_NONE>@?A0x74C3D617@@@Z"(ptr %v32, i32 4294967295)
  %t2 = call ptr @"??$?0W4<unnamed-enum-INDEX_NONE>@?A0x74C3D617@@@?$T@H@@QEAA@AEBU?$T@W4<unnamed-enum-INDEX_NONE>@?A0x74C3D617@@@@@Z"(ptr %v33, ptr %v32)
  %t3 = load i32, ptr %v33, align 4
  %t4 = call i32 @"??$g@W4<unnamed-enum-INDEX_NONE>@?A0x74C3D617@@@@YAHW4<unnamed-enum-INDEX_NONE>@?A0x74C3D617@@@Z"(i32 4294967295)
  %t5 = add nsw i32 %t3, %t4
  %t6 = add nsw i32 %t5, 2
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0?$T@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0?$T@H@@QEAA@H@Z" = comdat any

define internal ptr @"??0?$T@W4<unnamed-enum-INDEX_NONE>@?A0x74C3D617@@@@QEAA@W4<unnamed-enum-INDEX_NONE>@?A0x74C3D617@@@Z"(ptr %this, i32 %a0) {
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

define internal ptr @"??$?0W4<unnamed-enum-INDEX_NONE>@?A0x74C3D617@@@?$T@H@@QEAA@AEBU?$T@W4<unnamed-enum-INDEX_NONE>@?A0x74C3D617@@@@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

define internal i32 @"??$g@W4<unnamed-enum-INDEX_NONE>@?A0x74C3D617@@@@YAHW4<unnamed-enum-INDEX_NONE>@?A0x74C3D617@@@Z"(i32 %a0) {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  ret i32 %t0
}

