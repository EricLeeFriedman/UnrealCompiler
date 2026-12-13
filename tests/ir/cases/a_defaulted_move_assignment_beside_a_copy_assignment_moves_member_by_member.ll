target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?copies@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca i32, align 4
  %v42 = alloca [8 x i8], align 8
  %v43 = alloca [8 x i8], align 8
  %v44 = alloca [8 x i8], align 8
  store i32 4, ptr %v41, align 4
  %t0 = call ptr @"??0?$Del@H@@QEAA@XZ"(ptr %v42)
  store ptr %v41, ptr %v42, align 8
  %t1 = call ptr @"??0?$Del@H@@QEAA@XZ"(ptr %v43)
  %t2 = call ptr @"??4?$Del@H@@QEAAAEAU0@AEBU0@@Z"(ptr %v43, ptr %v42)
  %t3 = call ptr @"??0?$Del@H@@QEAA@AEBU0@@Z"(ptr %v44, ptr %v42)
  %t4 = load ptr, ptr %v43, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v44, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr @"?copies@@3HA", align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??0?$Del@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Base@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Del@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4?$Del@H@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v31, align 8
  call void @"?CopyFrom@?$Del@H@@QEAAXAEBU1@@Z"(ptr %t0, ptr %t1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??4?$Del@H@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Del@H@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Base@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %v29, align 8
  call void @"?CopyFrom@?$Del@H@@QEAAXAEBU1@@Z"(ptr %t3, ptr %t4)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Del@H@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Base@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Base@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?CopyFrom@?$Del@H@@QEAAXAEBU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v39 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = icmp eq ptr %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  ret void
L2:
  %t3 = load i32, ptr @"?copies@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?copies@@3HA", align 4
  %t5 = call ptr @"??0?$Del@H@@QEAA@XZ"(ptr %v39)
  %t6 = load ptr, ptr %v37, align 8
  %t7 = load ptr, ptr %t6, align 8
  store ptr %t7, ptr %v39, align 8
  %t8 = call ptr @"??$MoveTemp@U?$Del@H@@@@YA$$QEAU?$Del@H@@AEAU0@@Z"(ptr %v39)
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = call ptr @"??4Base@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t9, ptr %t8)
  ret void
}

$"?CopyFrom@?$Del@H@@QEAAXAEBU1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$MoveTemp@U?$Del@H@@@@YA$$QEAU?$Del@H@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$MoveTemp@U?$Del@H@@@@YA$$QEAU?$Del@H@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Base@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %t2, align 8
  %t3 = load ptr, ptr %v21, align 8
  store ptr null, ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4Base@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

