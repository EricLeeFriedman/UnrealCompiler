target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v45 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0bool_t@util@@QEAA@_N@Z"(ptr %v45, i1 zeroext true)
  %t1 = call zeroext i1 @"?matches@?$Schema@H@abc@@SA_NW4Matching@2@@Z"(i32 2)
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t3 = call zeroext i1 @"?matches@?$Schema@H@abc@@SA_NW4Matching@2@@Z"(i32 1)
  br i1 %t3, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t4 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t5 = add nsw i32 %t2, %t4
  %t6 = call zeroext i1 @"?matches@?$Schema@H@abc@@SA_NW4Matching@2@@Z"(i32 0)
  br i1 %t6, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t7 = phi i32 [ 100, %L7 ], [ 0, %L8 ]
  %t8 = add nsw i32 %t5, %t7
  %t9 = call zeroext i1 @"??8util@@YA_NAEBVbool_t@0@_N@Z"(ptr %v45, i1 zeroext true)
  br i1 %t9, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t10 = phi i32 [ 1000, %L10 ], [ 0, %L11 ]
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??0bool_t@util@@QEAA@_N@Z"(ptr %this, i1 zeroext %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v16, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i8, ptr %v16, align 1
  %t4 = trunc i8 %t3 to i1
  %t5 = zext i1 %t4 to i8
  store i8 %t5, ptr %t2, align 1
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0bool_t@util@@QEAA@_N@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?matches@?$Schema@H@abc@@SA_NW4Matching@2@@Z"(i32 %a0) comdat {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = icmp eq i32 %t0, 2
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = load i32, ptr %v42, align 4
  %t3 = icmp eq i32 %t2, 1
  br label %L3
L3:
  %t4 = phi i1 [ true, %L1 ], [ %t3, %L2 ]
  ret i1 %t4
}

$"?matches@?$Schema@H@abc@@SA_NW4Matching@2@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8util@@YA_NAEBVbool_t@0@_N@Z"(ptr %a0, i1 zeroext %a1) comdat {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca i8, align 1
  store ptr %a0, ptr %v26, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v27, align 1
  %t1 = load ptr, ptr %v26, align 8
  %t2 = call zeroext i1 @"?asBool@bool_t@util@@QEBA_NXZ"(ptr %t1)
  %t3 = load i8, ptr %v27, align 1
  %t4 = trunc i8 %t3 to i1
  %t5 = zext i1 %t2 to i32
  %t6 = zext i1 %t4 to i32
  %t7 = icmp eq i32 %t5, %t6
  ret i1 %t7
}

$"??8util@@YA_NAEBVbool_t@0@_N@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?asBool@bool_t@util@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = zext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  ret i1 %t3
}

$"?asBool@bool_t@util@@QEBA_NXZ" = comdat any

