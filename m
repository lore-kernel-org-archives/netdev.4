Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.144.177.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755451;
	b=GcQBqhY9i/i1IWO/oeFPKAxCVmTs7a9quIhPow2H/NCVSEEniZbZcudyfXhGLcAjLQqF
	 Vef+95KmM6Ha3ueohx3U2LCTorDvRux6qsrpnSdlb6u+1Nm9Q2PjW+MIT+dbiAptdWwow
	 txfeOpSic+DRi34YshX6mRu9db/EDBMJVE60U30P87QWQD734eNEo805uZx8HJ5KEhFHI
	 yTe8wamMZlYX5qGoAIZZ4l741eJKOPPxB7+BY9JTLXSQb2t45WubJvtdYImxkFBWwqDpo
	 eUBDAtyXGe8EkV+2lu02aIZLG8YxEXZVsDQsRxuoJNpS/C6PVU3mzUnou+Yc+mNaN+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755451;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IBkY++SzGvgnuGYLoYyB/JIEEP1LGwhEKBo5sw4vGBc=;
	b=5DOOlhcPEqDMPfUaV8MOxWrrb0W38kyvbUd4nm5oDogFW8pq0Jr+5OdsT/Lg7g1ZIGUG
	 n6Ezz5lhfhGbOLhOmueAta0AG5zCykJpTJfj3z+F06lMOfIytAYMvvLdsKbT/2bD2vS/c
	 vmvALUH3Yb7GKcbDy26dnS1svvSiKjesySVgZI4YfiNbEaE5nHhizXk9JDzi2FDab+dcG
	 DFBwH06xhyYdtWKbW8+8aqw2zlwo1sUcsTKC+z891zANFEu/oo17d4vipup0cgDc6kAgk
	 9hF8PyMJQNYAB3MYDUh6WAk9iC4Lp3hly80dfkPO1r4as/zV2g1C6mYCT4G5ULH+vhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tesaguri.club;
	spf=pass smtp.mailfrom=tesaguri.club;
	dkim=pass header.d=tesaguri.club header.i=@tesaguri.club header.a=rsa-sha256 header.s=tofr1 header.b=hK3ycfgC;
	arc=none smtp.remote-ip=103.144.177.117
