Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798343165;
	b=mjbNe/v7ubqglNnYNUvmVzBBg8mzzyMrt6ZQ13hat0V9tiM2gl3bAOA/y2KwiKvKpVmn
	 7paVAuMgs543hTarsED7jLiznPJLlC9oLzHb10OrSmBiRG6kMZf2cP2FqT9o06rMblOAG
	 7sw5iQHfswZ8kVX6Mn/tpb/fwL/3O9JIeE3I73ulUguk1PlzUrfsh4WF63sJSIIkEhoZP
	 26IgssnBLvVwJ7ZcPllx6dqsIbhXGZtGGspz3svtZkhHAIRTCSro/ICdvSTvzpvnJUK0d
	 EcNs7G0wRk8udn9aRQWrMCAOTkD+oUklc5drhff1YDOrU3Rhah603a8wH+Txxg/+wWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1dnXPg1IqxU7nDLM+u74bx13N4GxATDS1SCMLyVdRmU=;
	b=WUSRT9B9olR855D8mutwBa8XMyY65BfuO9UyVkJvIkIuyJ5FJBUY8a5yVqILcAHQlsE+
	 QNrYk5NPtV3VheHJwXiaHA+EyW8cV/xVzz2EXUB4b6XfAOkwa+Guft/ZXrZQQ18Podh9f
	 PxJ2+UN5ncroo4aX9XpHtuvgk/0zslZTUNc2WHWrjtTbrAXnHeOo6xjZKCjC+KUlcZwa8
	 8adi+TujbFzvL78MdKSdRpl+PQGk80muRO3nOe9IhhL92YXHHNetR+iaRclBQxOfaBFKG
	 jFdgkKm/ZL7JV9U2xFuH9KlhFY2eeHUwOn0hbv3F5e6sCs09g8MVlVJwH3oDd7HBavw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2WK62gR;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B3D606A326
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 03:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71B3D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2WK62gR
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso8023719eec.0
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 19:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798343164; x=1798947964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1dnXPg1IqxU7nDLM+u74bx13N4GxATDS1SCMLyVdRmU=;
        b=p2WK62gRNUdhwKfFe42t21aoTRAE6a96szG/ytXt4brUV96vhfa8uRpDL+WG9iS8vD
         EmtC43pZ0JDpfIte3zemj2CImhrbYlf1mnQcP0w4T1GYzFwYCswwcW6C5LCS9UqzS4gY
         Wy1yHPcNhD0lFAqfKU1uNpe0bVJFU1o7zLSFcIN/6QWndTEJePz5+TOOggkZBsPXqJaX
         9GWkMw2+ke86+eA9PSw7OMhqwQOximlIzUIpRvxGShfeFtMp/MrosZ2/wWU3VV90XwEf
         Q3LeQ+53tTJn7zVhNOvaINMmHOwuQbg5HQSHJWDAm7Ho6bgnEYHBCpcDLcHNEVikgEl1
         iy3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798343164; x=1798947964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1dnXPg1IqxU7nDLM+u74bx13N4GxATDS1SCMLyVdRmU=;
        b=yB8P5Q2qVmmeh3WcGFZtARwUSMi/EFIziyGsgmbTAxGcs84b3NFaPNcZxiqCvTPiWG
         NWQN2qBm7hr/S8GXBfXwtcACRCn3WGhVzoXV5CMQIxaj/Euraw7o/zBO+cEHZvgeFq4S
         4GW7rKJZUgLW9OS0EH1ewAlutkgpiMn9PMn3fd+P/RJvFwrNt+C4awlTfoFMHrpFfC9L
         n0JVCAggXlTwn2aWlgQC8ejrZ8nRyeX3PlX918000WZKgMJhr5WuipbOfCroNMq2AhPJ
         RBpRxUyIJgfRewtV/mMkntqVn39kjP3K4nSb1flW1D/8D6ti2cXAwOl3IQH0dvwPe1Ho
         8jOA==
X-Forwarded-Encrypted: i=1; AL+hErFiT0ecRFCJH7YnW58++FxrZt39KOwDxXB+65EZaiNB+5OX64U5KGD1A5B1b9MaBUD945rki2M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRCRCOjMJStnTju6XxyPeMICvywtEHM03d8b76nfVJ3IZovQz4
	TaxFVQ2chnZqLmBM1jncz+elwtLZgTrlOqaq7rl6mTU5umswtR8MpzU0
