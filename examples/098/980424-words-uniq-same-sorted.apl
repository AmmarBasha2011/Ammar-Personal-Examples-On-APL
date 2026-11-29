# مثال 980424 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980424-words-uniq-same-sorted.apl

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
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak quick silver"), ["quick", "silver"], "حالة 2")
تأكد_يساوي(ف("tent brown silver banana"), ["brown", "silver"], "حالة 3")
تأكد_يساوي(ف("window star item jumps moon brown winter level"), ["brown", "item", "jumps", "star", "winter"], "حالة 4")
تأكد_يساوي(ف("yellow yellow eye the loop winter dog data noon"), ["dog", "the", "winter"], "حالة 5")
