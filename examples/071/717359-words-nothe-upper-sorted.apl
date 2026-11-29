# مثال 717359 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717359-words-nothe-upper-sorted.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple star"), ["APPLE", "STAR"], "حالة 2")
تأكد_يساوي(ف("data the item code window winter"), ["CODE", "DATA", "ITEM", "WINDOW", "WINTER"], "حالة 3")
تأكد_يساوي(ف("cloud list silver silver jumps"), ["CLOUD", "JUMPS", "LIST", "SILVER", "SILVER"], "حالة 4")
تأكد_يساوي(ف("bridge brown noon code purple planet pencil rocket silver"), ["BRIDGE", "BROWN", "CODE", "NOON", "PENCIL", "PLANET", "PURPLE", "ROCKET", "SILVER"], "حالة 5")
