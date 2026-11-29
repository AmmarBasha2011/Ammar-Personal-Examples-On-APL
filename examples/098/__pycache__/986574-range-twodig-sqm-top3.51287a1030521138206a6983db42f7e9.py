
# apl-source:1
# مثال 986574 — من 1 إلى ن: ناخد الأعداد المكوّنة من رقمين، نطبّق مربع ناقص العدد، ونطلع أكبر ثلاثة (نسخة بقيم مختلفة)
# apl-source:2
# range 1..n filter twodig, map sqm, reduce top3
# apl-source:3
# Demonstrates: حلقات الأعداد والتصفية والتجميع
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/098/986574-range-twodig-sqm-top3.apl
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
    if len(str(i)) == 2:
      # apl-source:22
      r.append(i * i - i)
  # apl-source:23
  return sorted(r, reverse=True)[:3]
# apl-source:24
تأكد_يساوي(ف(2), [], "حالة 1")
# apl-source:25
تأكد_يساوي(ف(2), [], "حالة 2")
# apl-source:26
تأكد_يساوي(ف(29), [812, 756, 702], "حالة 3")
# apl-source:27
تأكد_يساوي(ف(41), [1640, 1560, 1482], "حالة 4")
# apl-source:28
تأكد_يساوي(ف(56), [3080, 2970, 2862], "حالة 5")
# apl-source:29
