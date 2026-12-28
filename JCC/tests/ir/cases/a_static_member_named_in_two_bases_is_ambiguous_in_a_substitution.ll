target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ID@A@@2U?$TypeID@UA@@@@A" = dso_local global [4 x i8] c"\01\00\00\00", align 4

@"?ID@B@@2U?$TypeID@UB@@@@A" = dso_local global [4 x i8] c"\02\00\00\00", align 4

@"?ID@E@@2U?$TypeID@UE@@@@A" = dso_local global [4 x i8] c"\03\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$add@UA@@U?$TypeID@UA@@@@@@YAHPEAUA@@@Z"(ptr null)
  %t1 = call i32 @"??$add@UAB@@@@YAHPEAX@Z"(ptr null)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$add@U?$Mix@UE@@@@@@YAHPEAX@Z"(ptr null)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$add@UA@@U?$TypeID@UA@@@@@@YAHPEAUA@@@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr @"?ID@A@@2U?$TypeID@UA@@@@A", ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$add@UA@@U?$TypeID@UA@@@@@@YAHPEAUA@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$add@UAB@@@@YAHPEAX@Z"(ptr %a0) comdat {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  ret i32 100
}

$"??$add@UAB@@@@YAHPEAX@Z" = comdat any

define linkonce_odr dso_local i32 @"??$add@U?$Mix@UE@@@@@@YAHPEAX@Z"(ptr %a0) comdat {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  ret i32 100
}

$"??$add@U?$Mix@UE@@@@@@YAHPEAX@Z" = comdat any

