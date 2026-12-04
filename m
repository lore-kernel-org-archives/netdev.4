Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387776;
	b=ycyADUF0tjrEtNPs5E7uXGQdnD1Z1devxPNQbJApB2PMSzz7xHT68uEvERfAoajje58I
	 +wbxdm+ogW3c451zZ5nTLKHrS+HgrGuuYiCVwZovTC+wineji3+FissCz1RWNOR3lSL5Z
	 xXrN+YaThPcRY5QYaKeT/i6AjTutjuFcH5yPGX0TetxwHLB04O48z3UaYDHDNLnVGXlaE
	 0Nrn6O2fkXornfVMMUIVlJTsR98Fhq+Ay72T8yVddVK/joDaUO04z+YuoIaSrlDik8hMo
	 harMYsGrL9+BokMx3mHjCM7cjVkJwFKOg90N5cdrPkajiF/hvnu2SHEXApEdgmJ9LAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387776;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer;
	bh=qUlMir1FOvGSIlMS9oA2IYFoppFy2sSYgAx87pF8HWQ=;
	b=mkAWRZqjfBbfmeFMh22l4W/4ACCIntRCSsL0rF2ykLm9HyGXJt4EuhjgPk2urdx5G7ZW
	 ew+3R1XSF7G08NxiATJ0BZS6mrKVikU4/BZrhA6DOA5y9eHRkHABAfUjSc32RVarBZDLg
	 eD+Ta5KEM36omn7aKG+iHANHi8ThcUwXtVqoFmJGFnkhkKR/Fawzzi8K/mf8/5kXu2gft
	 8SeA8IYQcymVIMTu47l9r40gd6dSYcMz/GyHw/F0LnypmXE5Etky66M8nZGWHR0coxD6g
	 tzyili0/Y+T0q+15aM8W4e08r+11QCJG8C+u2FbQEIbZUG70FTsp79gRhV/p6FML2Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=ZlHa1m5w;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E1B5606A32F
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 12:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E1B5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=ZlHa1m5w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796387776; x=1827923776;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:to:cc;
  bh=BBvU6fnAq33TwCfJG/XmoEtko15oFgBIg2gaj54azoY=;
  b=ZlHa1m5wfg4XlpDNQc2Tl8ZQUqJBvR8MoehaoG5s890Yha0A6nKx9ZED
   rd4dphOXWpPbMmSQhjpIs4+KUYom1ZhGNXy2jW6nZWtMT3apudiSWoWKe
   i8bMVYeNg4Fn9fhe8cfmLOI2wnJ3Pibxl013GBYMbYoUs8CnQT6sGGHKO
   UTJ1BcGFiedw2k+kdxR+DOnc4oYv7oYoDzZqeEssjSaVxoLq8/7+m4YlQ
   JvSIW84oSKySf4dYHqMv2h/IbPWci56yyxm675dR5TXecDJ6bCP2QbWGZ
   GVxzQuGnyDuyy0PZ87Bp6dG4ZTEfXwZ2N7noaYxg3ORTDtHSQYwY21l4o
   A==;
X-CSE-ConnectionGUID: 6LEg+JR7SnakBCKlX2sajg==
X-CSE-MsgGUID: CyYu9WccQzmRyZqYbzcfHg==
X-IronPort-AV: E=Sophos;i="6.29,78,1794898800"; 
   d="scan'208";a="298872386"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 04 Dec 2026 05:36:15 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Fri, 4 Dec 2026 05:36:14 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Fri, 4 Dec 2026 05:36:13 -0700
From: Daniel Machon <daniel.machon@microchip.com>
Date: Fri, 4 Dec 2026 13:36:11 +0100
Subject: [PATCH net-next] net: sparx5/lan969x: ignore attributes of other
 bridges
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
Content-Transfer-Encoding: 7bit
Message-ID: <20261204-sparx5-vlan-filtering-other-bridges-v1-1-b72e9562019f@microchip.com>
X-B4-Tracking: v=1; b=H4sIALqzEmsC/x2NwQqDMBAFf0X23AW1NKX9ldJDEp9xQVbZBAmI/
 97Q4xxm5qQME2R6dycZDsmyaYPh1lFcvCawTI1p7Ec3jP2d8+6tPvhYvfIsa2m6Jt7KAuNgMiV
 kdhFP9woh+Ahqpd0wS/1fPqQorKiFvtf1A+XssEh/AAAA
