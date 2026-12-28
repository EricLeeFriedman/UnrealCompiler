target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?d@@YAHXZ"() {
L0:
  ret i32 5
}

define dso_local i32 @"?e@@YAHXZ"() {
L0:
  ret i32 8
}

define dso_local i32 @"?f@@YAHXZ"() {
L0:
  ret i32 7
}

define dso_local i32 @"?g@@YAHXZ"() {
L0:
  %t0 = call i64 @"?size@?$integer_sequence@_K$00@@SA_KXZ"()
  %t1 = trunc i64 %t0 to i32
  %t2 = call i64 @"?size@?$integer_sequence@_K$00$04$05@@SA_KXZ"()
  %t3 = trunc i64 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?d@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?e@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?f@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?g@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i64 @"?size@?$integer_sequence@_K$00@@SA_KXZ"() comdat {
L0:
  ret i64 1
}

$"?size@?$integer_sequence@_K$00@@SA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$integer_sequence@_K$00$04$05@@SA_KXZ"() comdat {
L0:
  ret i64 3
}

$"?size@?$integer_sequence@_K$00$04$05@@SA_KXZ" = comdat any

