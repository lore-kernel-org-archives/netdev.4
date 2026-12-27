Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798343169;
	b=DfdH4kN/8N65XUQGQz94PGR+QtgcG9t0lmvm0XcmE/7a4iENgFnA95+GQVO00SHYAXqJ
	 E/iE8G7xO1JycU+0aI2nV1QkO8pYl8xMEtig832BO+4A3Z1/+bBHd3h+TJtR99JWyZbTX
	 9R/fEP2bT+deo3Y/rIkeOsn3ZHlAN4tpBFKGwY2gzqXFpqz1Wrs0lVrXoTs6HTcLGlAQE
	 wzur//jQiOI1Ua65zIMMS+zx96XvTNEDnGLm4XDwBYdKKR9BN1yGysNnwQqYimmG5z+Sk
	 RPLoCzpc/3WzMI+yaKbG+u8My0RmY6Uz0JBiy1pyAW1Dbkz6frE4M4dUiurt7tqhmaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oMVdDhAjjgF98BOhqhkwxxCS/oh4D+PNMSsjFLgelh4=;
	b=Zd4VsGeNa20uY7e/ByF+4ihOdzg7W1Fsq4N+Cb8j83NKTUbqolHZ+xv7k3KulW7F0wD5
	 Ra+0Snsmq5dymo1guEDld+w3AAmmeJQiQZZU7PKhDiaCZaAK0L+JoYxzt7CsSqZCI6V/x
	 toIloN2l5gixWBKsPF8INVN/QVLg1vX6EMtWGatB8qO6YSP2OUrjVy5QR5Io3CSbrn2C4
	 ZAzA8twcNU7a6qSXZSCKfNEoweQ1hdD23D4Ts8W5hNfXXHkdvtVr6EUARsfYIXV1nqspW
	 U+hKuc3Nogoy+Gy0+cgYn0t1b8AEzIGHRtPnz446PnGILzvmDla9+oNar+bsbsqzMLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qaeO4b8/";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925C8606A323
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 03:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 925C8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qaeO4b8/
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a456f1491so53279eec.1
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 19:46:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798343169; x=1798947969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oMVdDhAjjgF98BOhqhkwxxCS/oh4D+PNMSsjFLgelh4=;
        b=qaeO4b8/mxrzAQ/1hSdcdNYZErtV5/6VOS0hWr/rJS0k+eXgqM9yt+FdZEo+lqyk9S
         QZdca9DwTY05HIkAxC0HtPmrkGqLcvOLUSmrYWnWLnqo3UZnmmBi8cpbXocMEo2wWe4e
         Ny7HPo6Sle2tMs50L3vbX+rCDj2iYxXZxnnUaJiUJXosLePUwWTtbZb8c5YiG7iklVRV
         pyqBaTMJde6zfe8xNGpXjnM4b07kqmBlZFX0IIX5EFGxFV51vOuX3byW6QgF/7OlKR1q
         fa5JqAl981lm4QqWNRtFfMkdH6j9GQ8Y5WGzQqsaAuj70QVOQkUNdMb/nNWIg4gDPgfV
         GSOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798343169; x=1798947969;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oMVdDhAjjgF98BOhqhkwxxCS/oh4D+PNMSsjFLgelh4=;
        b=0+FTJmCly+nMfedw8nPGjnTNH6pp0nb7/uXx1r3cBOzc5MiFaybXq4QPB87VnenjMp
         ci4HFwztGdEZ9e68HqTdkPkvbmaYakp3hTdJDbp59/W2y4QjlqDd9BHk5cZBkcr2nCtM
         bMy/03fOacXjoc3+Q7GmOXVA9m/7+POxc3MhRsMA7ZT9kw1YSl+mz/tICuYQM48SrYMI
         +FQkWwXTZTjBdZgmRyTgI5GQi+qQEY4VrWmSMA8gyjq1GIoqKzGp7xqMGCmPrqSNtjyZ
         HhdWMcrCkSUAzffLCtyUgdsV9IAHYjcJOPU7K1yU013FP0/mTnU2BOEPTPxRCKCve7XE
         9DvQ==
X-Forwarded-Encrypted: i=1; AL+hErECZ6OkTUgPS6QcglUYdR065BKLJl9aplGkeGMHJJMnvOq/AJI8JJX2+Jmu6BCiRmWaj+Pfjcg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfVbN3TyNNfLK+8DtWFpT4FFoWmCRB6ge4ypWai7Uf9vDoEp9Z
	AQDBjwAk8Sn3Y30Uj2tslmXvHlief1k7BUEt+xZLys+wKB55QI58+lxJ
