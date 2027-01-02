; A number all of whose bits are written, one bit-field after another: what was there before is not read, and there is one store.
; Numbers that stay are told apart: of @some four bits are kept.
; gone: 8191
; gone: -8189
; gone: load i64, ptr @id
; count 1: load i64, ptr @other
; count 1: store i64 .*, ptr @id
; count 1: store i64 .*, ptr @other
target triple = "x86_64-pc-windows-msvc"
@id = global i64 -1
@other = global i64 -1
@in = global i64 305419896
define void @all(i64 %raw, i64 %category, i1 %name, i1 %count) noinline {
  %n = zext i1 %name to i64
  %o0 = load i64, ptr @id
  %k0 = and i64 %o0, -2
  %j0 = or i64 %k0, %n
  store i64 %j0, ptr @id
  %o1 = load i64, ptr @id
  %k1 = and i64 %o1, 8191
  %s1 = shl i64 %raw, 13
  %j1 = or i64 %k1, %s1
  store i64 %j1, ptr @id
  %o2 = load i64, ptr @id
  %k2 = and i64 %o2, -8189
  %c2 = and i64 %category, 2047
  %s2 = shl i64 %c2, 2
  %j2 = or i64 %k2, %s2
  store i64 %j2, ptr @id
  %o3 = load i64, ptr @id
  %k3 = and i64 %o3, -3
  %s3 = select i1 %count, i64 2, i64 0
  %j3 = or i64 %k3, %s3
  store i64 %j3, ptr @id
  ret void
}
define void @some(i64 %raw, i64 %category) noinline {
  %o1 = load i64, ptr @other
  %k1 = and i64 %o1, 8191
  %s1 = shl i64 %raw, 13
  %j1 = or i64 %k1, %s1
  store i64 %j1, ptr @other
  %o2 = load i64, ptr @other
  %k2 = and i64 %o2, -8177
  %c2 = and i64 %category, 511
  %s2 = shl i64 %c2, 4
  %j2 = or i64 %k2, %s2
  store i64 %j2, ptr @other
  ret void
}
define i32 @main() {
  %raw = load volatile i64, ptr @in
  call void @all(i64 %raw, i64 77, i1 true, i1 false)
  %a = load volatile i64, ptr @id
  ; 305419896 << 13 | 77 << 2 | 1
  %x = icmp ne i64 %a, 2501999788341
  call void @some(i64 %raw, i64 500)
  %b = load volatile i64, ptr @other
  ; 305419896 << 13 | 500 << 4 | 15
  %y = icmp ne i64 %b, 2501999796047
  %z = or i1 %x, %y
  %e = zext i1 %z to i32
  ret i32 %e
}
