# مثال 191688 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191688-words-late-rev-revorder.apl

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
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code tent"), ["tnet"], "حالة 2")
تأكد_يساوي(ف("garden window loop cloud light"), ["wodniw"], "حالة 3")
تأكد_يساوي(ف("jumps ocean brown stone dog"), ["enots", "naeco"], "حالة 4")
تأكد_يساوي(ف("winter window loop lazy summer river purple"), ["elprup", "revir", "remmus", "wodniw", "retniw"], "حالة 5")
