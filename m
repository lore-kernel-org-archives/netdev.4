Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037317;
	b=FLyXAMXdzcrlEciYPDyz8/gBe/nvwBu8nw5sN1bozjADdAUIs1QNOskHO4pjYm2hvLPf
	 7Mk3pDasDbLl42AMUPeGynGka9IiadzX2tSb4UnsgZYDVK1Dmu8+3IWNBFYxEes31PT+Q
	 LYnX4//dqxwJKIS2ES/iHAx1J7PM7LFlfL/A/Rr0PDp/GcarfKnTVrhHoElSFG6/DAL8m
	 VKipNId/+z4u92lHzkl34S5PakLjk/sOw10tZnBlvbMw9MnW9S3hSQQNlhFfZ4aePLPYe
	 6h5TST1NkaNFXEPS3YLeU4Hrz2Zd93HNA4FZcjsCrpdLi8HldVnSlkFAeS91LF2xZ1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CN7lOyNRcQVkA37RbKz6UcWJ84Zn5sbQNGWI8smD5sg=;
	b=1gPEWnuBDCAzX3ERvN+6HXo9mRKo9hTbtBTL/dvvg+zSt8G5aFVhiwH0bMSnf39TDKG/
	 M/VhqCp6ryxlM0yV0TAsFX6aECkkunBo514vwYbsl0Wg64MwJfpnRsfGSakqAn/ogLiR5
	 B8aKrE5TIp9jMUPY2a8r3tiViCoRF00F0CvdP3GUso0aE5H7Ds6zP79ivtCuOF+wPrsjD
	 sAFfGK2dVLxGudVsy60gK491cd7xnHqF/es9whGPXJYqvcXqzwBAjml77ZQ0Z3v4I8rdi
	 QO3AwhI0Q4N8a4eVBJoy5AM/i/79lh0Bw72G/XG3YtaTqlWfDAJfNIL7mCX8mMeVb9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZozOR1k;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F420606A32D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 01:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F420606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZozOR1k
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5df1f13so1152400c88.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037315; x=1797642115; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CN7lOyNRcQVkA37RbKz6UcWJ84Zn5sbQNGWI8smD5sg=;
        b=qZozOR1ke+s4KcpqZ7dh+2jAVxNGW6TMKNlo8UFCoTmsjNUMUAg4lKXjryWH/RNEDy
         Z0XyMdDkMmwLDmoWB91m/VfvPFCtbALrzffHGCb9hON67p6OTbgYR9rvEmXQT+f/RWNW
         9daL4D8DPjercUgwJ8sI5i04FTZUPzqiBf/8+iSlhuTB9G1kYXRFIiXIRzQf2myknWW/
         lP+p7WIaqmWN2KlsUEAyUfsq3rjhKY+nTkqn3Oh10jot67iSGhpLrH8113IRgNDKbGcR
         gfN6lHF+PutEMB7AFdZY+vyRxJp1y9bzjL3K2lmcBPiRhxqsguQt7oPQHBGKiSCdh6uU
         2TUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037315; x=1797642115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CN7lOyNRcQVkA37RbKz6UcWJ84Zn5sbQNGWI8smD5sg=;
        b=DHDRqlb5LuVCGdwSxdXxDIcaodtWFeWm++v8kF4tjDsmFz4lL1Zv+Htg9aJW0mJGyg
         Z/nWWVn/QfiedFT7a5yxAuE5eL0aepwV8ZYa2XzsrtuH7kOyKnaG0WbF6qgCtHSN+t5c
         7d19+WjkUIGP+ei3EbCrn49ijS5SkVJ4s+hzs8yX0Eoj9O02Iem3MVqTT4kzbeoMdVIq
         X2QhQm0skrlfnUweLxz+j0EG6liYcnjW1vUBM9E88ij0rmzfBXuuUq+bfwNNKaoMG3yV
         iOeFUjkL8dXxX4oo6Szw1GJcSWu+gUIF4ExU1gGYx72bOmU8zGYsLAFh7HFrA4fQ+U5/
         eo5g==
