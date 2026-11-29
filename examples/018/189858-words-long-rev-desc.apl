# مثال 189858 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189858-words-long-rev-desc.apl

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
    لو طول(w) > 4:
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("moon level quick"), ["level", "kciuq"], "حالة 2")
تأكد_يساوي(ف("tent fox the code"), [], "حالة 3")
تأكد_يساوي(ف("radar light dog apple loop winter item forest"), ["tserof", "thgil", "retniw", "radar", "elppa"], "حالة 4")
تأكد_يساوي(ف("the winter lazy market moon river bridge dog"), ["tekram", "revir", "retniw", "egdirb"], "حالة 5")
