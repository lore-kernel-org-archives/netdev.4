Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649765;
	b=YKHn7X2FShLMsKVTKEzvoqwHbeXk6sAPUKuTqK42l2Rf5VPxm6PnVM1MiGLXvhyp6XM/
	 tB/FMjOzKbZFwhSSMHNwu8m2IkutsYB6jNqGJnpe6H/xCseUjvOP5VTdjHzi9JdHzEJwg
	 9YfZsGhyGaTZUdqWqg0f/OPpqDvkeRl8neK+KdqlUf9dufa4tnFGrcq2ntf44UDNdeUqG
	 j6YPy39iE4cIi9OeISkejiYqftoSAKwjWNyAd7Y9iyMAiASXdARx8rZhKXJcX4VJMIe7o
	 vnhwAZH5Xo4vbD/nsesqt6KjNZbCxLIK7kCkqWvhJrr8O1f2QAjfR+CEWO83d3UHOww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649765;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8OLzaFakT2frlYaSPH56D9yHx2nmB0+P4nx8aYpijWw=;
	b=ZB5NHcEfCmcfOmT9HPT1jyAKa7viRzClVy35nDAIMZbIvqg5zWj+Gf5i2de0d/iEwUhy
	 52oXGvrjMHJWjjnz5erz4Hia4k7IG+FZqz3f72wIJJH8OrNWGr+1jDaY3XW8ZgD7zKKN6
	 JGzXfMGOI7WTOHtcEfZJDLwDpEyD9uxftj15NbNlVheuaA+u8agR/xm+OAA33NTK62Doy
	 GnFFEm0rcxszFR+O/RC0gAO9wGcDgulMGiZz4J7TnSO8EJa99EzevKCVGrZ9hrWWCvNo3
	 /MPuh6hygO6VJ3H//Knt3JvxCFWjyUH/4gjq/QSSzun4J8d14KZlbijqixaSmE4rhsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=QLcOyWxC;
	arc=none smtp.remote-ip=79.135.106.25
Received: from mail-10625.protonmail.ch (mail-10625.protonmail.ch [79.135.106.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB4E606A689
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 13:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DB4E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=QLcOyWxC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1796649755; x=1796908955;
	bh=8OLzaFakT2frlYaSPH56D9yHx2nmB0+P4nx8aYpijWw=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=QLcOyWxC0OKUFIlBKjpvMCAJS1ZyGhC4fqoPJ60FLCbnUHck6XX/odhx9JqNP55q8
	 GPZuJwNdjqGax92SrkzI5Ez040POhLLNKFn8Ajt+Zyzby+TnqWvrEkR7klXJ4eRnaH
	 lXnCmHzKMRCKuFij1rH33XzlHGVnGchr8jg2hyG80EhMvpdHHllJbN/X1ICrWEVGcG
	 slXNWPqxf2kynC4mVWfcJOZ2KvkkXCoYpI91QKdhqOu7wRtW6IBzz7CkZmOGK8+qWr
	 kx7Xu43d7Xvco5TXqVhFnRQIr5xBnVUwWwi4lfxgMv9LAAJn+0c9e3vLQnEnhHNrD6
	 Y+LGXzGdOmjUg==
Date: Mon, 07 Dec 2026 13:22:27 +0000
To: Martin Schiller <ms@dev.tdt.de>
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: "David S.Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, linux-x25@vger.kernel.org, netdev@vger.kernel.org
Subject: [PATCH net] net: x25: serialize route updates with device teardown
Message-ID: <179664974081.59020.2605713911817216042@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: aff49fac4bd5344b7305049e9d3b2fccb2e67982
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

X.25 routes keep a net_device pointer without holding a device
reference.  They are removed on NETDEV_DOWN, but x25_route_ioctl() checks
IFF_UP and inserts the route without RTNL.  Device teardown can therefore
remove existing routes between the check and insertion, leaving the newly
inserted route to outlive the device.  Reading /proc/net/x25/route then
dereferences the freed net_device.

Hold RTNL across device lookup and route update so NETDEV_DOWN cannot
pass the check before insertion.  Also remove routes on
NETDEV_PRE_TYPE_CHANGE and NETDEV_UNREGISTER as a final teardown
safeguard.

Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
 net/x25/af_x25.c    | 1 +
 net/x25/x25_route.c | 6 +++++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/x25/af_x25.c b/net/x25/af_x25.c
index 802688d5ad568..4f8ed4cd33f21 100644
--- a/net/x25/af_x25.c
+++ b/net/x25/af_x25.c
@@ -228,6 +228,7 @@ static int x25_device_event(struct notifier_block *this=
, unsigned long event,
 =09=09=09break;
 =09=09case NETDEV_PRE_TYPE_CHANGE:
 =09=09case NETDEV_UNREGISTER:
+=09=09=09x25_route_device_down(dev);
 =09=09=09x25_link_device_down(dev);
 =09=09=09break;
 =09=09case NETDEV_CHANGE:
diff --git a/net/x25/x25_route.c b/net/x25/x25_route.c
index b28055f852df4..78772669ea412 100644
--- a/net/x25/x25_route.c
+++ b/net/x25/x25_route.c
@@ -14,6 +14,7 @@
=20
 #include <linux/if_arp.h>
 #include <linux/init.h>
+#include <linux/rtnetlink.h>
 #include <linux/slab.h>
 #include <net/x25.h>
=20
@@ -174,15 +175,18 @@ int x25_route_ioctl(unsigned int cmd, void __user *ar=
g)
 =09if (rt.sigdigits > 15)
 =09=09goto out;
=20
+=09rtnl_lock();
 =09dev =3D x25_dev_get(rt.device);
 =09if (!dev)
-=09=09goto out;
+=09=09goto out_unlock;
=20
 =09if (cmd =3D=3D SIOCADDRT)
 =09=09rc =3D x25_add_route(&rt.address, rt.sigdigits, dev);
 =09else
 =09=09rc =3D x25_del_route(&rt.address, rt.sigdigits, dev);
 =09dev_put(dev);
+out_unlock:
+=09rtnl_unlock();
 out:
 =09return rc;
 }
--=20
2.43.0


