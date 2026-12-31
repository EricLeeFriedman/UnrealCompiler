target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"??$uns@I@@3_NB" = dso_local constant [1 x i8] c"\01", align 1

@"??$uns@_K@@3_NB" = dso_local constant [1 x i8] c"\01", align 1

@"??$uns@G@@3_NB" = dso_local constant [1 x i8] c"\01", align 1

@"??$uns@E@@3_NB" = dso_local constant [1 x i8] c"\01", align 1

@"?umax@@3Uumax_t@@B" = internal global [1 x i8] zeroinitializer, align 1

define dso_local zeroext i1 @"?c1@@YA_NAEAU?$be@I@@@Z"(ptr %a0) {
L0:
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v64, align 8
  %t0 = load ptr, ptr %v64, align 8
  %t1 = call zeroext i1 @"??$?8U?$be@I@@@umax_t@@QEBA_NAEBU?$be@I@@@Z"(ptr @"?umax@@3Uumax_t@@B", ptr %t0)
  ret i1 %t1
}

define dso_local zeroext i1 @"?c2@@YA_NAEBU?$be@I@@@Z"(ptr %a0) {
L0:
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v66, align 8
  %t0 = load ptr, ptr %v66, align 8
  %t1 = call zeroext i1 @"??$?8U?$be@I@@@umax_t@@QEBA_NAEBU?$be@I@@@Z"(ptr @"?umax@@3Uumax_t@@B", ptr %t0)
  ret i1 %t1
}

define dso_local zeroext i1 @"?c3@@YA_NAEAU?$be@I@@@Z"(ptr %a0) {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %v68, align 8
  %t1 = call zeroext i1 @"??$?8U?$be@I@@@umax_t@@QEBA_NAEBU?$be@I@@@Z"(ptr @"?umax@@3Uumax_t@@B", ptr %t0)
  ret i1 %t1
}

define dso_local zeroext i1 @"?c5@@YA_NAEAU?$be@I@@@Z"(ptr %a0) {
L0:
  %v70 = alloca ptr, align 8
  store ptr %a0, ptr %v70, align 8
  %t0 = load ptr, ptr %v70, align 8
  %t1 = call zeroext i1 @"??$?8U?$be@I@@@umax_t@@QEBA_NAEBU?$be@I@@@Z"(ptr @"?umax@@3Uumax_t@@B", ptr %t0)
  %t2 = xor i1 %t1, true
  ret i1 %t2
}

define dso_local zeroext i1 @"?c6@@YA_NAEAI@Z"(ptr %a0) {
L0:
  %v72 = alloca ptr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = load ptr, ptr %v72, align 8
  %t1 = call zeroext i1 @"??$?8I@umax_t@@QEBA_NAEBI@Z"(ptr @"?umax@@3Uumax_t@@B", ptr %t0)
  %t2 = xor i1 %t1, true
  ret i1 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v75 = alloca [4 x i8], align 4
  %v76 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v75, i8 0, i64 4, i1 false)
  store i32 5, ptr %v75, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v76, i8 0, i64 4, i1 false)
  store i32 4294967295, ptr %v76, align 4
  %t0 = call zeroext i1 @"?c1@@YA_NAEAU?$be@I@@@Z"(ptr %v75)
  %t1 = call zeroext i1 @"?c1@@YA_NAEAU?$be@I@@@Z"(ptr %v76)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 2, %t2
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = call zeroext i1 @"?c5@@YA_NAEAU?$be@I@@@Z"(ptr %v75)
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 4, %t7
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define linkonce_odr dso_local zeroext i1 @"??$?8U?$be@I@@@umax_t@@QEBA_NAEBU?$be@I@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = call zeroext i1 @"??$?8I@?$be@I@@QEBA_NAEBI@Z"(ptr %t0, ptr @"??$max_v@I@@3IB")
  ret i1 %t1
}

$"??$?8U?$be@I@@@umax_t@@QEBA_NAEBU?$be@I@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8I@umax_t@@QEBA_NAEBI@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 4294967295
  ret i1 %t2
}

$"??$?8I@umax_t@@QEBA_NAEBI@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8I@?$be@I@@QEBA_NAEBI@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v61, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??$?8I@?$be@I@@QEBA_NAEBI@Z" = comdat any

$"??$max_v@I@@3IB" = comdat any

@"??$max_v@I@@3IB" = linkonce_odr dso_local constant [4 x i8] c"\FF\FF\FF\FF", comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

