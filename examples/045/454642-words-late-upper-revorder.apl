# مثال 454642 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454642-words-late-upper-revorder.apl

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
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple pencil"), ["PENCIL", "PURPLE"], "حالة 2")
تأكد_يساوي(ف("forest data brown over"), ["OVER"], "حالة 3")
تأكد_يساوي(ف("moon ocean winter purple item star rocket market"), ["MARKET", "ROCKET", "STAR", "PURPLE", "WINTER", "OCEAN", "MOON"], "حالة 4")
تأكد_يساوي(ف("level summer list star over brown"), ["OVER", "STAR", "SUMMER"], "حالة 5")
