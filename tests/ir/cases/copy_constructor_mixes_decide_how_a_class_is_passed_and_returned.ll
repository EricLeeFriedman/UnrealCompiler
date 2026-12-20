target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?take_Trivial@@YAXUTrivial@@@Z"(i8 %a0) {
L0:
  %v104 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v104, align 1
  ret void
}

define dso_local i8 @"?give_Trivial@@YA?AUTrivial@@PEAU1@@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v106 = alloca ptr, align 8
  store ptr %a0, ptr %v106, align 8
  %t0 = load ptr, ptr %v106, align 8
  %t1 = load i8, ptr %m0, align 1
  ret i8 %t1
}

define dso_local void @"?take_UserProvided@@YAXUUserProvided@@@Z"(ptr %a0) {
L0:
  %v108 = alloca ptr, align 8
  store ptr %a0, ptr %v108, align 8
  ret void
}

define dso_local void @"?give_UserProvided@@YA?AUUserProvided@@PEAU1@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v110 = alloca ptr, align 8
  store ptr %a0, ptr %v110, align 8
  %t0 = load ptr, ptr %v110, align 8
  %t1 = call ptr @"??0UserProvided@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local void @"?take_NonConstCopy@@YAXUNonConstCopy@@@Z"(i8 %a0) {
L0:
  %v112 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v112, align 1
  ret void
}

define dso_local i8 @"?give_NonConstCopy@@YA?AUNonConstCopy@@PEAU1@@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v114 = alloca ptr, align 8
  store ptr %a0, ptr %v114, align 8
  %t0 = load ptr, ptr %v114, align 8
  %t1 = load i8, ptr %m0, align 1
  ret i8 %t1
}

define dso_local void @"?take_DefaultedSpecialMembers@@YAXUDefaultedSpecialMembers@@@Z"(i8 %a0) {
L0:
  %v116 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v116, align 1
  ret void
}

define dso_local void @"?give_DefaultedSpecialMembers@@YA?AUDefaultedSpecialMembers@@PEAU1@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v118 = alloca ptr, align 8
  store ptr %a0, ptr %v118, align 8
  %t0 = load ptr, ptr %v118, align 8
  ret void
}

define dso_local void @"?take_VFn@@YAXUVFn@@@Z"(ptr %a0) {
L0:
  %v120 = alloca ptr, align 8
  store ptr %a0, ptr %v120, align 8
  ret void
}

define dso_local void @"?give_VFn@@YA?AUVFn@@PEAU1@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) {
L0:
  %v122 = alloca ptr, align 8
  store ptr %a0, ptr %v122, align 8
  %t0 = load ptr, ptr %v122, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t0, i64 8, i1 false)
  store ptr @"??_7VFn@@6B@", ptr %ret, align 8
  ret void
}

define dso_local void @"?take_VBase@@YAXUVBase@@@Z"(ptr %a0) {
L0:
  %v124 = alloca ptr, align 8
  store ptr %a0, ptr %v124, align 8
  ret void
}

define dso_local void @"?give_VBase@@YA?AUVBase@@PEAU1@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) {
L0:
  %v126 = alloca ptr, align 8
  store ptr %a0, ptr %v126, align 8
  %t0 = load ptr, ptr %v126, align 8
  %t1 = call ptr @"??0VBase@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0, i32 1)
  ret void
}

define dso_local void @"?take_TemplateCtor@@YAXUTemplateCtor@@@Z"(i8 %a0) {
L0:
  %v128 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v128, align 1
  ret void
}

define dso_local void @"?give_TemplateCtor@@YA?AUTemplateCtor@@PEAU1@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v130 = alloca ptr, align 8
  store ptr %a0, ptr %v130, align 8
  %t0 = load ptr, ptr %v130, align 8
  %t1 = call ptr @"??$?0UTemplateCtor@@@TemplateCtor@@QEAA@AEAU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local void @"?take_TemplateCtorMember@@YAXUTemplateCtorMember@@@Z"(i8 %a0) {
L0:
  %v132 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v132, align 1
  ret void
}

