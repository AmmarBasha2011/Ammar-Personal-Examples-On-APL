# مثال 980362 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980362-words-uniq-twice-desc.apl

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
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent"), [], "حالة 2")
تأكد_يساوي(ف("the tent star yellow river window"), ["thethe", "starstar"], "حالة 3")
تأكد_يساوي(ف("the orange lazy orange noon summer"), ["thethe", "orangeorange", "orangeorange", "lazylazy"], "حالة 4")
تأكد_يساوي(ف("orange silver rocket market level code"), ["silversilver", "rocketrocket", "orangeorange", "marketmarket", "codecode"], "حالة 5")
