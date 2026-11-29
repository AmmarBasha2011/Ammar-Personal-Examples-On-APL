# مثال 453575 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453575-words-evlen-revup-join.apl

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
تأكد_يساوي(ف("jumps"), "", "حالة 2")
تأكد_يساوي(ف("banana noon tent purple"), "ANANAB NOON TNET ELPRUP", "حالة 3")
تأكد_يساوي(ف("banana over garden item code radar bridge ocean"), "ANANAB REVO NEDRAG METI EDOC EGDIRB", "حالة 4")
تأكد_يساوي(ف("forest code level night river summer"), "TSEROF EDOC REMMUS", "حالة 5")
