# مثال 717300 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter exact, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717300-words-exact-tail-desc.apl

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
    لو طول(w) == 4:
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent garden"), ["ent"], "حالة 2")
تأكد_يساوي(ف("silver brown window market"), [], "حالة 3")
تأكد_يساوي(ف("the dog eye rocket stone rocket"), [], "حالة 4")
تأكد_يساوي(ف("noon over item noon lazy purple tent banana bridge"), ["ver", "tem", "oon", "oon", "ent", "azy"], "حالة 5")
