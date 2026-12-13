Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190987;
	b=WAsBtnks7ymtWt8hUuIfATttqjqxIm0qYSKnWJq0MEwSHI22k3EtIV8E7oKYFta9Uo2t
	 au7pEm4zDTS5iZ1OWgV3RB5XPJlDI5UrrEr7icdTPRhKqo1Qs760Uh62TvG0Ts5NtBd85
	 KbFjfw8d8UiOA31h6MrKoy18bIqK0qJfhadb/rxEApqnOCo3DCmwFAVZLTAbuLe2cmntq
	 u87s8PCcKDKP5Cm+8Z+8N64M5AuoncY5ZqUetjYEHpSvG84bU/8lQYHWq27QalGIbLMIL
	 oj01zcSoYKSF/nvgUy9DYGJixQrJRs18S9KCijiMMWexf5Xww7nSOnipFmWLlVvMqRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XAoublHwE5p+CqBEK0oWkBcysBgbYq0CGmlDpagKXZM=;
	b=hbLRIzwvCYIW8CGhq+xhcb+nNJZxeC9Y4TootYPRbaP6h9IWgxoSt6MQ+6PJ2VsQDOyU
	 v8jNgaLIXE99OsxsYxHG9bMmpbd5bwJarta6sxAHUdDvK42WH3PKf181DYRqXLlG/rizT
	 cZaxSqQqHrZMpv9kveYIds2j9sbTTSoFQAWlCZW0LKbN9hp9+HgbKgLGrnBNgqepqm8Nl
	 a9R9+QkiZYmoA9/l8O4p4KObj0b5mjOd+hZzjHnRgdh/U0B5mutaMGJkZusCP2nZ+X5uV
	 HLLgeWwYYUBKPYlUpVAYTo7RhXmn1M4qgcscGQQ819kG0MM3VmOHVyz4v2oL4jfIg5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vrG3We4I;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A65E7606A33E
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 19:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A65E7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vrG3We4I
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so6738087eec.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 11:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190986; x=1797795786; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XAoublHwE5p+CqBEK0oWkBcysBgbYq0CGmlDpagKXZM=;
        b=vrG3We4Imr9GhnXr+8qmhrEx6B7YmiNWJc9OC2oYd4iALFS2lACf6m1t/fiy8W5F+T
         3cnxJ/t2S9TD2sR/sgNuxkfSZ2HCUCQEPIasQjTwCDKOJ3AXRLJ6fa4/34rKWoLSoUKX
         +3E8gubF9r8iD2WY1jQ7xHaT/NjxKNTfmA1I8YDR+SDwksndrilaQcAq0kMyQev9buFg
         Eld0s3CndsOi3ixpjV+8ZtaFTuMZLkxWiMdUL9SuWZFB1FbnJoZBZKu7r/qJiNbb+v0H
         S/C0UM6XmfYks/5SoXs/Pl3shHGNLIk6QwPzsylZrfFhG80Ie2VchyBTeb+Cx3jNssO6
         GM+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190986; x=1797795786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XAoublHwE5p+CqBEK0oWkBcysBgbYq0CGmlDpagKXZM=;
        b=DauppMEXm5X+iuzBRZosDLm24bZQzCI55kxaEHHfl2oiVjlEZ3t2stKIhWiRB/Ll0k
         TnPM4iSOZX2mMXOKa1Cp3vxE1etiE5Z/q6KRWXLnzDE4fouDGpoGYU1uNGJGkXRULZf3
         43ctEgbPGqOx6W7/0A/l19K0MeuZWWHj1QKL/fASpCPmI2B+EMBJ69RLedV4/PSic0Gq
         1h40IZF3384D3Gw+5+VKFLLptHxbOZQLJll78cXMz9vRFbrXsVFtkDxhp9fn5UZnrhrM
         8Enx+a3zWMo/z9mauJmo9jL2HofU8CB/07KP22kKem/WS8P3jaD3EnrCvoJuMU8daMAx
         K7KQ==
