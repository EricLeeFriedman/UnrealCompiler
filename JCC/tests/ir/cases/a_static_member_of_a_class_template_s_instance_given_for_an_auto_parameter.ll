target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v56 = alloca [8 x i8], align 4
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  %v59 = alloca [4 x i8], align 4
  %v60 = alloca i32, align 4
  %t0 = call ptr @"??0?$Mixin@UObj@@$00@@QEAA@XZ"(ptr %v56)
  %t1 = getelementptr inbounds i8, ptr %v56, i64 4
  store i32 0, ptr %t1, align 4
  call void @"?Release@?$Mixin@UObj@@$00@@QEBA?AURet@@XZ"(ptr %v56, ptr sret([4 x i8]) align 4 %m0)
  %t2 = call i32 @"??BRet@@QEBAIXZ"(ptr %m0)
  store i32 %t2, ptr %v57, align 4
  call void @"?Release@?$Mixin@UObj@@$00@@QEBA?AURet@@XZ"(ptr %v56, ptr sret([4 x i8]) align 4 %m1)
  %t3 = call i32 @"??BRet@@QEBAIXZ"(ptr %m1)
  store i32 %t3, ptr %v58, align 4
  store i32 1, ptr %v59, align 4
  %t4 = call i32 @"?Rel@?$Holder@H@@QEBAIXZ"(ptr %v59)
  store i32 %t4, ptr %v60, align 4
  %t5 = load i32, ptr %v57, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = load i32, ptr %v58, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  %t10 = getelementptr inbounds i8, ptr %v56, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t9, %t12
  %t14 = load i32, ptr %v60, align 4
  %t15 = add nsw i32 %t13, %t14
  %t16 = load i32, ptr @"?destroyed@?$Holder@H@@2HA", align 4
  %t17 = mul nsw i32 %t16, 7
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

define linkonce_odr dso_local ptr @"??0?$Mixin@UObj@@$00@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Mixin@UObj@@$00@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?Release@?$Mixin@UObj@@$00@@QEBA?AURet@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"??$Release@$MP6AXPEBU?$Count@I@@@Z1?StaticDestroyMixin@?$Mixin@UObj@@$00@@CAX0@Z@?$Count@I@@QEBAIXZ"(ptr %t0)
  %t2 = call ptr @"??0Ret@@QEAA@I@Z"(ptr %ret, i32 %t1)
  ret void
}

$"?Release@?$Mixin@UObj@@$00@@QEBA?AURet@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??BRet@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BRet@@QEBAIXZ" = comdat any

define linkonce_odr dso_local i32 @"?Rel@?$Holder@H@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"??$Release@$MP6AXPEBU?$Count@I@@@Z1?Destroy@?$Holder@H@@SAX0@Z@?$Count@I@@QEBAIXZ"(ptr %t0)
  ret i32 %t1
}

$"?Rel@?$Holder@H@@QEBAIXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Release@$MP6AXPEBU?$Count@I@@@Z1?StaticDestroyMixin@?$Mixin@UObj@@$00@@CAX0@Z@?$Count@I@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add i32 %t1, -1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %t0, align 4
  store i32 %t3, ptr %v29, align 4
  %t4 = load i32, ptr %v29, align 4
  %t5 = icmp eq i32 %t4, 0
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  call void @"?StaticDestroyMixin@?$Mixin@UObj@@$00@@CAXPEBU?$Count@I@@@Z"(ptr %t6)
  br label %L2
L2:
  %t7 = load i32, ptr %v29, align 4
  ret i32 %t7
}

$"??$Release@$MP6AXPEBU?$Count@I@@@Z1?StaticDestroyMixin@?$Mixin@UObj@@$00@@CAX0@Z@?$Count@I@@QEBAIXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Ret@@QEAA@I@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v13 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v13, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v13, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Ret@@QEAA@I@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Release@$MP6AXPEBU?$Count@I@@@Z1?Destroy@?$Holder@H@@SAX0@Z@?$Count@I@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add i32 %t1, -1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %t0, align 4
  store i32 %t3, ptr %v29, align 4
  %t4 = load i32, ptr %v29, align 4
  %t5 = icmp eq i32 %t4, 0
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  call void @"?Destroy@?$Holder@H@@SAXPEBU?$Count@I@@@Z"(ptr %t6)
  br label %L2
L2:
  %t7 = load i32, ptr %v29, align 4
  ret i32 %t7
}

$"??$Release@$MP6AXPEBU?$Count@I@@@Z1?Destroy@?$Holder@H@@SAX0@Z@?$Count@I@@QEBAIXZ" = comdat any

define linkonce_odr dso_local void @"?StaticDestroyMixin@?$Mixin@UObj@@$00@@CAXPEBU?$Count@I@@@Z"(ptr %a0) comdat {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  call void @"?StaticDestroyObject@?$Mixin@UObj@@$00@@SAXPEBUObj@@@Z"(ptr %t0)
  ret void
}

$"?StaticDestroyMixin@?$Mixin@UObj@@$00@@CAXPEBU?$Count@I@@@Z" = comdat any

define linkonce_odr dso_local void @"?Destroy@?$Holder@H@@SAXPEBU?$Count@I@@@Z"(ptr %a0) comdat {
L0:
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load i32, ptr @"?destroyed@?$Holder@H@@2HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?destroyed@?$Holder@H@@2HA", align 4
  ret void
}

$"?Destroy@?$Holder@H@@SAXPEBU?$Count@I@@@Z" = comdat any

define linkonce_odr dso_local void @"?StaticDestroyObject@?$Mixin@UObj@@$00@@SAXPEBUObj@@@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"?StaticDestroyObject@?$Mixin@UObj@@$00@@SAXPEBUObj@@@Z" = comdat any

$"?destroyed@?$Holder@H@@2HA" = comdat any

@"?destroyed@?$Holder@H@@2HA" = linkonce_odr dso_local global i32 zeroinitializer, comdat, align 4

