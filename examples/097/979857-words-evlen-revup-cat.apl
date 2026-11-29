# مثال 979857 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter evlen, map revup, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979857-words-evlen-revup-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden ocean cloud"), "NEDRAG", "حالة 2")
تأكد_يساوي(ف("kayak data summer star jumps purple"), "ATADREMMUSRATSELPRUP", "حالة 3")
تأكد_يساوي(ف("eye lazy radar item radar planet yellow"), "YZALMETITENALPWOLLEY", "حالة 4")
تأكد_يساوي(ف("jumps bridge planet stone list cloud moon stone tree"), "EGDIRBTENALPTSILNOOMEERT", "حالة 5")
