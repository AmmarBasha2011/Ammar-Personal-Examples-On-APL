# مثال 453653 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453653-words-early-rev-revorder.apl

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
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye yellow"), ["eye"], "حالة 2")
تأكد_يساوي(ف("eye the purple pencil"), ["eye"], "حالة 3")
تأكد_يساوي(ف("yellow lazy bridge data kayak data summer over"), ["atad", "kayak", "atad", "egdirb", "yzal"], "حالة 4")
تأكد_يساوي(ف("brown planet star planet level fox radar"), ["xof", "level", "nworb"], "حالة 5")
