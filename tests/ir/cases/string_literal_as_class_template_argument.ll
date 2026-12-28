target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?a1@@YAHXZ"() {
L0:
  %t0 = trunc i64 3 to i32
  ret i32 %t0
}

define dso_local i32 @"?a2@@YAHXZ"() {
L0:
  %t0 = trunc i64 3 to i32
  ret i32 %t0
}

define dso_local i32 @"?a3@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = getelementptr inbounds i8, ptr @"??$Trimmed@$2U?$TCharArray@$06@@3D0CG@@0EB@@0DK@@0DK@@0EC@@0GD@@0A@@@@@@3U?$TCharArray@$02@@B", i64 %t0
  %t2 = load i8, ptr %t1, align 1
  %t3 = sext i8 %t2 to i32
  ret i32 %t3
}

define dso_local ptr @"?a4@@YAPEBDXZ"() {
L0:
  ret ptr @"??$Trimmed@$2U?$TCharArray@$06@@3D0CG@@0EB@@0DK@@0DK@@0EC@@0GD@@0A@@@@@@3U?$TCharArray@$02@@B"
}

define dso_local i32 @"?a6@@YAHXZ"() {
L0:
  %v41 = alloca [3 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v41, ptr align 1 @.const.1, i64 3, i1 false)
  %t0 = sext i32 1 to i64
  %t1 = getelementptr inbounds i8, ptr %v41, i64 %t0
  %t2 = load i8, ptr %t1, align 1
  %t3 = sext i8 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?a7@@YAHXZ"() {
L0:
  %v48 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0FName@@QEAA@PEBD@Z"(ptr %v48, ptr @"??$Trimmed@$2U?$TCharArray@$0BK@@@3D0CG@@0EB@@0FA@@0GM@@0GB@@0HJ@@0GF@@0HC@@0FD@@0HE@@0GB@@0HE@@0GF@@0DK@@0DK@@0EP@@0GO@@0FA@@0GB@@0HH@@0GO@@0EE@@0GJ@@0GF@@0GE@@0A@@@@@@3U?$TCharArray@$0L@@@B")
  %t1 = load i32, ptr %v48, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?a7@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1000000
  %t2 = call i32 @"?a1@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"?a2@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?a3@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  %t10 = call ptr @"?a4@@YAPEBDXZ"()
  %t11 = sext i32 1 to i64
  %t12 = getelementptr inbounds i8, ptr %t10, i64 %t11
  %t13 = load i8, ptr %t12, align 1
  %t14 = sext i8 %t13 to i32
  %t15 = mul nsw i32 %t14, 1000
  %t16 = add nsw i32 %t9, %t15
  %t17 = call i32 @"?a6@@YAHXZ"()
  %t18 = add nsw i32 %t16, %t17
  ret i32 %t18
}

define linkonce_odr dso_local ptr @"??0FName@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %v45, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = icmp ne i8 %t7, 0
  br i1 %t8, label %L2, label %L3
L2:
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %t9, align 4
  br label %L1
L3:
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0FName@@QEAA@PEBD@Z" = comdat any

$"??$Trimmed@$2U?$TCharArray@$06@@3D0CG@@0EB@@0DK@@0DK@@0EC@@0GD@@0A@@@@@@3U?$TCharArray@$02@@B" = comdat any

@"??$Trimmed@$2U?$TCharArray@$06@@3D0CG@@0EB@@0DK@@0DK@@0EC@@0GD@@0A@@@@@@3U?$TCharArray@$02@@B" = linkonce_odr dso_local constant [3 x i8] c"Bc\00", comdat, align 1

@.const.1 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

$"??$Trimmed@$2U?$TCharArray@$0BK@@@3D0CG@@0EB@@0FA@@0GM@@0GB@@0HJ@@0GF@@0HC@@0FD@@0HE@@0GB@@0HE@@0GF@@0DK@@0DK@@0EP@@0GO@@0FA@@0GB@@0HH@@0GO@@0EE@@0GJ@@0GF@@0GE@@0A@@@@@@3U?$TCharArray@$0L@@@B" = comdat any

@"??$Trimmed@$2U?$TCharArray@$0BK@@@3D0CG@@0EB@@0FA@@0GM@@0GB@@0HJ@@0GF@@0HC@@0FD@@0HE@@0GB@@0HE@@0GF@@0DK@@0DK@@0EP@@0GO@@0FA@@0GB@@0HH@@0GO@@0EE@@0GJ@@0GF@@0GE@@0A@@@@@@3U?$TCharArray@$0L@@@B" = linkonce_odr dso_local constant [11 x i8] c"OnPawnDied\00", comdat, align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

