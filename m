Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190986;
	b=ZkCks1xxSWZlYBPKmAZarvX2gPRCiLnIyT7VW4jJV6g0V5LmcA5tm6f0C+bOuv8e9TNU
	 fuAYRbpmswfn1AeKKHP3Xl4igKbfxXO8M6jQzmYTk91RubfG3dUFTdvgIfjvFoNBQ6mae
	 k5THhjDc4IzKIQpHJeXoleffYVt+lGNueF+jKazr/NsC+g8jQQKRccPdHXaldjRa7AXcI
	 RvPyHneAaJXBTLgazjOkHme/ZWm9W3K8nzQzBye+TKefrjZ6jFfvEHdXPFxZ8x7jzHHCn
	 nA92rvOOZIesZlGCfc41km+9eRRIz+0Z9BD81+cGeBfE5FZ7DmrCShAcV/97glORymw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RnoTBbmdb872wMufpDvsJVf8cowU+G1z3JJig6s6khc=;
	b=XDz5GYwmsA06olvkOwsAgjyHv9DfgZaceFFiqFRk6x5pJdEwI08R1jou/SCTwFvYy7Fg
	 dNU8oFOW1+C/q0nP9tIw+/8CnUuJuxxYgQjfq9MQ3Jwnyf58cRvnyEoR48Kux7YE5BP+O
	 AMZnA5TlaKi2KOtX+7Y+bNZO9/Hr9/eE+abQzp4zbglYCrASS4nNQNMTl2uk79BzUpAVx
	 yirUuSG8fe+bYfiTVdo2CTYYgoAQuW1J9K0rae6Frapvd1eQWxg0LdetR9x5aiP1kZE+m
	 POFcE/29K21h1oSYdINnf+zOAXIC5uqdIbtleYhEYR3UdkYyy7jINRNn9VY5Usm4/yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4LNH1v1;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9BB606A32E
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 19:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD9BB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4LNH1v1
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b62e916f9dso1546766c88.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 11:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190985; x=1797795785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RnoTBbmdb872wMufpDvsJVf8cowU+G1z3JJig6s6khc=;
        b=R4LNH1v10v/1sNv2jttgfR/WVP41Y1QF0mrOMvbUhVBowLqiBOo97sH2MuOSXkasnJ
         tWMecxVS5WGCYmI8j3Wl86oVa+KsiPjsbHP2IveRkFh5kWRgh5DW/iTrC7QQO1pePxQx
         p0C43s54fk8TEwnt6V+X+QwzdAeuFGVu6a64rtIORtEICmg+ofmn5wem85bb5HXaw22Z
         01/ZgJbCMygtJPanVvcOVKamPWEwAxFwMtfywbr8ihgz607e5oznqZ5j57gSPJilMPpW
         075WMuWIZiCP2fql3iTPZ7s1boXFEfYVPuCxtRMJEyDS8FH/2YvlxGBQSZ+TelbSEsDx
         7PRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190985; x=1797795785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RnoTBbmdb872wMufpDvsJVf8cowU+G1z3JJig6s6khc=;
        b=2QbA4+vuKZFQFz19Pl8rnhCdtFJKLJslF8GxZ8ppk+BWw2nrT+46PqjafrDyOHbw68
         TOBQ/EmoPgxEyiC9agO5mg5OEdAbuzHvy8BUItevE0bX77bejpzWUDmfHmLVMvsSP6Uq
         EgxUvdXgDBE/FsNyVNdSkLhs5EElE8aPAF3R56q6seFbU5qHCq8JPa6iGp/sfgCOzw57
         Vg5ayg4jh4ezSN6UQUgCF1KmPvtzFh+Oi1/YonYDHIK5+RL8ixY0OEBEvpxRB79h7obr
         gnmDE2BL4LKa3+rtwYU3nISkZOKgFiuHOsxT2rH5qJZ1yd2gV4sScdSsBF2sX/1z80/g
         pFkw==
