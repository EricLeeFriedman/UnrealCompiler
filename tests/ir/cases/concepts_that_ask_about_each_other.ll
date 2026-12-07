target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??6@YAAEAUBuilder@@AEAU0@AEBUText@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v71 = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  store ptr %a0, ptr %v71, align 8
  store ptr %a1, ptr %v72, align 8
  %t0 = load ptr, ptr %v72, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v71, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %v71, align 8
  ret ptr %t5
}

define dso_local void @"?put@@YAXUSlot@@AEAPEAUG@@@Z"(i64 %a0, ptr %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v101 = alloca [8 x i8], align 8
  %v102 = alloca ptr, align 8
  store i64 %a0, ptr %v101, align 8
  store ptr %a1, ptr %v102, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v101, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  %t1 = load ptr, ptr %v102, align 8
  call void @"??$?6PEAUF@@$0A@@@YAXUSlot@@AEAPEAUF@@@Z"(i64 %t0, ptr %t1)
  ret void
}

define dso_local i32 @"?local_class@@YAHH@Z"(i32 %a0) {
L0:
  %v104 = alloca i32, align 4
  %v110 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v104, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v110, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v104, align 4
  store i32 %t0, ptr %v110, align 4
  %t1 = getelementptr inbounds i8, ptr %v110, i64 4
  %t2 = load i32, ptr %v104, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr %v110, align 4
  %t5 = getelementptr inbounds i8, ptr %v110, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v112 = alloca [4 x i8], align 4
  %v113 = alloca [8 x i8], align 8
  %v114 = alloca [8 x i8], align 4
  %v115 = alloca ptr, align 8
  %v116 = alloca i32, align 4
  %v117 = alloca i8, align 1
  %v118 = alloca [4 x i8], align 4
  %v119 = alloca [4 x i8], align 4
  %v120 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v112, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v113, i8 0, i64 8, i1 false)
  store ptr %v112, ptr %v113, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v114, i8 0, i64 8, i1 false)
  store i32 41, ptr %v114, align 4
  %t0 = getelementptr inbounds i8, ptr %v114, i64 4
  store i32 0, ptr %t0, align 4
  store ptr %v114, ptr %v115, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v113, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  call void @"?put@@YAXUSlot@@AEAPEAUG@@@Z"(i64 %t1, ptr %v115)
  store i32 1, ptr %v116, align 4
  call void @"??6Slot@@QEAAXAEAH@Z"(ptr %v113, ptr %v116)
  %t2 = trunc i32 0 to i8
  store i8 %t2, ptr %v117, align 1
  %t3 = call ptr @"??$?6D$0A@@@YAAEAUArch@@AEAU0@AEAD@Z"(ptr %v112, ptr %v117)
  call void @llvm.memset.p0.i64(ptr align 4 %v118, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v119, i8 0, i64 4, i1 false)
  store i32 5, ptr %v119, align 4
  %t4 = call ptr @"??6@YAAEAUBuilder@@AEAU0@AEBUText@@@Z"(ptr %v118, ptr %v119)
  call void @llvm.memset.p0.i64(ptr align 4 %v120, i8 0, i64 8, i1 false)
  call void @"?set@Vec@@QEAAXH@Z"(ptr %v120, i32 3)
  %t5 = load i32, ptr %v112, align 4
  %t6 = load i8, ptr %v117, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  %t10 = load i32, ptr %v118, align 4
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?sum@Vec@@QEBAHXZ"(ptr %v120)
  %t14 = mul nsw i32 %t13, 10000
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"?local_class@@YAHH@Z"(i32 6)
  %t17 = mul nsw i32 %t16, 1000000
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

define linkonce_odr dso_local void @"??$?6PEAUF@@$0A@@@YAXUSlot@@AEAPEAUF@@@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v83 = alloca [8 x i8], align 8
  %v84 = alloca ptr, align 8
  store i64 %a0, ptr %v83, align 8
  store ptr %a1, ptr %v84, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load ptr, ptr %v84, align 8
  %t2 = call ptr @"??6Arch@@QEAAAEAU0@AEAPEAUF@@@Z"(ptr %t0, ptr %t1)
  ret void
}

$"??$?6PEAUF@@$0A@@@YAXUSlot@@AEAPEAUF@@@Z" = comdat any

define linkonce_odr dso_local void @"??6Slot@@QEAAXAEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v67, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v67, align 8
  %t3 = call ptr @"??6Arch@@QEAAAEAU0@AEAH@Z"(ptr %t1, ptr %t2)
  ret void
}

$"??6Slot@@QEAAXAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6D$0A@@@YAAEAUArch@@AEAU0@AEAD@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v76 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %v80 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v76, align 8
  store ptr %a1, ptr %v77, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v80, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v76, align 8
  store ptr %t0, ptr %v80, align 8
  %t1 = load ptr, ptr %v77, align 8
  call void @"??6Slot@@QEAAXAEAD@Z"(ptr %v80, ptr %t1)
  %t2 = load ptr, ptr %v76, align 8
  ret ptr %t2
}

$"??$?6D$0A@@@YAAEAUArch@@AEAU0@AEAD@Z" = comdat any

define linkonce_odr dso_local void @"?set@Vec@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v99 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v99, align 4
  %t0 = load i32, ptr %v99, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  %t2 = load i32, ptr %v99, align 4
  %t3 = add nsw i32 %t2, 1
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  store i32 %t3, ptr %t7, align 4
  ret void
}

$"?set@Vec@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?sum@Vec@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

$"?sum@Vec@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??6Arch@@QEAAAEAU0@AEAPEAUF@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??6Arch@@QEAAAEAU0@AEAPEAUF@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??6Arch@@QEAAAEAU0@AEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v62, align 8
  %t0 = load ptr, ptr %v62, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??6Arch@@QEAAAEAU0@AEAH@Z" = comdat any

define linkonce_odr dso_local void @"??6Slot@@QEAAXAEAD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = trunc i32 1 to i8
  store i8 %t1, ptr %t0, align 1
  ret void
}

$"??6Slot@@QEAAXAEAD@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

