Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693529;
	b=QShLgwAXa+JTwgHcF/pMjoXTailSRTUScmJCT/AG16pbmtzWlfkBviaK6jCGOEnYWD4x
	 k+NKS//UQohMW1m2qqZXX/9yNZFXi1Yy+jmChTOPuT2XE8mIJOXjs3AFnLYv3qrFmd1B2
	 YC0FWJeY9rGdTb62YR2eVSbk/Mu3VXARqEpEGDqFoO1P/TF4W175O1M22bD6M1pnOHd+N
	 z3Y1jG4Ig481U04Y9AzM49XEoA6u3VTLK2inaA7pZcbFlXRRjhe63OFGK0zvyepVLT6nA
	 KiJ7+8F/HAdBn6WCxkag2BaxXOsGpABWM46kltL0OZGfdY+pcML6/d9ir2lcI/tJshQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693529;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=9PgF68pIZO7TWwXqd9Z6bv1sizKQqu2Psv3GDhM6+Xs=;
	b=md9PWAfDhw29il3BIpOUPVDZCmj3Wv/m088QDxWFF1o6bxDkGMwiEF+pRonuKl2F3YBm
	 AS03IT847OVZY482zoTeTku/KC79hf1ntd3KqSUthJZPX3FgQyy2K799OwA1SffK2rMxb
	 OiW1J0NL6Kr2NfNsZwAq4r7Zzk9v+KME5ax4JiVdGqFC0IvQ5PRd2AHzSowcyI+pCXhty
	 uHLCDYNuLa7hScmdm10qaMEAo8rO9AchEF13yMB4TXonajO+YC7Xd20oqrn2Z11RvdeNA
	 jgDYiXtSXGkRgrn3/BfwM8/5nUcV7RidD+SvNAdX2j8J/asCY+hiYQdKe6KxmmTaSmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b="gK/Iutow";
	arc=none smtp.remote-ip=79.135.106.105
Received: from mail-106105.protonmail.ch (mail-106105.protonmail.ch [79.135.106.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BF7606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 05:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67BF7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=gK/Iutow
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798693524; x=1798952724;
	bh=9PgF68pIZO7TWwXqd9Z6bv1sizKQqu2Psv3GDhM6+Xs=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=gK/IutowKJRUdD5oMZIXhFUicwVhQjnKK3uoEKaqsq+rbZ0diHpdS7LW+uSs2t/zr
	 Dsb5cnZtkSYis+Hh+mjH5svU1xBJAsKlKHyGMA3r9ZGxSyeRBWOSens095mC+LxDjD
	 Msdi4JCkz35lb4lc4P/yYOxaNdDfGfmXatT2E+O61iFJWbNpr3RKcRu68/K+yS/PT+
	 jjnJ/0vY4icZ34kbrtB+ghcAJ7wgMT6V+Wni8OSaVGecBJFmoLasYUtHkX+xt/p/9i
	 jB2OUPdq6h2NSw4z/pBXCAI/OcbEUy71nZP0I2LZhSnr6cA1xcUeeRJA++B9OWEJ0B
	 G6brPhwkunt5g==
Date: Thu, 31 Dec 2026 05:05:18 +0000
To: netdev@vger.kernel.org, linux-atm-general@lists.sourceforge.net
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Chas Williams <3chas3@gmail.com>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Subject: [PATCH net v2] atm: br2684: scope device name lookup to the socket netns
Message-ID: <20261231.bug109.v2.signoff.c370239d248db3e9@jaeyeong.cc>
In-Reply-To: <20261227.bug109.0557ad9597c32ef4@jaeyeong.cc>
References: <20261227.bug109.0557ad9597c32ef4@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: b7ee8f3d8ad18305f631a03045fd2e71594cb170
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

br2684_find_dev() searches a global device list. Its name lookup does
not check the device's network namespace, although device names are
unique only within a namespace.

Move nas0 to another namespace and create a new nas0 in init_net. An
ATM_SETBACKEND request that selects nas0 by name can then attach its VCC
to the moved device, which appears first in the global list. Traffic
from that namespace uses the VCC intended for the new init_net device.
The filter ioctl uses the same lookup.

Pass the ATM socket's namespace to br2684_find_dev() and check it when
matching a name. PVC sockets are currently restricted to init_net.
Keep the numeric lookup unchanged because br2684 device numbers are
allocated globally. Check for a failed lookup before converting the
device to its private data in the filter path.

This issue was found with static analysis.

Fixes: ce286d327341 ("[NET]: Implement network device movement between name=
spaces")
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
Changes in v2:
- Add the missing Signed-off-by trailer.
- No code changes; this resend only corrects the missing sign-off.

LLM assistance was used for the patch and commit message.

 net/atm/br2684.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/net/atm/br2684.c b/net/atm/br2684.c
index 05712c2..27c43f3 100644
--- a/net/atm/br2684.c
+++ b/net/atm/br2684.c
@@ -121,7 +121,8 @@ static inline struct br2684_vcc *list_entry_brvcc(const=
 struct list_head *le)
 }
=20
 /* Caller should hold read_lock(&devs_lock) */
-static struct net_device *br2684_find_dev(const struct br2684_if_spec *s)
+static struct net_device *br2684_find_dev(struct net *net,
+=09=09=09=09=09  const struct br2684_if_spec *s)
 {
 =09struct list_head *lh;
 =09struct net_device *net_dev;
@@ -136,7 +137,8 @@ static struct net_device *br2684_find_dev(const struct =
br2684_if_spec *s)
 =09case BR2684_FIND_BYIFNAME:
 =09=09list_for_each(lh, &br2684_devs) {
 =09=09=09net_dev =3D list_entry_brdev(lh);
-=09=09=09if (!strncmp(net_dev->name, s->spec.ifname, IFNAMSIZ))
+=09=09=09if (net_eq(dev_net(net_dev), net) &&
+=09=09=09    !strncmp(net_dev->name, s->spec.ifname, IFNAMSIZ))
 =09=09=09=09return net_dev;
 =09=09}
 =09=09break;
@@ -368,9 +370,12 @@ static int br2684_setfilt(struct atm_vcc *atmvcc, void=
 __user * arg)
 =09=09 * This is really a per-vcc thing, but we can also search
 =09=09 * by device.
 =09=09 */
+=09=09struct net_device *net_dev;
 =09=09struct br2684_dev *brdev;
+
 =09=09read_lock(&devs_lock);
-=09=09brdev =3D BRPRIV(br2684_find_dev(&fs.ifspec));
+=09=09net_dev =3D br2684_find_dev(sock_net(sk_atm(atmvcc)), &fs.ifspec);
+=09=09brdev =3D net_dev ? BRPRIV(net_dev) : NULL;
 =09=09if (brdev =3D=3D NULL || list_empty(&brdev->brvccs) ||
 =09=09    brdev->brvccs.next !=3D brdev->brvccs.prev)=09/* >1 VCC */
 =09=09=09brvcc =3D NULL;
@@ -548,7 +553,7 @@ static int br2684_regvcc(struct atm_vcc *atmvcc, void _=
_user * arg)
 =09 */
 =09atomic_set(&brvcc->qspace, 2);
 =09write_lock_irq(&devs_lock);
-=09net_dev =3D br2684_find_dev(&be.ifspec);
+=09net_dev =3D br2684_find_dev(sock_net(sk_atm(atmvcc)), &be.ifspec);
 =09if (net_dev =3D=3D NULL) {
 =09=09pr_err("tried to attach to non-existent device\n");
 =09=09err =3D -ENXIO;

