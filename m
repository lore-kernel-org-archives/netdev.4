Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797141995;
	b=M4xyieqMER5/QsCPhagykaoYdQMH6ZBReqMW5YhmyvpDWSIw0jcP6d35ZNU/4kYhqiAQ
	 VqYXKU24DBIIR5evd+P/WrNdtrjh+gnYbeNMyKw+OBCAp/GVLQT70yQbUrVgXfbr8b7jG
	 ieU/Mo3lb8yOLsFHI5w2vDUDRp/lTQHq/lZZ2/s9yvjFjjPghGDDXT5HGfy/shTVxiiYs
	 ULoth1cHrGb7iUkQ5DWpDGcXPPRfaTA09XJwhgTmTqFLjV9fy4AkbHHJTyu40rlrG5she
	 vd0udpM8Uuf+D+DeaZjS7EtIlwTHIKJ4lHUqMXDQHw8ryzqpBsemgVhX71lV/visdMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141995;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kUX9AeBoGej8hn9ml5zN0hUtgKLrEzPb63x0VJ0xTS0=;
	b=Y391rXG6eDN+SlM2P8nbj7f+lF7Ly7rnp8vwVQBXlFh93QDGVy7a1YwnEMwOkNtQomKQ
	 KUJ6GwpcNyg/8X03PEMn/x/fAGmTNrhZ3pA+H9yDL/gmiii4BF/viCSYxQm2bpJaRo2mf
	 hU+Yia6QV0ea3Vu0I2pT5L/D+N4/fNQtHfZplqxtyVR/W2HQyiA6EHqQChDj626TC/yWN
	 r6v2b+tAxWDvKN6nr2VqFaS4bGB56GI94Fo4hCOh7Q17o/lLLeIiFAXwKVPwVVgi3ZWe4
	 hJ9M6xfC4T1sEAh/dGGnl6/FaSM0AUK3H8BtplbDl7aJn9xX6Cn809OVoQUgLJFQY8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOqCORpq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E27A606A329
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 06:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOqCORpq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797141994;
	b=bEjKA6oLwHQYICZWYj4uTRnb+SLAmydPjEwWIa2mDxrCkNWm/vYKZ4chwtcMPgKRH8Id
	 dbc3tmSbtZHoGvj7t+8DOhfa681Ebt9u1fJ0AoeDoinYuvJfaW8XJLX5aZYiDlqBigqLo
	 IHeO3PHDnK7AVsD/sLXsrTK5yyNEp3AwfNKPSw821gmFOURp2Hyf1N+lOIMPtaR2fkc1t
	 +ZLrBL2jq6nDDXuHtNwWm5V/Gs5tHDY1r0X3MrOHoWtL8+6fkfo9kp4eXVUbKEHiQgyUh
	 mD3+hHykPH0SvURrXWSgStdkI4IoCK6jeCswacPM+23gTPs86yLAqbIzI9MFXfoWk5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797141994;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kUX9AeBoGej8hn9ml5zN0hUtgKLrEzPb63x0VJ0xTS0=;
	b=N2hqeQaScVB90OVvpcfYlR5j85D3ZURkmC+rsFHyZ/fgZ0Pt5u9WrGAqbr/Upa2+Hgd4
	 qszNO7smVSHifX75Rgcdx4mZ4VuCGD8oDafDVzy4cqdgqViH4QCzslAa2103G1GrxEi1+
	 vFB0fyzI5gO/P4E/PfY0sUKw+SUBp+pxHsvN7gGjYcTRpUFS+NCt+ItaFPbcqZlgReUmM
	 dqT8cNq+B/svf8lqSmSGIZE57Dc4zjiLQEBc/CffKhdyDlkGi8FVQBbrAhoGFI4hI4Enw
	 ajG78P08/56vgGrhu+Brrp6FAiPQaEyssvTpxnrbHd7vBpn7BGIWyaOVCZk5BRSLNmQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 02E031F00936;
	Sun, 13 Dec 2026 06:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797141994;
	bh=kUX9AeBoGej8hn9ml5zN0hUtgKLrEzPb63x0VJ0xTS0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nOqCORpqJ6nq/ILKf4THexigdQy93l3iZtGmqAdRWTNhzgG66dIH2UeJzHyYNndye
	 NgHzG3Wm5MlI/nJS4RH6aTBO/cysJuh3tfFg1T4ckp1pHGPyOdOYjwm57awQosbYBA
	 dIV91T3LSxnkAmY0bqtvIieQocxqVpPNHltKDpsx8LzcDaEQZ8m6xfFjSf+i66kBLH
	 ZaGJoBUpdJKsd2SOcY5gIqlML0c+/Jy2AGniyLV6udaS6qN56WW9ScgacHTeL16Ett
	 m+clYRSV7+fOADlB3UBPjfeZS4xV2n8HCl6qsE3j5ZpJ6TqdpTxqj3Q9gXevdtCl7R
	 oRxmI/ylf4sAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5854C53222;
	Sun, 13 Dec 2026 06:06:33 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 13:06:33 +0700
