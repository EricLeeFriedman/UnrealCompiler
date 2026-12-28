target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?h@@YAHXZ"() {
L0:
  %t0 = call ptr @"??$cnt@U?$slog@Vrx@?1??h@@YAHXZ@@@@@YAAEAHXZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

define dso_local i32 @"?f@V@@UEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br i1 true, label %L1, label %L2
L1:
  %t0 = call ptr @"??$cnt@U?$slog@Vrb@?1??f@V@@UEAAHXZ@@@@@YAAEAHXZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
L2:
  ret i32 0
}

define dso_local i32 @"?g@V@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??$cnt@U?$slog@Vrc@?1??g@V@@QEAAHXZ@@@@@YAAEAHXZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

define dso_local i32 @"?g2@V@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 4, i1 false)
  store i32 1, ptr %v36, align 4
  %t0 = call i32 @"?bump@?$slog@Vrc@?1??g2@V@@QEAAHXZ@@@QEAAHXZ"(ptr %v36)
  %t1 = call ptr @"??$cnt@U?$slog@Vrc@?1??g2@V@@QEAAHXZ@@@@@YAAEAHXZ"()
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr %t1, align 4
  %t5 = add nsw i32 %t0, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v38 = alloca [8 x i8], align 8
  store ptr @"??_7V@@6B@", ptr %v38, align 8
  %t0 = call i32 @"?h@@YAHXZ"()
  %t1 = load ptr, ptr %v38, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %v38)
  %t5 = mul nsw i32 %t4, 2
  %t6 = add nsw i32 %t0, %t5
  %t7 = call i32 @"?g@V@@QEAAHXZ"(ptr %v38)
  %t8 = mul nsw i32 %t7, 4
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?g2@V@@QEAAHXZ"(ptr %v38)
  %t11 = mul nsw i32 %t10, 8
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?in@V@@QEAAHXZ"(ptr %v38)
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??$cnt@U?$slog@Vrx@?1??h@@YAHXZ@@@@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?c@?1???$cnt@U?$slog@Vrx@?1??h@@YAHXZ@@@@@YAAEAHXZ@4HA"
}

$"??$cnt@U?$slog@Vrx@?1??h@@YAHXZ@@@@@YAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$cnt@U?$slog@Vrb@?1??f@V@@UEAAHXZ@@@@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?c@?1???$cnt@U?$slog@Vrb@?1??f@V@@UEAAHXZ@@@@@YAAEAHXZ@4HA"
}

$"??$cnt@U?$slog@Vrb@?1??f@V@@UEAAHXZ@@@@@YAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$cnt@U?$slog@Vrc@?1??g@V@@QEAAHXZ@@@@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?c@?1???$cnt@U?$slog@Vrc@?1??g@V@@QEAAHXZ@@@@@YAAEAHXZ@4HA"
}

$"??$cnt@U?$slog@Vrc@?1??g@V@@QEAAHXZ@@@@@YAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?bump@?$slog@Vrc@?1??g2@V@@QEAAHXZ@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

$"?bump@?$slog@Vrc@?1??g2@V@@QEAAHXZ@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$cnt@U?$slog@Vrc@?1??g2@V@@QEAAHXZ@@@@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?c@?1???$cnt@U?$slog@Vrc@?1??g2@V@@QEAAHXZ@@@@@YAAEAHXZ@4HA"
}

$"??$cnt@U?$slog@Vrc@?1??g2@V@@QEAAHXZ@@@@@YAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?in@V@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??$cnt@Vrq@?0??in@V@@QEAAHXZ@@@YAAEAHXZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

$"?in@V@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$cnt@Vrq@?0??in@V@@QEAAHXZ@@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?c@?1???$cnt@Vrq@?0??in@V@@QEAAHXZ@@@YAAEAHXZ@4HA"
}

$"??$cnt@Vrq@?0??in@V@@QEAAHXZ@@@YAAEAHXZ" = comdat any

@"??_7V@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@V@@UEAAHXZ"], comdat, align 8

$"??_7V@@6B@" = comdat any

$"?c@?1???$cnt@U?$slog@Vrx@?1??h@@YAHXZ@@@@@YAAEAHXZ@4HA" = comdat any

@"?c@?1???$cnt@U?$slog@Vrx@?1??h@@YAHXZ@@@@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?c@?1???$cnt@U?$slog@Vrb@?1??f@V@@UEAAHXZ@@@@@YAAEAHXZ@4HA" = comdat any

@"?c@?1???$cnt@U?$slog@Vrb@?1??f@V@@UEAAHXZ@@@@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?c@?1???$cnt@U?$slog@Vrc@?1??g@V@@QEAAHXZ@@@@@YAAEAHXZ@4HA" = comdat any

@"?c@?1???$cnt@U?$slog@Vrc@?1??g@V@@QEAAHXZ@@@@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?c@?1???$cnt@U?$slog@Vrc@?1??g2@V@@QEAAHXZ@@@@@YAAEAHXZ@4HA" = comdat any

@"?c@?1???$cnt@U?$slog@Vrc@?1??g2@V@@QEAAHXZ@@@@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?c@?1???$cnt@Vrq@?0??in@V@@QEAAHXZ@@@YAAEAHXZ@4HA" = comdat any

@"?c@?1???$cnt@Vrq@?0??in@V@@QEAAHXZ@@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

