target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [16 x i8], align 8
  %v43 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 6, ptr %v41, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v42, i8 0, i64 16, i1 false)
  store float 0x3FF0000000000000, ptr %v42, align 4
  %t0 = getelementptr inbounds i8, ptr %v42, i64 8
  %t1 = call ptr @"??0?$OPtr@UEffect@@@@QEAA@PEAUEffect@@@Z"(ptr %t0, ptr %v41)
  %t2 = call ptr @"??0Reverb@@QEAA@XZ"(ptr %v43)
  call void @"?Set@Device@@QEAAXAEBUSettings@@@Z"(ptr %v43, ptr %v42)
  %t3 = load i32, ptr %v43, align 4
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??0?$OPtr@UEffect@@@@QEAA@PEAUEffect@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$OPtr@UEffect@@@@QEAA@PEAUEffect@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Reverb@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = sitofp i32 0 to double
  store double %t3, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Reverb@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?Set@Device@@QEAAXAEBUSettings@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = call ptr @"??B?$OPtr@UEffect@@@@QEBAPEAUEffect@@XZ"(ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call ptr @"??4Reverb@@QEAAAEAU0@PEAUEffect@@@Z"(ptr %t3, ptr %t2)
  ret void
}

$"?Set@Device@@QEAAXAEBUSettings@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$OPtr@UEffect@@@@QEBAPEAUEffect@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$OPtr@UEffect@@@@QEBAPEAUEffect@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4Reverb@@QEAAAEAU0@PEAUEffect@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v33, align 8
  %t3 = load i32, ptr %t2, align 4
  br label %L3
L2:
  %t4 = sub nsw i32 0, 1
  br label %L3
L3:
  %t5 = phi i32 [ %t3, %L1 ], [ %t4, %L2 ]
  %t6 = load ptr, ptr %this.addr, align 8
  store i32 %t5, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??4Reverb@@QEAAAEAU0@PEAUEffect@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

