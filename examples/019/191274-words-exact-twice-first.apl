# مثال 191274 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق تكرار الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter exact, map twice, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191274-words-exact-twice-first.apl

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
    لو طول(w) == 6:
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple banana winter"), "bananabanana", "حالة 2")
تأكد_يساوي(ف("apple level garden yellow"), "gardengarden", "حالة 3")
تأكد_يساوي(ف("forest star orange garden the pencil noon item"), "forestforest", "حالة 4")
تأكد_يساوي(ف("apple item level purple eye lazy loop over market"), "purplepurple", "حالة 5")