X-Forwarded-Encrypted: i=1; AL+hErH8hobX0KDEKRuoogmBQiL7WSFIefNNTsgcWvdtSkkI38ruNoosm87vJEcMa4997QXGQ9qBPrk=@vger.kernel.org
X-Gm-Message-State: AB4q+uECl3GpcwgNfSJCegYemadKDBURK75F0vEHqyCZ0W8g+EuvT61f
	/vSGeyTFbg00EJBCw261asLkn2ogVb3mTHLOfFi0l1+Nm8HK61XmRN10
X-Gm-Gg: AZFdTZfjNTlEWmQ4qgMqzMJ4bF0l7+qW01o9msArcKtEqs3uD2SfnrY2g30IxEtWtkF
	8u7I3nen9hTWks/rP4vK0f5gok+13SrNGZWHl0Y6Wr+P+/89NoguvGOPkBx8QHzeBp3WfPaP9MP
	OWWE8s7SfTmQeKZT+whNHimeoRVwr+4GU98njj5Zxtl9gz1qYum7sJnXYmpeR+Ul0TdPadDLFbz
	5fK2VYhIS/HId0zm/idSN002mU2Q36uIT9a1p5cRmkY8AuAdpaEplbzMCRLDzn0ld6+V1aQUUgm
	zVyGUqw9ce4bMXO8UgNsBSEpEF1W7cdZJ0RdG0Yd9IQ5m+lnRttpk+3vghHEGCc3D9Ewi8irZ1w
	z8phYjMMPhSNuBPDL1BxG2E69EeHqJKk2EBB5HBN+mbbzJWS/WKU7Rnebh05F1mRDtcoX+ENR4D
	0aTAJPcMa6L1+2tQAUXzRYvVgpZgkDliAbzeV+JGxc20L26/gLbeTLLcPxAurpydqr0a27v1vnM
	TkyLj1gd6kglGgkbGS+ZkcNzLlgZF6Ik3JZDC1kIm6nkFXwG1FqCxY+jzz62GLxIb5SR9e2WPkY
	OJR8ldm0snZ3YbL45IqRUNnLVN90nV3e034RTfaE1PXdQRh0a0itaDn9Gfz9TU+e1/+Of+3zfF4
	j0ylY10aS8uL4YiVaDkx8vOA=
X-Received: by 2002:a05:7301:1e8a:b0:389:ad60:9c8e with SMTP id 5a478bee46e88-389f6393d97mr291531eec.9.1797037314803;
        Fri, 11 Dec 2026 17:01:54 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm940398eec.8.2026.12.11.17.01.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:01:54 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Jiri Pirko <jiri@resnulli.us>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net v5 2/4] net: mscc: ocelot: fix the offload count of a bridged LAG
Date: Fri, 11 Dec 2026 17:01:40 -0800
Message-ID: <20261212010142.3570196-3-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212010142.3570196-1-koralilgun@gmail.com>
References: <20261212010142.3570196-1-koralilgun@gmail.com>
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

ocelot_netdevice_lag_changeupper() and ocelot_netdevice_pre_lag_leave()
do not keep the bridge offload count of a LAG of ocelot ports right.

ocelot_netdevice_changeupper() returns a notifier value, but
ocelot_netdevice_lag_changeupper() converts that value with
notifier_from_errno() a second time. When the bridge join of a LAG
fails, the second conversion turns the error into a value that
notifier_to_errno() reads as 0. For -EBUSY from
switchdev_bridge_port_offload() when all hwdoms of the bridge are busy,
the value is 0xfffffff0, and __netdev_upper_dev_link() keeps the LAG in
the bridge without the offload. With the bridge patch of this series
that counts an offload only after its hwdom is set, a later leave of a
port from that LAG then hits WARN_ON(!p->offload_count) in
nbp_switchdev_del().

