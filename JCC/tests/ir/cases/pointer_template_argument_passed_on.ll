target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?n@@3HA" = dso_local global i32 3, align 4

@"?m@@3HA" = dso_local global i32 4, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v36 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$through_pointer@$1?n@@3HA@@YAHXZ"()
  %t1 = call i32 @"??$through_reference@$1?m@@3HA@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i8, ptr %m0, align 1
  %t4 = call i32 @"??$deduced@$1?m@@3HA@@YAHU?$B@$1?m@@3HA@@@Z"(i8 %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$through_pointer@$1?n@@3HA@@YAHXZ"() comdat {
L0:
  %v26 = alloca [1 x i8], align 1
  %t0 = call i32 @"?get@?$B@$1?n@@3HA@@SAHXZ"()
  ret i32 %t0
}

$"??$through_pointer@$1?n@@3HA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$through_reference@$1?m@@3HA@@YAHXZ"() comdat {
L0:
  %v30 = alloca [1 x i8], align 1
  %t0 = call i32 @"?get@?$C@$1?m@@3HA@@SAHXZ"()
  ret i32 %t0
}

$"??$through_reference@$1?m@@3HA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$deduced@$1?m@@3HA@@YAHU?$B@$1?m@@3HA@@@Z"(i8 %a0) comdat {
L0:
  %v32 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v32, align 1
  %t0 = call i32 @"?get@?$B@$1?m@@3HA@@SAHXZ"()
  ret i32 %t0
}

$"??$deduced@$1?m@@3HA@@YAHU?$B@$1?m@@3HA@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@?$B@$1?n@@3HA@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?n@@3HA", align 4
  ret i32 %t0
}

$"?get@?$B@$1?n@@3HA@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$C@$1?m@@3HA@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?m@@3HA", align 4
  ret i32 %t0
}

$"?get@?$C@$1?m@@3HA@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$B@$1?m@@3HA@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?m@@3HA", align 4
  ret i32 %t0
}

$"?get@?$B@$1?m@@3HA@@SAHXZ" = comdat any