X-Forwarded-Encrypted: i=1; AL+hErGqNurutu862C+5+s/s/RFFXgMy7ag8LF0lIloz4mnnBvfbIO1I7X96Dj4ITrlZTjSYZ+maUNI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtn4sdt2dIBEEQL+0KpZqb+pNomHvRE4eLRpzs2EqZv9BudFm9
	D1cDPcjxnTcWLPv8NM/qfDN1Cl/sQgDS2VEDaYYUIy+UGlOyPbC4ywIr
X-Gm-Gg: AZFdTZdJwzldq4Am3gQTnHxuVbxlxLDdKkDbbjyA1IDTyZrrdSuUAg4Cpehpu6fUxit
	FVq6JlSHX8QdGugD/ZPp9AA+GIIEFZTW8Fvkg0oEB+foZCFHtfDiFq2AU2DoLdD+SQ9JCoU+iv2
	xKW3NKhFfmuL9QeWrjBDPo0aHf3PatnP9SayPIizKAcyNtlZo2Jb/vPAkTplqgG3KOiLELDvXKJ
	2NBm5r48gM6VV2KU9N55kI9npdTffQtwubO0fmf5V496q9oE2Ge+fk82YQ28GovNiRZmIYh+6pI
	IbLpOr5Ai2egOCBxXEsKylhn/LfU6L9DE9p5qAdHSe01kKM2yfGjNFH5EXCR3hCHmJYc7hHDFbG
	HMDMmKVq2ATAC3FQm75JP6FPqUsusyV5NaD0un2hVo/usj1QQpPoa43Lnig5K88iCVuqLRxgWlD
	blwE9oMLpb7nnWEGejr4T6ZaAN/2k+5YWtFz7onA6ixPNlpBY0mAUQHkV6vaXV9cf3TjeSrSCKx
	AsPscFv73GtgbkvuYfAYoMr130jt7fbYdp9HCIoiWm3VirNqvKJJn+s/ewvboxW4OFQb+zSdnaO
	tegNURj3RT8oQrPR4LOumhAZtJJ2ZP8dtJAeRCzAPkh34Onk99mYZqCuU7JzL6dU1Y0KJ+Xrunu
	+0knoKYJ0OPo+X77MFjZFJYkonu9IjM/VSseX8F7yrW2f
X-Received: by 2002:a05:7300:238e:b0:386:9a67:3be with SMTP id 5a478bee46e88-389fc956773mr5110576eec.23.1797190984694;
        Sun, 13 Dec 2026 11:43:04 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm19839283eec.12.2026.12.13.11.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:43:04 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Vladimir Oltean <vladimir.oltean@nxp.com>,
	UNGLinuxDriver@microchip.com,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net 1/6] net: mscc: ocelot: skip the lowers of a LAG that do not offload it
Date: Sun, 13 Dec 2026 11:42:56 -0800
Message-ID: <20261213194301.3216915-2-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213194301.3216915-1-koralilgun@gmail.com>
References: <20261213194301.3216915-1-koralilgun@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Koral Ilgun <koral.ilgun@adtran.com>

ocelot_netdevice_lag_changeupper() and
ocelot_netdevice_lag_prechangeupper() run for each lower of a LAG, but
they do not check that the lower is an ocelot port. For a lower of
another driver, the test of ocelot_port->bond reads the private data of
that driver as an ocelot port.

Both loops also return at the first lower whose bond is not this LAG.
That lower can be a port of another driver, and the ocelot ports after
it then miss the event.

So when a LAG of a foreign port and an ocelot port, in that order,
joins a bridge, the ocelot port does not run
ocelot_netdevice_bridge_join(), and the bridge port of the LAG gets no
offload from it. When the ocelot port later leaves the LAG,
ocelot_netdevice_pre_lag_leave() unoffloads the LAG and, if no other
port offloaded it, hits WARN_ON(!p->offload_count) in
nbp_switchdev_del(). Then ocelot_netdevice_lag_leave() runs
ocelot_netdevice_bridge_leave() for a port that never joined the
bridge; for a VLAN-unaware bridge with no other ocelot port, this hits
WARN_ON(bridge_num < 0) in ocelot_vlan_unaware_pvid().

