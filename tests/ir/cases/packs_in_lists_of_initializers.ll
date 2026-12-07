target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca [16 x i8], align 4
  %v51 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 16, i1 false)
  store i32 4, ptr %v50, align 4
  %t0 = getelementptr inbounds i8, ptr %v50, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v50, i64 8
  store i32 6, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v50, i64 12
  store i32 7, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 8, i1 false)
  store i32 0, ptr %v51, align 4
  %t3 = getelementptr inbounds i8, ptr %v51, i64 4
  store i32 0, ptr %t3, align 4
  call void @"?write@?$Base@U?$Seq@$0A@$00$01@@HD_J@@SAXAEAUOut@@AEAU1@@Z"(ptr %v51, ptr %v50)
  %t4 = load i32, ptr %v51, align 4
  %t5 = getelementptr inbounds i8, ptr %v51, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 1000
  %t8 = add nsw i32 %t4, %t7
  %t9 = call i32 @"?sum@?$Base@U?$Seq@$0A@$00$01@@HD_J@@SAHAEBU1@@Z"(ptr %v50)
  %t10 = add nsw i32 %t8, %t9
  %t11 = trunc i32 1 to i8
  %t12 = call i32 @"??$widths@DH_J@@YAHDH_J@Z"(i8 %t11, i32 2, i64 3)
  %t13 = mul nsw i32 %t12, 7
  %t14 = add nsw i32 %t10, %t13
  ret i32 %t14
}

define linkonce_odr dso_local void @"?write@?$Base@U?$Seq@$0A@$00$01@@HD_J@@SAXAEAUOut@@AEAU1@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v38 = alloca [4 x i32], align 4
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 16, i1 false)
  store i32 0, ptr %v38, align 4
  %t0 = getelementptr inbounds i8, ptr %v38, i64 4
  %t1 = load ptr, ptr %v33, align 8
  %t2 = load ptr, ptr %v34, align 8
  %t3 = call i32 @"??$get@$0A@@?$Base@U?$Seq@$0A@$00$01@@HD_J@@QEBAHXZ"(ptr %t2)
  %t4 = call ptr @"??6Out@@QEAAAEAU0@H@Z"(ptr %t1, i32 %t3)
  store i32 0, ptr %t0, align 4
  %t5 = getelementptr inbounds i8, ptr %v38, i64 8
  %t6 = load ptr, ptr %v33, align 8
  %t7 = load ptr, ptr %v34, align 8
  %t8 = call i32 @"??$get@$00@?$Base@U?$Seq@$0A@$00$01@@HD_J@@QEBAHXZ"(ptr %t7)
  %t9 = call ptr @"??6Out@@QEAAAEAU0@H@Z"(ptr %t6, i32 %t8)
  store i32 0, ptr %t5, align 4
  %t10 = getelementptr inbounds i8, ptr %v38, i64 12
  %t11 = load ptr, ptr %v33, align 8
  %t12 = load ptr, ptr %v34, align 8
  %t13 = call i32 @"??$get@$01@?$Base@U?$Seq@$0A@$00$01@@HD_J@@QEBAHXZ"(ptr %t12)
  %t14 = call ptr @"??6Out@@QEAAAEAU0@H@Z"(ptr %t11, i32 %t13)
  store i32 0, ptr %t10, align 4
  ret void
}

$"?write@?$Base@U?$Seq@$0A@$00$01@@HD_J@@SAXAEAUOut@@AEAU1@@Z" = comdat any

