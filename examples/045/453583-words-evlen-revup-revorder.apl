# مثال 453583 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453583-words-evlen-revup-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("summer"), ["REMMUS"], "حالة 2")
تأكد_يساوي(ف("garden radar bridge garden"), ["NEDRAG", "EGDIRB", "NEDRAG"], "حالة 3")
تأكد_يساوي(ف("eye stone market data item radar cloud radar"), ["METI", "ATAD", "TEKRAM"], "حالة 4")
تأكد_يساوي(ف("noon level eye forest ocean banana window"), ["WODNIW", "ANANAB", "TSEROF", "NOON"], "حالة 5")
