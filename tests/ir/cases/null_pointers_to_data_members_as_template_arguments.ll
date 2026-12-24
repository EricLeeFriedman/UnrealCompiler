target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca i32, align 4
  %t0 = call i32 @"?f@?$Plain@$0?0@@SAHXZ"()
  %t1 = call i32 @"?f@?$Plain@$0?0@@SAHXZ"()
  %t2 = mul nsw i32 4, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?f@?$Plain@$0A@@@SAHXZ"()
  %t5 = mul nsw i32 16, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?f@?$Plain@$03@@SAHXZ"()
  %t8 = mul nsw i32 64, %t7
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v40, align 4
  %t10 = call i32 @"?get@?$Virtual@$0A@@@SAPEQS@@HXZ"()
  %t11 = icmp eq i32 %t10, 0
  %t12 = zext i1 %t11 to i32
  %t13 = mul nsw i32 100, %t12
  %t14 = call i32 @"?get@?$Virtual@$0A@@@SAPEQS@@HXZ"()
  %t15 = icmp eq i32 %t14, 0
  %t16 = zext i1 %t15 to i32
  %t17 = mul nsw i32 200, %t16
  %t18 = add nsw i32 %t13, %t17
  %t19 = call i32 @"?get@?$Virtual@$07@@SAPEQS@@HXZ"()
  %t20 = icmp eq i32 %t19, 0
  %t21 = zext i1 %t20 to i32
  %t22 = mul nsw i32 400, %t21
  %t23 = add nsw i32 %t18, %t22
  %t24 = load i32, ptr %v40, align 4
  %t25 = add nsw i32 %t24, %t23
  store i32 %t25, ptr %v40, align 4
  %t26 = call i32 @"?f@?$Plain@$0?0@@SAHXZ"()
  %t27 = mul nsw i32 1000, %t26
  %t28 = load i32, ptr %v40, align 4
  %t29 = add nsw i32 %t28, %t27
  store i32 %t29, ptr %v40, align 4
  %t30 = load i32, ptr %v40, align 4
  %t31 = call i32 @"??$function@$0A@@@YAHXZ"()
  %t32 = mul nsw i32 10000, %t31
  %t33 = add nsw i32 %t30, %t32
  %t34 = call i32 @"??$function@$0A@@@YAHXZ"()
  %t35 = mul nsw i32 20000, %t34
  %t36 = add nsw i32 %t33, %t35
  %t37 = call i32 @"??$pointer@$0A@@@YAHXZ"()
  %t38 = mul nsw i32 40000, %t37
  %t39 = add nsw i32 %t36, %t38
  ret i32 %t39
}

define linkonce_odr dso_local i32 @"?f@?$Plain@$0?0@@SAHXZ"() comdat {
L0:
  %t0 = icmp eq i32 -1, -1
  %t1 = icmp ne i32 -1, -1
  %t2 = xor i1 %t1, true
  %t3 = zext i1 %t2 to i32
  %t4 = mul nsw i32 2, %t3
  %t5 = zext i1 %t0 to i32
  %t6 = add nsw i32 %t5, %t4
  ret i32 %t6
}

$"?f@?$Plain@$0?0@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Plain@$0A@@@SAHXZ"() comdat {
L0:
  %t0 = icmp eq i32 0, -1
  %t1 = icmp ne i32 0, -1
  %t2 = xor i1 %t1, true
  %t3 = zext i1 %t2 to i32
  %t4 = mul nsw i32 2, %t3
  %t5 = zext i1 %t0 to i32
  %t6 = add nsw i32 %t5, %t4
  ret i32 %t6
}

$"?f@?$Plain@$0A@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Plain@$03@@SAHXZ"() comdat {
L0:
  %t0 = icmp eq i32 4, -1
  %t1 = icmp ne i32 4, -1
  %t2 = xor i1 %t1, true
  %t3 = zext i1 %t2 to i32
  %t4 = mul nsw i32 2, %t3
  %t5 = zext i1 %t0 to i32
  %t6 = add nsw i32 %t5, %t4
  ret i32 %t6
}

$"?f@?$Plain@$03@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Virtual@$0A@@@SAPEQS@@HXZ"() comdat {
L0:
  ret i32 0
}

$"?get@?$Virtual@$0A@@@SAPEQS@@HXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Virtual@$07@@SAPEQS@@HXZ"() comdat {
L0:
  ret i32 8
}

$"?get@?$Virtual@$07@@SAPEQS@@HXZ" = comdat any

define linkonce_odr dso_local i32 @"??$function@$0A@@@YAHXZ"() comdat {
L0:
  %t0 = icmp eq ptr null, null
  %t1 = zext i1 %t0 to i32
  ret i32 %t1
}

$"??$function@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pointer@$0A@@@YAHXZ"() comdat {
L0:
  %t0 = icmp eq ptr null, null
  %t1 = zext i1 %t0 to i32
  ret i32 %t1
}

$"??$pointer@$0A@@@YAHXZ" = comdat any

