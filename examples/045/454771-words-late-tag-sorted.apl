# مثال 454771 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map tag, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454771-words-late-tag-sorted.apl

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
    لو w[0] >= "m":
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye river"), ["r5"], "حالة 2")
تأكد_يساوي(ف("orange winter night summer code pencil"), ["n5", "o6", "p6", "s6", "w6"], "حالة 3")
تأكد_يساوي(ف("bridge bridge tree orange silver rocket item river"), ["o6", "r5", "r6", "s6", "t4"], "حالة 4")
تأكد_يساوي(ف("radar silver banana stone code item yellow yellow radar"), ["r5", "r5", "s5", "s6", "y6", "y6"], "حالة 5")
