target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 4, i1 false)
  store i32 4, ptr %v37, align 4
  %t0 = call i32 @"?Gen@R@@QEAAHXZ"(ptr %v37)
  ret i32 %t0
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v28, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v28, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v28, align 4
  store i32 %t0, ptr %m1, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  %t2 = load ptr, ptr %this.addr, align 8
  call void @"?Weak@W@@QEBA?AU1@XZ"(ptr %t2, ptr sret([4 x i8]) align 4 %t1)
  %t3 = call ptr @"??$Text_Lambda@V<lambda_1>@?0???R<lambda_1>@?0??Gen@R@@QEAAHXZ@QEBA?A?<auto>@@H@Z@@Args@@QEAAAEAU0@$$QEAV<lambda_1>@?0???R<lambda_1>@?0??Gen@R@@QEAAHXZ@QEBA?A?<auto>@@H@Z@@Z"(ptr %m0, ptr %m1)
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v32, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v32, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v30 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v30, align 8
  store i32 %a0, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v32, align 4
  store i32 %t0, ptr %m1, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  %t2 = load ptr, ptr %v30, align 8
  call void @"?Weak@W@@QEBA?AU1@XZ"(ptr %t2, ptr sret([4 x i8]) align 4 %t1)
  %t3 = call ptr @"??$Text_Lambda@V<lambda_1>@?0???R<lambda_2>@?0??Gen@R@@QEAAHXZ@QEBA?A?<auto>@@H@Z@@Args@@QEAAAEAU0@$$QEAV<lambda_1>@?0???R<lambda_2>@?0??Gen@R@@QEAAHXZ@QEBA?A?<auto>@@H@Z@@Z"(ptr %m0, ptr %m1)
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v35, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 @"?Get@W@@QEBAHXZ"(ptr %t1)
  ret i32 %t2
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m1, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t1, ptr %t2, align 8
  %t3 = call ptr @"??$Text_Lambda@V<lambda_1>@?0???R<lambda_3>@?0??Gen@R@@QEAAHXZ@QEBA?A?<auto>@@XZ@@Args@@QEAAAEAU0@$$QEAV<lambda_1>@?0???R<lambda_3>@?0??Gen@R@@QEAAHXZ@QEBA?A?<auto>@@XZ@@Z"(ptr %m0, ptr %m1)
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"?Gen@R@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v27 = alloca [8 x i8], align 8
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [8 x i8], align 8
  %v34 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v27, ptr align 8 %m0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  store i32 9, ptr %v30, align 4
  store ptr %v30, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v31, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v34, ptr align 8 %m2, i64 8, i1 false)
  %t2 = call i32 @"lambda.0"(ptr %v27, i32 3)
  %t3 = mul nsw i32 %t2, 10000
  %t4 = call i32 @"lambda.1"(ptr %v31, i32 2)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"lambda.2"(ptr %v34)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

$"?Gen@R@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?Weak@W@@QEBA?AU1@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %ret, align 4
  ret void
}

$"?Weak@W@@QEBA?AU1@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$Text_Lambda@V<lambda_1>@?0???R<lambda_1>@?0??Gen@R@@QEAAHXZ@QEBA?A?<auto>@@H@Z@@Args@@QEAAAEAU0@$$QEAV<lambda_1>@?0???R<lambda_1>@?0??Gen@R@@QEAAHXZ@QEBA?A?<auto>@@H@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = call i32 @"lambda.3"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$Text_Lambda@V<lambda_1>@?0???R<lambda_1>@?0??Gen@R@@QEAAHXZ@QEBA?A?<auto>@@H@Z@@Args@@QEAAAEAU0@$$QEAV<lambda_1>@?0???R<lambda_1>@?0??Gen@R@@QEAAHXZ@QEBA?A?<auto>@@H@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Text_Lambda@V<lambda_1>@?0???R<lambda_2>@?0??Gen@R@@QEAAHXZ@QEBA?A?<auto>@@H@Z@@Args@@QEAAAEAU0@$$QEAV<lambda_1>@?0???R<lambda_2>@?0??Gen@R@@QEAAHXZ@QEBA?A?<auto>@@H@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = call i32 @"lambda.4"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$Text_Lambda@V<lambda_1>@?0???R<lambda_2>@?0??Gen@R@@QEAAHXZ@QEBA?A?<auto>@@H@Z@@Args@@QEAAAEAU0@$$QEAV<lambda_1>@?0???R<lambda_2>@?0??Gen@R@@QEAAHXZ@QEBA?A?<auto>@@H@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Get@W@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Get@W@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$Text_Lambda@V<lambda_1>@?0???R<lambda_3>@?0??Gen@R@@QEAAHXZ@QEBA?A?<auto>@@XZ@@Args@@QEAAAEAU0@$$QEAV<lambda_1>@?0???R<lambda_3>@?0??Gen@R@@QEAAHXZ@QEBA?A?<auto>@@XZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = call i32 @"lambda.5"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$Text_Lambda@V<lambda_1>@?0???R<lambda_3>@?0??Gen@R@@QEAAHXZ@QEBA?A?<auto>@@XZ@@Args@@QEAAAEAU0@$$QEAV<lambda_1>@?0???R<lambda_3>@?0??Gen@R@@QEAAHXZ@QEBA?A?<auto>@@XZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

