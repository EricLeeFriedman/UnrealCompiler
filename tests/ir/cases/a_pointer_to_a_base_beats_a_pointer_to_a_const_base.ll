target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f1@@YAHPEAUProp@@@Z"(ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = call ptr @"??$CastField@UStructProp@@@@YAPEAUStructProp@@PEAUField@@@Z"(ptr %t0)
  store ptr %t1, ptr %v33, align 8
  %t2 = load ptr, ptr %v33, align 8
  %t3 = icmp ne ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v33, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  br label %L3
L2:
  %t7 = sub nsw i32 0, 1
  br label %L3
L3:
  %t8 = phi i32 [ %t6, %L1 ], [ %t7, %L2 ]
  ret i32 %t8
}

define dso_local i32 @"?f2@@YAHPEBUProp@@@Z"(ptr %a0) {
L0:
  %v34 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = call ptr @"??$CastField@UStructProp@@@@YAPEBUStructProp@@PEBUField@@@Z"(ptr %t0)
  store ptr %t1, ptr %v36, align 8
  %t2 = load ptr, ptr %v36, align 8
  %t3 = icmp ne ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v36, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 100
  br label %L3
L2:
  %t8 = sub nsw i32 0, 1
  br label %L3
L3:
  %t9 = phi i32 [ %t7, %L1 ], [ %t8, %L2 ]
  ret i32 %t9
}

define dso_local void @"?g1@@YAXPEAH@Z"(ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  ret void
}

define dso_local i32 @"?g@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  ret i32 1
}

define dso_local i32 @"?g@@YAHPEBH@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  ret i32 2
}

define dso_local i32 @"?f3@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = call i32 @"?g@@YAHPEAH@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca [8 x i8], align 4
  store i32 3, ptr %v46, align 4
  %t0 = getelementptr inbounds i8, ptr %v46, i64 4
  store i32 7, ptr %t0, align 4
  %t1 = call i32 @"?f1@@YAHPEAUProp@@@Z"(ptr %v46)
  %t2 = call i32 @"?f2@@YAHPEBUProp@@@Z"(ptr %v46)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = getelementptr inbounds i8, ptr %v46, i64 4
  %t6 = call i32 @"?f3@@YAHPEAH@Z"(ptr %t5)
  %t7 = mul nsw i32 %t6, 10000
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??$CastField@UStructProp@@@@YAPEAUStructProp@@PEAUField@@@Z"(ptr %a0) comdat {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v24, align 8
  %t3 = call zeroext i1 @"??$IsA@UStructProp@@@Field@@QEBA_NXZ"(ptr %t2)
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = load ptr, ptr %v24, align 8
  br label %L5
L4:
  br label %L5
L5:
  %t6 = phi ptr [ %t5, %L3 ], [ null, %L4 ]
  ret ptr %t6
}

$"??$CastField@UStructProp@@@@YAPEAUStructProp@@PEAUField@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$CastField@UStructProp@@@@YAPEBUStructProp@@PEBUField@@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v28, align 8
  %t3 = call zeroext i1 @"??$IsA@UStructProp@@@Field@@QEBA_NXZ"(ptr %t2)
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = load ptr, ptr %v28, align 8
  br label %L5
L4:
  br label %L5
L5:
  %t6 = phi ptr [ %t5, %L3 ], [ null, %L4 ]
  ret ptr %t6
}

$"??$CastField@UStructProp@@@@YAPEBUStructProp@@PEBUField@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$IsA@UStructProp@@@Field@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 3
  ret i1 %t2
}

$"??$IsA@UStructProp@@@Field@@QEBA_NXZ" = comdat any

