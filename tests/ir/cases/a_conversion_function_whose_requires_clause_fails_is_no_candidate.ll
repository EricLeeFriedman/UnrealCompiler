target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [1 x i8], align 1
  %v31 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$to_int@U?$Imp@$0A@@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"??$to_int@U?$Imp@$00@@@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$to_int@U?$Both@$0A@@@@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$to_int@U?$Both@$01@@@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"??B?$Imp@$00@@QEBAHXZ"(ptr %v30)
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"??B?$Both@$01@@QEBAHXZ"(ptr %v31)
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"??$to_int@U?$Imp@$0A@@@@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t0
}

$"??$to_int@U?$Imp@$0A@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$to_int@U?$Imp@$00@@@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t0
}

$"??$to_int@U?$Imp@$00@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$to_int@U?$Both@$0A@@@@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t0
}

$"??$to_int@U?$Both@$0A@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$to_int@U?$Both@$01@@@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t0
}

$"??$to_int@U?$Both@$01@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??B?$Imp@$00@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"??B?$Imp@$00@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??B?$Both@$01@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"??B?$Both@$01@@QEBAHXZ" = comdat any

