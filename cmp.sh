for f in *.cxx; do n=${f%.cxx}
o=$(python3 -I /tmp/w/runb.py $1 $f | grep "^  error" | sed 's/^  error t.cxx//' | tr '\n' ';')
c=$(/opt/clang20/bin/clang -cc1 -triple x86_64-pc-windows-msvc19.33.0 -fms-compatibility -fms-extensions -fms-compatibility-version=19.33 -std=c++20 -fsyntax-only -fexceptions -fcxx-exceptions -fno-caret-diagnostics -Wall $f 2>&1 | grep -E "error:|warning:" | sed 's/^[^:]*:\([0-9]*\):[0-9]*: /(\1) /' | tr '\n' ';')
printf '## %s\n O %s\n C %s\n' $n "${o:0:260}" "${c:0:300}"; done
