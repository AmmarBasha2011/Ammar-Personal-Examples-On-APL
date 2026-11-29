# مثال 980526 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter exact, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980526-words-exact-twice-desc.apl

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
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud ocean radar"), [], "حالة 2")
تأكد_يساوي(ف("apple moon fox cloud forest"), ["moonmoon"], "حالة 3")
تأكد_يساوي(ف("apple pencil tent winter eye list market"), ["tenttent", "listlist"], "حالة 4")
تأكد_يساوي(ف("data radar purple yellow radar jumps kayak"), ["datadata"], "حالة 5")
