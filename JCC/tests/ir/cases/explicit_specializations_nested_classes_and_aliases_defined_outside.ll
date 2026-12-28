target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gone@@3HA" = dso_local global i32 0, align 4

define dso_local ptr @"??0Saved@?$Value@H@@QEAA@H@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v30, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

define dso_local void @"?save@Saved@?$Value@H@@SA?AV12@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = call ptr @"??0Saved@?$Value@H@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define dso_local zeroext i1 @"?needed@Saved@?$Value@H@@SA_NH@Z"(i32 %a0) {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = icmp sgt i32 %t0, 2
  ret i1 %t1
}

define dso_local i32 @"?restore@Saved@?$Value@H@@QEBAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local void @"??1Saved@?$Value@H@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?gone@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?gone@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

define dso_local i32 @"?size@Saved@?$Value@D@@SAHH@Z"(i32 %a0) {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  %t0 = trunc i64 3 to i32
  %t1 = load i32, ptr %v46, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?label@?$Graph@H@@QEAAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v66, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  %t6 = load i32, ptr %v66, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = call i32 @"?width@?$Graph@H@@SAHH@Z"(i32 1)
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?width@?$Graph@H@@SAHH@Z"(i32 %a0) {
L0:
  %v68 = alloca i32, align 4
  store i32 %a0, ptr %v68, align 4
  %t0 = trunc i64 8 to i32
  %t1 = load i32, ptr %v68, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local ptr @"??0?$Graph@H@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

define dso_local void @"??1?$Graph@H@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?gone@@3HA", align 4
  %t1 = add nsw i32 %t0, 10
  store i32 %t1, ptr @"?gone@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v73 = alloca i32, align 4
  %v74 = alloca [8 x i8], align 4
  %t0 = call i32 @"?go@?$Value@H@@SAHH@Z"(i32 5)
  %t1 = call i32 @"?size@Saved@?$Value@D@@SAHH@Z"(i32 4)
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr %v73, align 4
  %t3 = call ptr @"??0?$Graph@H@@QEAA@XZ"(ptr %v74)
  %t4 = call i32 @"?label@?$Graph@H@@QEAAHH@Z"(ptr %v74, i32 3)
  %t5 = mul nsw i32 100, %t4
  %t6 = load i32, ptr %v73, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v73, align 4
  call void @"??1?$Graph@H@@QEAA@XZ"(ptr %v74)
  %t8 = load i32, ptr %v73, align 4
  %t9 = load i32, ptr @"?gone@@3HA", align 4
  %t10 = mul nsw i32 10000, %t9
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"?go@?$Value@H@@SAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  call void @"?save@Saved@?$Value@H@@SA?AV12@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 %t0)
  %t1 = call i32 @"?restore@Saved@?$Value@H@@QEBAHXZ"(ptr %m0)
  %t2 = load i32, ptr %v27, align 4
  %t3 = call zeroext i1 @"?needed@Saved@?$Value@H@@SA_NH@Z"(i32 %t2)
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  call void @"??1Saved@?$Value@H@@QEAA@XZ"(ptr %m0)
  ret i32 %t5
}

$"?go@?$Value@H@@SAHH@Z" = comdat any

