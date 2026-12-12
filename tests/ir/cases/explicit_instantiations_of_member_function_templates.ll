target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca [8 x i8], align 8
  store i32 0, ptr %v45, align 4
  %t0 = call ptr @"??$Grow@$00@Hazards@@QEAAPEAHXZ"(ptr %v45)
  %t1 = call ptr @"??$Grow@$0A@@Hazards@@QEAAPEAHXZ"(ptr %v45)
  store double 0x4000000000000000, ptr %v46, align 8
  %t2 = load i32, ptr %v45, align 4
  %t3 = call i32 @"??$Decode@_W@Base64@@SAHPEB_WI@Z"(ptr @.str.0, i32 4)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = call double @"??$Scaled@H@?$Sphere@N@@QEBANH@Z"(ptr %v46, i32 3)
  %t7 = fptosi double %t6 to i32
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define weak_odr dso_local dllexport ptr @"??$Grow@$00@Hazards@@QEAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 2, %L1 ], [ 1, %L2 ]
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$Grow@$00@Hazards@@QEAAPEAHXZ" = comdat any

define weak_odr dso_local dllexport ptr @"??$Grow@$0A@@Hazards@@QEAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 2, %L1 ], [ 1, %L2 ]
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$Grow@$0A@@Hazards@@QEAAPEAHXZ" = comdat any

define weak_odr dso_local i32 @"??$Decode@_W@Base64@@SAHPEB_WI@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %a0, ptr %v28, align 8
  store i32 %a1, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = trunc i64 2 to i32
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v28, align 8
  %t4 = icmp ne ptr %t3, null
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"??$Decode@_W@Base64@@SAHPEB_WI@Z" = comdat any

define weak_odr dso_local double @"??$Scaled@H@?$Sphere@N@@QEBANH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = load i32, ptr %v40, align 4
  %t3 = sitofp i32 %t2 to double
  %t4 = fmul double %t1, %t3
  ret double %t4
}

$"??$Scaled@H@?$Sphere@N@@QEBANH@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??$Grow@$00@Collection@@QEAAPEAURecord@0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 2, %L1 ], [ 1, %L2 ]
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$Grow@$00@Collection@@QEAAPEAURecord@0@XZ" = comdat any

define weak_odr dso_local dllexport i32 @"??$Decoded@_W@Base64Size@@SAIPEB_WI@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v68 = alloca ptr, align 8
  %v69 = alloca i32, align 4
  store ptr %a0, ptr %v68, align 8
  store i32 %a1, ptr %v69, align 4
  %t0 = load i32, ptr %v69, align 4
  %t1 = mul i32 %t0, 3
  %t2 = udiv i32 %t1, 4
  %t3 = load ptr, ptr %v68, align 8
  %t4 = icmp ne ptr %t3, null
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = trunc i64 2 to i32
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ %t5, %L1 ], [ 0, %L2 ]
  %t7 = add i32 %t2, %t6
  ret i32 %t7
}

$"??$Decoded@_W@Base64Size@@SAIPEB_WI@Z" = comdat any

define weak_odr dso_local dllexport i32 @"??$Decoded@D@Base64Size@@SAIPEBDI@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v68 = alloca ptr, align 8
  %v69 = alloca i32, align 4
  store ptr %a0, ptr %v68, align 8
  store i32 %a1, ptr %v69, align 4
  %t0 = load i32, ptr %v69, align 4
  %t1 = mul i32 %t0, 3
  %t2 = udiv i32 %t1, 4
  %t3 = load ptr, ptr %v68, align 8
  %t4 = icmp ne ptr %t3, null
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = trunc i64 1 to i32
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ %t5, %L1 ], [ 0, %L2 ]
  %t7 = add i32 %t2, %t6
  ret i32 %t7
}

$"??$Decoded@D@Base64Size@@SAIPEBDI@Z" = comdat any

@.str.0 = private unnamed_addr constant [3 x i16] [i16 97, i16 98, i16 0], align 2

