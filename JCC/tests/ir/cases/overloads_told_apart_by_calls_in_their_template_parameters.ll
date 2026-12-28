target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?Try@@YAHZZ"(...) {
L0:
  ret i32 7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v69 = alloca i32, align 4
  %t0 = call i32 @"??$Take@A6AXPEAX@Z$0A@@B@@SAHPEAXA6AX0@Z@Z"(ptr @"?g@@3HA", ptr @"?Free@M@@SAXPEAX@Z")
  store i32 %t0, ptr %v69, align 4
  %t1 = call i32 @"??$Take@A6AXPEAX_K@Z$0A@@B@@SAHPEAXA6AX0_K@Z@Z"(ptr @"?g@@3HA", ptr @"?Free2@M@@SAXPEAX_K@Z")
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v69, align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr %v69, align 4
  %t5 = call i32 (...) @"?Only@B@@SAHZZ"(ptr @"?g@@3HA", ptr @"?Free@M@@SAXPEAX@Z")
  %t6 = call i32 @"??$Only@A6AXPEAX_K@Z$0A@@B@@SAHPEAXA6AX0_K@Z@Z"(ptr @"?g@@3HA", ptr @"?Free2@M@@SAXPEAX_K@Z")
  %t7 = add nsw i32 %t5, %t6
  %t8 = load i32, ptr %v69, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v69, align 4
  %t10 = call i32 (...) @"?Try@@YAHZZ"(ptr @"?Free@M@@SAXPEAX@Z", ptr @"?g@@3HA", i64 1)
  %t11 = load i32, ptr %v69, align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr %v69, align 4
  %t13 = load i32, ptr %v69, align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = load i32, ptr @"?g@@3HA", align 4
  %t16 = add nsw i32 %t14, %t15
  ret i32 %t16
}

define linkonce_odr dso_local void @"?Free@M@@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret void
}

$"?Free@M@@SAXPEAX@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Take@A6AXPEAX@Z$0A@@B@@SAHPEAXA6AX0@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  store ptr %a1, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = load ptr, ptr %v50, align 8
  call void %t0(ptr %t1)
  ret i32 1
}

$"??$Take@A6AXPEAX@Z$0A@@B@@SAHPEAXA6AX0@Z@Z" = comdat any

define linkonce_odr dso_local void @"?Free2@M@@SAXPEAX_K@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v65 = alloca ptr, align 8
  %v66 = alloca i64, align 8
  store ptr %a0, ptr %v65, align 8
  store i64 %a1, ptr %v66, align 8
  %t0 = load i64, ptr %v66, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = load ptr, ptr %v65, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

$"?Free2@M@@SAXPEAX_K@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Take@A6AXPEAX_K@Z$0A@@B@@SAHPEAXA6AX0_K@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  store ptr %a1, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load ptr, ptr %v56, align 8
  call void %t0(ptr %t1, i64 8)
  ret i32 2
}

$"??$Take@A6AXPEAX_K@Z$0A@@B@@SAHPEAXA6AX0_K@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"?Only@B@@SAHZZ"(...) comdat {
L0:
  ret i32 30
}

$"?Only@B@@SAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$Only@A6AXPEAX_K@Z$0A@@B@@SAHPEAXA6AX0_K@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  store ptr %a1, ptr %v45, align 8
  ret i32 40
}

$"??$Only@A6AXPEAX_K@Z$0A@@B@@SAHPEAXA6AX0_K@Z@Z" = comdat any

