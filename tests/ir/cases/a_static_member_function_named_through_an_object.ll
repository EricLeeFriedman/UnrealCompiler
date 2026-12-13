target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [4 x i8], align 4
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca [1 x i8], align 1
  store ptr @"?IsValid@Lib@@SA_NPEBUObj@@@Z", ptr %v35, align 8
  store ptr %v33, ptr %v36, align 8
  store ptr @"?IsValid@Lib@@SA_NPEBUObj@@@Z", ptr %v38, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = call zeroext i1 %t0(ptr null)
  %t2 = load ptr, ptr %v38, align 8
  %t3 = call zeroext i1 %t2(ptr %v39)
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 %t4, 2
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = add nsw i32 %t7, 4
  %t9 = trunc i64 1 to i32
  %t10 = mul nsw i32 %t9, 8
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define linkonce_odr dso_local zeroext i1 @"?IsValid@Lib@@SA_NPEBUObj@@@Z"(ptr %a0) comdat {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = icmp ne ptr %t0, null
  ret i1 %t1
}

$"?IsValid@Lib@@SA_NPEBUObj@@@Z" = comdat any

