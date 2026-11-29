# مثال 980045 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق العكس بحروف كبيرة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter early, map revup, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980045-words-early-revup-cat.apl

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
    لو w[0] < "m":
      r.أضف(w[::-1].علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code light"), "EDOCTHGIL", "حالة 2")
تأكد_يساوي(ف("bridge dog winter brown kayak ocean"), "EGDIRBGODNWORBKAYAK", "حالة 3")
تأكد_يساوي(ف("planet window tent level garden"), "LEVELNEDRAG", "حالة 4")
تأكد_يساوي(ف("list garden loop summer item summer forest summer"), "TSILNEDRAGPOOLMETITSEROF", "حالة 5")
