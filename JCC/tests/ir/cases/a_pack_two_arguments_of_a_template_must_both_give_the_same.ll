target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a@@3U?$S@U?$al@H@@U1@@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?b@@3U?$S@U?$al@N@@U1@@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?a2@@3U?$S@U?$al@H@@U1@@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?n@@3U?$S@U?$al@N@@$$V@@A" = dso_local global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"??$?8HN@@YA_NAEBU?$al@H@@AEBU?$al@N@@@Z"(ptr @"?a@@3U?$S@U?$al@H@@U1@@@A", ptr @"?b@@3U?$S@U?$al@N@@U1@@@A")
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t2 = call zeroext i1 @"??$?8U?$al@H@@U0@U0@@@YA_NAEBU?$S@U?$al@H@@U1@@@0@Z"(ptr @"?a@@3U?$S@U?$al@H@@U1@@@A", ptr @"?a2@@3U?$S@U?$al@H@@U1@@@A")
  br i1 %t2, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t4 = add nsw i32 %t1, %t3
  %t5 = call zeroext i1 @"??$?8HN@@YA_NAEBU?$al@H@@AEBU?$al@N@@@Z"(ptr @"?a@@3U?$S@U?$al@H@@U1@@@A", ptr @"?n@@3U?$S@U?$al@N@@$$V@@A")
  br i1 %t5, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local zeroext i1 @"??$?8HN@@YA_NAEBU?$al@H@@AEBU?$al@N@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  store ptr %a1, ptr %v23, align 8
  ret i1 true
}

$"??$?8HN@@YA_NAEBU?$al@H@@AEBU?$al@N@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8U?$al@H@@U0@U0@@@YA_NAEBU?$S@U?$al@H@@U1@@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  ret i1 false
}

$"??$?8U?$al@H@@U0@U0@@@YA_NAEBU?$S@U?$al@H@@U1@@@0@Z" = comdat any