define dso_local i8 @"?give_TemplateCtorMember@@YA?AUTemplateCtorMember@@PEAU1@@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v134 = alloca ptr, align 8
  store ptr %a0, ptr %v134, align 8
  %t0 = load ptr, ptr %v134, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  ret i8 %t1
}

define dso_local void @"?take_MutableTemplateCtorMember@@YAXUMutableTemplateCtorMember@@@Z"(ptr %a0) {
L0:
  %v136 = alloca ptr, align 8
  store ptr %a0, ptr %v136, align 8
  ret void
}

define dso_local void @"?give_MutableTemplateCtorMember@@YA?AUMutableTemplateCtorMember@@PEAU1@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v138 = alloca ptr, align 8
  store ptr %a0, ptr %v138, align 8
  %t0 = load ptr, ptr %v138, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %t0, i64 1, i1 false)
  ret void
}

define dso_local void @"?take_MutableTemplateCtorMember2@@YAXUMutableTemplateCtorMember2@@@Z"(ptr %a0) {
L0:
  %v140 = alloca ptr, align 8
  store ptr %a0, ptr %v140, align 8
  ret void
}

define dso_local void @"?give_MutableTemplateCtorMember2@@YA?AUMutableTemplateCtorMember2@@PEAU1@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v142 = alloca ptr, align 8
  store ptr %a0, ptr %v142, align 8
  %t0 = load ptr, ptr %v142, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %t0, i64 1, i1 false)
  ret void
}

define dso_local void @"?take_TNT@@YAXUTNT@@@Z"(i8 %a0) {
L0:
  %v144 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v144, align 1
  ret void
}

define dso_local void @"?give_TNT@@YA?AUTNT@@PEAU1@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v146 = alloca ptr, align 8
  store ptr %a0, ptr %v146, align 8
  %t0 = load ptr, ptr %v146, align 8
  %t1 = call ptr @"??0TNT@@QEAA@AEAU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local void @"?take_DerivedFromTNT@@YAXUDerivedFromTNT@@@Z"(i8 %a0) {
L0:
  %v148 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v148, align 1
  ret void
}

define dso_local void @"?give_DerivedFromTNT@@YA?AUDerivedFromTNT@@PEAU1@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v150 = alloca ptr, align 8
  store ptr %a0, ptr %v150, align 8
  %t0 = load ptr, ptr %v150, align 8
  %t1 = call ptr @"??0TNT@@QEAA@AEAU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local void @"?take_TNTMember@@YAXUTNTMember@@@Z"(i8 %a0) {
L0:
  %v152 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v152, align 1
  ret void
}

define dso_local void @"?give_TNTMember@@YA?AUTNTMember@@PEAU1@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v154 = alloca ptr, align 8
  store ptr %a0, ptr %v154, align 8
  %t0 = load ptr, ptr %v154, align 8
  %t1 = call ptr @"??0TNT@@QEAA@AEAU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local void @"?take_NCCTNT@@YAXUNCCTNT@@@Z"(ptr %a0) {
L0:
  %v156 = alloca ptr, align 8
  store ptr %a0, ptr %v156, align 8
  ret void
}

define dso_local void @"?give_NCCTNT@@YA?AUNCCTNT@@PEAU1@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v158 = alloca ptr, align 8
  store ptr %a0, ptr %v158, align 8
  %t0 = load ptr, ptr %v158, align 8
  %t1 = getelementptr inbounds i8, ptr %ret, i64 1
  %t2 = getelementptr inbounds i8, ptr %t0, i64 1
  %t3 = call ptr @"??0TNT@@QEAA@AEAU0@@Z"(ptr %t1, ptr %t2)
  ret void
}

define dso_local void @"?take_TemplateCtorNoMove@@YAXUTemplateCtorNoMove@@@Z"(i8 %a0) {
L0:
  %v160 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v160, align 1
  ret void
}

