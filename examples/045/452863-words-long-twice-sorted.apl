# مثال 452863 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452863-words-long-twice-sorted.apl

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
    لو طول(w) > 3:
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over radar over"), ["overover", "overover", "radarradar"], "حالة 2")
تأكد_يساوي(ف("radar purple cloud window item"), ["cloudcloud", "itemitem", "purplepurple", "radarradar", "windowwindow"], "حالة 3")
تأكد_يساوي(ف("ocean light cloud item jumps pencil tent"), ["cloudcloud", "itemitem", "jumpsjumps", "lightlight", "oceanocean", "pencilpencil", "tenttent"], "حالة 4")
تأكد_يساوي(ف("night tree star river noon stone jumps quick purple"), ["jumpsjumps", "nightnight", "noonnoon", "purplepurple", "quickquick", "riverriver", "starstar", "stonestone", "treetree"], "حالة 5")
