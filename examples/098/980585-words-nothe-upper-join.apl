# مثال 980585 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980585-words-nothe-upper-join.apl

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
      r.أضف(w.علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level"), "LEVEL", "حالة 2")
تأكد_يساوي(ف("night summer noon noon kayak"), "NIGHT SUMMER NOON NOON KAYAK", "حالة 3")
تأكد_يساوي(ف("ocean forest loop winter the yellow night"), "OCEAN FOREST LOOP WINTER YELLOW NIGHT", "حالة 4")
تأكد_يساوي(ف("loop window list item eye quick"), "LOOP WINDOW LIST ITEM EYE QUICK", "حالة 5")
