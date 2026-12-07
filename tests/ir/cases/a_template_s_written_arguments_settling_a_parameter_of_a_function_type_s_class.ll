target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v88 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v88, i8 0, i64 4, i1 false)
  call void @"?go@Queue@@QEAAXH@Z"(ptr %v88, i32 4)
  %t0 = load i32, ptr %v88, align 4
  ret i32 %t0
}

define internal void @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v78, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v83, align 8
  %t0 = load ptr, ptr %v78, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v83, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %v83, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %v78, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t11, %t9
  store i32 %t12, ptr %t10, align 4
  ret void
}

define internal void @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v84 = alloca ptr, align 8
  store ptr %a0, ptr %v84, align 8
  %t0 = load ptr, ptr %v84, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v84, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t2
  store i32 %t6, ptr %t4, align 4
  ret void
}

define internal void @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v85 = alloca ptr, align 8
  store ptr %a0, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 3, ptr %t1, align 4
  ret void
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v78 = alloca ptr, align 8
  %v86 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v78, align 8
  store i32 %a0, ptr %v86, align 4
  %t0 = load i32, ptr %v86, align 4
  %t1 = load ptr, ptr %v78, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local void @"?go@Queue@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v78 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v78, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v78, align 4
  store i32 %t1, ptr %m1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t2, ptr %t3, align 8
  %t4 = call ptr @"??$?0V<lambda_1>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@QEAA@$$QEAV<lambda_1>@?0??go@Queue@@QEAAXH@Z@@Z"(ptr %m0, ptr %m1)
  %t5 = call ptr @"??$?0V<lambda_2>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@QEAA@$$QEAV<lambda_2>@?0??go@Queue@@QEAAXH@Z@@Z"(ptr %m2, ptr %m3)
  call void @"??$add@URes@@@Queue@@QEAAXH$$QEAU?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@0@Z"(ptr %t0, i32 1, ptr %m0, ptr %m2)
  %t6 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 4, i1 false)
  store i32 9, ptr %m4, align 4
  %t7 = call ptr @"??$?0V<lambda_3>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@QEAA@$$QEAV<lambda_3>@?0??go@Queue@@QEAAXH@Z@@Z"(ptr %m5, ptr %m6)
  call void @"??$add@UDel@@URes@@@Queue@@QEAAXHAEBUDel@@$$QEAU?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@@Z"(ptr %t6, i32 2, ptr %m4, ptr %m5)
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load i32, ptr %v78, align 4
  store i32 %t9, ptr %m8, align 4
  %t10 = call ptr @"??$?0V<lambda_4>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AHH@Z@@QEAA@$$QEAV<lambda_4>@?0??go@Queue@@QEAAXH@Z@@Z"(ptr %m7, ptr %m8)
  %t11 = call i32 @"??$one@H@Queue@@QEAAH$$QEAU?$Fn@$$A6AHH@Z@@@Z"(ptr %t8, ptr %m7)
  %t12 = mul nsw i32 %t11, 100000
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t14, %t12
  store i32 %t15, ptr %t13, align 4
  ret void
}

$"?go@Queue@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@QEAA@$$QEAV<lambda_1>@?0??go@Queue@@QEAAXH@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v29, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr @"??$call@V<lambda_1>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@SAXPEAXAEAU?$Common@URes@@@@@Z", ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V<lambda_1>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@QEAA@$$QEAV<lambda_1>@?0??go@Queue@@QEAAXH@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_2>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@QEAA@$$QEAV<lambda_2>@?0??go@Queue@@QEAAXH@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v29, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr @"??$call@V<lambda_2>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@SAXPEAXAEAU?$Common@URes@@@@@Z", ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V<lambda_2>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@QEAA@$$QEAV<lambda_2>@?0??go@Queue@@QEAAXH@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$add@URes@@@Queue@@QEAAXH$$QEAU?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@0@Z"(ptr %this, i32 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca i32, align 4
  %v60 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v58, align 4
  store ptr %a1, ptr %v60, align 8
  store ptr %a2, ptr %v62, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v58, align 4
  %t2 = load ptr, ptr %v60, align 8
  %t3 = load ptr, ptr %v62, align 8
  call void @"??$generic@U?$Common@URes@@@@@Queue@@QEAAXH$$QEAU?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@0@Z"(ptr %t0, i32 %t1, ptr %t2, ptr %t3)
  ret void
}