Received: from tofr1.tesaguri.club (tofr1.tesaguri.club [103.144.177.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB18E606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB18E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=tesaguri.club
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tesaguri.club
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tesaguri.club header.i=@tesaguri.club header.a=rsa-sha256 header.s=tofr1 header.b=hK3ycfgC
Received: from bagel.walleye-goby.ts.net (unknown [IPv6:2607:f2c0:ea72:7e::f6f])
	by tofr1.tesaguri.club (Postfix) with ESMTPSA id 23E9830A9D08;
	Tue, 08 Dec 2026 18:44:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tesaguri.club;
	s=tofr1; t=1796755443;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=IBkY++SzGvgnuGYLoYyB/JIEEP1LGwhEKBo5sw4vGBc=;
	b=hK3ycfgC/HkaaBNQqaRGE3H4/5kdlXO/jqmqDVSI+/wNmSn7Gap0Dx2/5zA8BLi4AhdXwi
	qo9TWDwHUZVY2eDvmtVmqVuyNOpcwAisVzweGpQIfspbUJoMQ4y15Va98RK3Gb65tolR01
	nGmdVCGG+sdDlPs7XxsZ8HiqB7+2RmCjYp8fLp67mEXR3FAFCCfoi84O3YM0/NgnL3zk3t
	TucdQ1VM+dBVU01lWOdPc68MvJrqv+F+AVbIoTzowHfFncltmU6Ivimf805QShSJinRnY8
	b6+ww4hFbKaNMEIvkmQhP0K18ellwa48VTLJ12t269MS2Xrr02AINrO/i1s1pQ==
From: Shironeko <shironeko.kernel@tesaguri.club>
To: netdev@vger.kernel.org
Cc: "Chester A . Unal" <chester.a.unal@arinc9.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Shironeko <shironeko.kernel@tesaguri.club>
Subject: [PATCH] net: dsa: mt7530: scope FDB add/del to the requested port
Date: Tue,  8 Dec 2026 13:43:56 -0500
Message-ID: <20261208184356.579705-1-shironeko.kernel@tesaguri.club>
X-Mailer: git-send-email 2.56.1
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

With assisted learning on the CPU port (assisted_learning_on_cpu_port),
MAC addresses the software bridge learns on foreign bridge ports (e.g.
wifi netdevs) are programmed as static FDB entries on the CPU port, and
static entries never age out. When such a station roams to a user port,
the DSA core programs the user-port entry and then, from the release
work queued behind it, deletes the CPU-port entry it still believes it
holds.

Both logical entries map to the same ARL entry (mac + vid + FID key).
mt7530_port_fdb_add() replaced that entry wholesale and
mt7530_port_fdb_del() erased it wholesale, so the release work erased
the freshly programmed user-port entry. Depending on the interleaving
with a stale wifi association re-learning the address on the wifi port,
the ARL then has either no entry for the station or a stale CPU-only
static entry: known-destination frames are trapped to the CPU, the
host re-transmits them into the switch, the ARL hits the CPU entry
again and the frame dies at its ingress port - while the software FDB
shows the correct port the whole time. Recovering takes the sw FDB
entry ageing out and re-learning (~5 minutes), or moving the peer
device off the switch ports entirely.

Scope both ops to the requested port like mt7530_port_mdb_add/del()
already do: read the entry's current port map, add or clear only the
called-for bit, and erase the entry only when no port remains.

The read can fail with something other than -EINVAL (the entry is
absent), for example a register I/O error or a timeout. Both ops now
bail out without writing in that case and propagate the error, so a
failed read can neither replace a port map it could not see nor report
a deletion that did not happen; -EINVAL is treated as an empty map for
the add and as a successful no-op for the del.

Only CPU-port (host path) bits are carried across. A user-port bit is a
unicast destination and never a legitimate co-destination, so both
paths drop it while merging the stored map: a move cannot leave traffic
forwarded to the station's previous port, whether the new destination
is a user port or the host.

Signed-off-by: Shironeko <shironeko.kernel@tesaguri.club>
---
 drivers/net/dsa/mt7530.c | 76 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 73 insertions(+), 3 deletions(-)

diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
index d5a1992..a6d946e 100644
--- a/drivers/net/dsa/mt7530.c
+++ b/drivers/net/dsa/mt7530.c
@@ -1723,18 +1723,69 @@ mt7530_port_bridge_leave(struct dsa_switch *ds, int port,
 	mutex_unlock(&priv->reg_mutex);
 }
 
+static int
+mt7530_fdb_read_map(struct mt7530_priv *priv, u16 vid, const u8 *addr,
+		    u8 *port_mask)
+{
+	u32 val;
+	int ret;
+
+	mt7530_fdb_write(priv, vid, 0, addr, 0, STATIC_EMP);
+	ret = mt7530_fdb_cmd(priv, MT7530_FDB_READ, NULL);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(priv->regmap, MT7530_ATRD, &val);
+	if (ret)
+		return ret;
+
+	*port_mask = FIELD_GET(PORT_MAP_MASK, val);
+
+	return 0;
+}
+
+static u8
+mt7530_cpu_port_mask(struct dsa_switch *ds)
+{
+	struct dsa_port *cpu_dp;
+	u8 mask = 0;
+
+	dsa_switch_for_each_cpu_port(cpu_dp, ds)
+		mask |= BIT(cpu_dp->index);
+
+	return mask;
+}
+
 static int
 mt7530_port_fdb_add(struct dsa_switch *ds, int port,
 		    const unsigned char *addr, u16 vid,
 		    struct dsa_db db)
 {
 	struct mt7530_priv *priv = ds->priv;
+	u8 port_mask = BIT(port), stored = 0;
 	int ret;
-	u8 port_mask = BIT(port);
 
 	mutex_lock(&priv->reg_mutex);
+
+	/*
+	 * A host FDB entry (a MAC learned on a foreign bridge port, e.g. a
+	 * wifi netdev, programmed on the CPU port) and a user FDB entry of
+	 * the same address share one ARL entry, so add the port to the
+	 * stored map instead of replacing it. Only CPU-port bits are shared
+	 * destinations; a user-port bit is a unicast destination and is
+	 * dropped, so a move cannot leave traffic at the previous port.
+	 */
+	ret = mt7530_fdb_read_map(priv, vid, addr, &stored);
+	if (ret == -EINVAL)
+		ret = 0;	/* no entry yet */
+	else if (ret)
+		goto out;
+
+	port_mask |= stored & mt7530_cpu_port_mask(ds);
 	mt7530_fdb_write(priv, vid, port_mask, addr, -1, STATIC_ENT);
 	ret = mt7530_fdb_cmd(priv, MT7530_FDB_WRITE, NULL);
+
+out:
 	mutex_unlock(&priv->reg_mutex);
 
 	return ret;
@@ -1746,12 +1797,31 @@ mt7530_port_fdb_del(struct dsa_switch *ds, int port,
 		    struct dsa_db db)
 {
 	struct mt7530_priv *priv = ds->priv;
+	u8 port_mask = 0;
 	int ret;
-	u8 port_mask = BIT(port);
 
 	mutex_lock(&priv->reg_mutex);
-	mt7530_fdb_write(priv, vid, port_mask, addr, -1, STATIC_EMP);
+
+	/*
+	 * Clear only this port's bit: the host and user FDB entries of the
+	 * same address share one ARL entry, and deleting one logical entry
+	 * must not erase the other. Erase the entry only when no port is
+	 * left in the map.
+	 */
+	ret = mt7530_fdb_read_map(priv, vid, addr, &port_mask);
+	if (ret == -EINVAL) {
+		ret = 0;	/* nothing to delete */
+		goto out;
+	} else if (ret) {
+		goto out;
+	}
+
+	port_mask &= ~BIT(port);
+	mt7530_fdb_write(priv, vid, port_mask, addr, -1,
+			 port_mask ? STATIC_ENT : STATIC_EMP);
 	ret = mt7530_fdb_cmd(priv, MT7530_FDB_WRITE, NULL);
+
+out:
 	mutex_unlock(&priv->reg_mutex);
 
 	return ret;
-- 
2.56.1

