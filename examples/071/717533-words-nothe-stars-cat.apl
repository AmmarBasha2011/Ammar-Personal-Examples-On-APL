# مثال 717533 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717533-words-nothe-stars-cat.apl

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
      r.أضف("*" + w + "*")
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple river moon"), "*apple**river**moon*", "حالة 2")
تأكد_يساوي(ف("tree data summer ocean"), "*tree**data**summer**ocean*", "حالة 3")
تأكد_يساوي(ف("apple window bridge apple the night garden"), "*apple**window**bridge**apple**night**garden*", "حالة 4")
تأكد_يساوي(ف("noon tent quick banana stone kayak level"), "*noon**tent**quick**banana**stone**kayak**level*", "حالة 5")