$"??$add@URes@@@Queue@@QEAAXH$$QEAU?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_3>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@QEAA@$$QEAV<lambda_3>@?0??go@Queue@@QEAAXH@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v29, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr @"??$call@V<lambda_3>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@SAXPEAXAEAU?$Common@URes@@@@@Z", ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V<lambda_3>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@QEAA@$$QEAV<lambda_3>@?0??go@Queue@@QEAAXH@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$add@UDel@@URes@@@Queue@@QEAAXHAEBUDel@@$$QEAU?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@@Z"(ptr %this, i32 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v67 = alloca i32, align 4
  %v68 = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v67, align 4
  store ptr %a1, ptr %v68, align 8
  store ptr %a2, ptr %v70, align 8
  %t0 = load ptr, ptr %v68, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 500000, %t1
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret void
}

$"??$add@UDel@@URes@@@Queue@@QEAAXHAEBUDel@@$$QEAU?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_4>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AHH@Z@@QEAA@$$QEAV<lambda_4>@?0??go@Queue@@QEAAXH@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v29, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr @"??$call@V<lambda_4>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AHH@Z@@SAHPEAXH@Z", ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V<lambda_4>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AHH@Z@@QEAA@$$QEAV<lambda_4>@?0??go@Queue@@QEAAXH@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$one@H@Queue@@QEAAH$$QEAU?$Fn@$$A6AHH@Z@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v75, align 8
  %t0 = load ptr, ptr %v75, align 8
  %t1 = call i32 @"??R?$Fn@$$A6AHH@Z@@QEBAHH@Z"(ptr %t0, i32 7)
  ret i32 %t1
}

$"??$one@H@Queue@@QEAAH$$QEAU?$Fn@$$A6AHH@Z@@@Z" = comdat any

define linkonce_odr dso_local void @"??$call@V<lambda_1>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@SAXPEAXAEAU?$Common@URes@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v90 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v90, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %v90, align 8
  call void @"lambda.0"(ptr %t0, ptr %t1)
  ret void
}

$"??$call@V<lambda_1>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@SAXPEAXAEAU?$Common@URes@@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$call@V<lambda_2>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@SAXPEAXAEAU?$Common@URes@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v90 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v90, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %v90, align 8
  call void @"lambda.1"(ptr %t0, ptr %t1)
  ret void
}

$"??$call@V<lambda_2>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@SAXPEAXAEAU?$Common@URes@@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$generic@U?$Common@URes@@@@@Queue@@QEAAXH$$QEAU?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@0@Z"(ptr %this, i32 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca i32, align 4
  %v52 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  %v80 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v50, align 4
  store ptr %a1, ptr %v52, align 8
  store ptr %a2, ptr %v54, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v80, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v52, align 8
  call void @"??R?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@QEBAXAEAU?$Common@URes@@@@@Z"(ptr %t0, ptr %v80)
  %t1 = load ptr, ptr %v54, align 8
  call void @"??R?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@QEBAXAEAU?$Common@URes@@@@@Z"(ptr %t1, ptr %v80)
  %t2 = load i32, ptr %v50, align 4
  %t3 = mul nsw i32 %t2, 1000
  %t4 = getelementptr inbounds i8, ptr %v80, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, %t6
  store i32 %t9, ptr %t7, align 4
  ret void
}

$"??$generic@U?$Common@URes@@@@@Queue@@QEAAXH$$QEAU?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@0@Z" = comdat any

define linkonce_odr dso_local void @"??$call@V<lambda_3>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@SAXPEAXAEAU?$Common@URes@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v90 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v90, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %v90, align 8
  call void @"lambda.2"(ptr %t0, ptr %t1)
  ret void
}

$"??$call@V<lambda_3>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@SAXPEAXAEAU?$Common@URes@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_4>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AHH@Z@@SAHPEAXH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v90 = alloca i32, align 4
  store ptr %a0, ptr %v24, align 8
  store i32 %a1, ptr %v90, align 4
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %v90, align 4
  %t2 = call i32 @"lambda.3"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"??$call@V<lambda_4>@?0??go@Queue@@QEAAXH@Z@@?$Fn@$$A6AHH@Z@@SAHPEAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$Fn@$$A6AHH@Z@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v90 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v90, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %v90, align 4
  %t6 = call i32 %t2(ptr %t4, i32 %t5)
  ret i32 %t6
}

$"??R?$Fn@$$A6AHH@Z@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local void @"??R?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@QEBAXAEAU?$Common@URes@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v90 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v90, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load ptr, ptr %v90, align 8
  call void %t2(ptr %t4, ptr %t5)
  ret void
}

$"??R?$Fn@$$A6AXAEAU?$Common@URes@@@@@Z@@QEBAXAEAU?$Common@URes@@@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

