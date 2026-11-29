# مثال 717460 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717460-words-nothe-twice-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star window"), ["windowwindow", "starstar"], "حالة 2")
تأكد_يساوي(ف("river silver tent noon"), ["tenttent", "silversilver", "riverriver", "noonnoon"], "حالة 3")
تأكد_يساوي(ف("tent bridge yellow moon kayak"), ["yellowyellow", "tenttent", "moonmoon", "kayakkayak", "bridgebridge"], "حالة 4")
تأكد_يساوي(ف("winter river night ocean quick jumps market summer"), ["winterwinter", "summersummer", "riverriver", "quickquick", "oceanocean", "nightnight", "marketmarket", "jumpsjumps"], "حالة 5")
