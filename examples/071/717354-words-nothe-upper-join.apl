# مثال 717354 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717354-words-nothe-upper-join.apl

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
تأكد_يساوي(ف("garden silver"), "GARDEN SILVER", "حالة 2")
تأكد_يساوي(ف("kayak apple garden window over loop"), "KAYAK APPLE GARDEN WINDOW OVER LOOP", "حالة 3")
تأكد_يساوي(ف("level night night jumps noon kayak star over"), "LEVEL NIGHT NIGHT JUMPS NOON KAYAK STAR OVER", "حالة 4")
تأكد_يساوي(ف("lazy rocket noon loop radar quick kayak"), "LAZY ROCKET NOON LOOP RADAR QUICK KAYAK", "حالة 5")
