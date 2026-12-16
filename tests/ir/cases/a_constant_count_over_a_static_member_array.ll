target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?count@@3UCount@@B" = comdat any

@"?count@@3UCount@@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?ones@?$Mapping@U?$Extents@$03$00$02@@@@SAHXZ"()
  %t1 = call i32 @"?ones@?$Mapping@U?$Extents@$01$01@@@@SAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?first@?$Mapping@U?$Extents@$03$00$02@@@@SAHXZ"()
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?ones@?$Mapping@U?$Extents@$03$00$02@@@@SAHXZ"() comdat {
L0:
  ret i32 1
}

$"?ones@?$Mapping@U?$Extents@$03$00$02@@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?ones@?$Mapping@U?$Extents@$01$01@@@@SAHXZ"() comdat {
L0:
  ret i32 2
}

$"?ones@?$Mapping@U?$Extents@$01$01@@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?first@?$Mapping@U?$Extents@$03$00$02@@@@SAHXZ"() comdat {
L0:
  ret i32 10
}

$"?first@?$Mapping@U?$Extents@$03$00$02@@@@SAHXZ" = comdat any

