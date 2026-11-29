# مثال 454724 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter late, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454724-words-late-twice-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy apple over"), "overover", "حالة 2")
تأكد_يساوي(ف("over brown river eye forest rocket"), "overover riverriver rocketrocket", "حالة 3")
تأكد_يساوي(ف("night silver orange item yellow"), "nightnight silversilver orangeorange yellowyellow", "حالة 4")
تأكد_يساوي(ف("orange noon loop item cloud garden list level"), "orangeorange noonnoon", "حالة 5")