X-Gm-Gg: AZFdTZclhfFicFQPuCSG/llRSo9E+KrLBQpeLyiEBSX3Dv8w5Ri11U5zPYJ/LOK+jT2
	gkLGYXhuMXEujjkWra0WquCpKjpKt9a9ypbHcborCsyAwrnNS0mVRY/Z5X5r2GmLWMg8owpjozL
	aqSl1IFfTKzX91Vj8VrR6IEd6UGN/qbYznF/glHjIRlUXYSr+5mlSFkL7k9XD16N3ggjfJ3H0NX
	iy7MciHCViODCCxqhTCEXdEaaGD8D0XhtX4m286tZp/rKFBXCDv94xMiCnh2VtbjE+eiFy4Kjrg
	AxB38BDfMR6mvcNdp97T08olJtqb98q0BOWMHmqjF0LjNansFcbkkb1L690VRaR9I7KPv6EcZ6H
	SWoVvFw+RzBHryEz5TFA8R6jGdgEwLUSuQrlBV/dILyQoO0tZMnWQQiSXBXhOJ7EjZHFzLEIp1Y
	IWfS7S7Mk4gqvUCsXxYzwfJITIfOC1L7EFZh2/w2XaU2ytGIMAdBDgnHrZwwa89WV3DLsk+ijbf
	AXVTxnZ53G4L9NjM1QcWb+SyAx6PQjSxlTS04D/3KJanNaSJcbtguMquz7uTPUHiqHqecGuZBm+
	uYuJj2RLNN+WjiP9zSM4FrCr5hjvXx/TN9+eLdyrPItNVom6vpi1/PdIJXCFhjYjVw2YaCBoJjq
	00fn5mDz1oaT6jxSobOdC+Ut+HkH0hk07q/CvIa8gris=
X-Received: by 2002:a05:7300:d709:b0:386:b089:3520 with SMTP id 5a478bee46e88-38b182e03c7mr21952231eec.19.1798343168635;
        Sat, 26 Dec 2026 19:46:08 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm11720626eec.19.2026.12.26.19.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:46:08 -0800 (PST)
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
Subject: [PATCH net v2 5/8] net: mscc: ocelot: leave a LAG only for a port that offloads it
Date: Sat, 26 Dec 2026 19:45:50 -0800
Message-ID: <20261227034553.633508-6-koralilgun@gmail.com>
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

When the TX type of a LAG is not hash, ocelot_port_lag_join() returns
-EOPNOTSUPP, and ocelot_netdevice_lag_join() returns 0 before the bridge
join. The port stays in the LAG in software with a NULL bond, and it
neither offloads the LAG nor joins its bridge. But when the port leaves
a LAG that is a bridge port, ocelot runs both leaves:

- ocelot_netdevice_pre_lag_leave() unoffloads the LAG. If no other port
  offloaded it, this hits WARN_ON(!p->offload_count) in
  nbp_switchdev_del(). If a port of another driver offloaded it, ocelot
  removes the count of that offload. The count can then reach 0 while
  the other driver still offloads the LAG, and the unoffload of that
  driver hits the same WARN_ON().
- ocelot_netdevice_lag_leave() runs ocelot_netdevice_bridge_leave() for
  a bridge that the port never joined. For a VLAN-unaware bridge with no
  ocelot port, ocelot_port_bridge_leave() hits WARN_ON(bridge_num < 0)
  in ocelot_vlan_unaware_pvid(). ocelot_bridge_num_put() gets the
  bridge_num of the port: 0 if the port was in no bridge since probe,
  because alloc_etherdev() zeroes the private data, and -1 after an
  earlier bridge leave. If the bridge has number 0 and another ocelot
  port is in it, the test in ocelot_bridge_num_put() passes, so it
  clears bit 0 of ocelot->bridges while the bridge uses it, or calls
  clear_bit(-1).

Return from both functions if the bond of the port is not the LAG that
it leaves. This also skips ocelot_port_lag_leave() for such a port,
which changes no switch state: ocelot_port_lag_join() changed none, and
ocelot_port_lag_leave() would only set the NULL bond to NULL again and
write the logical port IDs and the PGID masks again from the same state.

The first Fixes tag names the commit that added the bridge leave to
ocelot_netdevice_lag_leave() but kept the bridge join behind the
software LAG fallback, and the second the commit that added the
unoffload to ocelot_netdevice_pre_lag_leave().

Discovered by an AI code review agent (Claude Code) reading the source.
The Sashiko review of v4 2/4 of the bridge series "net: bridge:
switchdev: fix the hwdom state of a port that stops the offload" also
reported the unoffload. Not triggered and not reproduced. Compiled only
(x86_64, W=1, sparse); no ocelot hardware. Claude Code wrote the change
and this changelog under my direction; I reviewed both.

Fixes: 81ef35e7619a ("net: ocelot: call ocelot_netdevice_bridge_join when joining a bridged LAG")
Fixes: 2f5dc00f7a3e ("net: bridge: switchdev: let drivers inform which bridge ports are offloaded")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 drivers/net/ethernet/mscc/ocelot_net.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
index cbfb99e839a3..ff839a93b722 100644
--- a/drivers/net/ethernet/mscc/ocelot_net.c
+++ b/drivers/net/ethernet/mscc/ocelot_net.c
@@ -1484,8 +1484,12 @@ static int ocelot_netdevice_lag_join(struct net_device *dev,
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
@@ -1502,6 +1506,9 @@ static int ocelot_netdevice_lag_leave(struct net_device *dev,
 	struct net_device *bridge_dev;
 	int port = priv->port.index;
 
+	if (ocelot_port->bond != bond)
+		return 0;
+
 	ocelot_port_lag_leave(ocelot, port, bond);
 
 	bridge_dev = netdev_master_upper_dev_get(bond);
-- 
2.43.0

