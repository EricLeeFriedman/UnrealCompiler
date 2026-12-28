target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?v2@@YAHAEBUP@@@Z"(ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?v2@@YAH$$QEAUP@@@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?v@@YAH$$QEAUL@@@Z"(ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?w@@YAH$$QEAUL2@@@Z"(ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?a1@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 4, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 zeroinitializer, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 zeroinitializer, ptr %t1, align 4
  %t2 = call i32 @"?v2@@YAH$$QEAUP@@@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?a2@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 4, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 6, ptr %t1, align 4
  %t2 = call i32 @"?v2@@YAH$$QEAUP@@@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?a3@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 4, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = call i32 @"?v2@@YAH$$QEAUP@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?a4@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 4, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 zeroinitializer, ptr %t1, align 4
  %t2 = call i32 @"?v2@@YAH$$QEAUP@@@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?a5@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v46 = alloca i32, align 4
  store i32 3, ptr %v46, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0U@@QEAA@PEAH@Z"(ptr %m0, ptr %v46)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 zeroinitializer, ptr %t1, align 4
  %t2 = call i32 @"?v@@YAH$$QEAUL@@@Z"(ptr %m0)
  call void @"??1U@@QEAA@XZ"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?a6@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v48 = alloca i32, align 4
  store i32 3, ptr %v48, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0U@@QEAA@PEAH@Z"(ptr %m0, ptr %v48)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 5, ptr %t1, align 4
  %t2 = call i32 @"?v@@YAH$$QEAUL@@@Z"(ptr %m0)
  call void @"??1U@@QEAA@XZ"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?a7@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v50 = alloca i32, align 4
  store i32 3, ptr %v50, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0U@@QEAA@PEAH@Z"(ptr %m0, ptr %v50)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 zeroinitializer, ptr %t1, align 4
  %t2 = call i32 @"?v@@YAH$$QEAUL@@@Z"(ptr %m0)
  call void @"??1U@@QEAA@XZ"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?a8@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v52 = alloca i32, align 4
  store i32 3, ptr %v52, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0U@@QEAA@PEAH@Z"(ptr %m0, ptr %v52)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 zeroinitializer, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 12
  store i32 3, ptr %t2, align 4
  %t3 = call i32 @"?w@@YAH$$QEAUL2@@@Z"(ptr %m0)
  call void @"??1U@@QEAA@XZ"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?a9@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v54 = alloca i32, align 4
  store i32 3, ptr %v54, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0U@@QEAA@PEAH@Z"(ptr %m0, ptr %v54)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 4, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 12
  store i32 3, ptr %t2, align 4
  %t3 = call i32 @"?w@@YAH$$QEAUL2@@@Z"(ptr %m0)
  call void @"??1U@@QEAA@XZ"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?a1@@YAHXZ"()
  %t1 = call i32 @"?a2@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?a3@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?a4@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0U@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0U@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local void @"??1U@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1U@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

