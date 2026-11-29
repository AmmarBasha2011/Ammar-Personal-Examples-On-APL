# مثال 981006 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981006-words-late-twice-sorted.apl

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
    لو w[0] >= "m":
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("moon bridge"), ["moonmoon"], "حالة 2")
تأكد_يساوي(ف("noon garden brown light tent"), ["noonnoon", "tenttent"], "حالة 3")
تأكد_يساوي(ف("market brown banana over moon silver bridge star"), ["marketmarket", "moonmoon", "overover", "silversilver", "starstar"], "حالة 4")
تأكد_يساوي(ف("loop summer tree planet cloud list"), ["planetplanet", "summersummer", "treetree"], "حالة 5")
