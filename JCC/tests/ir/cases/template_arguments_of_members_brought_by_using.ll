target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?s@Base@@2HA" = dso_local global i32 3, align 4

@"?a@Base@@2PAHA" = dso_local global [2 x i32] [i32 4, i32 5], align 4

@"?p@Base@@2UInner@1@A" = dso_local global [4 x i8] c"\08\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$pointed@$1?s@Base@@2HA@@YAHXZ"()
  %t1 = call i32 @"??$referred@$1?s@Base@@2HA@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$listed@$1?a@Base@@2PAHA@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$object@$1?p@Base@@2UInner@2@A@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$by_default@UDerived@@$1?s@Base@@2HA@@YAHH@Z"(i32 0)
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$by_default@U?$From@H@@$1?s@?$Of@H@@2HA@@YAHH@Z"(i32 0)
  %t14 = mul nsw i32 %t13, 100000
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"??$pointed@$1?a@Base@@2PAHA@@YAHXZ"()
  %t17 = mul nsw i32 %t16, 1000000
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"??$others@UDerived@@$1?c@Base@@2HB$1?f@3@SAHXZ$0A@@@YAHH@Z"(i32 0)
  %t20 = mul nsw i32 %t19, 3
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"??$pointed@$1?s@Base@@2HA@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?s@Base@@2HA", align 4
  ret i32 %t0
}

$"??$pointed@$1?s@Base@@2HA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$referred@$1?s@Base@@2HA@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?s@Base@@2HA", align 4
  ret i32 %t0
}

$"??$referred@$1?s@Base@@2HA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$listed@$1?a@Base@@2PAHA@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?a@Base@@2PAHA", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"??$listed@$1?a@Base@@2PAHA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$object@$1?p@Base@@2UInner@2@A@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?p@Base@@2UInner@1@A", align 4
  ret i32 %t0
}

$"??$object@$1?p@Base@@2UInner@2@A@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$by_default@UDerived@@$1?s@Base@@2HA@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  %t0 = load i32, ptr @"?s@Base@@2HA", align 4
  ret i32 %t0
}

$"??$by_default@UDerived@@$1?s@Base@@2HA@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_default@U?$From@H@@$1?s@?$Of@H@@2HA@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  %t0 = load i32, ptr @"?s@?$Of@H@@2HA", align 4
  ret i32 %t0
}

$"??$by_default@U?$From@H@@$1?s@?$Of@H@@2HA@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pointed@$1?a@Base@@2PAHA@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?a@Base@@2PAHA", align 4
  ret i32 %t0
}

$"??$pointed@$1?a@Base@@2PAHA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$others@UDerived@@$1?c@Base@@2HB$1?f@3@SAHXZ$0A@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v69 = alloca i32, align 4
  store i32 %a0, ptr %v69, align 4
  %t0 = load i32, ptr @"?c@Base@@2HB", align 4
  %t1 = call i32 @"?f@Base@@SAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 7, ptr %m0, align 4
  %t4 = sext i32 0 to i64
  %t5 = getelementptr inbounds i8, ptr %m0, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t3, %t7
  ret i32 %t8
}

$"??$others@UDerived@@$1?c@Base@@2HB$1?f@3@SAHXZ$0A@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@Base@@SAHXZ"() comdat {
L0:
  ret i32 6
}

$"?f@Base@@SAHXZ" = comdat any

$"?s@?$Of@H@@2HA" = comdat any

@"?s@?$Of@H@@2HA" = linkonce_odr dso_local global [4 x i8] c"\09\00\00\00", comdat, align 4

$"?c@Base@@2HB" = comdat any

@"?c@Base@@2HB" = linkonce_odr dso_local constant i32 2, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