X-Forwarded-Encrypted: i=1; AL+hErH7QodToz0xlaKQFExMvfAQMv60mjAjOCzQrTLIWwOcJKx28mS1XINStMNCjqBRwsClWidd8H0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvnNMsR7tfyfJ4deVWInn5vIYoyp8j5ZxC9RxuNJLcXtt4FJOo
	6wspVvEDqBM2Of44W29ccPC628NOY0A+MelXUYZW8MELOV0xeM+pYwWu
X-Gm-Gg: AZFdTZdlH6IgG0l79M9poY9UH/vZdwTuABNTNp3S2wWUJ65cQsEFnojXK8VYWwehx1x
	OfcOnK+D9J8NArr2lpTZ77hfVBsMffbFEvMG0QTFPWrYMri+7VDrmmNlGl4+c4EX0j4Xhw+Snlb
	8ow08fYCUTMgP1CnjOUlCbUd7AUiWWJV8xQGRj3lKRuUlwUofXMjcWUpqxs6mu2aITdje+ut35x
	vyjlYg1GIDsFlGwkFSCv4bTBbJFFJprUZYRlBka2fC1Zdt6wvjsrepFJL6k7dH5W9ZnKjc7C/Uo
	pD6Rz2KmJ1ornNq04vYeGfPxS/V2q4OMe4vUeGUKJ4Ol2yw0ztXNpGg1KnNowvDTXOIh55Of6WM
	F8S1rp72bHY+4QUsuFi2/cbTSXkbNq0WUaC3oHI6Uvlc1kWPqMAV50CfPwwtiWfc4lNlhAjwNoV
	WIJ0fmp6eCslTGZa3eZNiZelOS0c2dD56eBt8+d18YMMv16SThyBrLgcBqll+zGrUOZT4YcJ5NF
	HMDLzLRMuzA7pltGvjNIvo5v7fFYwLGpnsQX1n4UH01ahOkNndsLgqJKBwTf2AyO6iHyUg5Be2q
	dMbHYGRRwRLpjcCgY79PyGN4evbOJD/UGb7zESP8Vpfa4Rmn7ZXpaHA5fl/y7SfMmBt6oMh45gp
	rdiijTbmCCOwOklo1G8TJjw==
X-Received: by 2002:a05:7300:6147:b0:385:b8f4:756a with SMTP id 5a478bee46e88-389fc912a6cmr6114209eec.12.1797190985709;
        Sun, 13 Dec 2026 11:43:05 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm19839283eec.12.2026.12.13.11.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:43:05 -0800 (PST)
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
Subject: [PATCH net 2/6] net: mscc: ocelot: walk all ports of a bridged LAG and pass on errors
Date: Sun, 13 Dec 2026 11:42:57 -0800
Message-ID: <20261213194301.3216915-3-koralilgun@gmail.com>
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

ocelot_netdevice_changeupper() returns a notifier value, but
ocelot_netdevice_lag_changeupper() tests that value as an errno and
converts it with notifier_from_errno() a second time.

When an offloaded LAG of ocelot ports gets or loses an upper, the first
port returns NOTIFY_OK, the test is true and the loop ends. The
returned value also has NOTIFY_STOP_MASK set, so the notifiers after
ocelot do not see the CHANGEUPPER event of the LAG, for a bridge or for
any other upper. So when a LAG of two or more ocelot ports joins a
bridge, only the first port runs ocelot_netdevice_bridge_join():

- The other ports keep a NULL bridge, so the PGID_SRC masks of the
  other bridged ports do not include them. But ocelot_set_aggr_pgids()
  spreads the aggregation codes over all active ports of the LAG, and
  the switch forwards a frame only to the ports in all three PGID
  masks. So the switch drops a frame from another bridged port to the
  LAG when its aggregation code selects one of the other ports.
- Only the first port offloads the LAG, so the bridge counts one
  offload. But each port that leaves the LAG unoffloads it in
  ocelot_netdevice_pre_lag_leave(), and the second leave hits
  WARN_ON(!p->offload_count) in nbp_switchdev_del().

When the LAG leaves the bridge, only the first port runs
ocelot_netdevice_bridge_leave(). A port that joined the LAG while the
LAG was a bridge port joined the bridge in ocelot_netdevice_lag_join(),
so it keeps its bridge pointer, its bridge number and its bridge VLAN
settings. ocelot holds no reference on the bridge. After the bridge is
deleted, ocelot_single_vlan_aware_bridge() reads freed memory in
br_vlan_enabled() at the next bridge join or VLAN filtering change of an
ocelot port.

