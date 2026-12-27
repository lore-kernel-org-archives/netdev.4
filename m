Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798343163;
	b=riSZoG3wKqqe6Y5DlIampNviH2NRz0IajXglF1AMFKbGHpMgRpfYvXm3qiNDLiqEkUKl
	 IUlr/WC9vRs4Ej3JbKPfb6igrd3MfXrWC+GCq49T9U/NmBCfdTm5QlYhG9l8v2cEUoQSQ
	 KiMEiygrH1WaUkCYpGcLML1204WGpsvnHET1jwR5YDMmIxeY7KI1jaX9j9itNiJwqb6NF
	 UCxXocbGOLUSfKEiNKqW2yCfkouVOWFovAwLwtBEfniTVlR4ZM4iPWt6RevLg2/zOkU9K
	 YYHsnfQq7RKO2SYXIt3QxKM8YgosM6CiSi9b+0JtBj6U8wR+mFcDpl2kmtaIlD0SOtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wKbW9bZi6noUT2aV0wPMMYV28WAVzHwgWuOYolROI/A=;
	b=D7H/yku66p/ulUfqq/JYydpJ54IEYVQtvBoD5XwK0h+sHv141e7KnRiCZKftRzjaPrvM
	 iAXsXdPiR37uQP4xv9cPs2hEIDX7Db2q1/cM8wHWhTCx722rueC5kUrEcqMHslYCAL1ch
	 tF0Vml70xabKR2mH85rgkUT1dBO3HAvExnmgNBvHi+lj8zyRxkTY0e5HLPzzmxBeZQ28g
	 5gX8Z2AkTMIWQE/hB4mCtpXHn6z/dDWtxXgwwOE9OMZkKbeJ49MIEMY1pTn8oZ/IK+NCn
	 //ZDXUDExklvjhcmbMpfjQ/j8j9t2trxjmvlAsnikcUO/6vsJlHoQrbuMxTCcxrGWAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IV84jqhn;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84766606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 03:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84766606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IV84jqhn
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so6255680eec.0
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 19:46:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798343163; x=1798947963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wKbW9bZi6noUT2aV0wPMMYV28WAVzHwgWuOYolROI/A=;
        b=IV84jqhneZZL+efDE1SIukCNW3+G88HSwznftMg98Qk5AOWOclD2YuGmEyr1SDKdcz
         sWPMYnXoMCcf+hLYkZZ83g0VXqotpAVp0czCCyuxPvcH8WiOea+QLGrRBHjxNUViNomY
         PI1FhDTrl7bpsreXeb/Y5GbQsMJJbhq6N0hJ+pNMYS9JUh2L0o1KDvzjRtHl8dpNajv7
         G0tUaftlwwHyamAB1Rjn6ncfonLsUFtTMYLN/VkoJLK/kKozqgu/8bl2nmKIv9Ro2gdw
         R43UD3uoRyrYsq1dn5cYjoT9UqNkfzqSp8HyURmumVE0/1tRe6NGF/iB/QvakLhvwFiR
         4WtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798343163; x=1798947963;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wKbW9bZi6noUT2aV0wPMMYV28WAVzHwgWuOYolROI/A=;
        b=WV0iLL7f89pOGhQVW8l7ZGuSOkTvDAKdyPcPWJRfWtCZ1S37Mof6gaVhzd1pBtY8ZJ
         bwn5foHqxOBdsc0XUJ+OzejB7oyIbHGf73bXya8H4k2DrTp2R9tJ9GXJU5wc4hDJkxdM
         ZPRFCAKhsxzx9hH0Oyd/kItHjTT8T5heqxk9jmHbCdbYTGXrtXzdzTd9KrR7QSi5ecPS
         r7goYoMsmYV9X/pRh62OWX0I+igu1jiil8rajZHm5GiNAzppVLuCO+yNTQM1qqf8TqIe
         OHwFRCq7dmzmNkvESgDyzOKWZk85LhX06RIJGtvpSo6eB5CIJox4V+vjwwDE9ew7VKpL
         GvWg==