X-Gm-Gg: AZFdTZccnJRgyPcixZAV1MxNsUYU3SMqB2235k/5qmzjHihKLUD7xLk+HbyZKi9i+pX
	YWW7C9OopiZbK4/WTwt8TW5I8Me5DZWu999iYuRdpfc1kZcYz3EfQ6SPtXzmQEBXa0yZAGSVxCp
	3WHzrwsVNRcW/iMXP3U3jU6P6LAxBeKpGPItnfr2JKRO4ENhsCIiuh3n4+0IxO/OHKHePI9D92c
	8WqbyMd2XOgDGFXRaPlv+qW6VbrePgM4RHSNs6uRtjtaHJjwO6pw7YInH+is8wk/LpSeiOwyMPM
	3HTMYp3T7I50NGp6AvrQdzdsqewU+2Fr6PU8pviYDKXQtZ4T+/vuZ4jQ2fw0tpeHdu8BxkTpL85
	dTZdH3tK5gMA3pkjEHS2/tRRPWdxHchxCd24m5UbgaRpK4T1OxDBGS0YBJWaPnHD9eFA57Aa87X
	10yf9rnh3Jtut23JtFPH0vHFQg1u24v13fOHoO8ml7MKuwC0GgCBnnJuwjoOSAiyVfQMnTW8njh
	YDCEDamPzWF8ea6TecerR5ae6yheFmr5Gf4sgIst6WDUTspgPIL0N1U7FiPWgEATtY2NwyEfmWV
	zZiVUm7JDRqmu6SceIvJDqYgt/bGrv9a3ge68Wt9tdd0T6//OCMkac85XnkWpVkBGKEMLWud3oM
	lyqirnalYtywjOrEZ9+Kzgg==
X-Received: by 2002:a05:7301:9f04:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38b180cde9amr23713751eec.1.1798343164477;
        Sat, 26 Dec 2026 19:46:04 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm11720626eec.19.2026.12.26.19.46.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:46:04 -0800 (PST)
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
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net v2 3/8] net: mscc: ocelot: walk all ports of a bridged LAG and pass on errors
Date: Sat, 26 Dec 2026 19:45:48 -0800
Message-ID: <20261227034553.633508-4-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227034553.633508-1-koralilgun@gmail.com>
References: <20261227034553.633508-1-koralilgun@gmail.com>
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

ocelot_netdevice_lag_changeupper() tests the notifier value of
ocelot_netdevice_changeupper() as an errno and converts it with
notifier_from_errno() a second time. So the walk ends at the first port
that handles a CHANGEUPPER event of the LAG, whose value is NOTIFY_OK,
and returns NOTIFY_STOP_MASK, which hides the event from the notifiers
after ocelot. When a LAG of ocelot ports joins a bridge, only its first
port runs ocelot_netdevice_bridge_join():

- The switch drops a frame to the LAG when its aggregation code, from
  ocelot_set_aggr_pgids(), selects another port of the LAG, because the
  PGID_SRC masks of the other bridged ports include only the first.
- Each port unoffloads the LAG in ocelot_netdevice_pre_lag_leave() when
  it leaves the LAG, so the second one hits WARN_ON(!p->offload_count)
  in nbp_switchdev_del().
- A port that joined the LAG while the LAG was a bridge port keeps its
  bridge pointer when the LAG leaves the bridge, and
  ocelot_single_vlan_aware_bridge() reads it after the bridge is freed.

A join error becomes a value that notifier_to_errno() reads as 0
(0xfffffff0 for -EBUSY), so the LAG joins without the offload.

Test the value with notifier_to_errno(), go on after a port that joined
or left the upper, and return a join error unchanged. The notifiers
after ocelot then see the event; "net: mscc: ocelot: refuse to bridge a
LAG with a port of another switch" keeps the driver of another switch in
the LAG from failing the join after ocelot joined. Both walks also read
the private data of the first lower of any LAG, whatever its driver, so
test the lower with ocelot_netdevice_offloads_lag() first; each walk
still returns at the first lower that fails the test.

A later port can now fail its join, for example with -ENOMEM from the
GFP_ATOMIC MDB replay, and __netdev_upper_dev_link() then removes the
link without an unlink event. So for a bridge upper, undo the join of
the ports before the failed one with the calls of a bridge leave. An
unlink cannot fail, because __netdev_upper_dev_unlink() ignores the
notifiers, so the walk goes on after a port that fails to leave.

A user sees that a bridge join of a LAG that ocelot cannot offload, for
example to a second VLAN-aware bridge, now fails as for a single ocelot
port.

