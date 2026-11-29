# مثال 717063 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717063-words-uniq-rev-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow bridge"), ["egdirb"], "حالة 2")
تأكد_يساوي(ف("list orange eye tent over radar"), ["tsil", "revo", "egnaro"], "حالة 3")
تأكد_يساوي(ف("rocket yellow loop purple stone window radar tent"), ["tekcor", "enots"], "حالة 4")
تأكد_يساوي(ف("planet night over fox apple item level kayak fox"), ["xof", "xof", "thgin", "tenalp", "revo", "meti"], "حالة 5")
