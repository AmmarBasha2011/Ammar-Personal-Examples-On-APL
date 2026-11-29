# مثال 454135 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454135-words-uniq-revup-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar"), [], "حالة 2")
تأكد_يساوي(ف("noon cloud over bridge level garden"), ["DUOLC", "EGDIRB", "NEDRAG", "REVO"], "حالة 3")
تأكد_يساوي(ف("winter bridge level tree item window bridge"), ["EGDIRB", "EGDIRB", "METI", "RETNIW"], "حالة 4")
تأكد_يساوي(ف("quick yellow item the list summer apple apple"), ["EHT", "KCIUQ", "METI", "TSIL"], "حالة 5")
