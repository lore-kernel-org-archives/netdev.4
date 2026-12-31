Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693453;
	b=AVP5+rOb7/wB7M+R3U0M2amAtOPHcat4OkjufXq1F6ZrlPy02Y6zACG1VyDvlFCW0I1W
	 Wo66KZoe29ApZcvob63kBzQhLERlCPy5AGScPn32AsGTmkvVJQ08O94nT3ECELRP5jtsi
	 Sz3lWP3n8JHPcUo4gVIFPTwJI0/Do+dRlQEHFsRyDMKGTFI775tHszB4PmaNRsGux+Wkz
	 gV7nme6+r4uwTUL2UWPpa7x5e6KfY8KNj5Y8fHijJvboo+HmG3mAIaOTQyPtEpQvTmL5d
	 KiJD4OGexMZifx1dNS+hVKMwL+MY9jHt5BTZg9EK7aIPqaWlRlnGcqhA0+L7IAjd/RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693453;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=wTxrHW8uQXURvSv+hetdg2GVXOq/3LYThKqwMCrxjs4=;
	b=j85y9jPgS0UKanqwMfOEjWm/nN1p3LdjpG2TN6BLffPJAn3iHbQw5UfCQOz9oomxWYdt
	 vH200rMLV8z26VY4yPhYhPv+Ed+PAa91ZUrr+kwUjlTcqmQD9ryWaa+69SWjpnqmMZZSz
	 eM/s3SZTQ7hrBcFhF2n8iT0e800fGCCuB/Bc+cKzcXXjY7YngHwaM7RIZqBJVY/ujajAr
	 f9TQfRsaEqdo9qqrTuM5MdbSbExzY424AG1wsKAtHIZjQ+19HURiEyrS2+D4yD4YJS6+9
	 YMuiq7TZppxYZzS716tI0BcT1G9js4Kfo+1YmEvEkL/fcuFfL0VEZ/MUyvPvAT8cP+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=H2SHJHF9;
	arc=none smtp.remote-ip=185.70.43.23
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC7D5606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 05:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC7D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=H2SHJHF9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798693451; x=1798952651;
	bh=wTxrHW8uQXURvSv+hetdg2GVXOq/3LYThKqwMCrxjs4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=H2SHJHF9JG/r+0QWshXGMY1vH5b0L6ogu7xi8guDZubCkszSGHsxHpnS5erA5brnt
	 NxzJwVeM2GVP8zXGqKh1g7UEJIFFPhfuR8M2/zkqcjFR8r/EmlSPuST6MvQxFF9IdD
	 74wHCY1mltcpbQh1AUQ0U0fRuA0zRbmISR1o5d4rZBfSNODxyqzxWAOZiHlmbl9gqF
	 gQfTiq1nI4yZAk92U4m7Xtgg4m9smcw2MjWTDlzxZ4rqLFCw7IhbRZvNRziRGUBS7k
	 jdMFm9K/DSrwD6LIWab07i/FEi4BlGSL3Bp1heWhqeXAlkBZ4vhqX8jADQDz+82YKu
	 r310YqW6l2IMw==
Date: Thu, 31 Dec 2026 05:04:04 +0000
To: netdev@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Sridhar Samudrala <sridhar.samudrala@intel.com>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Subject: [PATCH net v2] net: failover: include the network namespace in slave lookup
Message-ID: <20261231.bug108.v2.signoff.b3d9f589e60605fc@jaeyeong.cc>
In-Reply-To: <20261227.bug108.f36e7f09217db6ab@jaeyeong.cc>
References: <20261227.bug108.f36e7f09217db6ab@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: b1e2e09a3fa29ff2b161929efc22c31482e8d063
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
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
Changes in v2:
- Add the missing Signed-off-by trailer.
- No code changes; this resend only corrects the missing sign-off.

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

