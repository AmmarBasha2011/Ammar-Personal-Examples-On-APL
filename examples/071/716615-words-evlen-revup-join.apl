# مثال 716615 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716615-words-evlen-revup-join.apl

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
تأكد_يساوي(ف("tree star"), "EERT RATS", "حالة 2")
تأكد_يساوي(ف("forest jumps purple code"), "TSEROF ELPRUP EDOC", "حالة 3")
تأكد_يساوي(ف("cloud over lazy light item"), "REVO YZAL METI", "حالة 4")
تأكد_يساوي(ف("brown tent quick rocket list yellow kayak"), "TNET TEKCOR TSIL WOLLEY", "حالة 5")
