
# apl-source:1
# مثال 216140 — قائمة: نفلتر الزوجية، نحوّل بـالتكعيب، نفلتر الناتج اللي قيمتها المطلقة أكبر من 6، ونطلع فروق العناصر المتجاورة (نسخة بقيم مختلفة)
# apl-source:2
# filter even, map cube, filter result absgt, reduce diffs
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/021/216140-list2-even-cube-absgt-diffs.apl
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
    if x % 2 == 0:
      # apl-source:22
      y = x * x * x
      # apl-source:23
      if abs(y) > 6:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return [r[i + 1] - r[i] for i in range(len(r) - 1)]
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([16, 21, -3]), [], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([-5, 10, -1, 23]), [], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([-2, -1, 5, 26]), [17584], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([16, 20, 9, 26, 15, 0, 9]), [3904, 9576], "حالة 5")
# apl-source:31
