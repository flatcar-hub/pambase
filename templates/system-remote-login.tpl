auth		include		system-login
account		include		system-login
password	include		system-login

{% if selinux %}
session		include		system-selinux
{% endif %}
session		include		system-login
{% if not minimal %}
session		include		system-postlogin
{% endif %}
