target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v52 = alloca [4 x i8], align 4
  %v53 = alloca [16 x i8], align 8
  %v54 = alloca [4 x i8], align 4
  %v55 = alloca ptr, align 8
  store i32 5, ptr %v52, align 4
  %t0 = getelementptr inbounds i8, ptr %v53, i64 8
  store i32 0, ptr %v53, align 4
  %t1 = getelementptr inbounds i8, ptr %v53, i64 8
  store ptr %v52, ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 4, i1 false)
  store i32 0, ptr %v54, align 4
  store ptr %v53, ptr %v55, align 8
  %t2 = getelementptr inbounds i8, ptr %v53, i64 8
  %t3 = load ptr, ptr %v55, align 8
  call void @"??$Add@UUClass@@@Collector@@QEAAXAEAU?$TObjectPtr@UUClass@@@@PEBUUObject@@@Z"(ptr %v54, ptr %t2, ptr %t3)
  %t4 = load i32, ptr %v54, align 4
  ret i32 %t4
}

define linkonce_odr dso_local void @"??$Add@UUClass@@@Collector@@QEAAXAEAU?$TObjectPtr@UUClass@@@@PEBUUObject@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v39, align 8
  %t2 = load ptr, ptr %v40, align 8
  call void @"?Handle@Collector@@QEAAXAEAPEAUUObject@@PEBU2@@Z"(ptr %t0, ptr %t1, ptr %t2)
  ret void
}

$"??$Add@UUClass@@@Collector@@QEAAXAEAU?$TObjectPtr@UUClass@@@@PEBUUObject@@@Z" = comdat any

define linkonce_odr dso_local void @"?Handle@Collector@@QEAAXAEAPEAUUObject@@PEBU2@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v26, align 8
  %t4 = icmp ne ptr %t3, null
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, %t6
  store i32 %t9, ptr %t7, align 4
  ret void
}

$"?Handle@Collector@@QEAAXAEAPEAUUObject@@PEBU2@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

