target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v55 = alloca ptr, align 8
  %v56 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v55, align 8
  store i32 %a0, ptr %v56, align 4
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %v56, align 4
  br label %L3
L2:
  %t4 = load i32, ptr %v56, align 4
  %t5 = sub nsw i32 0, %t4
  br label %L3
L3:
  %t6 = phi i32 [ %t3, %L1 ], [ %t5, %L2 ]
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v53 = alloca i32, align 4
  %v54 = alloca [8 x i8], align 8
  %v57 = alloca [8 x i8], align 8
  store i32 5, ptr %v53, align 4
  %t0 = call ptr @"??0?$Handle@HUDel@@@@QEAA@PEAH@Z"(ptr %m0, ptr %v53)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v54, ptr align 8 %m0, i64 8, i1 false)
  %t1 = call ptr @"??0?$Holder@V<lambda_1>@?0??run@@YAHXZ@@@QEAA@$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %v57, ptr %v54)
  %t2 = call i32 @"lambda.0"(ptr %v54, i32 1)
  %t3 = sub nsw i32 0, 1
  %t4 = icmp eq i32 %t2, %t3
  %t5 = call i32 @"lambda.0"(ptr %v57, i32 1)
  %t6 = icmp eq i32 %t5, 1
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 2, %t7
  %t9 = zext i1 %t4 to i32
  %t10 = add nsw i32 %t9, %t8
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0?$Handle@HUDel@@@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v36, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Handle@HUDel@@@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Holder@V<lambda_1>@?0??run@@YAHXZ@@@QEAA@$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v50, align 8
  %t3 = call ptr @"??$?0UDel@@$0A@@?$Handle@HUDel@@@@QEAA@$$QEAU0@@Z"(ptr %t1, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Holder@V<lambda_1>@?0??run@@YAHXZ@@@QEAA@$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UDel@@$0A@@?$Handle@HUDel@@@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %v40, align 8
  store ptr null, ptr %t4, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0UDel@@$0A@@?$Handle@HUDel@@@@QEAA@$$QEAU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

