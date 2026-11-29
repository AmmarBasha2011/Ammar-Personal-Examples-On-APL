# مثال 980661 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980661-words-nothe-last-revorder.apl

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
      r.أضف(w[-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item orange"), ["e", "m"], "حالة 2")
تأكد_يساوي(ف("data item radar list pencil"), ["l", "t", "r", "m", "a"], "حالة 3")
تأكد_يساوي(ف("dog orange fox garden silver fox winter planet"), ["t", "r", "x", "r", "n", "x", "e", "g"], "حالة 4")
تأكد_يساوي(ف("river market night data banana night"), ["t", "a", "a", "t", "t", "r"], "حالة 5")
