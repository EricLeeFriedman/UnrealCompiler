target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.3"(ptr %closure, ptr sret([16 x i8]) align 8 %ret, i8 %a0) {
L0:
  %v157 = alloca ptr, align 8
  %v165 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v157, align 8
  store i8 %a0, ptr %v165, align 1
  %t0 = load ptr, ptr %v157, align 8
  %t1 = call ptr @"?end@Ch@@QEAAPEAHXZ"(ptr %t0)
  %t2 = load ptr, ptr %v157, align 8
  %t3 = call ptr @"?begin@Ch@@QEAAPEAHXZ"(ptr %t2)
  call void @"??$mp@PEAHPEAH@@YA?AU?$Pa@PEAHPEAH@@PEAH0@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %t3, ptr %t1)
  ret void
}

define internal i32 @"lambda.1"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %v157 = alloca ptr, align 8
  %v161 = alloca [1 x i8], align 1
  %v162 = alloca [16 x i8], align 8
  %v163 = alloca ptr, align 8
  %v164 = alloca ptr, align 8
  %v166 = alloca i32, align 4
  %v167 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v157, align 8
  store i8 %a0, ptr %v161, align 1
  %t0 = load ptr, ptr %v157, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = load i8, ptr %m1, align 1
  call void @"lambda.3"(ptr %m0, ptr sret([16 x i8]) align 8 %v162, i8 %t1)
  store ptr %v162, ptr %v163, align 8
  %t2 = getelementptr inbounds i8, ptr %v162, i64 8
  store ptr %t2, ptr %v164, align 8
  store i32 0, ptr %v166, align 4
  %t3 = load ptr, ptr %v163, align 8
  %t4 = load ptr, ptr %t3, align 8
  store ptr %t4, ptr %v167, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %v167, align 8
  %t6 = load ptr, ptr %v164, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = icmp ne ptr %t5, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %v167, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = call i32 @"??$safe@$00@@YAHH@Z"(i32 %t10)
  %t12 = icmp ne i32 %t11, 0
  br i1 %t12, label %L5, label %L6
L5:
  %t13 = load i32, ptr %v166, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = load ptr, ptr %v167, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = call i32 @"??$safe@$00@@YAHH@Z"(i32 %t16)
  %t18 = add nsw i32 %t14, %t17
  store i32 %t18, ptr %v166, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t19 = load ptr, ptr %v167, align 8
  %t20 = mul i64 1, 4
  %t21 = getelementptr inbounds i8, ptr %t19, i64 %t20
  store ptr %t21, ptr %v167, align 8
  br label %L1
L4:
  %t22 = load i32, ptr %v166, align 4
  ret i32 %t22
}

define internal void @"lambda.6"(ptr %closure, ptr sret([16 x i8]) align 8 %ret, i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v157 = alloca ptr, align 8
  %v165 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v157, align 8
  store i8 %a0, ptr %v165, align 1
  %t0 = load ptr, ptr %v157, align 8
  call void @"?rend@Ch@@QEAA?AURI@@XZ"(ptr %t0, ptr sret([8 x i8]) align 8 %m0)
  %t1 = load i64, ptr %m0, align 8
  %t2 = load ptr, ptr %v157, align 8
  call void @"?rbegin@Ch@@QEAA?AURI@@XZ"(ptr %t2, ptr sret([8 x i8]) align 8 %m1)
  %t3 = load i64, ptr %m1, align 8
  call void @"??$mp@URI@@U1@@@YA?AU?$Pa@URI@@U1@@@URI@@0@Z"(ptr sret([16 x i8]) align 8 %ret, i64 %t3, i64 %t1)
  ret void
}

define internal i32 @"lambda.4"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %v157 = alloca ptr, align 8
  %v161 = alloca [1 x i8], align 1
  %v162 = alloca [16 x i8], align 8
  %v163 = alloca ptr, align 8
  %v164 = alloca ptr, align 8
  %v166 = alloca i32, align 4
  %v167 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v157, align 8
  store i8 %a0, ptr %v161, align 1
  %t0 = load ptr, ptr %v157, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = load i8, ptr %m1, align 1
  call void @"lambda.6"(ptr %m0, ptr sret([16 x i8]) align 8 %v162, i8 %t1)
  store ptr %v162, ptr %v163, align 8
  %t2 = getelementptr inbounds i8, ptr %v162, i64 8
  store ptr %t2, ptr %v164, align 8
  store i32 0, ptr %v166, align 4
  %t3 = load ptr, ptr %v163, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v167, ptr align 8 %t3, i64 8, i1 false)
  br label %L1
L1:
  %t4 = load ptr, ptr %v164, align 8
  %t5 = call zeroext i1 @"??9RI@@QEBA_NAEBU0@@Z"(ptr %v167, ptr %t4)
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = call ptr @"??DRI@@QEBAAEAHXZ"(ptr %v167)
  %t7 = load i32, ptr %t6, align 4
  %t8 = call i32 @"??$safe@$0A@@@YAHH@Z"(i32 %t7)
  %t9 = icmp ne i32 %t8, 0
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = load i32, ptr %v166, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = call ptr @"??DRI@@QEBAAEAHXZ"(ptr %v167)
  %t13 = load i32, ptr %t12, align 4
  %t14 = call i32 @"??$safe@$0A@@@YAHH@Z"(i32 %t13)
  %t15 = add nsw i32 %t11, %t14
  store i32 %t15, ptr %v166, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t16 = call ptr @"??ERI@@QEAAAEAU0@XZ"(ptr %v167)
  br label %L1