X-Forwarded-Encrypted: i=1; AL+hErHqa9DDKPJ2Yw9QonWvNcE6HeeoUJ7sRM8pu+6ro7wP8s4iNba6uU2swyQU2PBgtxeHrjgjsS8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpJxIb4Z7KyzKCAKRniYUynhngbWuOyanI4Aw+yu6AyEqiYI0F
	vzo2rYnHli6QbPTbVtJrISnr9v30PceY3KY+KxRbixsppz8DgN3ybEQf
X-Gm-Gg: AZFdTZf+Ys9sZ5XXE9NSe+D0QhxDhVgfLelby1FJKimq7WwlCZL+KepZDbuYHeakU94
	sN9/Iw4RQ8R6ccJLRDgZEvMsw41GCGg807Hb0iKUgUcKt6WgmLbeU968pNyjpTvx7qSCgx6gvxv
	iRKcVRzgOalCocXgn/phdw+XAliAuMc+WKw9t8LdwSlPMd4S+cBzceTsW/N0Vs8sW5KwAwUckWX
	NEaryyn4BCmlXU+39znMld7a2PlYzQBCMxqRQtAq0blnbpiELzJ1xiGFZaBTmULhWW35+JWuejZ
	VHkdsXwbfvLZ2elRkyZhld2eQU3Nyd1T+Fh7b114SlRlIEL57uGTzd9Z/+Ytp3maWcRkAOHmvpu
	EivTlfGfe79orevhu6tAevuKaWqOJ3bZTF6GnUwsmmZm428zdSNmRJddLYVtZGAlM1WzOYutgr6
	5OXzpJ6UCAQaT5IgSh6o/O/hNoRq/21UHeuQUSuvtfu8fCS/c2Q19Wchd5E124hulZKsfzSghAH
	Oss+Gn7KKnY3X3gOZvKhjrl7uA5KOWHBDyItAjFGFJzSsrREZTF1fBNPGLCPHQ9rpMs2DxkvJNQ
	JlWSbXE0x7QR5HMVgSKyrWJoTf93aoHs15u2Ys0ytlygqQpwtb5Cg1ER8TjehHQ+HD3sIF68r1m
	D++j1umQpH22CblwBvauKWw==
X-Received: by 2002:a05:7300:2149:b0:38a:d71f:103f with SMTP id 5a478bee46e88-38b181ea93dmr26124444eec.4.1798343162546;
        Sat, 26 Dec 2026 19:46:02 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm11720626eec.19.2026.12.26.19.46.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:46:02 -0800 (PST)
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
Subject: [PATCH net v2 2/8] net: mscc: ocelot: refuse to bridge a LAG with a port of another switch
Date: Sat, 26 Dec 2026 19:45:47 -0800
Message-ID: <20261227034553.633508-3-koralilgun@gmail.com>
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

When a LAG that ocelot offloads joins a bridge,
ocelot_netdevice_lag_changeupper() runs ocelot_netdevice_bridge_join()
for its ports, which sets the bridge of each port and offloads the LAG
as a bridge port with switchdev_bridge_port_offload(). When the LAG also
holds a port of another switch, the driver of that switch can join the
bridge in the same CHANGEUPPER event after ocelot. Its
switchdev_bridge_port_offload() then fails with -EBUSY in
nbp_switchdev_add(), because the bridge port already has the parent ID
of ocelot. __netdev_upper_dev_link() removes the link without an unlink
event, and br_add_if() frees the bridge port without nbp_switchdev_del().
So the ocelot ports keep the bridge and its number, and the bridge keeps
the hwdom of the freed bridge port busy. After the bridge is deleted,
ocelot_xmit_get_vlan_info() on TX and ocelot_single_vlan_aware_bridge()
read freed memory.