Skip a lower that is not an ocelot port, and go on with the next lower.
The test comes before netdev_priv(), so the loops no longer read the
private data of another driver. Both loops still return at an ocelot
port whose bond is not this LAG, and the loop of
ocelot_netdevice_lag_changeupper() still ends at the first port that
handles the event; "net: mscc: ocelot: walk all ports of a bridged LAG
and pass on errors" changes both.

Until then, for a LAG of a foreign port and an ocelot port, in that
order, the loop of ocelot_netdevice_lag_changeupper() now ends the
notifier chain at the ocelot port, as it already does for a LAG with the
ocelot port first.

This changes what a user sees for a LAG with hash TX and a lower of
another driver before an ocelot port: the ocelot port now joins the
bridge and offloads the LAG, as it does in a LAG with the ocelot port
first. If the other lower is a port of another switchdev driver that
also offloads the LAG, nbp_switchdev_add() returns -EBUSY for the
switch that offloads it second. The LAG then fails to join the bridge
if the driver of that switch passes the error on. ocelot passes the
error on only after "net: mscc: ocelot: walk all ports of a bridged LAG
and pass on errors", and from then on a LAG with the ocelot port first
fails in the same way.

Each Fixes tag names a commit that added a part of the two loops. The
first made the driver handle the events of a LAG for each lower without
a check of the lower. The second added the return at another lower to
ocelot_netdevice_lag_changeupper(), and the third added
ocelot_netdevice_lag_prechangeupper() with the same test.

Found by reading the source with Claude Code. Not triggered and not
reproduced. Compiled only (x86_64, W=1, sparse); no ocelot hardware.
Claude Code wrote the change and this changelog under my direction;
I reviewed both.

Fixes: 79267ae22615 ("net: mscc: ocelot: allow offloading of bridge on top of LAG")
Fixes: 81ef35e7619a ("net: ocelot: call ocelot_netdevice_bridge_join when joining a bridged LAG")
Fixes: 2f5dc00f7a3e ("net: bridge: switchdev: let drivers inform which bridge ports are offloaded")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 drivers/net/ethernet/mscc/ocelot_net.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
index 4d45e136f08f..cfb2d62baee0 100644
--- a/drivers/net/ethernet/mscc/ocelot_net.c
+++ b/drivers/net/ethernet/mscc/ocelot_net.c
@@ -1556,10 +1556,13 @@ ocelot_netdevice_lag_changeupper(struct net_device *dev,
 	int err = NOTIFY_DONE;
 
 	netdev_for_each_lower_dev(dev, lower, iter) {
-		struct ocelot_port_private *priv = netdev_priv(lower);
-		struct ocelot_port *ocelot_port = &priv->port;
+		struct ocelot_port_private *priv;
 
-		if (ocelot_port->bond != dev)
+		if (!ocelot_netdevice_dev_check(lower))
+			continue;
+
+		priv = netdev_priv(lower);
+		if (priv->port.bond != dev)
 			return NOTIFY_OK;
 
 		err = ocelot_netdevice_changeupper(lower, dev, info);
@@ -1593,10 +1596,13 @@ ocelot_netdevice_lag_prechangeupper(struct net_device *dev,
 	int err = NOTIFY_DONE;
 
 	netdev_for_each_lower_dev(dev, lower, iter) {
-		struct ocelot_port_private *priv = netdev_priv(lower);
-		struct ocelot_port *ocelot_port = &priv->port;
+		struct ocelot_port_private *priv;
+
+		if (!ocelot_netdevice_dev_check(lower))
+			continue;
 
-		if (ocelot_port->bond != dev)
+		priv = netdev_priv(lower);
+		if (priv->port.bond != dev)
 			return NOTIFY_OK;
 
 		err = ocelot_netdevice_prechangeupper(dev, lower, info);
-- 
2.43.0

