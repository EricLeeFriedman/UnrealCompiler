target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"?check@@YA_N_NAEAUFlag@@@Z"(i1 zeroext %a0, ptr %a1) {
L0:
  %v28 = alloca i8, align 1
  %v29 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v28, align 1
  store ptr %a1, ptr %v29, align 8
  %t1 = load ptr, ptr %v29, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = icmp ne i8 %t2, 0
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load i8, ptr %v28, align 1
  %t5 = trunc i8 %t4 to i1
  %t6 = xor i1 %t5, true
  br label %L2
L2:
  %t7 = phi i1 [ false, %L0 ], [ %t6, %L1 ]
  br i1 %t7, label %L3, label %L4
L3:
  ret i1 false
L4:
  %t8 = load ptr, ptr %v29, align 8
  %t9 = trunc i32 1 to i8
  store i8 %t9, ptr %t8, align 1
  ret i1 true
}

define dso_local i32 @"?first_time@@YAHH@Z"(i32 %a0) {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = call zeroext i1 @"?check@@YA_N_NAEAUFlag@@@Z"(i1 zeroext false, ptr @"??$executed@$0OPFDGHHAAAAAAAK@@@3UFlag@@A")
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr %v31, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ %t1, %L1 ], [ 0, %L2 ]
  ret i32 %t2
}

define dso_local i32 @"?again@@YAHH@Z"(i32 %a0) {
L0:
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = call zeroext i1 @"?check@@YA_N_NAEAUFlag@@@Z"(i1 zeroext false, ptr @"??$executed@$0OPFDGHHAAAAAAAK@@@3UFlag@@A")
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr %v33, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ %t1, %L1 ], [ 0, %L2 ]
  ret i32 %t2
}

define dso_local i32 @"?other@@YAHH@Z"(i32 %a0) {
L0:
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  %t0 = call zeroext i1 @"?check@@YA_N_NAEAUFlag@@@Z"(i1 zeroext false, ptr @"??$executed@$0OPFDGHHAAAAAAAL@@@3UFlag@@A")
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr %v35, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ %t1, %L1 ], [ 0, %L2 ]
  ret i32 %t2
}

define dso_local i32 @"?count@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"??$counter@H@@3HA", align 4
  %t1 = add nsw i32 %t0, 2
  store i32 %t1, ptr @"??$counter@H@@3HA", align 4
  %t2 = load i64, ptr @"??$counter@_J@@3_JA", align 8
  %t3 = sext i32 5 to i64
  %t4 = add nsw i64 %t2, %t3
  store i64 %t4, ptr @"??$counter@_J@@3_JA", align 8
  %t5 = load i32, ptr @"??$counter@H@@3HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"??$counter@H@@3HA", align 4
  %t7 = load i32, ptr @"??$counter@H@@3HA", align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = load i64, ptr @"??$counter@_J@@3_JA", align 8
  %t10 = trunc i64 %t9 to i32
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define dso_local i32 @"?ensured@@YAHH@Z"(i32 %a0) {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = icmp sgt i32 %t0, 100
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = call zeroext i1 @"?check@@YA_N_NAEAUFlag@@@Z"(i1 zeroext false, ptr @"??$executed@$0DLFLBBNLAAAAAAAP@@@3UFlag@@A")
  br i1 %t2, label %L3, label %L4
L3:
  br label %L4
L4:
  %t3 = phi i1 [ false, %L1 ], [ false, %L3 ]
  br label %L2
L2:
  %t4 = phi i1 [ true, %L0 ], [ %t3, %L4 ]
  %t5 = load i32, ptr %v38, align 4
  %t6 = icmp sgt i32 %t5, 0
  br i1 %t6, label %L6, label %L5
L5:
  %t7 = call zeroext i1 @"?check@@YA_N_NAEAUFlag@@@Z"(i1 zeroext false, ptr @"??$executed@$0DLFLBBNLAAAAAAAP@@@3UFlag@@A")
  br i1 %t7, label %L7, label %L8
L7:
  br label %L8
L8:
  %t8 = phi i1 [ false, %L5 ], [ false, %L7 ]
  br label %L6
L6:
  %t9 = phi i1 [ true, %L2 ], [ %t8, %L8 ]
  br i1 %t9, label %L9, label %L10
L9:
  br label %L11
L10:
  br label %L11
L11:
  %t10 = phi i32 [ 1, %L9 ], [ 0, %L10 ]
  ret i32 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?first_time@@YAHH@Z"(i32 1)
  %t1 = call i32 @"?again@@YAHH@Z"(i32 10)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?other@@YAHH@Z"(i32 100)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?count@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?ensured@@YAHH@Z"(i32 5)
  %t9 = mul nsw i32 %t8, 1000000
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

$"??$executed@$0OPFDGHHAAAAAAAK@@@3UFlag@@A" = comdat any

@"??$executed@$0OPFDGHHAAAAAAAK@@@3UFlag@@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"??$executed@$0OPFDGHHAAAAAAAL@@@3UFlag@@A" = comdat any

@"??$executed@$0OPFDGHHAAAAAAAL@@@3UFlag@@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"??$counter@H@@3HA" = comdat any

@"??$counter@H@@3HA" = linkonce_odr dso_local global i32 zeroinitializer, comdat, align 4

$"??$counter@_J@@3_JA" = comdat any

@"??$counter@_J@@3_JA" = linkonce_odr dso_local global i64 zeroinitializer, comdat, align 8

$"??$executed@$0DLFLBBNLAAAAAAAP@@@3UFlag@@A" = comdat any

@"??$executed@$0DLFLBBNLAAAAAAAP@@@3UFlag@@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

