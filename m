Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190989;
	b=gAp3vOdeEH1VESaqzDqBCP/O4YCJtvpTQoEYYOWfXqnE8vWMEISLXuSdqzZUE6+1Da96
	 I1rjt9YLI2/L0ReOUq4GfbLEf9Z2lvVPkRo3+kNI3K9aN8A2GMsoKNqT2ygTbfu8/icrp
	 hWrdnCzq31aL4PN8ABoIJZuDpZ7/QBfNXn0pa9K4qse0bCn/NUj9lsFOj8HPxNbiLyEN3
	 3k0HL9X32hK2hajAlY3wEOeKm/wdB1S/wDL6naK56/h4DpAuNSoWxiMoaKqaz9pG0mYs/
	 4Dd+9q0joFi//5XHQ9x6x4kMhK8iUJBpELMLxgMg8fBURmI0vmDAuXQKYdFbwo/xH4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w0y1cZfWoLNCSjEXrCCJ3luM4AxUY9LpxD3jTQIGoPI=;
	b=YGYoZq7kdGRLU5xKOnKsNmkwpQqkJuFcwAQJ693KhB62NqOeh33fgIA4uePDR/lQ9osi
	 tPcBL67uK5luGxa2IR5wc9UcFbdbhgI3z2L/0RutPZfQE+Pon68/O0wOaRf1S0K62o1wq
	 OlfoTBhWxfs6DXUhuTBerpyTrxFEy3qvYhmfB29oiXQtzXHufnavZ8kVYlB+BuMkLGtB0
	 XO9hVfbnL6u92FSvUMaqlxbJBIklYhCUjwY+eH3pBfTlsz/HXbkyk4u5ZGFo9RBupKBpE
	 ingcgnMa6wC4PhCqPbhETWurYII9aUyzfJavHE+D9jeuJm/p5PYx1DmAZglIxQvGWYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q7YfWCAH;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E37C9606A32D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 19:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E37C9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q7YfWCAH
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso6887846eec.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 11:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190988; x=1797795788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w0y1cZfWoLNCSjEXrCCJ3luM4AxUY9LpxD3jTQIGoPI=;
        b=Q7YfWCAHN/S0CyIyW4fOzgMedUBOV3o3kVh8PueHOwz9tZg28i9TPoe/JFOBBFMhNJ
         rVGjvx0IltpdCQTxS953xTNbJ8/zSW3x5PZGcz0euCiU9FJyr6lSxqVpFitJnI1eeUAm
         0jZ03y9CLaxgx9OhXgjnad+nQO/OlHv2UgpCssht4zwf7LXipfGEWCZvH3V9YDbqOzX1
         bU9dggE4nIq0uhEHp5I9AXmJuM8dxi+F9kDJzLQ4tBi1rZHXeBrEXmdW4S6ewfgbDad9
         igRgEU7Wmj65b5CGuphgQTp2dqhjb+RHa4jt7GmMedeKNYB2Hf62tLrPf6kIaQ06ucl4
         Y3Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190988; x=1797795788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w0y1cZfWoLNCSjEXrCCJ3luM4AxUY9LpxD3jTQIGoPI=;
        b=l+6W4lDuFm01WVNWzwuAYoPTciqomGe6hH8ppIMarSjn0YOYOJjQY8C5W8JXej43xL
         gB7qzn21T6n8X5lDrcx9YYDvEFFGuCcrNeOTMzcw9gfzbz3h5Kd9Vdx8MREpUubL8VJP
         jAgVpwnKW4zlKmkRKb2lBTYbPxU0cNj3wGDWbcfmBpQJKxzGxH0anR524q46jlQS2VUY
         gBK3XfSnE0wRkywGc/lVlRFH129o//VDYEJLJC944hH6y20jjR46CDT2EA7qh/ibymxG
         97t0XQGSz6tr5HWMlZKcCDmtQ+wMbbpp/EClvjE/bVPP473vHQq8Dg5zvyIHKjZVpWMy
         Pxow==
