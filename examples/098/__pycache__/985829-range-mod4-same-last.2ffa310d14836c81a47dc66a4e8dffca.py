
# apl-source:1
# مثال 985829 — من 1 إلى ن: ناخد الأعداد اللي باقي قسمتها على 4 أقل من 2، نطبّق العدد نفسه، ونطلع آخر عنصر (-1 لو فاضية) (نسخة بقيم مختلفة)
# apl-source:2
# range 1..n filter mod4, map same, reduce last
# apl-source:3
# Demonstrates: حلقات الأعداد والتصفية والتجميع
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/098/985829-range-mod4-same-last.apl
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
def ف(n):
  # apl-source:19
  r = []
  # apl-source:20
  for i in range(1, n + 1):
    # apl-source:21
    if i % 4 < 2:
      # apl-source:22
      r.append(i)
  # apl-source:23
  if len(r) == 0:
    # apl-source:24
    return -1
  # apl-source:25
  return r[len(r) - 1]
# apl-source:26
تأكد_يساوي(ف(1), 1, "حالة 1")
# apl-source:27
تأكد_يساوي(ف(20), 20, "حالة 2")
# apl-source:28
تأكد_يساوي(ف(31), 29, "حالة 3")
# apl-source:29
تأكد_يساوي(ف(44), 44, "حالة 4")
# apl-source:30
تأكد_يساوي(ف(45), 45, "حالة 5")
# apl-source:31