When the join of a port fails, the second conversion turns the error
into a value that notifier_to_errno() reads as 0, 0xfffffff0 for
-EBUSY. __netdev_upper_dev_link() then keeps the LAG in the bridge, and
ocelot does not offload it.

ocelot_netdevice_lag_changeupper() and
ocelot_netdevice_lag_prechangeupper() also return at the first ocelot
port whose bond is not this LAG. That port can be a port of a nested
LAG whose bond is the outer LAG. The ocelot ports after it then miss the
event.

Test the value with notifier_to_errno(), so that the loop goes on after
a port that joined or left the upper, and return the notifier value of
a join error unchanged. In both loops, also skip an ocelot port whose
bond is not this LAG, as the loops already skip a lower of another
driver, and go on with the next lower. A new helper,
ocelot_netdevice_offloads_lag(), holds both tests.

A later port can now fail its join, for example with -ENOMEM from the
GFP_ATOMIC allocation in the MDB replay of
switchdev_bridge_port_offload(), or with -ETIMEDOUT from a write to the
VLAN table in the VLAN replay. On that error, __netdev_upper_dev_link()
removes the link without an unlink event, and br_add_if() frees the
bridge port of the LAG without nbp_switchdev_del(). Without an undo, the
ports before the failed one keep their bridge state, and a new hwdom
that the LAG took stays busy in the bridge.

So when the upper is a bridge, undo the join of the ports before the
failed one with the calls of a bridge leave:
ocelot_netdevice_pre_bridge_leave() and ocelot_netdevice_bridge_leave().
The undo skips the same lowers as the loop. It ignores the results of
these calls, because it returns the join error anyway. A leave that
fails in the undo keeps the bridge state of the port, as a failed leave
at an unlink does. When the upper is a LAG, in a nested LAG, no undo
runs; the cover letter names the limits of the nested LAG support.

An unlink cannot fail, because __netdev_upper_dev_unlink() ignores the
result of the notifiers. So when a port fails to leave the upper, go on
with the other ports, and return NOTIFY_DONE at the end.

A user sees three changes. A bridge join of a LAG that ocelot cannot
offload now fails with the error, -EBUSY included, as the bridge join of
a single ocelot port does. Before, the LAG joined the bridge without the
offload. -EBUSY comes, for example, for a second VLAN-aware bridge, when
all hwdoms of the bridge are busy, and when a port of another switch
already offloads the LAG. A LAG of ocelot ports that joins a LAG that is
a bridge port now also fails with the error of its port, and no undo
runs. And the notifiers after ocelot now see each CHANGEUPPER event of
the LAG.

The hwdoms of a bridge can be used up by a leak in the bridge: when the
ports leave a LAG that stays a bridge port, nbp_switchdev_hwdom_put()
keeps the hwdom of the LAG busy, and it stays busy when the LAG then
leaves the bridge. After enough such rounds, "ip link set <lag> master
<bridge>" fails with -EBUSY, where the LAG joined in software before.
The bridge series "net: bridge: switchdev: fix the hwdom state of a port
that stops the offload", which follows this series, fixes the leak.
Until "net: mscc: ocelot: unoffload a LAG only for the ports that
offload it", ocelot also leaks a hwdom each time a LAG of ocelot ports
leaves a bridge in which no other port has the hwdom of the LAG: the
swapped arguments in ocelot_netdevice_lag_prechangeupper() send the
unoffload to a lower port, and the bridge ignores it. So the -EBUSY of a
join comes sooner.

The first Fixes tag names the commit that made
ocelot_netdevice_changeupper() return a notifier value and added the
loop with the second conversion. Before that commit, the loop went over
all ports and ended at the first error without an undo. But the join of
a later port could not fail then, because ocelot_port_bridge_join()
failed only for a port in a second bridge. The second and the third
added the return at an ocelot port with another bond, to
ocelot_netdevice_lag_changeupper() and with
ocelot_netdevice_lag_prechangeupper().

