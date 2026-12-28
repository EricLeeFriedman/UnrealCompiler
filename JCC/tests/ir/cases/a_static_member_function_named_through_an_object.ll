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
  %t0 = load ptr, ptr %v36, align 8
  store ptr @"?IsValid@Lib@@SA_NPEBUObj@@@Z", ptr %v38, align 8
  %t1 = load ptr, ptr %v35, align 8
  %t2 = call zeroext i1 %t1(ptr null)
  %t3 = load ptr, ptr %v38, align 8
  %t4 = call zeroext i1 %t3(ptr %v39)
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = zext i1 %t2 to i32
  %t8 = add nsw i32 %t7, %t6
  %t9 = add nsw i32 %t8, 4
  %t10 = trunc i64 1 to i32
  %t11 = mul nsw i32 %t10, 8
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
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

