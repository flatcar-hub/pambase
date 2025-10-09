{% if shells %}
auth		required	pam_shells.so {{ debug }}
{% endif %}
auth		required	pam_nologin.so
auth		include		system-auth

account		required	pam_access.so {{ debug }}
account		required	pam_nologin.so
account		required	pam_time.so
account		include		system-auth

password	include		system-auth

session		optional	pam_loginuid.so
session		required	pam_env.so envfile=/etc/profile.env {{ debug }}
session		required	pam_namespace.so
session		optional	pam_keyinit.so force revoke
session		include		system-auth

{% if systemd %}
-session	optional	pam_systemd.so
{% endif %}

{% if elogind %}
-session	optional	pam_elogind.so
{% endif %}

{% if openrc %}
-session	optional	pam_openrc.so
{% endif %}
