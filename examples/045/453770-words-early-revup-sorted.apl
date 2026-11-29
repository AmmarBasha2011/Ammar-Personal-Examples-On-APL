# مثال 453770 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453770-words-early-revup-sorted.apl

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
    لو w[0] < "m":
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent summer rocket"), [], "حالة 2")
تأكد_يساوي(ف("kayak quick jumps pencil kayak"), ["KAYAK", "KAYAK", "SPMUJ"], "حالة 3")
تأكد_يساوي(ف("code purple night item river"), ["EDOC", "METI"], "حالة 4")
تأكد_يساوي(ف("kayak kayak moon window forest window"), ["KAYAK", "KAYAK", "TSEROF"], "حالة 5")
