# مثال 979102 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979102-words-long-rev-sorted.apl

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
    لو طول(w) > 3:
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level"), ["level"], "حالة 2")
تأكد_يساوي(ف("banana winter winter silver"), ["ananab", "retniw", "retniw", "revlis"], "حالة 3")
تأكد_يساوي(ف("jumps apple lazy winter ocean ocean dog"), ["elppa", "naeco", "naeco", "retniw", "spmuj", "yzal"], "حالة 4")
تأكد_يساوي(ف("radar night tent orange moon purple garden"), ["egnaro", "elprup", "nedrag", "noom", "radar", "thgin", "tnet"], "حالة 5")
