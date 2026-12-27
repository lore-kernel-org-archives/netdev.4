Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798343167;
	b=kj36i7pRzxUgPb6ISBmwL7o7FTrBhtCEmFFxnROCEQh8+N7UmAUcpbapnKXfr8n9pFme
	 jWYRPvjMEbeUIeSroSMgLm5dgowwl/Wl5y4A6QpZLbSdPUanWqQp5CQaf2ER+wRZdZwc9
	 OwasvRdCpAICaJBCbL8Vv2LJ8cycURwe4TvcN1eP9wfz7LH8BoCSQ9RK/PgKlwECxkMca
	 iOEwLeEkjqYefOEnCDBndvLBY8zWzjaAlsQ2KP3jFUUgGTpBrIKjwFfBTnIWmZGYYMdwz
	 RJYZLtNfQcJj+HJyvdi0Z70TB0nvxQYZBa4DRAhdW1WojFJAQCWRxrpfd3W+WTLB1tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WfFVslQshSM5XDveKxxLpMgRq/9KTaIm5MHCGdQGJjE=;
	b=38Eca3mHX7Aryywnv13xoppEmsFvWMuO830SaLL3j1OI/U4tVkb4xImmIs8wH1+66OQ9
	 y2JbF3dInfgMn/eGMJS5tWKAE3hCt7Abgg+Vn4rJYsTSFNdroGHGeteiSElbX2lNxWTbJ
	 azrt90QE2GcZsoXxfXUbu/pdUOcQ/qnjIP9i7nw8Aviduipxs27r9uNaJma5hIhYLeBZU
	 pbiN8/LHP6be2oL4tRBfZ3mqn7PxIZyT0rIeAfz4uqnDPjuyXU32SifVPoV6Kn2ttL6e1
	 TdAQVj+q5sJuYOOwciyCFqp//40ZRGjJoVqqDoX1F1eq1KpmIRRvjCK6O2gaOaOH7Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bg2NvxDz;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A1EB606A32D
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 03:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A1EB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bg2NvxDz
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so7204828eec.1
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 19:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798343167; x=1798947967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WfFVslQshSM5XDveKxxLpMgRq/9KTaIm5MHCGdQGJjE=;
        b=bg2NvxDzzPWkYhlD/QCjfDYx++rrwSDBbMWrVOI3jfMr0yPDbxix8w58OBm+sjWxGm
         jVsjR44gk3tDcX6fR1ZFg5Lboo4LBgdrBgGYCjKb2QQY9t0U1Oa+b6TWxb11lb6uCNPC
         8NgvQgQdoa2eMhlPynfY97UclBvtoOBCk/BAn9GGZEn0j6PqKcxFBEElCTX9q80uYSj0
         XUkIMbv5s8MVvaEIDMsn/32ypIBJapLmCXR8kO0U2XiaBi0a3sfoHRADCGTO9y+Gv72w
         Tt745PjE73OfWl5ZXcA59JvLZ5pDHU0ZJRjBa4E3eaF0zBdxvEHvONL57Lb5NFj0eCwL
         IO1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798343167; x=1798947967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WfFVslQshSM5XDveKxxLpMgRq/9KTaIm5MHCGdQGJjE=;
        b=Yz3q7nHCqgUC1V3SxAXufahdFRoGdDIeLCMMM3rKnXqfM+d01snvPZmsqLCUtsFYY+
         jNN3LdaDMDM/T7OV1zBhbalYEhZzZvzU9PEOw8eqQ24kNR7VAbiuvML4iESR6+nx58Fi
         yxhwuCKdxfi4+OWziTr7kIwjdMIacdGTk5laaun4ESH9lnQGiNU8RKh7mwSwXGbEV8Iw
         w/A2/zByQpeKWTJG9WTIqfXg3GFhq1lYtIeLnhi89Jyla/CcyU1lDLX0HZy2VOjmg8BY
         Ls6BrDoA+PenIu2eM5+hTDYIsLXvrKmSdgT3X6xyXrCeKHSvZArlbDpTm4t+BVNDefHY
         fi7w==
