# مثال 454422 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454422-words-nothe-twice-last.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item river brown"), "brownbrown", "حالة 2")
تأكد_يساوي(ف("brown level kayak light"), "lightlight", "حالة 3")
تأكد_يساوي(ف("light quick garden purple level window moon data"), "datadata", "حالة 4")
تأكد_يساوي(ف("winter window cloud over tree orange"), "orangeorange", "حالة 5")