Until "net: mscc: ocelot: skip the lowers of a LAG that do not offload
it", the swapped arguments in ocelot_netdevice_lag_prechangeupper() leak
a hwdom each time a LAG of ocelot ports leaves a bridge in which no
other port has that hwdom, so after BR_HWDOM_MAX - 1 such rounds on one
bridge, a join that needs a new hwdom fails with -EBUSY.

The Fixes tags name the commit that added the second conversion, the
commit after which the walk runs for any LAG, also one with lowers of
another driver, and the commit that added the offload of the bridge port
and its unoffload when a port leaves the LAG.

Discovered by AI code review agents: the Sashiko review of v3 to v5 of
the bridge series "net: bridge: switchdev: fix the hwdom state of a port
that stops the offload" found the double conversion, the missing undo
and the forwarding hole; Claude Code, reading the source, found the stop
on success and the read of another driver's private data; the Sashiko
review of v4 2/4 also reported the read. Not triggered and not
reproduced. Compiled only (x86_64, W=1, sparse); no ocelot hardware.
Claude Code wrote the change and this changelog under my direction; I
reviewed both.

Fixes: 41e66fa28fef ("net: mscc: ocelot: use a switch-case statement in ocelot_netdevice_event")
Fixes: 79267ae22615 ("net: mscc: ocelot: allow offloading of bridge on top of LAG")
Fixes: 2f5dc00f7a3e ("net: bridge: switchdev: let drivers inform which bridge ports are offloaded")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 drivers/net/ethernet/mscc/ocelot_net.c | 40 +++++++++++++++++++-------
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
index 7fb32fab9ade..563424fdc19c 100644
--- a/drivers/net/ethernet/mscc/ocelot_net.c
+++ b/drivers/net/ethernet/mscc/ocelot_net.c
@@ -1553,6 +1553,26 @@ static bool ocelot_netdevice_offloads_lag(const struct net_device *dev,
 	return priv->port.bond == bond;
 }
 
+/* The walk of ocelot_netdevice_lag_changeupper() ends at the first lower
+ * that is not an ocelot port whose bond is @dev, so each lower before
+ * @failed is such a port.
+ */
+static void ocelot_netdevice_lag_join_undo(struct net_device *dev,
+					   struct net_device *failed,
+					   struct net_device *bridge)
+{
+	struct net_device *lower;
+	struct list_head *iter;
+
+	netdev_for_each_lower_dev(dev, lower, iter) {
+		if (lower == failed)
+			return;
+
+		ocelot_netdevice_pre_bridge_leave(lower, dev);
+		ocelot_netdevice_bridge_leave(lower, dev, bridge);
+	}
+}
+
 /* Treat CHANGEUPPER events on an offloaded LAG as individual CHANGEUPPER
  * events for the lower physical ports of the LAG.
  * If the LAG upper isn't offloaded, ignore its CHANGEUPPER events.
@@ -1573,15 +1593,18 @@ ocelot_netdevice_lag_changeupper(struct net_device *dev,
 		return NOTIFY_DONE;
 
 	netdev_for_each_lower_dev(dev, lower, iter) {
-		struct ocelot_port_private *priv = netdev_priv(lower);
-		struct ocelot_port *ocelot_port = &priv->port;
-
-		if (ocelot_port->bond != dev)
+		if (!ocelot_netdevice_offloads_lag(lower, dev))
 			return NOTIFY_OK;
 
 		err = ocelot_netdevice_changeupper(lower, dev, info);
-		if (err)
-			return notifier_from_errno(err);
+		if (!info->linking || !notifier_to_errno(err))
+			continue;
+
+		if (netif_is_bridge_master(info->upper_dev))
+			ocelot_netdevice_lag_join_undo(dev, lower,
+						       info->upper_dev);
+
+		return err;
 	}
 
 	return NOTIFY_DONE;
@@ -1654,10 +1677,7 @@ ocelot_netdevice_lag_prechangeupper(struct net_device *dev,
 	}
 
 	netdev_for_each_lower_dev(dev, lower, iter) {
-		struct ocelot_port_private *priv = netdev_priv(lower);
-		struct ocelot_port *ocelot_port = &priv->port;
-
-		if (ocelot_port->bond != dev)
+		if (!ocelot_netdevice_offloads_lag(lower, dev))
 			return NOTIFY_OK;
 
 		err = ocelot_netdevice_prechangeupper(dev, lower, info);
-- 
2.43.0