X-Change-ID: 20261203-sparx5-vlan-filtering-other-bridges-6ce769bbbace
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Steen Hegelund
	<Steen.Hegelund@microchip.com>, <UNGLinuxDriver@microchip.com>
CC: <netdev@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
X-Mailer: b4 0.14.3

sparx5_port_attr_set() is called through switchdev_handle_port_attr_set(),
which passes the attributes of a bridge and its ports down through the
uppers of a port. It applies every attribute it handles, without
checking which bridge or bridge port it comes from.

The port then also takes attributes from a bridge it is not offloaded
in. They reach it through a VLAN upper of the port that is a port of
another bridge, or through a bond with sparx5 members that the switch
does not offload. The port takes that bridge's VLAN mode and ageing
time, and the STP state, flood flags and multicast router state of the
upper. For example, removing the VLAN upper from the other bridge sets
the port to the disabled STP state, so it stops forwarding in the
offloaded bridge.

Apply the port attributes only when they come from the port itself, and
the bridge attributes only when they come from the offloaded bridge.

An ignored attribute returns -EOPNOTSUPP, as from any netdev that does
not offload it, so the other bridge handles the VLAN upper or the bond
like a software port.

This is in preparation for LAG support, which follows in a later
series.

Signed-off-by: Daniel Machon <daniel.machon@microchip.com>
---
This does not fix a regression, so it is targeted at net-next.
---
 .../ethernet/microchip/sparx5/sparx5_switchdev.c   | 25 ++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
index 322806fbfe2bb..9e85a746414c4 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
@@ -140,18 +140,39 @@ static int sparx5_port_attr_set(struct net_device *dev, const void *ctx,
 
 	switch (attr->id) {
 	case SWITCHDEV_ATTR_ID_PORT_PRE_BRIDGE_FLAGS:
+		/* Ignore it from a bridge port other than the port itself */
+		if (attr->orig_dev != dev)
+			return -EOPNOTSUPP;
+
 		return sparx5_port_attr_pre_bridge_flags(port,
 							 attr->u.brport_flags);
 	case SWITCHDEV_ATTR_ID_PORT_BRIDGE_FLAGS:
+		/* Ignore it from a bridge port other than the port itself */
+		if (attr->orig_dev != dev)
+			return -EOPNOTSUPP;
+
 		sparx5_port_attr_bridge_flags(port, attr->u.brport_flags);
 		break;
 	case SWITCHDEV_ATTR_ID_PORT_STP_STATE:
+		/* Ignore it from a bridge port other than the port itself */
+		if (attr->orig_dev != dev)
+			return -EOPNOTSUPP;
+
 		sparx5_attr_stp_state_set(port, attr->u.stp_state);
 		break;
 	case SWITCHDEV_ATTR_ID_BRIDGE_AGEING_TIME:
+		/* Ignore it from a bridge the switch does not offload */
+		if (attr->orig_dev != port->sparx5->hw_bridge_dev)
+			return -EOPNOTSUPP;
+
 		sparx5_port_attr_ageing_set(port, attr->u.ageing_time);
 		break;
 	case SWITCHDEV_ATTR_ID_BRIDGE_VLAN_FILTERING:
+		/* Ignore it from a bridge the port is not offloaded in */
+		if (!test_bit(port->portno, port->sparx5->bridge_mask) ||
+		    attr->orig_dev != port->sparx5->hw_bridge_dev)
+			return -EOPNOTSUPP;
+
 		/* L3 offload requires a VLAN aware bridge. */
 		if (!attr->u.vlan_filtering)
 			sparx5_rr_bridge_legs_flush(port->sparx5,
@@ -173,6 +194,10 @@ static int sparx5_port_attr_set(struct net_device *dev, const void *ctx,
 		sparx5_rr_legs_reconcile_schedule(port->sparx5);
 		return -EOPNOTSUPP;
 	case SWITCHDEV_ATTR_ID_PORT_MROUTER:
+		/* Ignore it from a bridge port other than the port itself */
+		if (attr->orig_dev != dev)
+			return -EOPNOTSUPP;
+
 		sparx5_port_attr_mrouter_set(port,
 					     attr->orig_dev,
 					     attr->u.mrouter);

---
base-commit: ffd713dc373629317dc374f71690dae61060ead0
change-id: 20261203-sparx5-vlan-filtering-other-bridges-6ce769bbbace

Best regards,
-- 
Daniel Machon <daniel.machon@microchip.com>

