target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?r@@3HA" = dso_local global i32 1, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca [1 x i8], align 1
  %v32 = alloca [1 x i8], align 1
  %v33 = alloca i32, align 4
  %v34 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0A@@QEAA@XZ"(ptr %v31)
  %t1 = getelementptr inbounds i8, ptr %v31, i64 1
  %t2 = call ptr @"??0B@@QEAA@XZ"(ptr %t1)
  %t3 = call ptr @"??$?0UA@@@A@@QEAA@AEAU0@@Z"(ptr %v32, ptr %v31)
  %t4 = getelementptr inbounds i8, ptr %v32, i64 1
  %t5 = getelementptr inbounds i8, ptr %v31, i64 1
  %t6 = call ptr @"??0B@@QEAA@AEAU0@@Z"(ptr %t4, ptr %t5)
  %t7 = load i32, ptr @"?r@@3HA", align 4
  store i32 %t7, ptr %v33, align 4
  store i32 1, ptr @"?r@@3HA", align 4
  %t8 = call ptr @"??0A@@QEAA@XZ"(ptr %v34)
  %t9 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %v35, ptr %v34)
  %t10 = load i32, ptr %v33, align 4
  %t11 = icmp eq i32 %t10, 0
  br i1 %t11, label %L1, label %L2
L1:
  %t12 = load i32, ptr @"?r@@3HA", align 4
  %t13 = icmp eq i32 %t12, 1
  br label %L2
L2:
  %t14 = phi i1 [ false, %L0 ], [ %t13, %L1 ]
  br i1 %t14, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t15 = phi i32 [ 7, %L3 ], [ 1, %L4 ]
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0B@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UA@@@A@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr @"?r@@3HA", align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UA@@@A@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0B@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0A@@QEAA@AEBU0@@Z" = comdat any

