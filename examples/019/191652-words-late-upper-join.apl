# مثال 191652 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter late, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191652-words-late-upper-join.apl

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
      r.أضف(w.علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar radar"), "RADAR RADAR", "حالة 2")
تأكد_يساوي(ف("radar apple radar brown"), "RADAR RADAR", "حالة 3")
تأكد_يساوي(ف("pencil noon ocean night tent list lazy"), "PENCIL NOON OCEAN NIGHT TENT", "حالة 4")
تأكد_يساوي(ف("tree ocean winter river item banana orange"), "TREE OCEAN WINTER RIVER ORANGE", "حالة 5")
