target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v52 = alloca i32, align 4
  %v53 = alloca i32, align 4
  %v54 = alloca [8 x i8], align 4
  %v55 = alloca i32, align 4
  store i32 1, ptr %v52, align 4
  store i32 2, ptr %v53, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  call void @"??$call@$0A@$00HH@@YAXU?$Seq@$0A@$00@@AEAH1@Z"(i8 %t0, ptr %v52, ptr %v53)
  %t1 = getelementptr inbounds i8, ptr %v54, i64 4
  %t2 = getelementptr inbounds i8, ptr %v54, i64 4
  store i32 7, ptr %t2, align 4
  store i32 0, ptr %v55, align 4
  %t3 = getelementptr inbounds i8, ptr %v54, i64 4
  call void @"??$MoveOut@$00@?$ParmBase@H$00@@QEAAXAEBH@Z"(ptr %t3, ptr %v55)
  %t4 = load i32, ptr %v52, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr %v53, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load i32, ptr %v55, align 4
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local void @"??$call@$0A@$00HH@@YAXU?$Seq@$0A@$00@@AEAH1@Z"(i8 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v41 = alloca [1 x i8], align 1
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v46 = alloca [8 x i8], align 4
  store i8 %a0, ptr %v41, align 1
  store ptr %a1, ptr %v57, align 8
  store ptr %a2, ptr %v58, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load ptr, ptr %v58, align 8
  %t2 = call ptr @"??$?0AEAHAEAH@?$Parms@$$A6AXHH@ZU?$Seq@$0A@$00@@@@QEAA@AEAH0@Z"(ptr %v46, ptr %t0, ptr %t1)
  %t3 = load i32, ptr %v46, align 4
  %t4 = add nsw i32 %t3, 10
  store i32 %t4, ptr %v46, align 4
  %t5 = load ptr, ptr %v57, align 8
  call void @"??$MoveOut@$0A@@?$ParmBase@H$0A@@@QEAAXAEBH@Z"(ptr %v46, ptr %t5)
  %t6 = getelementptr inbounds i8, ptr %v46, i64 4
  %t7 = load ptr, ptr %v58, align 8
  call void @"??$MoveOut@$00@?$ParmBase@H$00@@QEAAXAEBH@Z"(ptr %t6, ptr %t7)
  ret void
}

$"??$call@$0A@$00HH@@YAXU?$Seq@$0A@$00@@AEAH1@Z" = comdat any

define linkonce_odr dso_local void @"??$MoveOut@$00@?$ParmBase@H$00@@QEAAXAEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v18, align 8
  store i32 %t1, ptr %t2, align 4
  ret void
}

$"??$MoveOut@$00@?$ParmBase@H$00@@QEAAXAEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAHAEAH@?$Parms@$$A6AXHH@ZU?$Seq@$0A@$00@@@@QEAA@AEAH0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v57, align 8
  store ptr %a1, ptr %v58, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  %t1 = load ptr, ptr %v57, align 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 4, i1 false)
  %t4 = load ptr, ptr %v58, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0AEAHAEAH@?$Parms@$$A6AXHH@ZU?$Seq@$0A@$00@@@@QEAA@AEAH0@Z" = comdat any

define linkonce_odr dso_local void @"??$MoveOut@$0A@@?$ParmBase@H$0A@@@QEAAXAEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v18, align 8
  store i32 %t1, ptr %t2, align 4
  ret void
}

$"??$MoveOut@$0A@@?$ParmBase@H$0A@@@QEAAXAEBH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

