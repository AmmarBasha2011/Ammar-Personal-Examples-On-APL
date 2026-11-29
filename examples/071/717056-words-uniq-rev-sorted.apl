# مثال 717056 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717056-words-uniq-rev-sorted.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("river level eye"), [], "حالة 2")
تأكد_يساوي(ف("quick level tree forest radar"), ["kciuq", "tserof"], "حالة 3")
تأكد_يساوي(ف("apple moon rocket code light fox"), ["edoc", "tekcor", "thgil", "xof"], "حالة 4")
تأكد_يساوي(ف("level tent market ocean purple garden moon summer"), ["naeco", "nedrag", "tekram"], "حالة 5")
