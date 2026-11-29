
# apl-source:1
# مثال 986055 — من 1 إلى ن: ناخد الأعداد اللي باقي قسمتها على 4 أقل من 2، نطبّق عدد القواسم، ونطلع المجاميع التراكمية (نسخة بقيم مختلفة)
# apl-source:2
# range 1..n filter mod4, map ndiv, reduce running
# apl-source:3
# Demonstrates: حلقات الأعداد والتصفية والتجميع
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/098/986055-range-mod4-ndiv-running.apl
# apl-source:6

# apl-source:7
# نمشي على الأعداد من 1 لحد ن
# apl-source:8
# نفلتر ونحوّل ونجمع
# apl-source:9

# apl-source:10
def تأكد_يساوي(فعلي, متوقع, اسم):
  # apl-source:11
  if فعلي != متوقع:
    # apl-source:12
    print("فشل:", اسم)
    # apl-source:13
    print("  متوقع:", متوقع)
    # apl-source:14
    print("  فعلي:", فعلي)
    # apl-source:15
    قياسي_نظام_اخرج(1)
  # apl-source:16
  print("ناجح:", اسم)
# apl-source:17

# apl-source:18
def ndiv(n):
  # apl-source:19
  c = 0
  # apl-source:20
  for d in range(1, n + 1):
    # apl-source:21
    if n % d == 0:
      # apl-source:22
      c = c + 1
  # apl-source:23
  return c
# apl-source:24

# apl-source:25
def ف(n):
  # apl-source:26
  r = []
  # apl-source:27
  for i in range(1, n + 1):
    # apl-source:28
    if i % 4 < 2:
      # apl-source:29
      r.append(ndiv(i))
  # apl-source:30
  out = []
  # apl-source:31
  t = 0
  # apl-source:32
  for y in r:
    # apl-source:33
    t = t + y
    # apl-source:34
    out.append(t)
  # apl-source:35
  return out
# apl-source:36
تأكد_يساوي(ف(0), [], "حالة 1")
# apl-source:37
تأكد_يساوي(ف(7), [1, 4, 6], "حالة 2")
# apl-source:38
تأكد_يساوي(ف(23), [1, 4, 6, 10, 13, 19, 21, 26, 28, 34, 38], "حالة 3")
# apl-source:39
تأكد_يساوي(ف(32), [1, 4, 6, 10, 13, 19, 21, 26, 28, 34, 38, 46, 49, 55, 57, 63], "حالة 4")
# apl-source:40
تأكد_يساوي(ف(57), [1, 4, 6, 10, 13, 19, 21, 26, 28, 34, 38, 46, 49, 55, 57, 63, 67, 76, 78, 86, 88, 94, 100, 110, 113, 119, 121, 129, 133], "حالة 5")
# apl-source:41