X-Forwarded-Encrypted: i=1; AL+hErGMsbMJXBCq7MyJeEtHUiY0CnxVSwG5l2jxVutNm4zwJq4qRSo7F4HMVv1rZGQYvch4fMgFwmw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6f5B75NazAN+nc3345iEmgZIGYrmFdu3TwzkMcexSVex63YI2
	qwF2q2iOa5fQ2sSaD89osOf/yhmKAf7VLDQoCPcdWbmXJ7Hneobt0ogR
X-Gm-Gg: AZFdTZc04/c462vMAxHkmKzeIlFyp066efbM9sEQpL++Wlq4tHoxdvkKd1n3MjOTVIt
	fYkfIk8HihhlPspzLJdbQ5dBjmjk50daNR/JyD84DwLJuzlNJAP/waSqGtYwoY6bBYHvhnNSMEy
	avS/eG2KCaO/B9Ascxd5+FRFEHlSO/Nhu9wwx3/XgOdL0yuMpJcVyChpCboAZNP+nVPCT2NQdJ3
	6xB8287nnR7yj6r78U+IN5fB1kscNRZM9hmkxrXcmaPacXW4VkSFXIL7nM5a88oxl984resRUuE
	ctlCLEYy2tUnDmd3p8F5ZuHwXfmnQ+b0lFSHpU4VKr5fAdU72FP+9lNZ7VekMeU6cIr+0Py1K4g
	y2XGmbOCJa72gq6+HhxSL1Y0KiRKJDuwxTQl+J5WrMgA6wTQgDAGF3oWLnpqp/nhMMFIk1Fb8fo
	f9+sgvetPE6PokYi6FULWFqVvxRE5ptQMWCGwwL3hleAp9py9riUpkFukbJkvb3kwHoDO1XoLwU
	eveHEVv7yNuJoUM79e6ewPyohNnP4T0qUVMf3k7xfemWwml9ybj/s+tDOqKNjOERSjvAsBdOJuz
	CykssmPd+zrCYzMLP/rBhhWDxLaFELFWY0i5LidhhILV6UK/Fmu+Iod2NmjRCk1WW77XjiIbzsx
	8PMzIqSTQhYznLwV0DNjjAA==
X-Received: by 2002:a05:7300:fd13:b0:38a:42e6:f9f with SMTP id 5a478bee46e88-38b27aa251fmr19880918eec.25.1798343166489;
        Sat, 26 Dec 2026 19:46:06 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm11720626eec.19.2026.12.26.19.46.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:46:06 -0800 (PST)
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
Subject: [PATCH net v2 4/8] net: mscc: ocelot: skip the lowers of a LAG that do not offload it
Date: Sat, 26 Dec 2026 19:45:49 -0800
Message-ID: <20261227034553.633508-5-koralilgun@gmail.com>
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

ocelot_netdevice_lag_changeupper() and
ocelot_netdevice_lag_prechangeupper() return at the first lower of a LAG
that is not an ocelot port whose bond is this LAG. That lower can be a
port of another driver, and the ocelot ports after it then miss the
event:

- When the LAG joins a bridge, such a port does not run
  ocelot_netdevice_bridge_join(). When it later leaves the LAG,
  ocelot_netdevice_pre_lag_leave() unoffloads the LAG, which hits
  WARN_ON(!p->offload_count) in nbp_switchdev_del() if no other port
  offloaded it. ocelot_netdevice_lag_leave() then runs the bridge leave
  of a port that never joined the bridge, which hits
  WARN_ON(bridge_num < 0) in ocelot_vlan_unaware_pvid() for a
  VLAN-unaware bridge with no other ocelot port.
- A port that joined the LAG while the LAG was a bridge port misses
  ocelot_netdevice_bridge_leave() when the LAG leaves the bridge. It
  keeps its bridge pointer, which ocelot_xmit_get_vlan_info() on TX and
  ocelot_single_vlan_aware_bridge() read after the bridge is freed.

Skip such a lower in both walks and in ocelot_netdevice_lag_join_undo().

