target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v73 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v73, align 8
  %t0 = load ptr, ptr %v73, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v73 = alloca i32, align 4
  %v74 = alloca [8 x i8], align 8
  store i32 1, ptr %v73, align 4
  store ptr %v73, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v74, ptr align 8 %m0, i64 8, i1 false)
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?a2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %v77 = alloca [4 x i8], align 4
  %v78 = alloca [4 x i8], align 4
  store i32 4, ptr %m0, align 4
  %t0 = call ptr @"??$?0H@?$nt@UK@@@@QEAA@$$QEAH@Z"(ptr %v77, ptr %m0)
  store i32 3, ptr %m1, align 4
  %t1 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %m2, ptr @.str.0)
  %t2 = load i64, ptr %m2, align 8
  %t3 = call ptr @"??$?0H@?$nt@UM@@@@QEAA@UStr@@$$QEAH@Z"(ptr %v78, i64 %t2, ptr %m1)
  %t4 = load i32, ptr %v77, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr %v78, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v80 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v80, align 8
  %t0 = load ptr, ptr %v80, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a3@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v80 = alloca i32, align 4
  %v81 = alloca [8 x i8], align 8
  %v82 = alloca [16 x i8], align 8
  store i32 5, ptr %v80, align 4
  store ptr %v80, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v81, ptr align 8 %m0, i64 8, i1 false)
  %t0 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %m1, ptr @.str.0)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call ptr @"??$?0AEAV<lambda_1>@?1??a3@@YAHXZ@@?$nt@V<lambda_1>@?1??a3@@YAHXZ@@@QEAA@UStr@@AEAV<lambda_1>@?1??a3@@YAHXZ@@Z"(ptr %v82, i64 %t1, ptr %v81)
  %t3 = getelementptr inbounds i8, ptr %v82, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = call i32 @"lambda.1"(ptr %v82)
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v84 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v84, align 8
  %t0 = load ptr, ptr %v84, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a4@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v84 = alloca i32, align 4
  %v85 = alloca [16 x i8], align 8
  store i32 5, ptr %v84, align 4
  store ptr %v84, ptr %m0, align 8
  %t0 = call ptr @"??0SV@@QEAA@PEBD@Z"(ptr %m1, ptr @.str.0)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call ptr @"??0?$nt@V<lambda_1>@?1??a4@@YAHXZ@@@QEAA@USV@@$$QEAV<lambda_1>@?1??a4@@YAHXZ@@Z"(ptr %v85, i64 %t1, ptr %m0)
  %t3 = getelementptr inbounds i8, ptr %v85, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = call i32 @"lambda.2"(ptr %v85)
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?a1@@YAHXZ"()
  %t1 = call i32 @"?a2@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?a3@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?a4@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??$?0H@?$nt@UK@@@@QEAA@$$QEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v88, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v88, align 8
  %t2 = call ptr @"??$fwd@H@@YA$$QEAHAEAH@Z"(ptr %t1)
  %t3 = load i32, ptr %t2, align 4
  %t4 = call ptr @"??0K@@QEAA@H@Z"(ptr %t0, i32 %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??$?0H@?$nt@UK@@@@QEAA@$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Str@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v31, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Str@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@?$nt@UM@@@@QEAA@UStr@@$$QEAH@Z"(ptr %this, i64 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca [8 x i8], align 8
  %v88 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v56, align 8
  store ptr %a1, ptr %v88, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v88, align 8
  %t2 = call ptr @"??$fwd@H@@YA$$QEAHAEAH@Z"(ptr %t1)
  %t3 = load i32, ptr %t2, align 4
  %t4 = call ptr @"??0M@@QEAA@H@Z"(ptr %t0, i32 %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??$?0H@?$nt@UM@@@@QEAA@UStr@@$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAV<lambda_1>@?1??a3@@YAHXZ@@?$nt@V<lambda_1>@?1??a3@@YAHXZ@@@QEAA@UStr@@AEAV<lambda_1>@?1??a3@@YAHXZ@@Z"(ptr %this, i64 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca [8 x i8], align 8
  %v88 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v56, align 8
  store ptr %a1, ptr %v88, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v88, align 8
  %t2 = call ptr @"??$fwd@AEAV<lambda_1>@?1??a3@@YAHXZ@@@YAAEAV<lambda_1>@?1??a3@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %t2, i64 8, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i32 2, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0AEAV<lambda_1>@?1??a3@@YAHXZ@@?$nt@V<lambda_1>@?1??a3@@YAHXZ@@@QEAA@UStr@@AEAV<lambda_1>@?1??a3@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0SV@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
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

$"??0SV@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$nt@V<lambda_1>@?1??a4@@YAHXZ@@@QEAA@USV@@$$QEAV<lambda_1>@?1??a4@@YAHXZ@@Z"(ptr %this, i64 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca [8 x i8], align 8
  %v61 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v60, align 8
  store ptr %a1, ptr %v61, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v61, align 8
  %t2 = call ptr @"??$fwd@V<lambda_1>@?1??a4@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??a4@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %t2, i64 8, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i32 3, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$nt@V<lambda_1>@?1??a4@@YAHXZ@@@QEAA@USV@@$$QEAV<lambda_1>@?1??a4@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@H@@YA$$QEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  ret ptr %t0
}

$"??$fwd@H@@YA$$QEAHAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0K@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v66, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0K@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v70, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0M@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@AEAV<lambda_1>@?1??a3@@YAHXZ@@@YAAEAV<lambda_1>@?1??a3@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  ret ptr %t0
}

$"??$fwd@AEAV<lambda_1>@?1??a3@@YAHXZ@@@YAAEAV<lambda_1>@?1??a3@@YAHXZ@AEAV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@V<lambda_1>@?1??a4@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??a4@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  ret ptr %t0
}

$"??$fwd@V<lambda_1>@?1??a4@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??a4@@YAHXZ@AEAV0?1??1@YAHXZ@@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

