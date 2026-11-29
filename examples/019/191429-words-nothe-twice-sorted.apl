# مثال 191429 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191429-words-nothe-twice-sorted.apl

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
    لو w != "the":
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest"), ["forestforest"], "حالة 2")
تأكد_يساوي(ف("stone moon tree window"), ["moonmoon", "stonestone", "treetree", "windowwindow"], "حالة 3")
تأكد_يساوي(ف("moon planet moon level star summer kayak"), ["kayakkayak", "levellevel", "moonmoon", "moonmoon", "planetplanet", "starstar", "summersummer"], "حالة 4")
تأكد_يساوي(ف("fox the the window kayak tent fox"), ["foxfox", "foxfox", "kayakkayak", "tenttent", "windowwindow"], "حالة 5")
