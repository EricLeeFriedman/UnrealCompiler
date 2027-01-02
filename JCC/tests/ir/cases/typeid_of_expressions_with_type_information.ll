target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?counted@@3HA" = internal global i32 0, align 4

define dso_local ptr @"?next@@YAAEAUP@@AEAU1@@Z"(ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load i32, ptr @"?counted@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?counted@@3HA", align 4
  %t2 = load ptr, ptr %v28, align 8
  ret ptr %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca [24 x i8], align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca i32, align 4
  store ptr @"??_7A@@6B@", ptr %v31, align 8
  %t0 = getelementptr inbounds i8, ptr %v31, i64 8
  store i32 1, ptr %t0, align 4
  store ptr @"??_7B@@6B@", ptr %v31, align 8
  %t1 = getelementptr inbounds i8, ptr %v31, i64 16
  store i32 2, ptr %t1, align 4
  store ptr %v31, ptr %v32, align 8
  store ptr %v31, ptr %v33, align 8
  store i32 3, ptr %v34, align 4
  store i32 0, ptr %v35, align 4
  %t2 = load ptr, ptr %v32, align 8
  %t3 = call ptr @__RTtypeid(ptr %t2)
  %t4 = call zeroext i1 @"??8type_info@@QEBA_NAEBV0@@Z"(ptr %t3, ptr @"??_R0?AUB@@@8")
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load i32, ptr %v35, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %v35, align 4
  br label %L2
L2:
  %t7 = load ptr, ptr %v33, align 8
  %t8 = call ptr @__RTtypeid(ptr %t7)
  %t9 = call zeroext i1 @"??9type_info@@QEBA_NAEBV0@@Z"(ptr %t8, ptr @"??_R0?AUA@@@8")
  br i1 %t9, label %L3, label %L4
L3:
  %t10 = load i32, ptr %v35, align 4
  %t11 = add nsw i32 %t10, 2
  store i32 %t11, ptr %v35, align 4
  br label %L4
L4:
  %t12 = call zeroext i1 @"??8type_info@@QEBA_NAEBV0@@Z"(ptr @"??_R0?AUP@@@8", ptr @"??_R0?AUP@@@8")
  br i1 %t12, label %L5, label %L6
L5:
  %t13 = load i32, ptr %v35, align 4
  %t14 = add nsw i32 %t13, 4
  store i32 %t14, ptr %v35, align 4
  br label %L6
L6:
  %t15 = call zeroext i1 @"??8type_info@@QEBA_NAEBV0@@Z"(ptr @"??_R0H@8", ptr @"??_R0H@8")
  br i1 %t15, label %L7, label %L8
L7:
  %t16 = load i32, ptr %v35, align 4
  %t17 = add nsw i32 %t16, 8
  store i32 %t17, ptr %v35, align 4
  br label %L8
L8:
  %t18 = load i32, ptr %v35, align 4
  %t19 = load i32, ptr @"?counted@@3HA", align 4
  %t20 = mul nsw i32 %t19, 100
  %t21 = add nsw i32 %t18, %t20
  call void @"??1A@@UEAA@XZ"(ptr %v31)
  ret i32 %t21
}

define linkonce_odr dso_local void @"??1A@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1A@@UEAA@XZ" = comdat any

@"??_7A@@6B@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4A@@6B@", ptr @"??_GA@@UEAAPEAXI@Z"] }, comdat($"??_7A@@6B@"), align 8

$"??_7A@@6B@" = comdat largest

@"??_7A@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7A@@6B@.rtti", i32 0, i32 0, i32 1)

@"??_7B@@6B@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4B@@6B@", ptr @"??_GB@@UEAAPEAXI@Z"] }, comdat($"??_7B@@6B@"), align 8

$"??_7B@@6B@" = comdat largest

@"??_7B@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7B@@6B@.rtti", i32 0, i32 0, i32 1)

define linkonce_odr dso_local ptr @"??_GA@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1A@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GA@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GB@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1A@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GB@@UEAAPEAXI@Z" = comdat any

declare ptr @__RTtypeid(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

@"??_7type_info@@6B@" = external constant ptr

$"??_R0?AUB@@@8" = comdat any

@"??_R0?AUB@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUB@@\00" }, comdat

$"??_R0?AUA@@@8" = comdat any

@"??_R0?AUA@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUA@@\00" }, comdat

$"??_R0?AUP@@@8" = comdat any

@"??_R0?AUP@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUP@@\00" }, comdat

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

$"??_R1A@?0A@EA@A@@8" = comdat any

@"??_R1A@?0A@EA@A@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUA@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3A@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2A@@8" = comdat any

@"??_R2A@@8" = linkonce_odr constant [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@A@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3A@@8" = comdat any

@"??_R3A@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2A@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

@__ImageBase = external dso_local constant i8

$"??_R4A@@6B@" = comdat any

@"??_R4A@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUA@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3A@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4A@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1A@?0A@EA@B@@8" = comdat any

@"??_R1A@?0A@EA@B@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUB@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3B@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2B@@8" = comdat any

@"??_R2B@@8" = linkonce_odr constant [3 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@B@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@A@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3B@@8" = comdat any

@"??_R3B@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 2, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2B@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4B@@6B@" = comdat any

@"??_R4B@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUB@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3B@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4B@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

declare dso_local zeroext i1 @"??8type_info@@QEBA_NAEBV0@@Z"(ptr, ptr)

declare dso_local zeroext i1 @"??9type_info@@QEBA_NAEBV0@@Z"(ptr, ptr)

