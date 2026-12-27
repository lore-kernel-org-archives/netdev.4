Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798343161;
	b=QVyZpSgHq7LlTBH+9UOy8NSdgS13ny4W5hnN/KkeKXCQcnZax6+QYCfhXVf0W3QItH5R
	 JOkIdV+Wkrc84Lj2sgcD+5PbLizGgWT9QwSPq8VMq9ysVxIRLCxS9EAPW1vO783kKsetr
	 RR5WP//uBpEXxHLmxTTWWshZP0qPu7AY7UKP0Wk8lZPqZIBQQ5FBQYa+LLNc+kwvmpjew
	 nUyibUhcba5QDNBGGf5S14OKCFRXkztemvTdItNpbzZxKL2tW6UxJG6P/J1kn24w2DorV
	 OZBZ90eB/ib2/NdANYCdDOxI9EtKQjAX9tASfz2ErQoOADZoKXCYAfBAhEpqLq7O9GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=No988sWyx6NKjwroKWF7X633s7uGlXf/nFo6zAOuCoE=;
	b=dfF3nMicioASUjcNeOG/4PuXaVCkB5fNs39qRn7vMFpGtq+CzMFtQ8uKnYXbD5utECJ6
	 diVe/7RbZPPZaS4bMd+16ftx+C4pSbPqr7tCGAZVuOXpEN4Wy0n0uD3VFDvMXd7Zjryjq
	 66VURoQiTpkGtKCIVBnDtSAd6rk6axwF4qWPZKGEOgla9t/GFRelZtEzEKFYfJbnieC5Z
	 LWulShl6gemndVBmeZt5YmkBvkUu+rNsopaf/p9n7fxAd7WPFmqEJIqvXDNVUaWqMhiif
	 Q7IdH/TQdkiaUJtF+1+ssJeJdvT96EbEXO1A8A4l2wsLjC9IAZbb39rp/DKI6w12+LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bq76H5t3;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D37F606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 03:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D37F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bq76H5t3
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386bd881d39so6585285eec.1
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 19:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798343160; x=1798947960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=No988sWyx6NKjwroKWF7X633s7uGlXf/nFo6zAOuCoE=;
        b=bq76H5t3D26pVcVAW72QrwjG0f7hxvgtkT71gNYmHzTyEQH10rR9PDOBYiIFezv4dI
         bVL2FcaZfzQHJxUruXmmNH2CTCNWO9NcxNVjo+ofpBgCH0hANSyuY3TZXNddpFTb426G
         g96Y8CHgy/bYBZG7plJT1thkuXFlpm7ZAimP5bcXntsvp54WmgLOXlau73fcMhnUAwqL
         +qJ0PRZhWqCSiIMtTbgYMgcxdPJZZ2zc37ZTThFNZaBZa8FU3LJ+t6KSoyDjNO3B9QsI
         fWo2CneuOb/dpNvKYUkFDtA0D1tVQlL1HGjzyuRlT4Hat6YZUss80PlSZwA12uILIgAN
         VbzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798343160; x=1798947960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=No988sWyx6NKjwroKWF7X633s7uGlXf/nFo6zAOuCoE=;
        b=UiwezANNwjSRK3t5FnrEok6VMjgskTlTYj8HNhZAIXQfnmzDNuebjhGC4ETW0q5zq2
         KrrXJeRQLLfkIo8nEKqFK0v0obgxhAxdJYRcwGDCCgzforvvmDLeasc9osZ2DdC5R7b9
         NxuU/6ZmRQl4X7GXLdN76Rm9Q6+ktp9MCD2no7QMF92nOfKhUuYo9kEuBMN9Ugrhs/Id
         7xMPNNzs99ccH6TTiDeVHCKZcIkeukFMqbrO3q+krdzAXePrlHxt3SPlBZZCSvoa95Lc
         qWlJxF8zTV3JsagPgUcQi9KqUL++b3+YyeyPgpYE7L/S5eCa0QXt3Ew5RHIFX/3z2ykg
         08Kw==
