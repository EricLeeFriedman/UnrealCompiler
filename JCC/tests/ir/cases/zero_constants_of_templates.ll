target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a@@3PEBHEB" = dso_local global <{ ptr }> <{ ptr @"?z@?$A@H@@2HB" }>, align 8

@"?b@@3PEBMEB" = dso_local global <{ ptr }> <{ ptr @"?f@?$A@H@@2MB" }>, align 8

@"?c@@3PEBQEBDEB" = dso_local global <{ ptr }> <{ ptr @"?n@?$A@H@@2QEBDEB" }>, align 8

@"?d@@3PEBHEB" = dso_local global <{ ptr }> <{ ptr @"?q@?$A@D@@2HB" }>, align 8

@"?rgz@@3AEBHEB" = dso_local constant ptr @"?gz@@3HB", align 8

@"?prgz@@3PEBHEB" = dso_local global <{ ptr }> <{ ptr @"?gz@@3HB" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?a@@3PEBHEB", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr @"?b@@3PEBMEB", align 8
  %t3 = load float, ptr %t2, align 4
  %t4 = fptosi float %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr @"?c@@3PEBQEBDEB", align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = icmp ne ptr %t7, null
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t5, %t9
  %t11 = load ptr, ptr @"?d@@3PEBHEB", align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t10, %t12
  %t14 = load ptr, ptr @"?rgz@@3AEBHEB", align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  %t17 = load ptr, ptr @"?prgz@@3PEBHEB", align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t16, %t18
  ret i32 %t19
}

@"?gz@@3HB" = internal constant [4 x i8] c"\00\00\00\00", align 4

$"?z@?$A@H@@2HB" = comdat any

@"?z@?$A@H@@2HB" = linkonce_odr dso_local constant i32 zeroinitializer, comdat, align 4

$"?f@?$A@H@@2MB" = comdat any

@"?f@?$A@H@@2MB" = linkonce_odr dso_local constant float zeroinitializer, comdat, align 4

$"?n@?$A@H@@2QEBDEB" = comdat any

@"?n@?$A@H@@2QEBDEB" = linkonce_odr dso_local constant ptr zeroinitializer, comdat, align 8

$"?q@?$A@D@@2HB" = comdat any

@"?q@?$A@D@@2HB" = linkonce_odr dso_local constant i32 zeroinitializer, comdat, align 4

