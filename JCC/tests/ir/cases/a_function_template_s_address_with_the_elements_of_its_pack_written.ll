target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v39 = alloca [4 x i8], align 4
  %v42 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 4, i1 false)
  store i32 1, ptr %v39, align 4
  store ptr @"??$nc@HH@@YAHPEAX$$QEAH@Z", ptr %v42, align 8
  store ptr @"??$nf@HHH@@YAHHH@Z", ptr %v45, align 8
  %t0 = call ptr @"?get@?$B@HHAEAUR@@@@SAPEBUImpl@1@XZ"()
  store ptr %t0, ptr %v46, align 8
  %t1 = load ptr, ptr %v46, align 8
  %t2 = load ptr, ptr %t1, align 8
  store i32 1, ptr %m0, align 4
  %t3 = call i32 %t2(ptr null, ptr %m0, ptr %v39)
  %t4 = load ptr, ptr %v42, align 8
  store i32 2, ptr %m1, align 4
  %t5 = call i32 %t4(ptr null, ptr %m1)
  %t6 = add nsw i32 %t3, %t5
  %t7 = load ptr, ptr %v45, align 8
  %t8 = call i32 %t7(i32 1, i32 2)
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$nc@HH@@YAHPEAX$$QEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v16 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  store ptr %a1, ptr %v48, align 8
  ret i32 7
}

$"??$nc@HH@@YAHPEAX$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$nf@HHH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v48 = alloca i32, align 4
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  store i32 %a1, ptr %v49, align 4
  ret i32 3
}

$"??$nf@HHH@@YAHHH@Z" = comdat any

define linkonce_odr dso_local ptr @"?get@?$B@HHAEAUR@@@@SAPEBUImpl@1@XZ"() comdat {
L0:
  ret ptr @"?i@?1??get@?$B@HHAEAUR@@@@SAPEBUImpl@2@XZ@4U32@B"
}

$"?get@?$B@HHAEAUR@@@@SAPEBUImpl@1@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$nc@HHAEAUR@@@@YAHPEAX$$QEAHAEAUR@@@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v16 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  store ptr %a1, ptr %v48, align 8
  store ptr %a2, ptr %v49, align 8
  ret i32 7
}

$"??$nc@HHAEAUR@@@@YAHPEAX$$QEAHAEAUR@@@Z" = comdat any

$"?i@?1??get@?$B@HHAEAUR@@@@SAPEBUImpl@2@XZ@4U32@B" = comdat any

@"?i@?1??get@?$B@HHAEAUR@@@@SAPEBUImpl@2@XZ@4U32@B" = linkonce_odr dso_local constant <{ ptr, [8 x i8] }> <{ ptr @"??$nc@HHAEAUR@@@@YAHPEAX$$QEAHAEAUR@@@Z", [8 x i8] c"\00\00\00\00\00\00\00\00" }>, comdat, align 8

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

