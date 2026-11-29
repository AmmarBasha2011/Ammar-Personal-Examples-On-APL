
# apl-source:1
# مثال 779384 — قائمة: نفلتر غير الصفرية، نحوّل بـالقيمة المطلقة، نفلتر الناتج الزوجية الموجبة، ونطلع حاصل الضرب باقي 1009 (نسخة بقيم مختلفة)
# apl-source:2
# filter nonzero, map abs, filter result evpos, reduce prod
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/077/779384-list2-nonzero-abs-evpos-prod.apl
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
    if x != 0:
      # apl-source:22
      y = abs(x)
      # apl-source:23
      if y % 2 == 0 and y > 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  p = 1
  # apl-source:26
  for y in r:
    # apl-source:27
    p = p * y % 1009
  # apl-source:28
  return p
# apl-source:29
تأكد_يساوي(ف([]), 1, "حالة 1")
# apl-source:30
تأكد_يساوي(ف([-1]), 1, "حالة 2")
# apl-source:31
تأكد_يساوي(ف([16, -1, -7, -1, 26]), 416, "حالة 3")
# apl-source:32
تأكد_يساوي(ف([-2, 13, 0, 26, 8, 17, -7, -9]), 416, "حالة 4")
# apl-source:33
تأكد_يساوي(ف([10, 12, 27, -9, 28, 11, 16, 2]), 566, "حالة 5")
# apl-source:34
