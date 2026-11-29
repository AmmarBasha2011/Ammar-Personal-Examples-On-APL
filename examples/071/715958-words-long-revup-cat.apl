# مثال 715958 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق العكس بحروف كبيرة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter long, map revup, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715958-words-long-revup-cat.apl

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
      r.أضف(w[::-1].علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer star"), "REMMUSRATS", "حالة 2")
تأكد_يساوي(ف("banana purple bridge data"), "ANANABELPRUPEGDIRBATAD", "حالة 3")
تأكد_يساوي(ف("ocean garden list rocket banana rocket"), "NAECONEDRAGTSILTEKCORANANABTEKCOR", "حالة 4")
تأكد_يساوي(ف("window star yellow window window banana"), "WODNIWRATSWOLLEYWODNIWWODNIWANANAB", "حالة 5")
