# مثال 717739 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter late, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717739-words-late-first-distinct.apl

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
      r.أضف(w[0])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("market tree star"), 3, "حالة 2")
تأكد_يساوي(ف("radar garden banana window market noon"), 4, "حالة 3")
تأكد_يساوي(ف("kayak fox purple night quick brown"), 3, "حالة 4")
تأكد_يساوي(ف("the over planet bridge summer level rocket yellow"), 6, "حالة 5")
