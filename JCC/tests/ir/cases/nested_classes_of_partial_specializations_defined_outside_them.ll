target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v67 = alloca [4 x i8], align 4
  %v68 = alloca [4 x i8], align 4
  %v69 = alloca [4 x i8], align 4
  %v70 = alloca [16 x i8], align 8
  %v71 = alloca [8 x i8], align 8
  %v72 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v67, i8 0, i64 4, i1 false)
  store i32 5, ptr %v67, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 4, i1 false)
  store i32 7, ptr %v68, align 4
  %t0 = call ptr @"??0?$Eval@U?$Neg@H@@UIteratorBased@@@@QEAA@AEBU?$Neg@H@@@Z"(ptr %v69, ptr %v67)
  %t1 = call ptr @"??0?$Eval@U?$Twice@H@@UIteratorBased@@@@QEAA@AEBU?$Twice@H@@@Z"(ptr %v70, ptr %v68)
  %t2 = call ptr @"??0It@?$Eval@U?$Neg@H@@UIteratorBased@@@@QEAA@AEBU1@@Z"(ptr %v71, ptr %v69)
  %t3 = call ptr @"??0It@?$Eval@U?$Twice@H@@UIteratorBased@@@@QEAA@AEBU1@@Z"(ptr %v72, ptr %v70)
  %t4 = call i32 @"?value@It@?$Eval@U?$Neg@H@@UIteratorBased@@@@QEBAHXZ"(ptr %v71)
  %t5 = mul nsw i32 %t4, 100
  %t6 = call i32 @"?value@It@?$Eval@U?$Twice@H@@UIteratorBased@@@@QEBAHXZ"(ptr %v72)
  %t7 = add nsw i32 %t5, %t6
  %t8 = trunc i64 16 to i32
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0?$Eval@U?$Neg@H@@UIteratorBased@@@@QEAA@AEBU?$Neg@H@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Eval@U?$Neg@H@@UIteratorBased@@@@QEAA@AEBU?$Neg@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Eval@U?$Twice@H@@UIteratorBased@@@@QEAA@AEBU?$Twice@H@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v47, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Eval@U?$Twice@H@@UIteratorBased@@@@QEAA@AEBU?$Twice@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0It@?$Eval@U?$Neg@H@@UIteratorBased@@@@QEAA@AEBU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v55, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0It@?$Eval@U?$Neg@H@@UIteratorBased@@@@QEAA@AEBU1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0It@?$Eval@U?$Twice@H@@UIteratorBased@@@@QEAA@AEBU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v63, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0It@?$Eval@U?$Twice@H@@UIteratorBased@@@@QEAA@AEBU1@@Z" = comdat any

define linkonce_odr dso_local i32 @"?value@It@?$Eval@U?$Neg@H@@UIteratorBased@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sub nsw i32 0, %t2
  ret i32 %t3
}

$"?value@It@?$Eval@U?$Neg@H@@UIteratorBased@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?value@It@?$Eval@U?$Twice@H@@UIteratorBased@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 2, %t2
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

$"?value@It@?$Eval@U?$Twice@H@@UIteratorBased@@@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

