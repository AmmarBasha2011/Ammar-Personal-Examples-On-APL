# مثال 979276 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter short, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979276-words-short-twice-sorted.apl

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
    لو طول(w) < 4:
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent silver kayak"), [], "حالة 2")
تأكد_يساوي(ف("ocean silver banana river planet"), [], "حالة 3")
تأكد_يساوي(ف("noon moon light data level eye apple"), ["eyeeye"], "حالة 4")
تأكد_يساوي(ف("stone over stone data purple fox winter"), ["foxfox"], "حالة 5")