The fault cannot happen yet, because ocelot_netdevice_lag_changeupper()
ends the walk with NOTIFY_STOP_MASK after the first port that joins, so
the notifiers after ocelot do not see the event. They saw it until
commit 41e66fa28fef ("net: mscc: ocelot: use a switch-case statement in
ocelot_netdevice_event"), and "net: mscc: ocelot: walk all ports of a
bridged LAG and pass on errors" removes the stop.

Refuse the link in NETDEV_PRECHANGEUPPER with -EOPNOTSUPP when an ocelot
port offloads the LAG and another lower of the LAG has a port parent ID,
from netif_get_port_parent_id(), that differs from the ID of that port.
The refusal comes before either driver joins the bridge, so it also
covers the order in which ocelot is the later notifier. A lower without
a parent ID, such as a plain NIC, does not cause a refusal. Nor does a
lower that is a LAG of ocelot ports: it has the parent ID of ocelot, and
after "net: mscc: ocelot: do not offload the link of a LAG to another
LAG" it works in software like a plain NIC.

A user sees that a LAG that ocelot offloads and that holds a port of
another switch can no longer join a bridge. The link fails with "Cannot
bridge an offloaded LAG with ports of another switch". Before, the LAG
joined the bridge, and only one of the two drivers offloaded it. The
refusal also hits a LAG whose other port would never offload it, such as
a DSA port whose switch does not offload the LAG, or a NIC representor,
because ocelot cannot tell. A port of another switch that joins the LAG
after the LAG joined the bridge is not refused, because ocelot gets no
event for it; if its driver then fails the bridge join, ocelot has
nothing to undo.

Discovered by an AI code review agent: the Sashiko review of v1 of this
series. Not triggered and not reproduced. Compiled only (x86_64, W=1,
sparse); no ocelot hardware. Claude Code wrote the change and this
changelog under my direction; I reviewed both.

Fixes: dc96ee3730fc ("net: mscc: ocelot: add bonding support")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 drivers/net/ethernet/mscc/ocelot_net.c | 54 ++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
index 7d1b74ee9f71..7fb32fab9ade 100644
--- a/drivers/net/ethernet/mscc/ocelot_net.c
+++ b/drivers/net/ethernet/mscc/ocelot_net.c
@@ -1540,6 +1540,19 @@ static int ocelot_netdevice_changeupper(struct net_device *dev,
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
 /* Treat CHANGEUPPER events on an offloaded LAG as individual CHANGEUPPER
  * events for the lower physical ports of the LAG.
  * If the LAG upper isn't offloaded, ignore its CHANGEUPPER events.
@@ -1588,10 +1601,43 @@ ocelot_netdevice_prechangeupper(struct net_device *dev,
 	return NOTIFY_DONE;
 }
 
+/* Whether an ocelot port offloads the LAG and another lower of the LAG has
+ * the port parent ID of another switch. The driver of that switch can fail
+ * the bridge join of the LAG after ocelot joined, and ocelot then gets no
+ * event to undo its join.
+ */
+static bool ocelot_netdevice_lag_spans_switches(struct net_device *dev)
+{
+	struct netdev_phys_item_id ppid, lower_ppid;
+	struct net_device *lower, *port_dev = NULL;
+	struct list_head *iter;
+
+	netdev_for_each_lower_dev(dev, lower, iter) {
+		if (ocelot_netdevice_offloads_lag(lower, dev)) {
+			port_dev = lower;
+			break;
+		}
+	}
+
+	if (!port_dev || netif_get_port_parent_id(port_dev, &ppid, true))
+		return false;
+
+	netdev_for_each_lower_dev(dev, lower, iter) {
+		if (netif_get_port_parent_id(lower, &lower_ppid, true))
+			continue;
+
+		if (!netdev_phys_item_id_same(&ppid, &lower_ppid))
+			return true;
+	}
+
+	return false;
+}
+
 static int
 ocelot_netdevice_lag_prechangeupper(struct net_device *dev,
 				    struct netdev_notifier_changeupper_info *info)
 {
+	struct netlink_ext_ack *extack;
 	struct net_device *lower;
 	struct list_head *iter;
 	int err = NOTIFY_DONE;
@@ -1599,6 +1645,14 @@ ocelot_netdevice_lag_prechangeupper(struct net_device *dev,
 	if (netif_is_lag_master(info->upper_dev))
 		return NOTIFY_DONE;
 
+	if (netif_is_bridge_master(info->upper_dev) && info->linking &&
+	    ocelot_netdevice_lag_spans_switches(dev)) {
+		extack = netdev_notifier_info_to_extack(&info->info);
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Cannot bridge an offloaded LAG with ports of another switch");
+		return notifier_from_errno(-EOPNOTSUPP);
+	}
+
 	netdev_for_each_lower_dev(dev, lower, iter) {
 		struct ocelot_port_private *priv = netdev_priv(lower);
 		struct ocelot_port *ocelot_port = &priv->port;
-- 
2.43.0

