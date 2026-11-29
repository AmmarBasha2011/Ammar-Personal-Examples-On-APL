# مثال 716641 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716641-words-evlen-same-desc.apl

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
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar forest"), ["forest"], "حالة 2")
تأكد_يساوي(ف("list list kayak tree the dog"), ["tree", "list", "list"], "حالة 3")
تأكد_يساوي(ف("lazy cloud the winter garden silver summer fox"), ["winter", "summer", "silver", "lazy", "garden"], "حالة 4")
تأكد_يساوي(ف("over cloud lazy market purple cloud stone item tree"), ["tree", "purple", "over", "market", "lazy", "item"], "حالة 5")
