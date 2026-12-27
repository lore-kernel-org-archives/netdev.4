Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356771;
	b=A6ibcSDFqTDmCliqDaY5o0XFhSkCn+IfmmLCNM9xw7SUnY4BXzAsUSXBblAFoAD544qa
	 NVmSnC2IQF6249bLlEZqod/4vowP+S0SZExMQty3xzgzx+/obZTAqxHHxBsVyYcBUBre6
	 agbT+kgJFnJvfDbQyerfTp+F6KBqoB7Q97qVBkG9VLTaRFgt9xPvGBcxoKgoKsG/mekAE
	 8jeopzJJkGspoCSLShT1SKR4YooIPm8VEWYAbQxQzn3Rn0YTejpVRq0gOkmZWmED9iwmF
	 LfYxybfigjj5Z5lXCsYUCxNvpEgFu1cfy7Z77GWoz2//ve83XqY/NUEDCewfZlQ5DcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356771;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8ruIZMMPoi0zMBwuFmKzLqnmsQ9JCczwo+d+ScofOX8=;
	b=DtZV3UraYBydRiOWic0HsybMM1sS2+LcZ5k0P5vk54aVp5WG+f1do5Wiwqj4Wuz8A0tV
	 d/M8dFJOMT8iILoOQh2Uw4+xYTfBYcvEleoDk83a9CGSoMe/KdFeHZYAZMOG81/w1cIes
	 6XPo/y2SZ+fYhv0aMFmhpEDpnbCovtjlSB2AzxJQrrgd+6n1TC6HX60ytOY5keXSlKtzy
	 NOXvMmDFOs87KSn4QjWUbNg2ZAEGV6CmOEhDjHRjLiZxGYdFzlQVHwlNR/fxKScm2Zi4a
	 0oCzQZYIn6/O0ALsVyIKBhygkeTFw9CggwaK4nhdEBPk52S8A9YLhgm55aWU7Dqgmgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=GRXKxwZT;
	arc=none smtp.remote-ip=109.224.244.21
Received: from mail-24421.protonmail.ch (mail-24421.protonmail.ch [109.224.244.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5257F606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 07:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5257F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=GRXKxwZT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798356768; x=1798615968;
	bh=8ruIZMMPoi0zMBwuFmKzLqnmsQ9JCczwo+d+ScofOX8=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=GRXKxwZTLoQ4XRClNX1bikr7l7opMKYCx6raL8jcPYxsuVJKg4Qqh9SL4bpH5bcEs
	 dZP1f2KPNu4IiWBo11zDjGsB3ZAMZ68uu/zKT12mN7r1awFA2JUV8koG8iO+dxrA2C
	 +tlZVpe0O049xXc0XEeRRIEVQhLUeWVppiZHytvgiU2f0w6ogw/ldYx+rYhXmIlKTh
	 yEO81XM18jop+0D7uISzXCaL+ExJqCbCkzI+6YKZQCNXN3uITLslqMMR/wy7Xs9Xfg
	 gqdCfM/oj4DM9W7XeUjFHps0a6w2/kEtt2acIXTQhbOC39UsitjTJvz8filY2UmV6m
	 WXYm9nqmCxvcA==
Date: Sun, 27 Dec 2026 07:32:43 +0000
To: netdev@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Vladimir Oltean <vladimir.oltean@nxp.com>, UNGLinuxDriver@microchip.com, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net] net: mscc: ocelot: unlink MDB entries before freeing them
Message-ID: <20261227.bug36.7bce56de86093b18@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: fdd815f778360930584533f473415d27cbfa5060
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

ocelot_port_mdb_add() links a new multicast entry before allocating its
PGID. If the allocation fails, it frees the entry without removing it
from ocelot->multicast. Updating an existing entry has the same failure
path. A later MDB lookup or migration then follows the freed list node.

ocelot_migrate_mc() also frees a linked entry when allocation of a
replacement PGID fails. Both paths must unlink the entry before freeing
it. For an existing or migrating entry, the old hardware entry and PGID
have already been removed before this allocation attempt.

This issue was found with static analysis.

Fixes: e5d1f896fd1a ("net: mscc: ocelot: support L2 multicast entries")
Fixes: 28de0f9fec5a ("net: dsa: felix: perform MDB migration based on ocelo=
t->multicast list")
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
LLM assistance was used for the patch and commit message.

 drivers/net/ethernet/mscc/ocelot.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/mscc/ocelot.c b/drivers/net/ethernet/mscc=
/ocelot.c
index 90d57eb..54fcbb9 100644
--- a/drivers/net/ethernet/mscc/ocelot.c
+++ b/drivers/net/ethernet/mscc/ocelot.c
@@ -2174,6 +2174,7 @@ int ocelot_port_mdb_add(struct ocelot *ocelot, int po=
rt,
 =09=09dev_err(ocelot->dev,
 =09=09=09"Cannot allocate PGID for mdb %pM vid %d\n",
 =09=09=09mc->addr, mc->vid);
+=09=09list_del(&mc->list);
 =09=09devm_kfree(ocelot->dev, mc);
 =09=09return PTR_ERR(pgid);
 =09}
@@ -2426,6 +2427,7 @@ static int ocelot_migrate_mc(struct ocelot *ocelot, s=
truct ocelot_multicast *mc,
 =09=09dev_err(ocelot->dev,
 =09=09=09"Cannot allocate PGID for mdb %pM vid %d\n",
 =09=09=09mc->addr, mc->vid);
+=09=09list_del(&mc->list);
 =09=09devm_kfree(ocelot->dev, mc);
 =09=09return PTR_ERR(pgid);
 =09}

