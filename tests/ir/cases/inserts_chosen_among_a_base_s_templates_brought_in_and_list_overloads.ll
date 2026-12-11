target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v94 = alloca [4 x i8], align 4
  %v95 = alloca [4 x i8], align 4
  %v96 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v94, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v94, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v95, i8 0, i64 4, i1 false)
  store i32 3, ptr %v95, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v96, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v96, ptr align 4 %v95, i64 4, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v96, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 1, ptr %t0, align 4
  %t1 = call ptr @"??$move_it@UV@@@@YA$$QEAUV@@AEAU0@@Z"(ptr %v96)
  %t2 = call i32 @"??$insert@$0A@$0A@@?$Tree@UTraits@@@@QEAAH$$QEAUV@@@Z"(ptr %v94, ptr %t1)
  %t3 = call i32 @"??$insert@AEAUV@@$0A@@?$Map@UTraits@@@@QEAAHAEAUV@@@Z"(ptr %v94, ptr %v96)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v95, i64 4, i1 false)
  %t4 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 4, i1 false)
  %t5 = call i32 @"??$insert@$0A@$0A@@?$Tree@UTraits@@@@QEAAH$$QEAUV@@@Z"(ptr %v94, ptr %m0)
  %t6 = load i32, ptr %v94, align 4
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??$move_it@UV@@@@YA$$QEAUV@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  ret ptr %t0
}

$"??$move_it@UV@@@@YA$$QEAUV@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$insert@$0A@$0A@@?$Tree@UTraits@@@@QEAAH$$QEAUV@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = load ptr, ptr %v72, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  %t6 = load i32, ptr %t3, align 4
  ret i32 %t6
}

$"??$insert@$0A@$0A@@?$Tree@UTraits@@@@QEAAH$$QEAUV@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$insert@AEAUV@@$0A@@?$Map@UTraits@@@@QEAAHAEAUV@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v90 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v90, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

$"??$insert@AEAUV@@$0A@@?$Map@UTraits@@@@QEAAHAEAUV@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

