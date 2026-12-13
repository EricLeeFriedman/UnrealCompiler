target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 4, i1 false)
  store i32 7, ptr %v55, align 4
  %t0 = call ptr @"??0?$Eval@U?$Twice@H@@UIteratorBased@@@@QEAA@AEBU?$Twice@H@@@Z"(ptr %v56, ptr %v55)
  %t1 = call ptr @"??0InnerIt@?$Eval@U?$Twice@H@@UIteratorBased@@@@QEAA@AEBU1@@Z"(ptr %v57, ptr %v56)
  %t2 = call i32 @"?index@InnerIt@?$Eval@U?$Twice@H@@UIteratorBased@@@@QEBAHXZ"(ptr %v57)
  %t3 = call zeroext i1 @"??BInnerIt@?$Eval@U?$Twice@H@@UIteratorBased@@@@QEBA_NXZ"(ptr %v57)
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"??0?$Eval@U?$Twice@H@@UIteratorBased@@@@QEAA@AEBU?$Twice@H@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v42, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Eval@U?$Twice@H@@UIteratorBased@@@@QEAA@AEBU?$Twice@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0InnerIt@?$Eval@U?$Twice@H@@UIteratorBased@@@@QEAA@AEBU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v50, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call ptr @"??0BaseIt@@QEAA@H@Z"(ptr %t0, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 10, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0InnerIt@?$Eval@U?$Twice@H@@UIteratorBased@@@@QEAA@AEBU1@@Z" = comdat any

define linkonce_odr dso_local i32 @"?index@InnerIt@?$Eval@U?$Twice@H@@UIteratorBased@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?index@BaseIt@@QEBAHXZ"(ptr %t0)
  %t2 = sub nsw i32 %t1, 1
  ret i32 %t2
}

$"?index@InnerIt@?$Eval@U?$Twice@H@@UIteratorBased@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BInnerIt@?$Eval@U?$Twice@H@@UIteratorBased@@@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call zeroext i1 @"??BBaseIt@@QEBA_NXZ"(ptr %t0)
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call i32 @"?index@BaseIt@@QEBAHXZ"(ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = icmp slt i32 %t3, %t6
  br label %L2
L2:
  %t8 = phi i1 [ false, %L0 ], [ %t7, %L1 ]
  ret i1 %t8
}

$"??BInnerIt@?$Eval@U?$Twice@H@@UIteratorBased@@@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??0BaseIt@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v30, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0BaseIt@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?index@BaseIt@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?index@BaseIt@@QEBAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BBaseIt@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  ret i1 %t2
}

$"??BBaseIt@@QEBA_NXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

