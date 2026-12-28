target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?t0@im@@YAHXZ"() {
L0:
  %v36 = alloca [8 x i8], align 4
  %v37 = alloca [8 x i8], align 4
  store i32 3, ptr %v36, align 4
  %t0 = getelementptr inbounds i8, ptr %v36, i64 4
  store i32 4, ptr %t0, align 4
  call void @"??BImage@im@@QEBA?AUView@1@XZ"(ptr %v36, ptr sret([8 x i8]) align 4 %v37)
  %t1 = load i32, ptr %v37, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = getelementptr inbounds i8, ptr %v37, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?t1@im@@YAHXZ"() {
L0:
  %v39 = alloca [8 x i8], align 4
  %v40 = alloca [8 x i8], align 4
  store i32 3, ptr %v39, align 4
  %t0 = getelementptr inbounds i8, ptr %v39, i64 4
  store i32 4, ptr %t0, align 4
  call void @"??BImage@im@@QEAA?AUView@1@XZ"(ptr %v39, ptr sret([8 x i8]) align 4 %v40)
  %t1 = load i32, ptr %v40, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = getelementptr inbounds i8, ptr %v40, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?t2@im@@YAHXZ"() {
L0:
  %v42 = alloca [8 x i8], align 4
  %v43 = alloca [8 x i8], align 8
  store i32 3, ptr %v42, align 4
  %t0 = getelementptr inbounds i8, ptr %v42, i64 4
  store i32 4, ptr %t0, align 4
  %t1 = call ptr @"??0Holds@im@@QEAA@AEBUImage@1@@Z"(ptr %v43, ptr %v42)
  store i32 8, ptr %v42, align 4
  %t2 = load ptr, ptr %v43, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v43, align 8
  %t5 = icmp eq ptr %t4, %v42
  %t6 = zext i1 %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define dso_local i32 @"?t3@im@@YAHXZ"() {
L0:
  %v45 = alloca [8 x i8], align 4
  store i32 3, ptr %v45, align 4
  %t0 = getelementptr inbounds i8, ptr %v45, i64 4
  store i32 4, ptr %t0, align 4
  store i32 6, ptr %v45, align 4
  %t1 = call i32 @"?reads@im@@YAHAEBUInfo@1@@Z"(ptr %v45)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t0@im@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 34
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = call i32 @"?t1@im@@YAHXZ"()
  %t3 = icmp ne i32 %t2, 35
  br i1 %t3, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t4 = call i32 @"?t2@im@@YAHXZ"()
  %t5 = icmp ne i32 %t4, 9
  br i1 %t5, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t6 = call i32 @"?t3@im@@YAHXZ"()
  %t7 = icmp ne i32 %t6, 6
  br i1 %t7, label %L7, label %L8
L7:
  ret i32 4
L8:
  ret i32 0
}

define linkonce_odr dso_local void @"??BImage@im@@QEBA?AUView@1@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %v26, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v26, align 8
  %t5 = call ptr @"??0View@im@@QEAA@AEBUInfo@1@H@Z"(ptr %ret, ptr %t4, i32 %t3)
  ret void
}

$"??BImage@im@@QEBA?AUView@1@XZ" = comdat any

define linkonce_odr dso_local void @"??BImage@im@@QEAA?AUView@1@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %v27, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  %t5 = load ptr, ptr %v27, align 8
  %t6 = call ptr @"??0View@im@@QEAA@AEBUInfo@1@H@Z"(ptr %ret, ptr %t5, i32 %t4)
  ret void
}

$"??BImage@im@@QEAA?AUView@1@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Holds@im@@QEAA@AEBUImage@1@@Z"(ptr %this, ptr %a0) comdat {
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

$"??0Holds@im@@QEAA@AEBUImage@1@@Z" = comdat any

define internal i32 @"?reads@im@@YAHAEBUInfo@1@@Z"(ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??0View@im@@QEAA@AEBUInfo@1@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  store i32 %a1, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v18, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %t1, i64 4, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %v19, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0View@im@@QEAA@AEBUInfo@1@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

