# مثال 454732 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454732-words-late-twice-revorder.apl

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
تأكد_يساوي(ف("cloud forest"), [], "حالة 2")
تأكد_يساوي(ف("code over river list kayak"), ["riverriver", "overover"], "حالة 3")
تأكد_يساوي(ف("yellow apple level jumps forest"), ["yellowyellow"], "حالة 4")
تأكد_يساوي(ف("kayak radar level window radar loop purple forest"), ["purplepurple", "radarradar", "windowwindow", "radarradar"], "حالة 5")
