
# apl-source:1
# مثال 981389 — من 1 إلى ن: ناخد الأعداد الزوجية، نطبّق زائد 9، ونطلع موضع أكبر قيمة (-1 لو فاضية) (نسخة بقيم مختلفة)
# apl-source:2
# range 1..n filter even, map plusk, reduce argmax
# apl-source:3
# Demonstrates: حلقات الأعداد والتصفية والتجميع
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/098/981389-range-even-plusk-argmax.apl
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
    if i % 2 == 0:
      # apl-source:22
      r.append(i + 9)
  # apl-source:23
  if len(r) == 0:
    # apl-source:24
    return -1
  # apl-source:25
  best = 0
  # apl-source:26
  for i in range(len(r)):
    # apl-source:27
    if r[i] > r[best]:
      # apl-source:28
      best = i
  # apl-source:29
  return best
# apl-source:30
تأكد_يساوي(ف(1), -1, "حالة 1")
# apl-source:31
تأكد_يساوي(ف(14), 6, "حالة 2")
# apl-source:32
تأكد_يساوي(ف(23), 10, "حالة 3")
# apl-source:33
تأكد_يساوي(ف(25), 11, "حالة 4")
# apl-source:34
تأكد_يساوي(ف(48), 23, "حالة 5")
# apl-source:35
