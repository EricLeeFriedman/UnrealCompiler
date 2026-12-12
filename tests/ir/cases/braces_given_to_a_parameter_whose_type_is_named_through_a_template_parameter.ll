target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v75 = alloca [4 x i8], align 4
  %v76 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v75, i8 0, i64 4, i1 false)
  store i32 0, ptr %v75, align 4
  store float 0x3FE0000000000000, ptr %m0, align 4
  %t0 = call i32 @"??$Register@M$0A@@Attrs@@QEAAHHHAEBMW4Flags@@@Z"(ptr %v75, i32 1, i32 1, ptr %m0, i32 1)
  store i32 %t0, ptr %v76, align 4
  store i32 3, ptr %m1, align 4
  %t1 = call i32 @"??$Register@$$BY01H$0A@@Attrs@@QEAAHHHAEBHW4Flags@@@Z"(ptr %v75, i32 2, i32 1, ptr %m1, i32 1)
  %t2 = load i32, ptr %v76, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v76, align 4
  %t4 = load i32, ptr %v75, align 4
  %t5 = load i32, ptr %v76, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$Register@M$0A@@Attrs@@QEAAHHHAEBMW4Flags@@@Z"(ptr %this, i32 %a0, i32 %a1, ptr %a2, i32 %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca i32, align 4
  %v61 = alloca i32, align 4
  %v62 = alloca ptr, align 8
  %v63 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v60, align 4
  store i32 %a1, ptr %v61, align 4
  store ptr %a2, ptr %v62, align 8
  store i32 %a3, ptr %v63, align 4
  %t0 = load i32, ptr %v60, align 4
  %t1 = load i32, ptr %v61, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret i32 1
}

$"??$Register@M$0A@@Attrs@@QEAAHHHAEBMW4Flags@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Register@$$BY01H$0A@@Attrs@@QEAAHHHAEBHW4Flags@@@Z"(ptr %this, i32 %a0, i32 %a1, ptr %a2, i32 %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v68 = alloca i32, align 4
  %v69 = alloca i32, align 4
  %v70 = alloca ptr, align 8
  %v71 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v68, align 4
  store i32 %a1, ptr %v69, align 4
  store ptr %a2, ptr %v70, align 8
  store i32 %a3, ptr %v71, align 4
  %t0 = load i32, ptr %v68, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v69, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load ptr, ptr %v70, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t3, %t6
  %t8 = mul nsw i32 2, 1000
  %t9 = add nsw i32 %t7, %t8
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t11, %t9
  store i32 %t12, ptr %t10, align 4
  ret i32 2
}

$"??$Register@$$BY01H$0A@@Attrs@@QEAAHHHAEBHW4Flags@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

