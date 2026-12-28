target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?room@@3PADA" = internal global [16 x i8] zeroinitializer, align 16

define dso_local i32 @"?before@@YAHAEBV?$Fu@$$A6AXH@Z@@@Z"(ptr %a0) {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = call i32 @"?go@?$RB@$$A6AXH@Z@@QEBAHXZ"(ptr %t0)
  ret i32 %t1
}

define dso_local ptr @"?copy@@YAPEAV?$Fu@$$A6AXH@Z@@PEAXAEBV1@@Z"(ptr %a0, ptr %a1) {
L0:
  %v56 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  store ptr %a1, ptr %v58, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load ptr, ptr %v58, align 8
  %t2 = call ptr @"??0?$RB@$$A6AXH@Z@@QEAA@AEBU0@@Z"(ptr %t0, ptr %t1)
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v63 = alloca [16 x i8], align 8
  %v64 = alloca i32, align 4
  %v66 = alloca ptr, align 8
  %t0 = call ptr @"??0?$Fu@$$A6AXH@Z@@QEAA@XZ"(ptr %v63)
  store i32 4, ptr %v63, align 4
  %t1 = call i32 @"?before@@YAHAEBV?$Fu@$$A6AXH@Z@@@Z"(ptr %v63)
  store i32 %t1, ptr %v64, align 4
  %t2 = call ptr @"?copy@@YAPEAV?$Fu@$$A6AXH@Z@@PEAXAEBV1@@Z"(ptr @"?room@@3PADA", ptr %v63)
  store ptr %t2, ptr %v66, align 8
  %t3 = load i32, ptr %v64, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = load ptr, ptr %v66, align 8
  %t6 = call i32 @"?go@?$RB@$$A6AXH@Z@@QEBAHXZ"(ptr %t5)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  %t9 = load ptr, ptr %v66, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"?go@?$RB@$$A6AXH@Z@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?copies@?$RB@$$A6AXH@Z@@2HA", align 4
  ret i32 %t0
}

$"?go@?$RB@$$A6AXH@Z@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$RB@$$A6AXH@Z@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v31, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = call ptr @"??0FS@@QEAA@XZ"(ptr %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load ptr, ptr %v31, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  call void @"?BindCopy@FS@@QEAAXAEBU1@@Z"(ptr %t7, ptr %t9)
  %t10 = load i32, ptr @"?copies@?$RB@$$A6AXH@Z@@2HA", align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr @"?copies@?$RB@$$A6AXH@Z@@2HA", align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0?$RB@$$A6AXH@Z@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Fu@$$A6AXH@Z@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = call ptr @"??0FS@@QEAA@XZ"(ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Fu@$$A6AXH@Z@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0FS@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0FS@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?BindCopy@FS@@QEAAXAEBU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %t2, align 8
  ret void
}

$"?BindCopy@FS@@QEAAXAEBU1@@Z" = comdat any

$"?copies@?$RB@$$A6AXH@Z@@2HA" = comdat any

@"?copies@?$RB@$$A6AXH@Z@@2HA" = linkonce_odr dso_local global i32 zeroinitializer, comdat, align 4

