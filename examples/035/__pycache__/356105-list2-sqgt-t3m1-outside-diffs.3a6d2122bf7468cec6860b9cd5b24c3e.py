
# apl-source:1
# مثال 356105 — قائمة: نفلتر اللي مربعها أكبر من 5، نحوّل بـثلاثة أمثال ناقص واحد، نفلتر الناتج اللي خارج المدى من -5 إلى 5، ونطلع فروق العناصر المتجاورة (نسخة بقيم مختلفة)
# apl-source:2
# filter sqgt, map t3m1, filter result outside, reduce diffs
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/035/356105-list2-sqgt-t3m1-outside-diffs.apl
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
    if x * x > 5:
      # apl-source:22
      y = 3 * x - 1
      # apl-source:23
      if y > 5 or y < -5:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return [r[i + 1] - r[i] for i in range(len(r) - 1)]
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([15, 26]), [33], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([21, -6, -5, 10, 10, 21, -2]), [-81, 3, 45, 0, 33], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([6, 25, 17, 26]), [57, -24, 27], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([-5, -4, -6, 10, 26]), [3, -6, 48, 48], "حالة 5")
# apl-source:31
