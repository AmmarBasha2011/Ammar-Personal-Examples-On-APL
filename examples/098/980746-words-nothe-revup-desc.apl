# مثال 980746 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980746-words-nothe-revup-desc.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple"), ["ELPPA"], "حالة 2")
تأكد_يساوي(ف("loop forest star forest"), ["TSEROF", "TSEROF", "RATS", "POOL"], "حالة 3")
تأكد_يساوي(ف("radar summer eye bridge kayak rocket dog"), ["TEKCOR", "REMMUS", "RADAR", "KAYAK", "GOD", "EYE", "EGDIRB"], "حالة 4")
تأكد_يساوي(ف("window noon summer list yellow cloud"), ["WOLLEY", "WODNIW", "TSIL", "REMMUS", "NOON", "DUOLC"], "حالة 5")
