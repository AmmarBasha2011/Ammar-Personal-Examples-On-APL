# مثال 717794 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717794-words-late-tail-revorder.apl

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
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the"), ["he"], "حالة 2")
تأكد_يساوي(ف("stone apple yellow level purple"), ["urple", "ellow", "tone"], "حالة 3")
تأكد_يساوي(ف("jumps night over level light planet forest"), ["lanet", "ver", "ight"], "حالة 4")
تأكد_يساوي(ف("winter tent light the silver over"), ["ver", "ilver", "he", "ent", "inter"], "حالة 5")
