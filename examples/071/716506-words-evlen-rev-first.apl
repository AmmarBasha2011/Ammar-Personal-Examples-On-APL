# مثال 716506 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter evlen, map rev, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716506-words-evlen-rev-first.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window winter"), "wodniw", "حالة 2")
تأكد_يساوي(ف("ocean winter cloud tree pencil"), "retniw", "حالة 3")
تأكد_يساوي(ف("lazy river dog planet market"), "yzal", "حالة 4")
تأكد_يساوي(ف("ocean cloud ocean banana dog night ocean"), "ananab", "حالة 5")
