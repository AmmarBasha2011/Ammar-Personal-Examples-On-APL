# مثال 454081 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454081-words-uniq-twice-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest"), ["forestforest"], "حالة 2")
تأكد_يساوي(ف("eye kayak stone fox"), ["foxfox", "stonestone"], "حالة 3")
تأكد_يساوي(ف("orange apple quick level loop loop tree orange"), ["orangeorange", "orangeorange", "quickquick"], "حالة 4")
تأكد_يساوي(ف("tree kayak over lazy forest kayak orange eye"), ["forestforest", "lazylazy", "orangeorange", "overover"], "حالة 5")
