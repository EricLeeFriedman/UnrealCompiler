target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v68 = alloca i32, align 4
  %v69 = alloca [4 x i8], align 4
  %v70 = alloca [8 x i8], align 4
  store i32 2, ptr %v68, align 4
  %t0 = call ptr @"??$?0AEAW4Type@EAppReturnType@@@?$TTupleBase@U?$TIntegerSequence@I$0A@@@W4Type@EAppReturnType@@@@QEAA@W4EForwardingConstructor@@AEAW4Type@EAppReturnType@@@Z"(ptr %v69, i32 0, ptr %v68)
  store i32 5, ptr %m0, align 4
  %t1 = call ptr @"??$?0HAEAW4Type@EAppReturnType@@@?$TTupleBase@U?$TIntegerSequence@I$0A@$00@@HW4Type@EAppReturnType@@@@QEAA@W4EForwardingConstructor@@$$QEAHAEAW4Type@EAppReturnType@@@Z"(ptr %v70, i32 0, ptr %m0, ptr %v68)
  %t2 = load i32, ptr %v69, align 4
  %t3 = mul nsw i32 %t2, 10
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??$?0AEAW4Type@EAppReturnType@@@?$TTupleBase@U?$TIntegerSequence@I$0A@@@W4Type@EAppReturnType@@@@QEAA@W4EForwardingConstructor@@AEAW4Type@EAppReturnType@@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v63 = alloca i32, align 4
  %v72 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v63, align 4
  store ptr %a1, ptr %v72, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v72, align 8
  %t2 = call ptr @"??$Forward@AEAW4Type@EAppReturnType@@@@YAAEAW4Type@EAppReturnType@@AEAW401@@Z"(ptr %t1)
  %t3 = call ptr @"??$?0AEAW4Type@EAppReturnType@@@?$TTupleBaseElement@W4Type@EAppReturnType@@$0A@$00@@QEAA@W4EForwardingConstructor@@AEAW4Type@EAppReturnType@@@Z"(ptr %t0, i32 0, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0AEAW4Type@EAppReturnType@@@?$TTupleBase@U?$TIntegerSequence@I$0A@@@W4Type@EAppReturnType@@@@QEAA@W4EForwardingConstructor@@AEAW4Type@EAppReturnType@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0HAEAW4Type@EAppReturnType@@@?$TTupleBase@U?$TIntegerSequence@I$0A@$00@@HW4Type@EAppReturnType@@@@QEAA@W4EForwardingConstructor@@$$QEAHAEAW4Type@EAppReturnType@@@Z"(ptr %this, i32 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v63 = alloca i32, align 4
  %v72 = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v63, align 4
  store ptr %a1, ptr %v72, align 8
  store ptr %a2, ptr %v73, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v72, align 8
  %t2 = call ptr @"??$Forward@H@@YA$$QEAHAEAH@Z"(ptr %t1)
  %t3 = call ptr @"??$?0H@?$TTupleBaseElement@H$0A@$01@@QEAA@W4EForwardingConstructor@@$$QEAH@Z"(ptr %t0, i32 0, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t0, i64 4
  %t5 = load ptr, ptr %v73, align 8
  %t6 = call ptr @"??$Forward@AEAW4Type@EAppReturnType@@@@YAAEAW4Type@EAppReturnType@@AEAW401@@Z"(ptr %t5)
  %t7 = call ptr @"??$?0AEAW4Type@EAppReturnType@@@?$TTupleBaseElement@W4Type@EAppReturnType@@$00$01@@QEAA@W4EForwardingConstructor@@AEAW4Type@EAppReturnType@@@Z"(ptr %t4, i32 0, ptr %t6)
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??$?0HAEAW4Type@EAppReturnType@@@?$TTupleBase@U?$TIntegerSequence@I$0A@$00@@HW4Type@EAppReturnType@@@@QEAA@W4EForwardingConstructor@@$$QEAHAEAW4Type@EAppReturnType@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Forward@AEAW4Type@EAppReturnType@@@@YAAEAW4Type@EAppReturnType@@AEAW401@@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  ret ptr %t0
}

$"??$Forward@AEAW4Type@EAppReturnType@@@@YAAEAW4Type@EAppReturnType@@AEAW401@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAW4Type@EAppReturnType@@@?$TTupleBaseElement@W4Type@EAppReturnType@@$0A@$00@@QEAA@W4EForwardingConstructor@@AEAW4Type@EAppReturnType@@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  store ptr %a1, ptr %v45, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v45, align 8
  %t3 = call ptr @"??$Forward@AEAW4Type@EAppReturnType@@@@YAAEAW4Type@EAppReturnType@@AEAW401@@Z"(ptr %t2)
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0AEAW4Type@EAppReturnType@@@?$TTupleBaseElement@W4Type@EAppReturnType@@$0A@$00@@QEAA@W4EForwardingConstructor@@AEAW4Type@EAppReturnType@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Forward@H@@YA$$QEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  ret ptr %t0
}

$"??$Forward@H@@YA$$QEAHAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@?$TTupleBaseElement@H$0A@$01@@QEAA@W4EForwardingConstructor@@$$QEAH@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  store ptr %a1, ptr %v45, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v45, align 8
  %t3 = call ptr @"??$Forward@H@@YA$$QEAHAEAH@Z"(ptr %t2)
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0H@?$TTupleBaseElement@H$0A@$01@@QEAA@W4EForwardingConstructor@@$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAW4Type@EAppReturnType@@@?$TTupleBaseElement@W4Type@EAppReturnType@@$00$01@@QEAA@W4EForwardingConstructor@@AEAW4Type@EAppReturnType@@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  store ptr %a1, ptr %v45, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v45, align 8
  %t3 = call ptr @"??$Forward@AEAW4Type@EAppReturnType@@@@YAAEAW4Type@EAppReturnType@@AEAW401@@Z"(ptr %t2)
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0AEAW4Type@EAppReturnType@@@?$TTupleBaseElement@W4Type@EAppReturnType@@$00$01@@QEAA@W4EForwardingConstructor@@AEAW4Type@EAppReturnType@@@Z" = comdat any

