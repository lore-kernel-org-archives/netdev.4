Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356232;
	b=2gVygLo4ArMQNIaGUCsR1T5gju1ezzlZ39937+HdKBrqQscQuUuzOqC/VfgIcKj99VyA
	 +2gT/pNT1GtbDmwVpnwR7bClH23C/qh9v5rih6W19kDaxX8qCF+nLc/YX4uongHW1CzYw
	 R8zSFsswoc9B37DFh34vYopVNvZ/saR2vfIf9kmg9YM7INXyJPjICDgrqMT5T9t5lB3vu
	 9MriURLLQzFHuUcApTrJibPsTL6u4HoH2YmknNfcQXTdc7OBW7IorCLw4aDL74zds61+J
	 6r6cBWRNugxi/rsm+UtuACaGq9koD81KD8t2umW0l1b/+bhQoasWy+BkXqrK2w9KPbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356232;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gMKKKsI9j+EjAL5dTxMT8K/NcRTDrTzZ1G058q0aRK4=;
	b=v4KTG3CIbEk0Ck9m4ZfYfBGh76d/w2yBLPm32HkOW5NP4poau5S3BqJ6MFssK8eG8sA6
	 N3qbcxQyXG+AWJeZs3MSPhGQDKckIjBwhiafdH1EHwFIcR/pcmk52kbfRQY9TyXEH03rN
	 bc4jyBPKfwCIB6BTCL4rdn4FKcIu+VT9tP74oX5FdZ1bzSflBXOyN6vEuuoBFBqinZBTm
	 nmH7YdmIIwHoQUY3GAKbLJknY6TwCdcvUJUtwDdGsUAzH0HTx9GyVXaMlzuklzUkVNdoD
	 P+3BYndG9faS3Fn/acmE1h+IpRINAgvXHLh7Y/7wzomX5YK1AkEVCJSiFefHKjMjdeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=OUeYJz83;
	arc=none smtp.remote-ip=185.70.43.18
Received: from mail-4318.protonmail.ch (mail-4318.protonmail.ch [185.70.43.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C1F606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 07:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9C1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=OUeYJz83
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798356228; x=1798615428;
	bh=gMKKKsI9j+EjAL5dTxMT8K/NcRTDrTzZ1G058q0aRK4=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=OUeYJz83YT3w0UB/aNhMV9Z1zxDOq7mzoUXLm0RaJzITTdMFmFmkobbiPgWZmFIhl
	 9s6ubRWujt26ewNwgjrRuHFDQXSmNCD83E1oZ6+ZOgHatyw0jtDE4WqfraG7VLrZl8
	 WnxIqNj5VIlDVONawrpmLX3EPj7Cn7xPQVXMviCAKrjiqwG574jHhtdgzKlh7igZsC
	 UguR8OGMFVKH4h4vmowU6cvwLUnlK3xTYjhOhFbii1mrrm9A5/6252u2c1adwagq0C
	 F0uCwSorlLRX97TKnbNozA/6Lw27h269Cr8oSREivHzLbCYVkeEGPwcBLQ7mipiHi7
	 huyrnfnufcX0g==
Date: Sun, 27 Dec 2026 07:23:45 +0000
To: netdev@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Sridhar Samudrala <sridhar.samudrala@intel.com>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Subject: [PATCH net] net: failover: include the network namespace in slave lookup
Message-ID: <20261227.bug108.f36e7f09217db6ab@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: a3f59380feb1faf509ece428b3cf64fb28f18b27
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

The failover list is global, but failover_get_bymac() matches only the
permanent MAC address. A device registered in another network namespace
can therefore match a failover device in the original namespace.

Moving a primary device to another netns generates unregister and
register notifications. The latter can attach it to the original
failover device again, including installing that device's RX handler.
Packets received in the new namespace can then be redirected to the
failover device in the original namespace.

Pass the slave's netns to failover_get_bymac() and require both the
namespace and permanent MAC address to match. Apply this to registration,
unregistration, link changes and name changes. This also agrees with
failover_existing_slave_register(), which walks only the failover
device's namespace.

This issue was found with static analysis.

Fixes: 30c8bd5aa8b2 ("net: Introduce generic failover module")
---
LLM assistance was used for the patch and commit message.

 net/core/failover.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/net/core/failover.c b/net/core/failover.c
index 4c3894a..67c6726 100644
--- a/net/core/failover.c
+++ b/net/core/failover.c
@@ -14,11 +14,13 @@
 #include <linux/if_vlan.h>
 #include <net/netdev_lock.h>
 #include <net/failover.h>
+#include <net/net_namespace.h>
=20
 static LIST_HEAD(failover_list);
 static DEFINE_SPINLOCK(failover_lock);
=20
-static struct net_device *failover_get_bymac(u8 *mac, struct failover_ops =
**ops)
+static struct net_device *failover_get_bymac(struct net *net, const u8 *ma=
c,
+=09=09=09=09=09     struct failover_ops **ops)
 {
 =09struct net_device *failover_dev;
 =09struct failover *failover;
@@ -26,7 +28,8 @@ static struct net_device *failover_get_bymac(u8 *mac, str=
uct failover_ops **ops)
 =09spin_lock(&failover_lock);
 =09list_for_each_entry(failover, &failover_list, list) {
 =09=09failover_dev =3D rtnl_dereference(failover->failover_dev);
-=09=09if (ether_addr_equal(failover_dev->perm_addr, mac)) {
+=09=09if (net_eq(dev_net(failover_dev), net) &&
+=09=09    ether_addr_equal(failover_dev->perm_addr, mac)) {
 =09=09=09*ops =3D rtnl_dereference(failover->ops);
 =09=09=09spin_unlock(&failover_lock);
 =09=09=09return failover_dev;
@@ -56,7 +59,8 @@ static int failover_slave_register(struct net_device *sla=
ve_dev)
=20
 =09ASSERT_RTNL();
=20
-=09failover_dev =3D failover_get_bymac(slave_dev->perm_addr, &fops);
+=09failover_dev =3D failover_get_bymac(dev_net(slave_dev),
+=09=09=09=09=09  slave_dev->perm_addr, &fops);
 =09if (!failover_dev)
 =09=09goto done;
=20
@@ -112,7 +116,8 @@ int failover_slave_unregister(struct net_device *slave_=
dev)
=20
 =09ASSERT_RTNL();
=20
-=09failover_dev =3D failover_get_bymac(slave_dev->perm_addr, &fops);
+=09failover_dev =3D failover_get_bymac(dev_net(slave_dev),
+=09=09=09=09=09  slave_dev->perm_addr, &fops);
 =09if (!failover_dev)
 =09=09goto done;
=20
@@ -143,7 +148,8 @@ static int failover_slave_link_change(struct net_device=
 *slave_dev)
=20
 =09ASSERT_RTNL();
=20
-=09failover_dev =3D failover_get_bymac(slave_dev->perm_addr, &fops);
+=09failover_dev =3D failover_get_bymac(dev_net(slave_dev),
+=09=09=09=09=09  slave_dev->perm_addr, &fops);
 =09if (!failover_dev)
 =09=09goto done;
=20
@@ -168,7 +174,8 @@ static int failover_slave_name_change(struct net_device=
 *slave_dev)
=20
 =09ASSERT_RTNL();
=20
-=09failover_dev =3D failover_get_bymac(slave_dev->perm_addr, &fops);
+=09failover_dev =3D failover_get_bymac(dev_net(slave_dev),
+=09=09=09=09=09  slave_dev->perm_addr, &fops);
 =09if (!failover_dev)
 =09=09goto done;
=20

