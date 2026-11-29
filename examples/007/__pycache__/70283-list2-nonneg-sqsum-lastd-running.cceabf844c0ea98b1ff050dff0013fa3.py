
# apl-source:1
# مثال 70283 — قائمة: نفلتر غير السالبة، نحوّل بـالعدد زائد مربعه، نفلتر الناتج اللي آخر رقمها 2، ونطلع المجاميع التراكمية
# apl-source:2
# filter nonneg, map sqsum, filter result lastd, reduce running
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/007/70283-list2-nonneg-sqsum-lastd-running.apl
# apl-source:6

# apl-source:7
# نفلتر العنصر ونحوّله
# apl-source:8
# نفلتر الناتج ونجمعه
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
def ف(a):
  # apl-source:19
  r = []
  # apl-source:20
  for x in a:
    # apl-source:21
    if x >= 0:
      # apl-source:22
      y = x + x * x
      # apl-source:23
      if abs(y) % 10 == 2:
        # apl-source:24
        r.append(y)
  # apl-source:25
  out = []
  # apl-source:26
  t = 0
  # apl-source:27
  for y in r:
    # apl-source:28
    t = t + y
    # apl-source:29
    out.append(t)
  # apl-source:30
  return out
# apl-source:31
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:32
تأكد_يساوي(ف([24, 30, 30]), [], "حالة 2")
# apl-source:33
تأكد_يساوي(ف([29, 21, 4, 8, 5, 28, 24, 30]), [462, 534, 1346], "حالة 3")
# apl-source:34
تأكد_يساوي(ف([23, 28, 12, 29, 15, 20, 24]), [552, 1364], "حالة 4")
# apl-source:35
تأكد_يساوي(ف([27, 2, -3, 3, 0]), [12], "حالة 5")
# apl-source:36
