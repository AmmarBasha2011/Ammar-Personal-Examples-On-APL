# مثال 454155 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454155-words-uniq-same-desc.apl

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
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge dog eye"), ["dog", "bridge"], "حالة 2")
تأكد_يساوي(ف("garden item river apple silver"), ["silver", "item", "garden"], "حالة 3")
تأكد_يساوي(ف("winter summer noon radar kayak level silver quick"), ["winter", "silver", "quick"], "حالة 4")
تأكد_يساوي(ف("orange data noon winter cloud quick banana"), ["winter", "quick", "orange", "cloud"], "حالة 5")