define dso_local void @"?give_TemplateCtorNoMove@@YA?AUTemplateCtorNoMove@@PEAU1@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v162 = alloca ptr, align 8
  store ptr %a0, ptr %v162, align 8
  %t0 = load ptr, ptr %v162, align 8
  %t1 = call ptr @"??$?0AEAUTemplateCtorNoMove@@@TemplateCtorNoMove@@QEAA@AEAU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local void @"?take_UseTemplateCtorNoMove@@YAXUUseTemplateCtorNoMove@@@Z"(i8 %a0) {
L0:
  %v164 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v164, align 1
  ret void
}

define dso_local i8 @"?give_UseTemplateCtorNoMove@@YA?AUUseTemplateCtorNoMove@@PEAU1@@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v166 = alloca ptr, align 8
  store ptr %a0, ptr %v166, align 8
  %t0 = load ptr, ptr %v166, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  ret i8 %t1
}

define dso_local void @"?take_TemplateCtorNoMoveSFINAE@@YAXUTemplateCtorNoMoveSFINAE@@@Z"(i8 %a0) {
L0:
  %v168 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v168, align 1
  ret void
}

define dso_local void @"?give_TemplateCtorNoMoveSFINAE@@YA?AUTemplateCtorNoMoveSFINAE@@PEAU1@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v170 = alloca ptr, align 8
  store ptr %a0, ptr %v170, align 8
  %t0 = load ptr, ptr %v170, align 8
  ret void
}

define dso_local void @"?take_UseTemplateCtorNoMoveSFINAE@@YAXUUseTemplateCtorNoMoveSFINAE@@@Z"(i8 %a0) {
L0:
  %v172 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v172, align 1
  ret void
}

define dso_local i8 @"?give_UseTemplateCtorNoMoveSFINAE@@YA?AUUseTemplateCtorNoMoveSFINAE@@PEAU1@@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v174 = alloca ptr, align 8
  store ptr %a0, ptr %v174, align 8
  %t0 = load ptr, ptr %v174, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  ret i8 %t1
}

define dso_local void @"?take_PrivateMove@@YAXUPrivateMove@@@Z"(i8 %a0) {
L0:
  %v176 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v176, align 1
  ret void
}

define dso_local void @"?give_PrivateMove@@YA?AUPrivateMove@@PEAU1@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v178 = alloca ptr, align 8
  store ptr %a0, ptr %v178, align 8
  %t0 = load ptr, ptr %v178, align 8
  ret void
}

define dso_local void @"?take_NoAccess@@YAXUNoAccess@@@Z"(i8 %a0) {
L0:
  %v180 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v180, align 1
  ret void
}

define dso_local void @"?give_NoAccess@@YA?AUNoAccess@@PEAU1@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v182 = alloca ptr, align 8
  store ptr %a0, ptr %v182, align 8
  %t0 = load ptr, ptr %v182, align 8
  ret void
}

define dso_local void @"?take_TopNoAccess@@YAXUTopNoAccess@@@Z"(i8 %a0) {
L0:
  %v184 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v184, align 1
  ret void
}

define dso_local void @"?give_TopNoAccess@@YA?AUTopNoAccess@@PEAU1@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v186 = alloca ptr, align 8
  store ptr %a0, ptr %v186, align 8
  %t0 = load ptr, ptr %v186, align 8
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0VBase@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8VBase@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = load ptr, ptr %other, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %other, i64 %t4
  br label %L2
L2:
  ret ptr %this
}

$"??0VBase@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0UserProvided@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0UserProvided@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UTemplateCtor@@@TemplateCtor@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UTemplateCtor@@@TemplateCtor@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0TNT@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0TNT@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUTemplateCtorNoMove@@@TemplateCtorNoMove@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v75, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEAUTemplateCtorNoMove@@@TemplateCtorNoMove@@QEAA@AEAU0@@Z" = comdat any

@"??_7VFn@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@VFn@@UEAAXXZ"], comdat, align 8

$"??_7VFn@@6B@" = comdat any

define linkonce_odr dso_local void @"?f@VFn@@UEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?f@VFn@@UEAAXXZ" = comdat any

$"??_8VBase@@7B@" = comdat any

@"??_8VBase@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

