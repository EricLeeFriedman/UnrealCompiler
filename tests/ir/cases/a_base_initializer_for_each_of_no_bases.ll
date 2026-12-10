target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?none@@YAHXZ"() {
L0:
  %v36 = alloca [4 x i8], align 4
  %t0 = call ptr @"??$?0$$V@?$Parms@$$A6AXXZU?$Seq@$S@@@@QEAA@XZ"(ptr %v36)
  %t1 = load i32, ptr %v36, align 4
  ret i32 %t1
}

define dso_local i32 @"?two@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  %v42 = alloca [12 x i8], align 4
  store i32 %a0, ptr %v37, align 4
  store i32 %a1, ptr %v38, align 4
  %t0 = call ptr @"??$?0AEAHAEAH@?$Parms@$$A6AXHH@ZU?$Seq@$0A@$00@@@@QEAA@AEAH0@Z"(ptr %v42, ptr %v37, ptr %v38)
  %t1 = load i32, ptr %v42, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = getelementptr inbounds i8, ptr %v42, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = getelementptr inbounds i8, ptr %v42, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?none@@YAHXZ"()
  %t1 = call i32 @"?two@@YAHHH@Z"(i32 4, i32 5)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??$?0$$V@?$Parms@$$A6AXXZU?$Seq@$S@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 0 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0$$V@?$Parms@$$A6AXXZU?$Seq@$S@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAHAEAH@?$Parms@$$A6AXHH@ZU?$Seq@$0A@$00@@@@QEAA@AEAH0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  store ptr %a1, ptr %v46, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  %t1 = load ptr, ptr %v45, align 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 4, i1 false)
  %t4 = load ptr, ptr %v46, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = trunc i64 2 to i32
  store i32 %t8, ptr %t7, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??$?0AEAHAEAH@?$Parms@$$A6AXHH@ZU?$Seq@$0A@$00@@@@QEAA@AEAH0@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

