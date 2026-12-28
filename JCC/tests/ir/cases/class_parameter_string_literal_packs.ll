target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$total@$2U?$Str@$01@@3D0GB@@0A@@@@$2U?$Str@$03@@3D0GC@@0GC@@0GC@@0A@@@@$2U?$Str@$02@@3D0GD@@0GD@@0A@@@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$total@$S@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$total@$2U?$Str@$01@@3D0GB@@0A@@@@$2U?$Str@$03@@3D0GC@@0GC@@0GC@@0A@@@@$2U?$Str@$02@@3D0GD@@0GD@@0A@@@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?size@?$Str@$01@@QEBAHXZ"(ptr @"??__N2U?$Str@$01@@3D0GB@@0A@@@@@")
  %t1 = call i32 @"?size@?$Str@$03@@QEBAHXZ"(ptr @"??__N2U?$Str@$03@@3D0GC@@0GC@@0GC@@0A@@@@@")
  %t2 = call i32 @"?size@?$Str@$02@@QEBAHXZ"(ptr @"??__N2U?$Str@$02@@3D0GD@@0GD@@0A@@@@@")
  %t3 = add nsw i32 %t2, 0
  %t4 = add nsw i32 %t1, %t3
  %t5 = add nsw i32 %t0, %t4
  ret i32 %t5
}

$"??$total@$2U?$Str@$01@@3D0GB@@0A@@@@$2U?$Str@$03@@3D0GC@@0GC@@0GC@@0A@@@@$2U?$Str@$02@@3D0GD@@0GD@@0A@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$total@$S@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$total@$S@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?size@?$Str@$01@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sub nsw i32 2, 1
  ret i32 %t0
}

$"?size@?$Str@$01@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?size@?$Str@$03@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sub nsw i32 4, 1
  ret i32 %t0
}

$"?size@?$Str@$03@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?size@?$Str@$02@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sub nsw i32 3, 1
  ret i32 %t0
}

$"?size@?$Str@$02@@QEBAHXZ" = comdat any

$"??__N2U?$Str@$01@@3D0GB@@0A@@@@@" = comdat any

@"??__N2U?$Str@$01@@3D0GB@@0A@@@@@" = linkonce_odr dso_local constant [2 x i8] c"a\00", comdat, align 1

$"??__N2U?$Str@$03@@3D0GC@@0GC@@0GC@@0A@@@@@" = comdat any

@"??__N2U?$Str@$03@@3D0GC@@0GC@@0GC@@0A@@@@@" = linkonce_odr dso_local constant [4 x i8] c"bbb\00", comdat, align 1

$"??__N2U?$Str@$02@@3D0GD@@0GD@@0A@@@@@" = comdat any

@"??__N2U?$Str@$02@@3D0GD@@0GD@@0A@@@@@" = linkonce_odr dso_local constant [3 x i8] c"cc\00", comdat, align 1

