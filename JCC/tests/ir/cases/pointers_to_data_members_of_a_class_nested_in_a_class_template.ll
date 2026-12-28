target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v44 = alloca [16 x i8], align 8
  %v45 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0In@?$Q@H@@QEAA@H@Z"(ptr %v44, i32 3)
  call void @llvm.memset.p0.i64(ptr align 8 %v45, i8 0, i64 16, i1 false)
  %t1 = call i32 @"?find@?$Q@H@@QEAAHH@Z"(ptr %v44, i32 3)
  %t2 = call ptr @"?get@?$Acc@UNode@@$0A@@@SAPEAPEAUNode@@AEAU2@@Z"(ptr %v45)
  %t3 = icmp ne ptr %t2, null
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"??0In@?$Q@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v25, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0In@?$Q@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?find@?$Q@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"??$lower@UIn@?$Q@H@@HPEQ12@H@@YAHAEAUIn@?$Q@H@@HPEQ01@H@Z"(ptr %t1, i32 %t0, i32 0)
  ret i32 %t2
}

$"?find@?$Q@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"?get@?$Acc@UNode@@$0A@@@SAPEAPEAUNode@@AEAU2@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  ret ptr %t2
}

$"?get@?$Acc@UNode@@$0A@@@SAPEAPEAUNode@@AEAU2@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$lower@UIn@?$Q@H@@HPEQ12@H@@YAHAEAUIn@?$Q@H@@HPEQ01@H@Z"(ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v14 = alloca ptr, align 8
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  store ptr %a0, ptr %v14, align 8
  store i32 %a1, ptr %v15, align 4
  store i32 %a2, ptr %v16, align 4
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %v16, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = load i32, ptr %v15, align 4
  %t6 = icmp eq i32 %t4, %t5
  br i1 %t6, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t7 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t7
}

$"??$lower@UIn@?$Q@H@@HPEQ12@H@@YAHAEAUIn@?$Q@H@@HPEQ01@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