X-Forwarded-Encrypted: i=1; AL+hErFXDd/Em2UHmL/t8gzkQeCDIfIQaFQQvE0F2KSGajxzIZFsvquv3/0Y8ALIjXM6XzUN+PyyJRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpQwv0BbIxqQDoe51KIP4yfdPtKIBrBFjkrB2JMB8FNe6M4KTQ
	uxNIrRqilAoNPayOkWmV0N0cKeS5InN1r5LWhYQ2aoWKowGC6deswpEQ
X-Gm-Gg: AZFdTZfQzHUHfUPAP9RP6ep0nJ8JOE99deyxa1o6yaoPtJeQbrsMAV09ExIpT1ptIrx
	Xqr2ELromje6tSKo8Tcs/zNdM2QKOzONEGdALntxTYKT6hEjugxqC7YhhA8Dx/88AZ8UEGWWhsL
	w6xk23HB8xP7fSZiIt6zlfpMOH8ftcnDTWcRT3hTNhAjWHxFpEA3081eTrOjam85+vjYG5CAsbb
	XsZdEwYDs+XTRkW42LQSMv+HHkLmgo05uODv+dyyZbHD9VUY8AWhbHNU6O0JfWo2XwiFlHHfuep
	jL3jwBZ3s3RNb5DhjT4SMQQ2FvRgfQmxzr+43KRyUO34jUUPbZBqOv7NQyWy9DRFi6YgSPjJPaL
	Vo8GhAqM8M1oGS2bvHiLWUgIGKp/czkr++zFh4FzINxFgDCTbqj4PJ5fS1UHfk95O4JA3x1vcye
	3CNw3mROjnb85DqEOjo9h99ZX0qRDsL03cZNMGP7BUxSYQHDN8ui3SLpzav1NbK14jGy9ffrmFR
	NW77LaovN+FPIWz1MHSvkiETYZfd5e4PTpvca0/bBGIYKXLT6yvQ86qTaCOjMnAPKoUbS+19SXv
	UOdWpqkkO6yF1M+MpMl1QU+LlI+r5mB9enTwuITxmgMi+Rj13/uYa6mYO0FmtaZrmCheD392Qhk
	Gv1MHkPAUIQ4iZz7XIgvArbE=
X-Received: by 2002:a05:693c:a798:10b0:38d:1c2:d937 with SMTP id 5a478bee46e88-38d01c2db4fmr14418686eec.27.1798343160345;
        Sat, 26 Dec 2026 19:46:00 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm11720626eec.19.2026.12.26.19.45.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:45:59 -0800 (PST)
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
Subject: [PATCH net v2 1/8] net: mscc: ocelot: do not offload the link of a LAG to another LAG
Date: Sat, 26 Dec 2026 19:45:46 -0800
Message-ID: <20261227034553.633508-2-koralilgun@gmail.com>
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

When a LAG of ocelot ports joins another LAG,
ocelot_netdevice_lag_changeupper() passes the CHANGEUPPER event of the
inner LAG to its ports. For a port that handles the event,
ocelot_netdevice_lag_join() makes the outer LAG the bond of the port,
and when the outer LAG is a bridge port, it also runs
ocelot_netdevice_bridge_join() for the port. The port stays a lower of
the inner LAG in software, but the switch now puts it in another
hardware LAG than the ports whose bond is still the inner LAG. Nothing
undoes this state in full:

- No event runs the bridge leave of the port. The walks of the outer
  LAG reach only its direct lowers, and the inner LAG is not an ocelot
  port. The walks of the inner LAG handle only a port whose bond is the
  inner LAG. When the port leaves the inner LAG,
  ocelot_netdevice_lag_leave() finds no bridge above the inner LAG. So
  the port keeps its bridge pointer after the bridge is deleted, and
  ocelot_ifh_set_basic() on TX and ocelot_single_vlan_aware_bridge()
  read freed memory.
