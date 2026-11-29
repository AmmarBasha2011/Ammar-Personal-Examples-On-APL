
# apl-source:1
# مثال 491519 — قائمة: نفلتر الفردية، نحوّل بـتقييد من تحت عند 7، نفلتر الناتج من مضاعفات 3 أو 5، ونطلع الترتيب التنازلي (نسخة بقيم مختلفة)
# apl-source:2
# filter odd, map floork, filter result three5, reduce desc
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/049/491519-list2-odd-floork-three5-desc.apl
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
    if x % 2 == 1:
      # apl-source:22
      y = max(x, 7)
      # apl-source:23
      if y % 3 == 0 or y % 5 == 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return sorted(r, reverse=True)
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([30]), [], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([24, 28, 12, -3, 21, 15, 7, -4]), [21, 15], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([10, -7, -5, 9]), [9], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([18, 27, 26, 29, -1, 10, -3, 21, 21]), [27, 21, 21], "حالة 5")
# apl-source:31
