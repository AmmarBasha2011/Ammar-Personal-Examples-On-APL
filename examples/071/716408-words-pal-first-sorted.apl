# مثال 716408 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter pal, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716408-words-pal-first-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps rocket level"), ["l"], "حالة 2")
تأكد_يساوي(ف("code code pencil fox"), [], "حالة 3")
تأكد_يساوي(ف("purple night planet silver rocket night the forest"), [], "حالة 4")
تأكد_يساوي(ف("moon radar dog item moon banana lazy market"), ["r"], "حالة 5")
