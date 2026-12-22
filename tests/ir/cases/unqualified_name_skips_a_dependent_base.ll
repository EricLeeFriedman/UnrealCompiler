target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call zeroext i1 @"?test@?$P@H@detail@@SA_NXZ"()
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t2 = call zeroext i1 @"?test@?$Q@H@detail@@SA_NXZ"()
  br i1 %t2, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t4 = add nsw i32 %t1, %t3
  %t5 = call zeroext i1 @"?test@?$R@H@detail@@QEBA_NXZ"(ptr %m0)
  br i1 %t5, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ 100, %L7 ], [ 0, %L8 ]
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local zeroext i1 @"?test@?$P@H@detail@@SA_NXZ"() comdat {
L0:
  %t0 = call zeroext i1 @"?permissive@detail@@YA_NXZ"()
  ret i1 %t0
}

$"?test@?$P@H@detail@@SA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?test@?$Q@H@detail@@SA_NXZ"() comdat {
L0:
  %t0 = call zeroext i1 @"?permissive@?$B@H@detail@@SA_NXZ"()
  ret i1 %t0
}

$"?test@?$Q@H@detail@@SA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?test@?$R@H@detail@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call zeroext i1 @"?permissive@?$B@H@detail@@SA_NXZ"()
  ret i1 %t1
}

$"?test@?$R@H@detail@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?permissive@detail@@YA_NXZ"() comdat {
L0:
  ret i1 false
}

$"?permissive@detail@@YA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?permissive@?$B@H@detail@@SA_NXZ"() comdat {
L0:
  ret i1 true
}

$"?permissive@?$B@H@detail@@SA_NXZ" = comdat any

