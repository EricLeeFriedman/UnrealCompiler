target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [1 x i8], align 1
  %v38 = alloca i8, align 1
  %v39 = alloca i32, align 4
  %v40 = alloca [1 x i8], align 1
  %v41 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0C@@QEAA@XZ"(ptr %v37)
  %t1 = zext i1 false to i8
  store i8 %t1, ptr %v38, align 1
  store i32 0, ptr @"?g@@3HA", align 4
  %t2 = call ptr @"??BC@@QEGAAPEBDXZ"(ptr %v37)
  %t3 = load i8, ptr %v38, align 1
  %t4 = trunc i8 %t3 to i1
  %t5 = zext i1 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load i32, ptr @"?g@@3HA", align 4
  store i32 %t7, ptr %v39, align 4
  %t8 = call zeroext i1 @"??$?8UB@@H@@YA_NAEBUB@@AEBU?$W@H@@@Z"(ptr %v40, ptr %v41)
  %t9 = load i32, ptr %v39, align 4
  %t10 = mul nsw i32 %t9, 31
  %t11 = load i32, ptr @"?g@@3HA", align 4
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %v39, align 4
  %t13 = call zeroext i1 @"??AC@@QEBA_NAEAU0@@Z"(ptr %v37, ptr %v37)
  %t14 = load i32, ptr %v39, align 4
  %t15 = mul nsw i32 %t14, 31
  %t16 = load i32, ptr @"?g@@3HA", align 4
  %t17 = add nsw i32 %t15, %t16
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BC@@QEGAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.0
}

$"??BC@@QEGAAPEBDXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8UB@@H@@YA_NAEBUB@@AEBU?$W@H@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v31, align 8
  store i32 11, ptr @"?g@@3HA", align 4
  ret i1 true
}

$"??$?8UB@@H@@YA_NAEBUB@@AEBU?$W@H@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??AC@@QEBA_NAEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  store i32 5, ptr @"?g@@3HA", align 4
  ret i1 true
}

$"??AC@@QEBA_NAEAU0@@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

