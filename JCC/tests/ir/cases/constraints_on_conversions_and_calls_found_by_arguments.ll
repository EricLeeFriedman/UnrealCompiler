target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v98 = alloca i32, align 4
  store i32 %a0, ptr %v98, align 4
  %t0 = load i32, ptr %v98, align 4
  %t1 = trunc i64 4 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v93 = alloca i32, align 4
  %v94 = alloca [1 x i8], align 1
  %v99 = alloca [4 x i8], align 4
  %t0 = call i32 @"??$value_of@U?$Range@$00@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$value_of@U?$Range@$0A@@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v93, align 4
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t5 = phi i32 [ 100, %L4 ], [ 0, %L5 ]
  %t6 = add nsw i32 %t4, %t5
  %t7 = load i32, ptr %v93, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v93, align 4
  br i1 true, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t9 = phi i32 [ 7, %L7 ], [ 0, %L8 ]
  br i1 true, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t10 = phi i32 [ 5, %L10 ], [ 0, %L11 ]
  %t11 = add nsw i32 %t9, %t10
  %t12 = load i32, ptr %v93, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v93, align 4
  br i1 false, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t14 = phi i32 [ 100, %L13 ], [ 11, %L14 ]
  %t15 = load i32, ptr %v93, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v93, align 4
  br i1 false, label %L16, label %L17
L16:
  br label %L18
L17:
  br label %L18
L18:
  %t17 = phi i32 [ 100, %L16 ], [ 13, %L17 ]
  %t18 = load i32, ptr %v93, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v93, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v94, ptr align 1 %m0, i64 1, i1 false)
  %t20 = call i32 @"lambda.1"(ptr %v94, i32 20)
  %t21 = load i32, ptr %v93, align 4
  %t22 = add nsw i32 %t21, %t20
  store i32 %t22, ptr %v93, align 4
  store i32 3, ptr %v99, align 4
  %t23 = call zeroext i1 @"??B?$Interface@UHasEmpty@@@@QEAA_NXZ"(ptr %v99)
  br i1 %t23, label %L19, label %L20
L19:
  br label %L21
L20:
  br label %L21
L21:
  %t24 = phi i32 [ 1, %L19 ], [ 2, %L20 ]
  %t25 = load i32, ptr %v93, align 4
  %t26 = add nsw i32 %t25, %t24
  store i32 %t26, ptr %v93, align 4
  %t27 = load i32, ptr %v93, align 4
  %t28 = srem i32 %t27, 251
  ret i32 %t28
}

define linkonce_odr dso_local i32 @"??$value_of@U?$Range@$00@@@@YAHXZ"() comdat {
L0:
  ret i32 4
}

$"??$value_of@U?$Range@$00@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$value_of@U?$Range@$0A@@@@@YAHXZ"() comdat {
L0:
  ret i32 3
}

$"??$value_of@U?$Range@$0A@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??B?$Interface@UHasEmpty@@@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?self@?$Interface@UHasEmpty@@@@QEAAAEAUHasEmpty@@XZ"(ptr %t0)
  %t2 = call zeroext i1 @"?empty@HasEmpty@@QEBA_NXZ"(ptr %t1)
  %t3 = xor i1 %t2, true
  ret i1 %t3
}

$"??B?$Interface@UHasEmpty@@@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"?self@?$Interface@UHasEmpty@@@@QEAAAEAUHasEmpty@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 -0
  ret ptr %t1
}

$"?self@?$Interface@UHasEmpty@@@@QEAAAEAUHasEmpty@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?empty@HasEmpty@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 0
  ret i1 %t2
}

$"?empty@HasEmpty@@QEBA_NXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