ocelot_netdevice_lag_prechangeupper() also passes the LAG as the port
and the lower port as the bridge port to
ocelot_netdevice_prechangeupper(). So when a LAG of ocelot ports leaves
a bridge, the unoffload names the lower port, which is not a bridge
port, and the bridge ignores it. del_nbp() then deletes the bridge port
of the LAG with its hwdom, which stays busy until the bridge is deleted
unless another port of the bridge has it. Pass the lower port as the
port and the LAG as the bridge port.

The two changes go together. With the skip alone, an ocelot port after a
foreign lower offloads the LAG, and the swapped arguments then leak the
hwdom. With the argument order alone, when the foreign port leaves the
LAG and the LAG then leaves the bridge, an ocelot port that the join
skipped unoffloads the LAG and hits WARN_ON(!p->offload_count).

A user sees that the ocelot ports of a hash LAG now join the bridge and
offload the LAG also after a lower of another driver, unless "net: mscc:
ocelot: refuse to bridge a LAG with a port of another switch" refuses
the link, and that the bridge frees the hwdom of a LAG of ocelot ports
that leaves it.

The first Fixes tag names the commit that added the return to
ocelot_netdevice_lag_changeupper(), and the second the commit that added
ocelot_netdevice_lag_prechangeupper() with the same return and the
swapped arguments.

Discovered by an AI code review agent (Claude Code) reading the source.
The Sashiko review of v4 and v5 2/4 of the bridge series "net: bridge:
switchdev: fix the hwdom state of a port that stops the offload" also
reported the return at a lower of another driver and the swapped
arguments, and the Sashiko review of v1 of this series found that the
skip alone exposes the swapped arguments and the double conversion. Not
triggered and not reproduced. Compiled only (x86_64, W=1, sparse); no
ocelot hardware. Claude Code wrote the change and this changelog under
my direction; I reviewed both.

Fixes: 81ef35e7619a ("net: ocelot: call ocelot_netdevice_bridge_join when joining a bridged LAG")
Fixes: 2f5dc00f7a3e ("net: bridge: switchdev: let drivers inform which bridge ports are offloaded")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 drivers/net/ethernet/mscc/ocelot_net.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
index 563424fdc19c..cbfb99e839a3 100644
--- a/drivers/net/ethernet/mscc/ocelot_net.c
+++ b/drivers/net/ethernet/mscc/ocelot_net.c
@@ -1553,9 +1553,8 @@ static bool ocelot_netdevice_offloads_lag(const struct net_device *dev,
 	return priv->port.bond == bond;
 }
 
-/* The walk of ocelot_netdevice_lag_changeupper() ends at the first lower
- * that is not an ocelot port whose bond is @dev, so each lower before
- * @failed is such a port.
+/* Skips the same lowers as the walk of ocelot_netdevice_lag_changeupper(),
+ * so that only the ports that joined the bridge before @failed leave it.
  */
 static void ocelot_netdevice_lag_join_undo(struct net_device *dev,
 					   struct net_device *failed,
@@ -1568,6 +1567,9 @@ static void ocelot_netdevice_lag_join_undo(struct net_device *dev,
 		if (lower == failed)
 			return;
 
+		if (!ocelot_netdevice_offloads_lag(lower, dev))
+			continue;
+
 		ocelot_netdevice_pre_bridge_leave(lower, dev);
 		ocelot_netdevice_bridge_leave(lower, dev, bridge);
 	}
@@ -1594,7 +1596,7 @@ ocelot_netdevice_lag_changeupper(struct net_device *dev,
 
 	netdev_for_each_lower_dev(dev, lower, iter) {
 		if (!ocelot_netdevice_offloads_lag(lower, dev))
-			return NOTIFY_OK;
+			continue;
 
 		err = ocelot_netdevice_changeupper(lower, dev, info);
 		if (!info->linking || !notifier_to_errno(err))
@@ -1678,9 +1680,9 @@ ocelot_netdevice_lag_prechangeupper(struct net_device *dev,
 
 	netdev_for_each_lower_dev(dev, lower, iter) {
 		if (!ocelot_netdevice_offloads_lag(lower, dev))
-			return NOTIFY_OK;
+			continue;
 
-		err = ocelot_netdevice_prechangeupper(dev, lower, info);
+		err = ocelot_netdevice_prechangeupper(lower, dev, info);
 		if (err)
 			return err;
 	}
-- 
2.43.0

