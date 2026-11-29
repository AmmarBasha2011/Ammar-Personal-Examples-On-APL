# مثال 980689 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980689-words-nothe-twice-last.apl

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
تأكد_يساوي(ف("apple orange"), "orangeorange", "حالة 2")
تأكد_يساوي(ف("list window tent light dog star"), "starstar", "حالة 3")
تأكد_يساوي(ف("kayak apple code forest dog light"), "lightlight", "حالة 4")
تأكد_يساوي(ف("light bridge yellow fox silver star apple market kayak"), "kayakkayak", "حالة 5")
