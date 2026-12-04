# apply.awk - 精确字符串替换（非正则），分隔符为 |||
# 用法: awk -v TR="zh.tsv" -v LOG="/tmp/unmatched.log" -f apply.awk < main.js > main.js.new
BEGIN {
  n = 0
  while ((getline line < TR) > 0) {
    if (line == "" || substr(line,1,1) == "#") continue
    p = index(line, "|||")
    if (p == 0) continue
    old[n] = substr(line, 1, p-1)
    new[n] = substr(line, p+3)
    cnt[n] = 0
    n++
  }
}
{
  s = $0
  for (i = 0; i < n; i++) {
    if (old[i] == "") continue
    out = ""
    rest = s
    c = 0
    while ((p = index(rest, old[i])) > 0) {
      out = out substr(rest, 1, p-1) new[i]
      rest = substr(rest, p + length(old[i]))
      c++
    }
    s = out rest
    cnt[i] += c
  }
  print s
}
END {
  for (i = 0; i < n; i++) {
    if (cnt[i] == 0) print old[i] > LOG
  }
}
