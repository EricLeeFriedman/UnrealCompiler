target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?smin@@3Usmin_impl_t@@B" = internal global [1 x i8] zeroinitializer, align 1

@"?umax@@3Uumax_t@@B" = internal global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?awake_all@obj@@SAXXZ"()
  %t0 = call i32 @"?all@obj@@SAHXZ"()
  ret i32 %t0
}

define linkonce_odr dso_local void @"?awake_all@obj@@SAXXZ"() comdat {
L0:
  %t0 = call zeroext i1 @"?awake@obj@@SA_NPEAHH@Z"(ptr null, i32 2147483649)
  ret void
}

$"?awake_all@obj@@SAXXZ" = comdat any

define linkonce_odr dso_local i32 @"?all@obj@@SAHXZ"() comdat {
L0:
  %t0 = call zeroext i1 @"?awake@obj@@SA_NPEAHH@Z"(ptr null, i32 2147483649)
  %t1 = sub nsw i32 0, 5
  %t2 = icmp slt i32 2147483648, %t1
  %t3 = zext i1 %t2 to i32
  %t4 = mul nsw i32 2, %t3
  %t5 = zext i1 %t0 to i32
  %t6 = add nsw i32 %t5, %t4
  %t7 = zext i8 255 to i32
  %t8 = icmp eq i32 %t7, 255
  %t9 = zext i1 %t8 to i32
  %t10 = mul nsw i32 4, %t9
  %t11 = add nsw i32 %t6, %t10
  ret i32 %t11
}

$"?all@obj@@SAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?awake@obj@@SA_NPEAHH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v35 = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %a0, ptr %v35, align 8
  store i32 %a1, ptr %v36, align 4
  %t0 = load ptr, ptr %v35, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v36, align 4
  %t3 = sub nsw i32 0, 2147483647
  %t4 = icmp eq i32 %t2, %t3
  br label %L2
L2:
  %t5 = phi i1 [ false, %L0 ], [ %t4, %L1 ]
  ret i1 %t5
}

$"?awake@obj@@SA_NPEAHH@Z" = comdat any

