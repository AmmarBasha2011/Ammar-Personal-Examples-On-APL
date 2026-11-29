# مثال 717780 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717780-words-late-twice-revorder.apl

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
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level rocket yellow"), ["yellowyellow", "rocketrocket"], "حالة 2")
تأكد_يساوي(ف("window dog list planet"), ["planetplanet", "windowwindow"], "حالة 3")
تأكد_يساوي(ف("loop window over market quick over eye eye"), ["overover", "quickquick", "marketmarket", "overover", "windowwindow"], "حالة 4")
تأكد_يساوي(ف("over ocean noon over the star cloud light"), ["starstar", "thethe", "overover", "noonnoon", "oceanocean", "overover"], "حالة 5")
