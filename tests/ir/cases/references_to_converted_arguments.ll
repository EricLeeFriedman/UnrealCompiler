target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?key_of@@YAHAEBUInit@@@Z"(ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v39, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define dso_local i32 @"?length@@YAHAEBUText@@@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?sum@@YAHAEBUPair@@@Z"(ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v43, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i64 @"?triple@@YA_JAEBUNum@@@Z"(ptr %a0) {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load i64, ptr %t0, align 8
  ret i64 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 4
  %v52 = alloca [8 x i8], align 4
  %v53 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 8, i1 false)
  store i32 3, ptr %v52, align 4
  %t0 = getelementptr inbounds i8, ptr %v52, i64 4
  store i32 4, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 4, i1 false)
  store i32 5, ptr %v53, align 4
  %t1 = call ptr @"??0Init@@QEAA@AEBUPair@@@Z"(ptr %m0, ptr %v52)
  %t2 = call i32 @"?key_of@@YAHAEBUInit@@@Z"(ptr %m0)
  %t3 = call ptr @"??0Text@@QEAA@PEBD@Z"(ptr %m1, ptr @.str.0)
  %t4 = call i32 @"?length@@YAHAEBUText@@@Z"(ptr %m1)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t2, %t5
  call void @"??BSmall@@QEBA?AUPair@@XZ"(ptr %v53, ptr sret([8 x i8]) align 4 %m2)
  %t7 = call i32 @"?sum@@YAHAEBUPair@@@Z"(ptr %m2)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call ptr @"??0Num@@QEAA@H@Z"(ptr %m3, i32 7)
  %t11 = call i64 @"?triple@@YA_JAEBUNum@@@Z"(ptr %m3)
  %t12 = trunc i64 %t11 to i32
  %t13 = add nsw i32 %t9, %t12
  %t14 = call ptr @"??0Init@@QEAA@AEBUPair@@@Z"(ptr %m4, ptr %v52)
  %t15 = call i32 @"?get@Funcs@@SAHAEBUInit@@@Z"(ptr %m4)
  %t16 = mul nsw i32 %t15, 7
  %t17 = add nsw i32 %t13, %t16
  %t18 = load i32, ptr @"?ended@@3HA", align 4
  %t19 = mul nsw i32 %t18, 100000
  %t20 = add nsw i32 %t17, %t19
  call void @"??1Init@@QEAA@XZ"(ptr %m4)
  call void @"??1Init@@QEAA@XZ"(ptr %m0)
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0Init@@QEAA@AEBUPair@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load ptr, ptr %v20, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t4, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Init@@QEAA@AEBUPair@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Text@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v27, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t3, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %v27, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t4, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = sext i8 %t10 to i32
  %t12 = icmp ne i32 %t11, 0
  br i1 %t12, label %L2, label %L3
L2:
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %t14, align 4
  br label %L1
L3:
  %t17 = load ptr, ptr %this.addr, align 8
  ret ptr %t17
}

$"??0Text@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local void @"??BSmall@@QEBA?AUPair@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v33, align 4
  %t2 = getelementptr inbounds i8, ptr %v33, i64 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 2
  store i32 %t5, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v33, i64 8, i1 false)
  ret void
}

$"??BSmall@@QEBA?AUPair@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Num@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v37, align 4
  %t3 = mul nsw i32 %t2, 3
  %t4 = sext i32 %t3 to i64
  store i64 %t4, ptr %t1, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Num@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@Funcs@@SAHAEBUInit@@@Z"(ptr %a0) comdat {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@Funcs@@SAHAEBUInit@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Init@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Init@@QEAA@XZ" = comdat any

@.str.0 = private unnamed_addr constant [6 x i8] c"hello\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

