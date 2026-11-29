# مثال 980619 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980619-words-nothe-rev-distinct.apl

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
    لو w != "the":
      r.أضف(w[::-1])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("window banana rocket"), 3, "حالة 2")
تأكد_يساوي(ف("light star item item river banana"), 5, "حالة 3")
تأكد_يساوي(ف("planet orange purple item quick loop forest"), 7, "حالة 4")
تأكد_يساوي(ف("loop cloud window quick river market"), 6, "حالة 5")
