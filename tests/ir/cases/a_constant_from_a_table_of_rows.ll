target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?k1@@YAHXZ"() {
L0:
  %t0 = call i32 @"?get@?$State@$0BC@$0A@$0A@@@SAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = trunc i32 1 to i8
  %t1 = call i32 @"?pick@Policy@@SAHE@Z"(i8 %t0)
  %t2 = trunc i32 2 to i8
  %t3 = call i32 @"?pick@Policy@@SAHE@Z"(i8 %t2)
  %t4 = add nsw i32 %t1, %t3
  %t5 = trunc i32 3 to i8
  %t6 = call i32 @"?pick@Policy@@SAHE@Z"(i8 %t5)
  %t7 = add nsw i32 %t4, %t6
  %t8 = trunc i32 6 to i8
  %t9 = call i32 @"?pick@Policy@@SAHE@Z"(i8 %t8)
  %t10 = add nsw i32 %t7, %t9
  %t11 = trunc i32 0 to i8
  %t12 = call i32 @"?pick@Policy@@SAHE@Z"(i8 %t11)
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?k1@@YAHXZ"()
  %t15 = mul nsw i32 %t14, 100000
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"?get@?$State@$0BC@$0A@$0A@@@SAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 0, 16
  %t1 = add nsw i32 18, %t0
  %t2 = mul nsw i32 0, 256
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?get@?$State@$0BC@$0A@$0A@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?pick@Policy@@SAHE@Z"(i8 %a0) comdat {
L0:
  %v33 = alloca i8, align 1
  store i8 %a0, ptr %v33, align 1
  %t0 = load i8, ptr %v33, align 1
  %t1 = zext i8 %t0 to i32
  %t2 = and i32 %t1, 7
  switch i32 %t2, label %L6 [
    i32 1, label %L2
    i32 2, label %L3
    i32 3, label %L4
    i32 6, label %L5
  ]
L2:
  %t3 = call i32 @"??$state@$00@Policy@@SAHXZ"()
  ret i32 %t3
L3:
  %t4 = call i32 @"??$state@$01@Policy@@SAHXZ"()
  ret i32 %t4
L4:
  %t5 = call i32 @"??$state@$02@Policy@@SAHXZ"()
  ret i32 %t5
L5:
  %t6 = call i32 @"??$state@$05@Policy@@SAHXZ"()
  ret i32 %t6
L6:
  %t7 = call i32 @"??$state@$06@Policy@@SAHXZ"()
  ret i32 %t7
L1:
  unreachable
}

$"?pick@Policy@@SAHE@Z" = comdat any

define linkonce_odr dso_local i32 @"??$state@$00@Policy@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?get@?$State@$0P@$0A@$0A@@@SAHXZ"()
  ret i32 %t0
}

$"??$state@$00@Policy@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$state@$01@Policy@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?get@?$State@$0A@$0L@$0M@@@SAHXZ"()
  ret i32 %t0
}

$"??$state@$01@Policy@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$state@$02@Policy@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?get@?$State@$0P@$0L@$0M@@@SAHXZ"()
  ret i32 %t0
}

$"??$state@$02@Policy@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$state@$05@Policy@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?get@?$State@$0A@$0L@$0O@@@SAHXZ"()
  ret i32 %t0
}

$"??$state@$05@Policy@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$state@$06@Policy@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?get@?$State@$0P@$0L@$0O@@@SAHXZ"()
  ret i32 %t0
}

$"??$state@$06@Policy@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$State@$0P@$0A@$0A@@@SAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 0, 16
  %t1 = add nsw i32 15, %t0
  %t2 = mul nsw i32 0, 256
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?get@?$State@$0P@$0A@$0A@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$State@$0A@$0L@$0M@@@SAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 11, 16
  %t1 = add nsw i32 0, %t0
  %t2 = mul nsw i32 12, 256
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?get@?$State@$0A@$0L@$0M@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$State@$0P@$0L@$0M@@@SAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 11, 16
  %t1 = add nsw i32 15, %t0
  %t2 = mul nsw i32 12, 256
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?get@?$State@$0P@$0L@$0M@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$State@$0A@$0L@$0O@@@SAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 11, 16
  %t1 = add nsw i32 0, %t0
  %t2 = mul nsw i32 14, 256
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?get@?$State@$0A@$0L@$0O@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$State@$0P@$0L@$0O@@@SAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 11, 16
  %t1 = add nsw i32 15, %t0
  %t2 = mul nsw i32 14, 256
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?get@?$State@$0P@$0L@$0O@@@SAHXZ" = comdat any

