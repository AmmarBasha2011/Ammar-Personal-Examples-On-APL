
# apl-source:1
# مثال 280341 — قائمة: نفلتر الأصغر من 2، نحوّل بـالبعد عن 2، نفلتر الناتج اللي خارج المدى من -2 إلى 2، ونطلع عدد الموجب (نسخة بقيم مختلفة)
# apl-source:2
# filter ltk, map distk, filter result outside, reduce countpos
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/028/280341-list2-ltk-distk-outside-countpos.apl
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
    if x < 2:
      # apl-source:22
      y = abs(x - 2)
      # apl-source:23
      if y > 2 or y < -2:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return len([y for y in r if y > 0])
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([27, 0, 9]), 0, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([5, 11, -9, 12, 9, 1]), 1, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([-5, 4, -3, 27, 20, -7, 30, 1]), 3, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([4, -8, 11, 18, 11, 8]), 1, "حالة 5")
# apl-source:31
