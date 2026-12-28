target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?called@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v45 = alloca [8 x i8], align 8
  %v46 = alloca [8 x i8], align 8
  %v47 = alloca [8 x i8], align 8
  store ptr @"??_7Virt@@6B@", ptr %v45, align 8
  store ptr @"??_7W@N@@6B@", ptr %v46, align 8
  store ptr @"??_7?$Of@H@@6B@", ptr %v47, align 8
  call void @"?go@?$Deleter@UVirt@@$1??_91@$BA@AA@@SAXPEAUVirt@@@Z"(ptr %v45)
  call void @"?go@?$Deleter@UW@N@@$1??_912@$B7AA@@SAXPEAUW@N@@@Z"(ptr %v46)
  call void @"?go@?$Deleter@U?$Of@H@@$1??_91@$BA@AA@@SAXPEAU?$Of@H@@@Z"(ptr %v47)
  %t0 = load i32, ptr @"?called@@3HA", align 4
  %t1 = load i32, ptr @"?n@?$Deleter@UVirt@@$1??_91@$B7AA@@2HA", align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$alone@$1??_9Virt@@$B7AA@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local void @"?go@?$Deleter@UVirt@@$1??_91@$BA@AA@@SAXPEAUVirt@@@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  call void @"??_9Virt@@$BA@AA"(ptr %t0)
  ret void
}

$"?go@?$Deleter@UVirt@@$1??_91@$BA@AA@@SAXPEAUVirt@@@Z" = comdat any

define linkonce_odr dso_local void @"?go@?$Deleter@UW@N@@$1??_912@$B7AA@@SAXPEAUW@N@@@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  call void @"??_9W@N@@$B7AA"(ptr %t0)
  ret void
}

$"?go@?$Deleter@UW@N@@$1??_912@$B7AA@@SAXPEAUW@N@@@Z" = comdat any

define linkonce_odr dso_local void @"?go@?$Deleter@U?$Of@H@@$1??_91@$BA@AA@@SAXPEAU?$Of@H@@@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  call void @"??_9?$Of@H@@$BA@AA"(ptr %t0)
  ret void
}

$"?go@?$Deleter@U?$Of@H@@$1??_91@$BA@AA@@SAXPEAU?$Of@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$alone@$1??_9Virt@@$B7AA@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$alone@$1??_9Virt@@$B7AA@@YAHXZ" = comdat any

@"??_7Virt@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@Virt@@UEAAXXZ", ptr @"?h@Virt@@UEAAXXZ"], comdat, align 8

$"??_7Virt@@6B@" = comdat any

@"??_7W@N@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@W@N@@UEAAXXZ", ptr @"?h@W@N@@UEAAXXZ"], comdat, align 8

$"??_7W@N@@6B@" = comdat any

@"??_7?$Of@H@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@?$Of@H@@UEAAXXZ"], comdat, align 8

$"??_7?$Of@H@@6B@" = comdat any

define linkonce_odr dso_local void @"?f@Virt@@UEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?called@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?called@@3HA", align 4
  ret void
}

$"?f@Virt@@UEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?h@Virt@@UEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?called@@3HA", align 4
  %t1 = add nsw i32 %t0, 10
  store i32 %t1, ptr @"?called@@3HA", align 4
  ret void
}

$"?h@Virt@@UEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?f@W@N@@UEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?called@@3HA", align 4
  %t1 = add nsw i32 %t0, 100
  store i32 %t1, ptr @"?called@@3HA", align 4
  ret void
}

$"?f@W@N@@UEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?h@W@N@@UEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?called@@3HA", align 4
  %t1 = add nsw i32 %t0, 1000
  store i32 %t1, ptr @"?called@@3HA", align 4
  ret void
}

$"?h@W@N@@UEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?f@?$Of@H@@UEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?called@@3HA", align 4
  %t1 = add nsw i32 %t0, 10000
  store i32 %t1, ptr @"?called@@3HA", align 4
  ret void
}

$"?f@?$Of@H@@UEAAXXZ" = comdat any

$"?n@?$Deleter@UVirt@@$1??_91@$B7AA@@2HA" = comdat any

@"?n@?$Deleter@UVirt@@$1??_91@$B7AA@@2HA" = linkonce_odr dso_local global [4 x i8] c"\01\00\00\00", comdat, align 4

$"??_9Virt@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9Virt@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

$"??_9W@N@@$B7AA" = comdat any

define linkonce_odr dso_local void @"??_9W@N@@$B7AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 1
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

$"??_9?$Of@H@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9?$Of@H@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