Found by reading the source: the Sashiko AI review of v3 to v5 of the
bridge series found the double conversion, the missing undo and the
forwarding hole, and Claude Code found the loop end on success and the
return at a port of a nested LAG. Not triggered and not reproduced.
Compiled only (x86_64, W=1, sparse); no ocelot hardware. Claude Code
wrote the change and this changelog under my direction; I reviewed both.

Fixes: 41e66fa28fef ("net: mscc: ocelot: use a switch-case statement in ocelot_netdevice_event")
Fixes: 81ef35e7619a ("net: ocelot: call ocelot_netdevice_bridge_join when joining a bridged LAG")
Fixes: 2f5dc00f7a3e ("net: bridge: switchdev: let drivers inform which bridge ports are offloaded")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 drivers/net/ethernet/mscc/ocelot_net.c | 56 +++++++++++++++++++-------
 1 file changed, 41 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
index cfb2d62baee0..85339fafd0e1 100644
--- a/drivers/net/ethernet/mscc/ocelot_net.c
+++ b/drivers/net/ethernet/mscc/ocelot_net.c
@@ -1541,6 +1541,38 @@ static int ocelot_netdevice_changeupper(struct net_device *dev,
 	return notifier_from_errno(err);
 }
 
+static bool ocelot_netdevice_offloads_lag(const struct net_device *dev,
+					  const struct net_device *bond)
+{
+	const struct ocelot_port_private *priv;
+
+	if (!ocelot_netdevice_dev_check(dev))
+		return false;
+
+	priv = netdev_priv(dev);
+
+	return priv->port.bond == bond;
+}
+
+static void ocelot_netdevice_lag_join_undo(struct net_device *dev,
+					   struct net_device *failed,
+					   struct net_device *bridge)
+{
+	struct net_device *lower;
+	struct list_head *iter;
+
+	netdev_for_each_lower_dev(dev, lower, iter) {
+		if (lower == failed)
+			break;
+
+		if (!ocelot_netdevice_offloads_lag(lower, dev))
+			continue;
+
+		ocelot_netdevice_pre_bridge_leave(lower, dev);
+		ocelot_netdevice_bridge_leave(lower, dev, bridge);
+	}
+}
+
 /* Treat CHANGEUPPER events on an offloaded LAG as individual CHANGEUPPER
  * events for the lower physical ports of the LAG.
  * If the LAG upper isn't offloaded, ignore its CHANGEUPPER events.
@@ -1556,18 +1588,18 @@ ocelot_netdevice_lag_changeupper(struct net_device *dev,
 	int err = NOTIFY_DONE;
 
 	netdev_for_each_lower_dev(dev, lower, iter) {
-		struct ocelot_port_private *priv;
+		if (!ocelot_netdevice_offloads_lag(lower, dev))
+			continue;
 
-		if (!ocelot_netdevice_dev_check(lower))
+		err = ocelot_netdevice_changeupper(lower, dev, info);
+		if (!info->linking || !notifier_to_errno(err))
 			continue;
 
-		priv = netdev_priv(lower);
-		if (priv->port.bond != dev)
-			return NOTIFY_OK;
+		if (netif_is_bridge_master(info->upper_dev))
+			ocelot_netdevice_lag_join_undo(dev, lower,
+						       info->upper_dev);
 
-		err = ocelot_netdevice_changeupper(lower, dev, info);
-		if (err)
-			return notifier_from_errno(err);
+		return err;
 	}
 
 	return NOTIFY_DONE;
@@ -1596,15 +1628,9 @@ ocelot_netdevice_lag_prechangeupper(struct net_device *dev,
 	int err = NOTIFY_DONE;
 
 	netdev_for_each_lower_dev(dev, lower, iter) {
-		struct ocelot_port_private *priv;
-
-		if (!ocelot_netdevice_dev_check(lower))
+		if (!ocelot_netdevice_offloads_lag(lower, dev))
 			continue;
 
-		priv = netdev_priv(lower);
-		if (priv->port.bond != dev)
-			return NOTIFY_OK;
-
 		err = ocelot_netdevice_prechangeupper(dev, lower, info);
 		if (err)
 			return err;
-- 
2.43.0

