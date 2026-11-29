# مثال 190746 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190746-words-early-twice-revorder.apl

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
    لو w[0] < "m":
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item"), ["itemitem"], "حالة 2")
تأكد_يساوي(ف("light stone forest quick radar"), ["forestforest", "lightlight"], "حالة 3")
تأكد_يساوي(ف("bridge window purple yellow jumps stone"), ["jumpsjumps", "bridgebridge"], "حالة 4")
تأكد_يساوي(ف("the level bridge light brown quick tree"), ["brownbrown", "lightlight", "bridgebridge", "levellevel"], "حالة 5")
