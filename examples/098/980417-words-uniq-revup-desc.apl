# مثال 980417 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980417-words-uniq-revup-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list pencil market"), ["TSIL", "TEKRAM", "LICNEP"], "حالة 2")
تأكد_يساوي(ف("radar radar silver level night"), ["THGIN", "REVLIS"], "حالة 3")
تأكد_يساوي(ف("level list winter purple kayak radar star summer"), ["TSIL", "RETNIW", "RATS"], "حالة 4")
تأكد_يساوي(ف("stone river rocket bridge kayak tent light banana data"), ["THGIL", "TEKCOR", "ENOTS", "EGDIRB"], "حالة 5")
