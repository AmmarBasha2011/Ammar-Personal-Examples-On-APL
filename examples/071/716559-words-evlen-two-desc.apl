# مثال 716559 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716559-words-evlen-two-desc.apl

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
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog market"), ["ma"], "حالة 2")
تأكد_يساوي(ف("bridge quick summer planet moon orange"), ["su", "pl", "or", "mo", "br"], "حالة 3")
تأكد_يساوي(ف("noon night star winter eye market over radar"), ["wi", "st", "ov", "no", "ma"], "حالة 4")
تأكد_يساوي(ف("banana winter brown cloud moon star loop window"), ["wi", "wi", "st", "mo", "lo", "ba"], "حالة 5")
