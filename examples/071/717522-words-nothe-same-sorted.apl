# مثال 717522 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717522-words-nothe-same-sorted.apl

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
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge bridge cloud"), ["bridge", "bridge", "cloud"], "حالة 2")
تأكد_يساوي(ف("list garden light jumps ocean cloud"), ["cloud", "garden", "jumps", "light", "list", "ocean"], "حالة 3")
تأكد_يساوي(ف("cloud fox jumps list kayak planet winter list"), ["cloud", "fox", "jumps", "kayak", "list", "list", "planet", "winter"], "حالة 4")
تأكد_يساوي(ف("eye bridge bridge loop silver cloud brown orange"), ["bridge", "bridge", "brown", "cloud", "eye", "loop", "orange", "silver"], "حالة 5")