X-Forwarded-Encrypted: i=1; AL+hErGPBvXRwi5IR/89f/NJ4pA4Dq1yNpmtVipqYMg6hqLFcyaBO1zvA37dVxb4Mryj0ZgGXwQ7thA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoJFZNlgCK6O0f8JbHKTZviv4tG81c7NbmXyLMPuiDtRXPndCS
	qoZe8iC0cdOe+3OpTHEVfaDi7aMolonZcFCiEhQ7Qhf1qOjQML0dbqrf
X-Gm-Gg: AZFdTZdbPN560D8CWWPd8T0LneGKYq0GrajkpBljzLWXDYJl2oRdEHIqVjMug/JQ8DK
	kPQ7rnXt21yYIGWvHp2XdKZBo7T1M7qPsAAfVpYTAxuLOBU1z4MXN4vWrk12IPeVzwN4X+NehzW
	d3lwdR953xIILTPELmFjLaHwctnq442sCdUBRa2uDBorX9JLDJ5WnObBW3cMKM8OZ0zzUKjW+eb
	3NkL0+R9Srkp9uHljt+09tedPrS3NH4ofCn+IUQFcdWp4n0aXOUnKTNEqwoj4WNlmRPepbd2Es5
	nYUnDd2jQewhS92sw9Oxc08vtzCegboqdTJWd7Ac1uHC30lfDwulhiYR2MV5YLr5jY5fqvHm40y
	zZGKcv4eZFl6uVI5c3szRvV4CZuyBCM9XIOHR6fGuF3P5kqvKQ+j0tA6I/CrZNbIyR1IU710ngT
	b05ndsmgTg8BXcaIY8CPy4JaXh3xcy2uv9G9kJmSUmLBlk/5Mkpdk+k/uJH6vtSTKeWKpBBy+V1
	ulQs5/O074sIHAKizcavpGw6J8Nz4iJ5xtYdxpTd/Q+j2cC92/WeO3eCoBe/INQfw69PKJvEcwh
	zRi9HQB8UIu4YNCm3eh6UfvEV/DmiJPqRMKeOa64lZ1ScaS4HweijdH6+DkGmjtrMo2GFmkD1gD
	iSeABojPexFLWwEfRHEpmAw==
X-Received: by 2002:a05:7301:9c95:b0:386:abe8:32b0 with SMTP id 5a478bee46e88-389fc90a02amr4799619eec.8.1797190987866;
        Sun, 13 Dec 2026 11:43:07 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm19839283eec.12.2026.12.13.11.43.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:43:07 -0800 (PST)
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
Subject: [PATCH net 4/6] net: mscc: ocelot: unoffload a LAG only for the ports that offload it
Date: Sun, 13 Dec 2026 11:42:59 -0800
Message-ID: <20261213194301.3216915-5-koralilgun@gmail.com>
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

ocelot_netdevice_lag_prechangeupper() calls
ocelot_netdevice_prechangeupper() with the LAG as the port and the
lower port as the bridge port. The function takes the port first and
the bridge port second, as ocelot_netdevice_lag_changeupper() passes
them.

So when an offloaded LAG of ocelot ports leaves a bridge,
ocelot_netdevice_pre_bridge_leave() calls
switchdev_bridge_port_unoffload() for the lower port, with the private
data of the bond as ctx. The lower port is not a bridge port, so
br_switchdev_blocking_event() ignores the event, and
br_switchdev_port_unoffload() does not run for the LAG:

- nbp_switchdev_del() does not run, and del_nbp() deletes the bridge
  port of the LAG with its offload_count and its hwdom. If no other port
  of the bridge has that hwdom, the hwdom stays busy until the bridge is
  deleted. After BR_HWDOM_MAX - 1 such leaks, nbp_switchdev_hwdom_set()
  returns -EBUSY for a port that needs a new hwdom.
