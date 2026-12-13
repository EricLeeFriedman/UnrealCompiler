target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"??$Enqueue@UFTag@?1???R<lambda_1>@?0???0M@@QEAA@XZ@QEBA?A?<auto>@@XZ@V<lambda_1>@?0???R<lambda_1>@?0???0M@@QEAA@XZ@QEBA?A?<auto>@@XZ@@D@@SAH$$QEAV<lambda_1>@?0???R<lambda_1>@?0???0M@@QEAA@XZ@QEBA?A?<auto>@@XZ@@Z"(ptr %m0)
  ret i32 %t0
}

define dso_local ptr @"??0M@@QEAA@XZ"(ptr %this) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t3 = load i64, ptr %m0, align 8
  %t4 = call i32 @"??$call@V<lambda_1>@?0???0M@@QEAA@XZ@@@YAHV<lambda_1>@?0???0M@@QEAA@XZ@@Z"(i64 %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %t0 = call i32 @"?Get@FTag@?1???R<lambda_1>@?0??k@@YAHXZ@QEBA?A?<auto>@@XZ@SAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?k@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$call@V<lambda_1>@?0??k@@YAHXZ@@@YAHV<lambda_1>@?0??k@@YAHXZ@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0M@@QEAA@XZ"(ptr %v36)
  %t1 = load i32, ptr %v36, align 4
  %t2 = call i32 @"?k@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$Enqueue@UFTag@?1???R<lambda_1>@?0???0M@@QEAA@XZ@QEBA?A?<auto>@@XZ@V<lambda_1>@?0???R<lambda_1>@?0???0M@@QEAA@XZ@QEBA?A?<auto>@@XZ@@D@@SAH$$QEAV<lambda_1>@?0???R<lambda_1>@?0???0M@@QEAA@XZ@QEBA?A?<auto>@@XZ@@Z"(ptr %a0) comdat {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = call i32 @"?Get@FTag@?1???R<lambda_1>@?0???0M@@QEAA@XZ@QEBA?A?<auto>@@XZ@SAHXZ"()
  %t1 = load ptr, ptr %v15, align 8
  %t2 = call i32 @"lambda.1"(ptr %t1, i32 1)
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$Enqueue@UFTag@?1???R<lambda_1>@?0???0M@@QEAA@XZ@QEBA?A?<auto>@@XZ@V<lambda_1>@?0???R<lambda_1>@?0???0M@@QEAA@XZ@QEBA?A?<auto>@@XZ@@D@@SAH$$QEAV<lambda_1>@?0???R<lambda_1>@?0???0M@@QEAA@XZ@QEBA?A?<auto>@@XZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?0???0M@@QEAA@XZ@@@YAHV<lambda_1>@?0???0M@@QEAA@XZ@@Z"(i64 %a0) comdat {
L0:
  %v19 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v19, align 8
  %t0 = call i32 @"lambda.0"(ptr %v19)
  ret i32 %t0
}

$"??$call@V<lambda_1>@?0???0M@@QEAA@XZ@@@YAHV<lambda_1>@?0???0M@@QEAA@XZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Get@FTag@?1???R<lambda_1>@?0??k@@YAHXZ@QEBA?A?<auto>@@XZ@SAHXZ"() comdat {
L0:
  ret i32 50
}

$"?Get@FTag@?1???R<lambda_1>@?0??k@@YAHXZ@QEBA?A?<auto>@@XZ@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?0??k@@YAHXZ@@@YAHV<lambda_1>@?0??k@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v19 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v19, align 1
  %t0 = call i32 @"lambda.2"(ptr %v19)
  ret i32 %t0
}

$"??$call@V<lambda_1>@?0??k@@YAHXZ@@@YAHV<lambda_1>@?0??k@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Get@FTag@?1???R<lambda_1>@?0???0M@@QEAA@XZ@QEBA?A?<auto>@@XZ@SAHXZ"() comdat {
L0:
  ret i32 5
}

$"?Get@FTag@?1???R<lambda_1>@?0???0M@@QEAA@XZ@QEBA?A?<auto>@@XZ@SAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