Subject: [PATCH net] net: dsa: qca8k: do not keep a stale PVID as port
 default VID
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-kbug-l1965-v1-1-7fe3b3884257@gmail.com>
X-B4-Tracking: v=1; b=H4sIAOg1HmsC/yWMwQqDMBAFf0Xe2UB3iwH9ldKDSVbdWtKSqBTEf
 29ajzMwsyNLUsnoqh1JNs36igWoruCnPo5iNBQGX9gSE5vZraN5Umsbc21scEMg37JDCd5JBv3
 8ZzdEWXA/ZV7dQ/zy2+A4vqh+k91zAAAA
X-Change-ID: 20261212-kbug-l1965-356dbfd1c92b
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Vladimir Oltean <olteanv@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Florian Fainelli <f.fainelli@gmail.com>, 
 Jonathan McDowell <noodles@earth.li>, netdev@vger.kernel.org, 
 Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797141992; l=6243;
 i=anhnh.4work@gmail.com; s=20261210; h=from:subject:message-id;
 bh=Hltdn67DczQg0928b6Fwq4b4c+ZdrOy5tPtJW5p99VM=;
 b=8hO/ZzLhU6wwdpH8i7Nw2LL47sUbFJZBFIROqI5HHEamaZVv6C6l3Stufyj26Z7LjpL4Bezj6
 4PbYyWWqS8mDSAwYyQoX8n12nROq9whGIu679w7HFO7rjZaFvy9Msya
X-Developer-Key: i=anhnh.4work@gmail.com; a=ed25519;
 pk=qep3A1lIz9kbrRbJzMKJBUqwrN9O7QoQUSno6aVko3g=
X-Endpoint-Received: by B4 Relay for anhnh.4work@gmail.com/20261210 with
 auth_id=1820
X-Original-From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Reply-To: anhnh.4work@gmail.com
Content-Transfer-Encoding: 7bit

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

qca8k_port_vlan_add() programs the port default VID only when the VLAN
has BRIDGE_VLAN_INFO_PVID, and nothing ever clears it. When the PVID
VLAN of a port is added again without that flag, the port keeps it as
default VID, so with VLAN filtering enabled untagged frames are still
accepted into that VLAN.

Track the PVID per port and program it only while VLAN filtering is
enabled. Use VID 0 when the port has none, as VID 0 is never in the
VLAN table. Without VLAN filtering keep QCA8K_PORT_VID_DEF, which the
FDB entries of a VLAN unaware bridge use.

The bug was confirmed by reading the code and with the driver in a User
Mode Linux kernel on a model of the QCA8337 registers: without this
patch the default VID registers keep the old PVID. The fix was tested
the same way. No frames are forwarded in this test. That the switch
drops untagged frames when the default VID is not in the VLAN table is
taken from the datasheet and was not observed on a device.

Found by a static analysis tool.

Fixes: 69462fe6a390 ("net: dsa: qca8k: Add 802.1q VLAN support")
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
Test: qca8k built into a User Mode Linux kernel, at the base and with
the patch, bound through a device tree to a fake MDIO bus modelling
the QCA8337 registers and VLAN table. A script runs ip/bridge commands
on three user ports and reads PORT_VLAN_CTRL0, EGRESS_VLAN and the
VLAN table back after each step. The register model and the script
are not part of the patch and can be shared on request.

This patch was drafted with AI assistance (Claude, claude-fable-5-2).

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/dsa/qca/qca8k-common.o drivers/net/dsa/qca/qca8k-8xxx.o
  drivers/net/dsa/qca/qca8k-leds.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/dsa/qca/qca8k-common.c | 91 +++++++++++++++++++++++++++++---------
 drivers/net/dsa/qca/qca8k.h        |  1 +
 2 files changed, 71 insertions(+), 21 deletions(-)

diff --git a/drivers/net/dsa/qca/qca8k-common.c b/drivers/net/dsa/qca/qca8k-common.c
index ab978cc8367f..f567b246c449 100644
--- a/drivers/net/dsa/qca/qca8k-common.c
+++ b/drivers/net/dsa/qca/qca8k-common.c
@@ -979,23 +979,73 @@ void qca8k_port_mirror_del(struct dsa_switch *ds, int port,
 	dev_err(priv->dev, "Failed to del mirror port from %d", port);
 }
 
