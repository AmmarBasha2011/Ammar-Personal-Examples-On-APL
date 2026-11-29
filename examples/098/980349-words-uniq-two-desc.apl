# مثال 980349 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980349-words-uniq-two-desc.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox"), ["fo"], "حالة 2")
تأكد_يساوي(ف("cloud market code level night orange"), ["or", "ni", "ma", "co", "cl"], "حالة 3")
تأكد_يساوي(ف("winter star summer planet yellow bridge"), ["wi", "st", "pl", "br"], "حالة 4")
تأكد_يساوي(ف("brown pencil moon tent jumps loop apple"), ["pe", "ju", "br"], "حالة 5")
