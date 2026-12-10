target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v81 = alloca i32, align 4
  %v82 = alloca i32, align 4
  %t0 = call i32 @"??$defaulted@PEAH@@YAHXZ"()
  %t1 = call i32 @"??$defaulted@W4E@@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$defaulted@AEAH@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$defaulted@N@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v81, align 4
  %t10 = call i32 @"??$indexed@PEAH@@YAHXZ"()
  %t11 = call i32 @"??$indexed@H@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  store i32 %t13, ptr %v82, align 4
  %t14 = load i32, ptr %v81, align 4
  %t15 = mul nsw i32 %t14, 1000
  %t16 = load i32, ptr %v82, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"??$creates@UA@@@@YAHXZ"()
  %t20 = mul nsw i32 %t19, 100000000
  %t21 = add nsw i32 %t18, %t20
  %t22 = call i32 @"??$creates@UB@@@@YAHXZ"()
  %t23 = mul nsw i32 %t22, 1000000000
  %t24 = add nsw i32 %t21, %t23
  %t25 = call i32 @"??$assigns@UA@@@@YAHXZ"()
  %t26 = add nsw i32 %t24, %t25
  %t27 = call i32 @"??$assigns@UB@@@@YAHXZ"()
  %t28 = mul nsw i32 %t27, 2
  %t29 = add nsw i32 %t26, %t28
  %t30 = call i32 @"??$fourth@H@@YAHXZ"()
  %t31 = add nsw i32 %t29, %t30
  ret i32 %t31
}

define linkonce_odr dso_local i32 @"??$defaulted@PEAH@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$defaulted@PEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$defaulted@W4E@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$defaulted@W4E@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$defaulted@AEAH@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$defaulted@AEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$defaulted@N@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$defaulted@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$indexed@PEAH@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$indexed@PEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$indexed@H@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$indexed@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$creates@UA@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call i32 @"?Create@A@@SA?AUMeta@@XZ"()
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"??$creates@UA@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$creates@UB@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$creates@UB@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$assigns@UA@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$assigns@UA@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$assigns@UB@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$assigns@UB@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$fourth@H@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$fourth@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Create@A@@SA?AUMeta@@XZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

$"?Create@A@@SA?AUMeta@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