On success, ocelot_netdevice_changeupper() returns NOTIFY_OK, so the
"if (err)" test also ends the loop after the first port of the LAG.
Only that port joins the bridge and offloads the LAG, so the bridge
counts one offload. But each port that leaves the LAG unoffloads the
LAG from ocelot_netdevice_pre_lag_leave(). The first leave brings the
count to 0, and the second leave hits the same WARN_ON(). If a port that
did not join leaves first, the count is 0 while the first port still
forwards in hardware for the bridge, and ocelot still marks its frames
with offload_fwd_mark. With the bridge patch of this series that clears
the hwdom of a port that stops the offload, the bridge then refuses
those frames toward each port without a hwdom, and sends a copy to the
other ocelot ports.

Return the notifier value unchanged, so that the error reaches
__netdev_upper_dev_link(). The second conversion also set
NOTIFY_STOP_MASK on success, so the notifiers after ocelot did not see
the CHANGEUPPER event of the LAG. Now they see it.

Make ocelot_netdevice_pre_lag_leave() unoffload the LAG only for a port
that joined the bridge, so that the unoffloads match the joins. A port
of a LAG that ocelot does not offload in hardware never joins the
bridge, so it now also skips the unoffload. Before, it hit the same
WARN_ON().

The test reads ocelot_port->bridge, so it does not cover a port whose
pointer is stale. Three paths leave it stale: a later port of a LAG that
leaves a bridge, because only the first port leaves; a failure of
ocelot_switchdev_unsync() at a leave; and a failure of
ocelot_add_vlan_unaware_pvid() in ocelot_port_bridge_join(). From such a
state, a port can still unoffload a count that another port holds, and
with the bridge patch that clears the hwdom, the LAG can lose its hwdom
while a port still forwards. These states are older than this series.

When a LAG of ocelot ports leaves an outer LAG that is a bridge port,
ocelot_netdevice_lag_prechangeupper() passes the inner LAG as the port,
so the test reads the private data of the LAG. The read is in bounds and
never matches the bridge, so the unoffload of the outer LAG, which hit
the same WARN_ON() before, no longer runs.

Keep the end of the loop after the first port. A loop over all ports
of the LAG also needs a skip of the lowers that are not ocelot ports, an
undo of the joined ports when a later port fails, and a leave of all
ports when one port fails to leave. A separate ocelot series makes these
changes after this series.

The Sashiko AI review of v3 of this series found the double conversion
of the error. Claude Code found the end of the loop on success and its
effect on the offload count in a read of the source, and a separate
model instance found the effect on the hwdom in a review. All effects
above come from a read of the source; no ocelot hardware was available,
so the patch is only compile-tested.

This patch was prepared with Claude Code (Anthropic). It wrote the
code change and this changelog under my direction; a separate model
instance reviewed the patch. I reviewed the result.

Fixes: 41e66fa28fef ("net: mscc: ocelot: use a switch-case statement in ocelot_netdevice_event")
Fixes: 2f5dc00f7a3e ("net: bridge: switchdev: let drivers inform which bridge ports are offloaded")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 drivers/net/ethernet/mscc/ocelot_net.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
index 4d45e136f08f..35fe6c2e8274 100644
--- a/drivers/net/ethernet/mscc/ocelot_net.c
+++ b/drivers/net/ethernet/mscc/ocelot_net.c
@@ -1485,12 +1485,17 @@ static int ocelot_netdevice_lag_join(struct net_device *dev,
 static void ocelot_netdevice_pre_lag_leave(struct net_device *dev,
 					   struct net_device *bond)
 {
+	struct ocelot_port_private *priv = netdev_priv(dev);
 	struct net_device *bridge_dev;
 
 	bridge_dev = netdev_master_upper_dev_get(bond);
 	if (!bridge_dev || !netif_is_bridge_master(bridge_dev))
 		return;
 
+	/* Only the ports that joined the bridge offload the LAG */
+	if (priv->port.bridge != bridge_dev)
+		return;
+
 	ocelot_netdevice_pre_bridge_leave(dev, bond);
 }
 
@@ -1564,7 +1569,7 @@ ocelot_netdevice_lag_changeupper(struct net_device *dev,
 
 		err = ocelot_netdevice_changeupper(lower, dev, info);
 		if (err)
-			return notifier_from_errno(err);
+			return err;
 	}
 
 	return NOTIFY_DONE;
-- 
2.43.0

