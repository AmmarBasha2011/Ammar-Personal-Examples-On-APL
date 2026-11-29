# مثال 190604 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190604-words-evlen-revup-join.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog noon stone"), "NOON", "حالة 2")
تأكد_يساوي(ف("tent moon data cloud lazy window"), "TNET NOOM ATAD YZAL WODNIW", "حالة 3")
تأكد_يساوي(ف("radar orange list ocean ocean fox banana tree"), "EGNARO TSIL ANANAB EERT", "حالة 4")
تأكد_يساوي(ف("jumps rocket orange purple level window"), "TEKCOR EGNARO ELPRUP WODNIW", "حالة 5")