- When the bridge join fails, the error path of
  ocelot_netdevice_lag_join() sets the bond of the port to NULL, not
  back to the inner LAG.
- When the inner LAG leaves the outer LAG, a port whose bond is still
  the inner LAG, such as a port that joined the inner LAG after the
  inner LAG joined the outer LAG, can run ocelot_netdevice_lag_leave()
  for the outer LAG. Its bond becomes NULL while it stays in the inner
  LAG, and it leaves a bridge above the outer LAG that it never joined.

Return NOTIFY_DONE from ocelot_netdevice_lag_changeupper() and
ocelot_netdevice_lag_prechangeupper() when the upper is a LAG. The
ports then keep the inner LAG as their bond and still offload it, and
the outer LAG and a bridge above it work in software. No other path
reaches ocelot_netdevice_lag_join() or ocelot_netdevice_lag_leave()
with a LAG that is not the master of the port.

A user sees two changes for a LAG of ocelot ports in another LAG. The
switch no longer forwards in hardware between that LAG and the other
ports of a bridge above the outer LAG; the bridge forwards in software.
And the notifiers after ocelot now see the CHANGEUPPER event of the
link of the two LAGs, which ocelot_netdevice_lag_changeupper() ended
with NOTIFY_STOP_MASK at the first port that handled it.

The first Fixes tag names the commit that added the LAG join to the
CHANGEUPPER handler of a port, and the second the commit that added the
bridge join and its error path to ocelot_netdevice_lag_join().

Discovered by AI code review agents: Claude Code, reading the source,
and the Sashiko review of v1 of this series. Not triggered and not
reproduced. Compiled only (x86_64, W=1, sparse); no ocelot hardware.
Claude Code wrote the change and this changelog under my direction; I
reviewed both.

Fixes: dc96ee3730fc ("net: mscc: ocelot: add bonding support")
Fixes: 81ef35e7619a ("net: ocelot: call ocelot_netdevice_bridge_join when joining a bridged LAG")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 drivers/net/ethernet/mscc/ocelot_net.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
index 65f9dee62dc5..7d1b74ee9f71 100644
--- a/drivers/net/ethernet/mscc/ocelot_net.c
+++ b/drivers/net/ethernet/mscc/ocelot_net.c
@@ -1545,6 +1545,8 @@ static int ocelot_netdevice_changeupper(struct net_device *dev,
  * If the LAG upper isn't offloaded, ignore its CHANGEUPPER events.
  * In case the LAG joined a bridge, notify that we are offloading it and can do
  * forwarding in hardware towards it.
+ * A LAG upper of the LAG is not offloaded: the ports keep this LAG as their
+ * bond, and the LAG upper works in software.
  */
 static int
 ocelot_netdevice_lag_changeupper(struct net_device *dev,
@@ -1554,6 +1556,9 @@ ocelot_netdevice_lag_changeupper(struct net_device *dev,
 	struct list_head *iter;
 	int err = NOTIFY_DONE;
 
+	if (netif_is_lag_master(info->upper_dev))
+		return NOTIFY_DONE;
+
 	netdev_for_each_lower_dev(dev, lower, iter) {
 		struct ocelot_port_private *priv = netdev_priv(lower);
 		struct ocelot_port *ocelot_port = &priv->port;
@@ -1591,6 +1596,9 @@ ocelot_netdevice_lag_prechangeupper(struct net_device *dev,
 	struct list_head *iter;
 	int err = NOTIFY_DONE;
 
+	if (netif_is_lag_master(info->upper_dev))
+		return NOTIFY_DONE;
+
 	netdev_for_each_lower_dev(dev, lower, iter) {
 		struct ocelot_port_private *priv = netdev_priv(lower);
 		struct ocelot_port *ocelot_port = &priv->port;
-- 
2.43.0

