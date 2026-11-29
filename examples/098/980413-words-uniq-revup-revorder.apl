# مثال 980413 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980413-words-uniq-revup-revorder.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window"), [], "حالة 2")
تأكد_يساوي(ف("summer winter star code noon"), ["EDOC", "RATS", "RETNIW"], "حالة 3")
تأكد_يساوي(ف("brown ocean moon garden dog yellow"), ["GOD", "NEDRAG", "NAECO", "NWORB"], "حالة 4")
تأكد_يساوي(ف("cloud rocket radar market bridge kayak purple lazy eye"), ["YZAL", "EGDIRB", "TEKRAM", "TEKCOR", "DUOLC"], "حالة 5")
