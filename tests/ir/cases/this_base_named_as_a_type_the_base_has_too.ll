target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca [4 x i8], align 4
  %v53 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$quaternion@$0A@@@QEAA@XZ"(ptr %v51)
  store i32 5, ptr %v51, align 4
  %t1 = call ptr @"??$?0U?$quaternion@$0A@@@@?$quaternion@$01@@QEAA@AEBU?$part@U?$quaternion@$0A@@@@@@Z"(ptr %v52, ptr %v51)
  call void @"?set@plain@@QEAAXH@Z"(ptr %v53, i32 20)
  %t2 = load i32, ptr %v52, align 4
  %t3 = load i32, ptr %v53, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0?$quaternion@$0A@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$quaternion@$0A@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0U?$quaternion@$0A@@@@?$quaternion@$01@@QEAA@AEBU?$part@U?$quaternion@$0A@@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v34, align 8
  %t4 = call ptr @"??$?4U?$quaternion@$0A@@@@?$part@U?$quaternion@$01@@@@QEAAAEAU?$quaternion@$01@@AEBU?$part@U?$quaternion@$0A@@@@@@Z"(ptr %t2, ptr %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0U?$quaternion@$0A@@@@?$quaternion@$01@@QEAA@AEBU?$part@U?$quaternion@$0A@@@@@@Z" = comdat any

define linkonce_odr dso_local void @"?set@plain@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v48, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v48, align 4
  %t2 = call ptr @"??4plain_part@@QEAAAEAU0@H@Z"(ptr %t0, i32 %t1)
  ret void
}

$"?set@plain@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?4U?$quaternion@$0A@@@@?$part@U?$quaternion@$01@@@@QEAAAEAU?$quaternion@$01@@AEBU?$part@U?$quaternion@$0A@@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 -0
  ret ptr %t5
}

$"??$?4U?$quaternion@$0A@@@@?$part@U?$quaternion@$01@@@@QEAAAEAU?$quaternion@$01@@AEBU?$part@U?$quaternion@$0A@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4plain_part@@QEAAAEAU0@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v43, align 4
  %t0 = load i32, ptr %v43, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??4plain_part@@QEAAAEAU0@H@Z" = comdat any

