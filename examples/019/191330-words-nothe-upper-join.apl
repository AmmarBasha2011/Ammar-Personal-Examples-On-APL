# مثال 191330 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191330-words-nothe-upper-join.apl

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
تأكد_يساوي(ف("river winter window"), "RIVER WINTER WINDOW", "حالة 2")
تأكد_يساوي(ف("kayak bridge item kayak"), "KAYAK BRIDGE ITEM KAYAK", "حالة 3")
تأكد_يساوي(ف("stone star item rocket loop cloud noon radar"), "STONE STAR ITEM ROCKET LOOP CLOUD NOON RADAR", "حالة 4")
تأكد_يساوي(ف("yellow yellow cloud lazy window rocket"), "YELLOW YELLOW CLOUD LAZY WINDOW ROCKET", "حالة 5")
