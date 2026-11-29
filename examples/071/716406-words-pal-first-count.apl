# مثال 716406 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter pal, map first, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716406-words-pal-first-count.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو w == w[::-1]:
      r.أضف(w[0])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("planet dog radar"), 1, "حالة 2")
تأكد_يساوي(ف("orange kayak market tent garden data"), 1, "حالة 3")
تأكد_يساوي(ف("radar kayak jumps noon noon apple jumps level"), 5, "حالة 4")
تأكد_يساوي(ف("eye the tree item ocean rocket over river quick"), 1, "حالة 5")
