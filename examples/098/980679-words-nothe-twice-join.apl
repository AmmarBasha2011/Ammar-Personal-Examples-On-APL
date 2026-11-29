# مثال 980679 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980679-words-nothe-twice-join.apl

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
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("stone yellow eye"), "stonestone yellowyellow eyeeye", "حالة 2")
تأكد_يساوي(ف("kayak kayak planet night"), "kayakkayak kayakkayak planetplanet nightnight", "حالة 3")
تأكد_يساوي(ف("list kayak tent night light cloud winter"), "listlist kayakkayak tenttent nightnight lightlight cloudcloud winterwinter", "حالة 4")
تأكد_يساوي(ف("eye river bridge data tree the lazy ocean loop"), "eyeeye riverriver bridgebridge datadata treetree lazylazy oceanocean looploop", "حالة 5")