define linkonce_odr dso_local i32 @"?sum@?$Base@U?$Seq@$0A@$00$01@@HD_J@@SAHAEBU1@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v36 = alloca ptr, align 8
  %v39 = alloca [3 x i32], align 4
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  store ptr %a0, ptr %v36, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 12, i1 false)
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call i32 @"??$get@$0A@@?$Base@U?$Seq@$0A@$00$01@@HD_J@@QEBAHXZ"(ptr %t0)
  store i32 %t1, ptr %v39, align 4
  %t2 = getelementptr inbounds i8, ptr %v39, i64 4
  %t3 = load ptr, ptr %v36, align 8
  %t4 = call i32 @"??$get@$00@?$Base@U?$Seq@$0A@$00$01@@HD_J@@QEBAHXZ"(ptr %t3)
  store i32 %t4, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %v39, i64 8
  %t6 = load ptr, ptr %v36, align 8
  %t7 = call i32 @"??$get@$01@?$Base@U?$Seq@$0A@$00$01@@HD_J@@QEBAHXZ"(ptr %t6)
  store i32 %t7, ptr %t5, align 4
  store i32 0, ptr %v40, align 4
  store ptr %v39, ptr %m0, align 8
  %t8 = getelementptr inbounds i8, ptr %v39, i64 12
  store ptr %t8, ptr %m1, align 8
  br label %L1
L1:
  %t9 = load ptr, ptr %m0, align 8
  %t10 = load ptr, ptr %m1, align 8
  %t11 = icmp ne ptr %t9, %t10
  br i1 %t11, label %L2, label %L4
L2:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = load i32, ptr %t12, align 4
  store i32 %t13, ptr %v41, align 4
  %t14 = load i32, ptr %v41, align 4
  %t15 = load i32, ptr %v40, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v40, align 4
  br label %L3
L3:
  %t17 = load ptr, ptr %m0, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  store ptr %t18, ptr %m0, align 8
  br label %L1
L4:
  %t19 = load i32, ptr %v40, align 4
  %t20 = udiv i64 12, 4
  %t21 = trunc i64 %t20 to i32
  %t22 = mul nsw i32 %t21, 1000
  %t23 = add nsw i32 %t19, %t22
  ret i32 %t23
}

$"?sum@?$Base@U?$Seq@$0A@$00$01@@HD_J@@SAHAEBU1@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$widths@DH_J@@YAHDH_J@Z"(i8 %a0, i32 %a1, i64 %a2) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v53 = alloca i8, align 1
  %v54 = alloca i32, align 4
  %v55 = alloca i64, align 8
  %v46 = alloca [4 x i32], align 4
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  store i8 %a0, ptr %v53, align 1
  store i32 %a1, ptr %v54, align 4
  store i64 %a2, ptr %v55, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 16, i1 false)
  %t0 = trunc i64 1 to i32
  store i32 %t0, ptr %v46, align 4
  %t1 = getelementptr inbounds i8, ptr %v46, i64 4
  %t2 = trunc i64 4 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v46, i64 8
  %t4 = trunc i64 8 to i32
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v46, i64 12
  store i32 1, ptr %t5, align 4
  store i32 0, ptr %v47, align 4
  store ptr %v46, ptr %m0, align 8
  %t6 = getelementptr inbounds i8, ptr %v46, i64 16
  store ptr %t6, ptr %m1, align 8
  br label %L1
L1:
  %t7 = load ptr, ptr %m0, align 8
  %t8 = load ptr, ptr %m1, align 8
  %t9 = icmp ne ptr %t7, %t8
  br i1 %t9, label %L2, label %L4
L2:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = load i32, ptr %t10, align 4
  store i32 %t11, ptr %v48, align 4
  %t12 = load i32, ptr %v47, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = load i32, ptr %v48, align 4
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v47, align 4
  br label %L3
L3:
  %t16 = load ptr, ptr %m0, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 4
  store ptr %t17, ptr %m0, align 8
  br label %L1
L4:
  %t18 = load i32, ptr %v47, align 4
  ret i32 %t18
}

$"??$widths@DH_J@@YAHDH_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$get@$0A@@?$Base@U?$Seq@$0A@$00$01@@HD_J@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = zext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??$get@$0A@@?$Base@U?$Seq@$0A@$00$01@@HD_J@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??6Out@@QEAAAEAU0@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v19, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr %this.addr, align 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %t7, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??6Out@@QEAAAEAU0@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$get@$00@?$Base@U?$Seq@$0A@$00$01@@HD_J@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = zext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??$get@$00@?$Base@U?$Seq@$0A@$00$01@@HD_J@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$get@$01@?$Base@U?$Seq@$0A@$00$01@@HD_J@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = zext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??$get@$01@?$Base@U?$Seq@$0A@$00$01@@HD_J@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

