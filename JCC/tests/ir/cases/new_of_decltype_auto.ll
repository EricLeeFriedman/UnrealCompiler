target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?mk@@YA?AUA@@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 5, ptr %ret, align 4
  ret void
}

define dso_local ptr @"?rf@@YAAEAHAEAH@Z"(ptr %a0) {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  ret ptr %t0
}

define dso_local i32 @"?a1@@YAHXZ"() {
L0:
  %v29 = alloca [8 x i8], align 8
  call void @"?mk@@YA?AUA@@XZ"(ptr sret([4 x i8]) align 4 %v29)
  %t0 = load i32, ptr %v29, align 4
  ret i32 %t0
}

define internal zeroext i1 @"lambda.0"(ptr %closure) {
L0:
  %v31 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 3
  ret i1 %t2
}

define dso_local i32 @"?a2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v31 = alloca i32, align 4
  %v32 = alloca [8 x i8], align 8
  %v33 = alloca [16 x i8], align 8
  store i32 3, ptr %v31, align 4
  store ptr %v31, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v32, ptr align 8 %m0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v33, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v33, ptr align 1 %v32, i64 8, i1 false)
  call void @"?go@?$T1@V<lambda_1>@?1??a2@@YAHXZ@@@QEAAXXZ"(ptr %v33)
  %t0 = getelementptr inbounds i8, ptr %v33, i64 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  ret i32 %t4
}

define internal zeroext i1 @"lambda.1"(ptr %closure) {
L0:
  %v35 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 3
  ret i1 %t2
}

define dso_local i32 @"?a3@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v35 = alloca i32, align 4
  %v36 = alloca [8 x i8], align 8
  %v37 = alloca [16 x i8], align 8
  store i32 3, ptr %v35, align 4
  store ptr %v35, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v36, ptr align 8 %m0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v37, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v37, ptr align 1 %v36, i64 8, i1 false)
  %t0 = call i32 @"?g2@?$T1@V<lambda_1>@?1??a3@@YAHXZ@@@QEAAHXZ"(ptr %v37)
  ret i32 %t0
}

define dso_local i32 @"?a4@@YAHXZ"() {
L0:
  %v39 = alloca i32, align 4
  %v40 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store i32 3, ptr %v39, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t1 = load i32, ptr %v39, align 4
  store i32 %t1, ptr %t0, align 4
  store ptr %t0, ptr %v40, align 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %v41, align 4
  %t4 = load i32, ptr %v41, align 4
  ret i32 %t4
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v43 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?a5@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v43 = alloca i32, align 4
  %v44 = alloca [8 x i8], align 8
  %v45 = alloca [16 x i8], align 8
  store i32 3, ptr %v43, align 4
  store ptr %v43, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v44, ptr align 8 %m0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v45, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v45, ptr align 1 %v44, i64 8, i1 false)
  call void @"?go@?$T1@V<lambda_1>@?1??a5@@YAHXZ@@@QEAAXXZ"(ptr %v45)
  %t0 = getelementptr inbounds i8, ptr %v45, i64 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?a1@@YAHXZ"()
  %t1 = call i32 @"?a2@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?a3@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?a5@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local void @"?go@?$T1@V<lambda_1>@?1??a2@@YAHXZ@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call zeroext i1 @"lambda.0"(ptr %t2)
  %t4 = zext i1 %t3 to i8
  store i8 %t4, ptr %t1, align 1
  ret void
}

$"?go@?$T1@V<lambda_1>@?1??a2@@YAHXZ@@@QEAAXXZ" = comdat any

define linkonce_odr dso_local i32 @"?g2@?$T1@V<lambda_1>@?1??a3@@YAHXZ@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call zeroext i1 @"lambda.1"(ptr %t2)
  %t4 = zext i1 %t3 to i8
  store i8 %t4, ptr %t1, align 1
  %t5 = load i8, ptr %t1, align 1
  %t6 = trunc i8 %t5 to i1
  %t7 = zext i1 %t6 to i32
  ret i32 %t7
}

$"?g2@?$T1@V<lambda_1>@?1??a3@@YAHXZ@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?go@?$T1@V<lambda_1>@?1??a5@@YAHXZ@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call i32 @"lambda.2"(ptr %t2)
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"?go@?$T1@V<lambda_1>@?1??a5@@YAHXZ@@@QEAAXXZ" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