-int qca8k_port_vlan_filtering(struct dsa_switch *ds, int port,
-			      bool vlan_filtering,
-			      struct netlink_ext_ack *extack)
+static int qca8k_port_set_default_vid(struct qca8k_priv *priv, int port,
+				      u16 vid)
+{
+	int ret;
+
+	ret = qca8k_rmw(priv, QCA8K_EGRESS_VLAN(port),
+			QCA8K_EGREES_VLAN_PORT_MASK(port),
+			QCA8K_EGREES_VLAN_PORT(port, vid));
+	if (ret)
+		return ret;
+
+	return qca8k_write(priv, QCA8K_REG_PORT_VLAN_CTRL0(port),
+			   QCA8K_PORT_VLAN_CVID(vid) |
+			   QCA8K_PORT_VLAN_SVID(vid));
+}
+
+static int qca8k_port_set_pvid(struct dsa_switch *ds, int port, u16 pvid)
 {
 	struct qca8k_priv *priv = ds->priv;
 	int ret;
 
+	/* Only program the PVID if VLAN filtering is enabled */
+	if (dsa_port_is_vlan_filtering(dsa_to_port(ds, port))) {
+		ret = qca8k_port_set_default_vid(priv, port, pvid);
+		if (ret)
+			return ret;
+	}
+
+	priv->port_pvid[port] = pvid;
+
+	return 0;
+}
+
+static int qca8k_port_set_vlan_filtering(struct qca8k_priv *priv, int port,
+					 bool vlan_filtering)
+{
+	u32 mode;
+	u16 vid;
+	int ret;
+
 	if (vlan_filtering) {
-		ret = qca8k_rmw(priv, QCA8K_PORT_LOOKUP_CTRL(port),
-				QCA8K_PORT_LOOKUP_VLAN_MODE_MASK,
-				QCA8K_PORT_LOOKUP_VLAN_MODE_SECURE);
+		mode = QCA8K_PORT_LOOKUP_VLAN_MODE_SECURE;
+		vid = priv->port_pvid[port];
 	} else {
-		ret = qca8k_rmw(priv, QCA8K_PORT_LOOKUP_CTRL(port),
-				QCA8K_PORT_LOOKUP_VLAN_MODE_MASK,
-				QCA8K_PORT_LOOKUP_VLAN_MODE_NONE);
+		mode = QCA8K_PORT_LOOKUP_VLAN_MODE_NONE;
+		vid = QCA8K_PORT_VID_DEF;
 	}
 
+	ret = qca8k_rmw(priv, QCA8K_PORT_LOOKUP_CTRL(port),
+			QCA8K_PORT_LOOKUP_VLAN_MODE_MASK, mode);
+	if (ret)
+		return ret;
+
+	return qca8k_port_set_default_vid(priv, port, vid);
+}
+
+int qca8k_port_vlan_filtering(struct dsa_switch *ds, int port,
+			      bool vlan_filtering,
+			      struct netlink_ext_ack *extack)
+{
+	struct qca8k_priv *priv = ds->priv;
+	int ret;
+
+	ret = qca8k_port_set_vlan_filtering(priv, port, vlan_filtering);
+	if (ret)
+		qca8k_port_set_vlan_filtering(priv, port, !vlan_filtering);
+
 	return ret;
 }
 
@@ -1014,19 +1064,13 @@ int qca8k_port_vlan_add(struct dsa_switch *ds, int port,
 		return ret;
 	}
 
-	if (pvid) {
-		ret = qca8k_rmw(priv, QCA8K_EGRESS_VLAN(port),
-				QCA8K_EGREES_VLAN_PORT_MASK(port),
-				QCA8K_EGREES_VLAN_PORT(port, vlan->vid));
-		if (ret)
-			return ret;
+	if (pvid)
+		return qca8k_port_set_pvid(ds, port, vlan->vid);
 
-		ret = qca8k_write(priv, QCA8K_REG_PORT_VLAN_CTRL0(port),
-				  QCA8K_PORT_VLAN_CVID(vlan->vid) |
-				  QCA8K_PORT_VLAN_SVID(vlan->vid));
-	}
+	if (vlan->vid && priv->port_pvid[port] == vlan->vid)
+		return qca8k_port_set_pvid(ds, port, 0);
 
-	return ret;
+	return 0;
 }
 
 int qca8k_port_vlan_del(struct dsa_switch *ds, int port,
@@ -1036,8 +1080,13 @@ int qca8k_port_vlan_del(struct dsa_switch *ds, int port,
 	int ret;
 
 	ret = qca8k_vlan_del(priv, port, vlan->vid);
-	if (ret)
+	if (ret) {
 		dev_err(priv->dev, "Failed to delete VLAN from port %d (%d)", port, ret);
+		return ret;
+	}
+
+	if (vlan->vid && priv->port_pvid[port] == vlan->vid)
+		ret = qca8k_port_set_pvid(ds, port, 0);
 
 	return ret;
 }
diff --git a/drivers/net/dsa/qca/qca8k.h b/drivers/net/dsa/qca/qca8k.h
index 956338893032..dec2eb926f70 100644
--- a/drivers/net/dsa/qca/qca8k.h
+++ b/drivers/net/dsa/qca/qca8k.h
@@ -453,6 +453,7 @@ struct qca8k_priv {
 	 */
 	u8 port_enabled_map;
 	u8 port_isolated_map;
+	u16 port_pvid[QCA8K_NUM_PORTS];
 	struct qca8k_ports_config ports_config;
 	struct regmap *regmap;
 	struct mii_bus *bus;

---
base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
change-id: 20261212-kbug-l1965-356dbfd1c92b

Best regards,
--  
Anh Nguyen Hoang <anhnh.4work@gmail.com>


