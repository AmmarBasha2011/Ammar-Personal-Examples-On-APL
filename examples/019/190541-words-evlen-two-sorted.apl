# مثال 190541 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190541-words-evlen-two-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star purple moon"), ["mo", "pu", "st"], "حالة 2")
تأكد_يساوي(ف("jumps stone window yellow radar night"), ["wi", "ye"], "حالة 3")
تأكد_يساوي(ف("pencil summer summer tent bridge dog pencil"), ["br", "pe", "pe", "su", "su", "te"], "حالة 4")
تأكد_يساوي(ف("pencil market cloud light rocket code forest brown"), ["co", "fo", "ma", "pe", "ro"], "حالة 5")