L4:
  %t17 = load i32, ptr %v166, align 4
  ret i32 %t17
}

define dso_local i32 @"?go@@YAHAEAUCh@@_N@Z"(ptr %a0, i1 zeroext %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v157 = alloca ptr, align 8
  %v158 = alloca i8, align 1
  %v160 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v157, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v158, align 1
  %t1 = load ptr, ptr %v157, align 8
  store ptr %t1, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v160, ptr align 8 %m0, i64 8, i1 false)
  %t2 = load i8, ptr %v158, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load i8, ptr %m1, align 1
  %t5 = call i32 @"lambda.1"(ptr %v160, i8 %t4)
  ret i32 %t5
L2:
  %t6 = load i8, ptr %m2, align 1
  %t7 = call i32 @"lambda.4"(ptr %v160, i8 %t6)
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v169 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v169, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v169, i8 0, i64 12, i1 false)
  store i32 1, ptr %v169, align 4
  %t0 = getelementptr inbounds i8, ptr %v169, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v169, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = call i32 @"?go@@YAHAEAUCh@@_N@Z"(ptr %v169, i1 zeroext true)
  %t3 = mul nsw i32 %t2, 1000
  %t4 = call i32 @"?go@@YAHAEAUCh@@_N@Z"(ptr %v169, i1 zeroext false)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"?end@Ch@@QEAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 3 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"?end@Ch@@QEAAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@Ch@@QEAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?begin@Ch@@QEAAPEAHXZ" = comdat any

define linkonce_odr dso_local void @"??$mp@PEAHPEAH@@YA?AU?$Pa@PEAHPEAH@@PEAH0@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v135 = alloca ptr, align 8
  %v136 = alloca ptr, align 8
  store ptr %a0, ptr %v135, align 8
  store ptr %a1, ptr %v136, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %v135, align 8
  store ptr %t0, ptr %ret, align 8
  %t1 = getelementptr inbounds i8, ptr %ret, i64 8
  %t2 = load ptr, ptr %v136, align 8
  store ptr %t2, ptr %t1, align 8
  ret void
}

$"??$mp@PEAHPEAH@@YA?AU?$Pa@PEAHPEAH@@PEAH0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$safe@$00@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v154 = alloca i32, align 4
  store i32 %a0, ptr %v154, align 4
  br i1 true, label %L1, label %L2
L1:
  %t0 = load i32, ptr %v154, align 4
  br label %L3
L2:
  %t1 = load i32, ptr %v154, align 4
  %t2 = mul nsw i32 %t1, 2
  br label %L3
L3:
  %t3 = phi i32 [ %t0, %L1 ], [ %t2, %L2 ]
  ret i32 %t3
}

$"??$safe@$00@@YAHH@Z" = comdat any

define linkonce_odr dso_local void @"?rend@Ch@@QEAA?AURI@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %ret, align 8
  ret void
}

$"?rend@Ch@@QEAA?AURI@@XZ" = comdat any

define linkonce_odr dso_local void @"?rbegin@Ch@@QEAA?AURI@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 3 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store ptr %t3, ptr %ret, align 8
  ret void
}

$"?rbegin@Ch@@QEAA?AURI@@XZ" = comdat any

define linkonce_odr dso_local void @"??$mp@URI@@U1@@@YA?AU?$Pa@URI@@U1@@@URI@@0@Z"(ptr sret([16 x i8]) align 8 %ret, i64 %a0, i64 %a1) comdat {
L0:
  %v135 = alloca [8 x i8], align 8
  %v136 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v135, align 8
  store i64 %a1, ptr %v136, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v135, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %ret, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t0, ptr align 8 %v136, i64 8, i1 false)
  ret void
}

$"??$mp@URI@@U1@@@YA?AU?$Pa@URI@@U1@@@URI@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9RI@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v144 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v144, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v144, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp ne ptr %t1, %t3
  ret i1 %t4
}

$"??9RI@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??DRI@@QEBAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = sub nsw i32 0, 1
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 %t4
  ret ptr %t5
}

$"??DRI@@QEBAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$safe@$0A@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v154 = alloca i32, align 4
  store i32 %a0, ptr %v154, align 4
  br i1 false, label %L1, label %L2
L1:
  %t0 = load i32, ptr %v154, align 4
  br label %L3
L2:
  %t1 = load i32, ptr %v154, align 4
  %t2 = mul nsw i32 %t1, 2
  br label %L3
L3:
  %t3 = phi i32 [ %t0, %L1 ], [ %t2, %L2 ]
  ret i32 %t3
}

$"??$safe@$0A@@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??ERI@@QEAAAEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = sub i64 0, 1
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  store ptr %t4, ptr %t0, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??ERI@@QEAAAEAU0@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

