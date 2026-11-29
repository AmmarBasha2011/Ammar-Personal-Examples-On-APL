# مثال 452874 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452874-words-long-tail-revorder.apl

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
    لو طول(w) > 4:
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("river river"), ["iver", "iver"], "حالة 2")
تأكد_يساوي(ف("planet noon apple bridge forest"), ["orest", "ridge", "pple", "lanet"], "حالة 3")
تأكد_يساوي(ف("quick night over radar garden dog"), ["arden", "adar", "ight", "uick"], "حالة 4")
تأكد_يساوي(ف("yellow moon silver winter light ocean"), ["cean", "ight", "inter", "ilver", "ellow"], "حالة 5")
