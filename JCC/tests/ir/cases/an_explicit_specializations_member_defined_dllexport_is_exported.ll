target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local dllexport ptr @"?GetTlsSlot@?$Single@VStack@@@@SAAEAIXZ"() {
L0:
  ret ptr @"static.25.0"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call ptr @"?GetTlsSlot@?$Single@VStack@@@@SAAEAIXZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = add i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = call i32 @"?Peek@?$Single@VStack@@@@SAIXZ"()
  %t4 = mul nsw i32 %t3, 10
  %t5 = call i32 @"?Peek@?$Single@UOther@@@@SAIXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?Peek@?$Single@VStack@@@@SAIXZ"() comdat {
L0:
  %t0 = call ptr @"?GetTlsSlot@?$Single@VStack@@@@SAAEAIXZ"()
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Peek@?$Single@VStack@@@@SAIXZ" = comdat any

define linkonce_odr dso_local i32 @"?Peek@?$Single@UOther@@@@SAIXZ"() comdat {
L0:
  %t0 = call ptr @"?GetTlsSlot@?$Single@UOther@@@@SAAEAIXZ"()
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Peek@?$Single@UOther@@@@SAIXZ" = comdat any

define linkonce_odr dso_local ptr @"?GetTlsSlot@?$Single@UOther@@@@SAAEAIXZ"() comdat {
L0:
  ret ptr @"?Slot@?1??GetTlsSlot@?$Single@UOther@@@@SAAEAIXZ@4IA"
}

$"?GetTlsSlot@?$Single@UOther@@@@SAAEAIXZ" = comdat any

@"static.25.0" = internal global i32 5, align 4

$"?Slot@?1??GetTlsSlot@?$Single@UOther@@@@SAAEAIXZ@4IA" = comdat any

@"?Slot@?1??GetTlsSlot@?$Single@UOther@@@@SAAEAIXZ@4IA" = linkonce_odr dso_local global i32 7, comdat, align 4

