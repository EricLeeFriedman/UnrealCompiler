target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v51 = alloca [4 x i8], align 1
  %v52 = alloca [1 x i8], align 1
  %v53 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v51, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??$?0UWhite@@@?$FunctionRef@$$A6AXPEAEPEAM@Z@@QEAA@AEAUWhite@@@Z"(ptr %m0, ptr %v52)
  call void @"??$Triangle@$00_J@@YAXPEAEHU?$FunctionRef@$$A6AXPEAEPEAM@Z@@_N@Z"(ptr %v51, i32 1, ptr %m0, i1 zeroext false)
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr %v51, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = zext i8 %t3 to i32
  ret i32 %t4
}

define internal void @"lambda.1"(ptr %closure, ptr %a0, ptr %a1, ptr %a2) {
L0:
  %v29 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v55, align 8
  store ptr %a2, ptr %v56, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load ptr, ptr %v56, align 8
  %t2 = load ptr, ptr %v55, align 8
  call void @"??RWhite@@QEBAXPEAEQEAM@Z"(ptr %t0, ptr %t2, ptr %t1)
  ret void
}

define linkonce_odr dso_local ptr @"??$?0UWhite@@@?$FunctionRef@$$A6AXPEAEPEAM@Z@@QEAA@AEAUWhite@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr @"lambda.1.invoke", ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0UWhite@@@?$FunctionRef@$$A6AXPEAEPEAM@Z@@QEAA@AEAUWhite@@@Z" = comdat any

define linkonce_odr dso_local void @"??$Triangle@$00_J@@YAXPEAEHU?$FunctionRef@$$A6AXPEAEPEAM@Z@@_N@Z"(ptr %a0, i32 %a1, ptr %a2, i1 zeroext %a3) comdat {
L0:
  %v43 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %v45 = alloca ptr, align 8
  %v46 = alloca i8, align 1
  %v49 = alloca [1 x float], align 4
  store ptr %a0, ptr %v43, align 8
  store i32 %a1, ptr %v44, align 4
  store ptr %a2, ptr %v45, align 8
  %t0 = zext i1 %a3 to i8
  store i8 %t0, ptr %v46, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 4, i1 false)
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %v49, i64 %t2
  store float 0x4022000000000000, ptr %t3, align 4
  %t4 = load ptr, ptr %v45, align 8
  %t5 = load ptr, ptr %v43, align 8
  %t6 = load i32, ptr %v44, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  call void @"??R?$FunctionRef@$$A6AXPEAEPEAM@Z@@QEBAXPEAEPEAM@Z"(ptr %t4, ptr %t8, ptr %v49)
  ret void
}

$"??$Triangle@$00_J@@YAXPEAEHU?$FunctionRef@$$A6AXPEAEPEAM@Z@@_N@Z" = comdat any

define linkonce_odr dso_local void @"??RWhite@@QEBAXPEAEQEAM@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load float, ptr %t3, align 4
  %t5 = fptoui float %t4 to i8
  %t6 = load ptr, ptr %v38, align 8
  store i8 %t5, ptr %t6, align 1
  ret void
}

$"??RWhite@@QEBAXPEAEQEAM@Z" = comdat any

define linkonce_odr dso_local void @"??R?$FunctionRef@$$A6AXPEAEPEAM@Z@@QEBAXPEAEPEAM@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  store ptr %a1, ptr %v56, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %v56, align 8
  %t4 = load ptr, ptr %v55, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load ptr, ptr %t5, align 8
  call void %t2(ptr %t6, ptr %t4, ptr %t3)
  ret void
}

$"??R?$FunctionRef@$$A6AXPEAEPEAM@Z@@QEBAXPEAEPEAM@Z" = comdat any

define internal void @"lambda.1.invoke"(ptr %a0, ptr %a1, ptr %a2) {
L0:
  call void @"lambda.1"(ptr null, ptr %a0, ptr %a1, ptr %a2)
  ret void
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