- nbp_switchdev_unsync_objs() does not run. A VLAN of the bridge itself
  that the LAG is not a member of stays in the VLAN table for the ports
  that left. A permanent MDB entry of a VLAN-unaware bridge stays in the
  MAC table, because its deferred deletion reaches ocelot after
  ocelot_port_bridge_leave() and ocelot_port_mdb_del() then looks for it
  in another VLAN.

Pass the lower port as the port and the LAG as the bridge port.

ocelot_netdevice_pre_lag_leave() also unoffloads the LAG for a port
that did not offload it. When the TX type of a LAG is not hash, the
port stays in the LAG in software and its bond stays NULL. It does not
offload the LAG when it joins a LAG that is a bridge port, or when the
LAG joins a bridge. When such a port leaves a LAG that is a bridge
port, the unoffload hits WARN_ON(!p->offload_count) in
nbp_switchdev_del() if no other port offloaded the LAG. If a port of
another driver offloaded it, ocelot removes the count of that offload.
The count can then reach 0 while the other driver still offloads the
LAG, and the unoffload of that driver hits the same WARN_ON(). Unoffload
the LAG only if the bond of the port is the LAG that it leaves.

The test needs the new argument order. With the old order,
ocelot_netdevice_pre_lag_leave() gets the LAG as the port when the LAG
leaves an outer LAG, and the test would read the private data of the
bond or team as an ocelot port. With the new order it gets the lower
port, whose bond is the inner LAG, so the test also stops the unoffload
of the outer LAG for a port that did not offload it.

This needs "net: mscc: ocelot: skip the lowers of a LAG that do not
offload it". Without it, the loop can skip an ocelot port at the join
and reach it at the leave: a LAG of a foreign port and an ocelot port,
in that order, joins a bridge, and the ocelot port does not offload the
LAG. When the foreign port then leaves the LAG and the LAG leaves the
bridge, the ocelot port unoffloads the LAG and hits
WARN_ON(!p->offload_count) in nbp_switchdev_del().

It also needs "net: mscc: ocelot: walk all ports of a bridged LAG and
pass on errors". Without it, a LAG of two ocelot ports gets one offload
when it joins a bridge, and the leave would then unoffload it twice and
hit the same WARN_ON().

Found by reading the source with Claude Code. Not triggered and not
reproduced. Compiled only (x86_64, W=1, sparse); no ocelot hardware.
Claude Code wrote the change and this changelog under my direction;
I reviewed both.

Fixes: 2f5dc00f7a3e ("net: bridge: switchdev: let drivers inform which bridge ports are offloaded")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 drivers/net/ethernet/mscc/ocelot_net.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
index e681a37ec9e5..0b5ee33011fe 100644
--- a/drivers/net/ethernet/mscc/ocelot_net.c
+++ b/drivers/net/ethernet/mscc/ocelot_net.c
@@ -1485,8 +1485,12 @@ static int ocelot_netdevice_lag_join(struct net_device *dev,
 static void ocelot_netdevice_pre_lag_leave(struct net_device *dev,
 					   struct net_device *bond)
 {
+	struct ocelot_port_private *priv = netdev_priv(dev);
 	struct net_device *bridge_dev;
 
+	if (priv->port.bond != bond)
+		return;
+
 	bridge_dev = netdev_master_upper_dev_get(bond);
 	if (!bridge_dev || !netif_is_bridge_master(bridge_dev))
 		return;
@@ -1638,7 +1642,7 @@ ocelot_netdevice_lag_prechangeupper(struct net_device *dev,
 		if (!ocelot_netdevice_offloads_lag(lower, dev))
 			continue;
 
-		err = ocelot_netdevice_prechangeupper(dev, lower, info);
+		err = ocelot_netdevice_prechangeupper(lower, dev, info);
 		if (err)
 			return err;
 	}
-- 
2.43.0

