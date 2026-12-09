Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849016;
	b=cB/jo3YhVEK5bkF4M88DRqfdNp43BRGN/G4nTY8Npfu04joBVRxExsAx0ORNUDvVZ+Ac
	 i0rR9O40HKgEUN+//n/2ZyiL5B4utEl3pFWSUEubgPV6Z5AtxF3/Q0rTW3hyYZIdcjPWX
	 VEFyNdcCXhU5lHeyHwR73G+Bdu2WQTitXEOJcGLKUmDeraHyIEsCAD5+BA/F37kYMpMZI
	 CdRlxVEjujiw1cHCosxEv945Vm2M1sypXVxGkivplMGntNWVUm+XhwSG4GS+CUpcveQfo
	 JTkMZXmOpbM6cI6FeejV+Cx0M+6XH3VcCw7VAEOqigOba+lV5BK9ldq5qWeXaaOEsNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=vqYO50q/lIHBrZPnbwopnOIJwUq0HA5DlwvW/A2LXDw=;
	b=lsb8L9eLAVkbfoZMnLhlNBM1WoNzgw57gqiFBXTMP0PTmCRdAhYrhnuYLbTcc8zwMYJI
	 wNZ1mGVt0vzUiRYdshPxcpXhSmyL+jX4ILwoMkSMUzpknuNMgyxrk7Tz5iP3y91DJaqTn
	 6p4Q7FRYl98aCDlT6IaIOfEguUpMpASvxFUCZG50by4N/XhUZTEvo4lJ4GksVVrK8emE7
	 u0L06egzcG5u2ycGnw/7BpH0YQ4HihkUDFnDfpEavkP58b7RWJXHXcuTewawcu4AHwOEq
	 zzjcRlsUgYeX0DY18yopOLT69XD6cPOQdyy8HVtG3v6JRXBMyAyEizNt1WOumEm9eJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yk3zhtyf;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9DE4606A68F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 20:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9DE4606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yk3zhtyf
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4d86f5328so13002577b3.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 12:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849015; x=1797453815; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vqYO50q/lIHBrZPnbwopnOIJwUq0HA5DlwvW/A2LXDw=;
        b=Yk3zhtyfVez3uOuG7lhkaNG8p4EYIRnKvh+vAe/y47z+m+1fi4A95VnYnPxqrJvnXi
         OStZwoANmwNk0gas6WW/GnIIOqUYz1mF96PSIiVtG0+O30gYa0WI4JIGHZHzTSA1WnjY
         1lpwUCusX/ZAN8CN2oA+VetBsX+qpxUdEUewAyBNYwa8AESxWqetL/zQ8CQupJxg6f8O
         2CAN+uKnlKz7vwzGuvvC/vA+A1D5YnxlA2ptD5O4gSSejCbayItbHypOLyKpEH6qvTTJ
         fgiZNND1ieHkKKq8Ro2tmX8AUYZGnYuS0H+/yrLqD/AI9CRsJ+HzBB2o+2sJciJsHXz8
         yb0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849015; x=1797453815;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vqYO50q/lIHBrZPnbwopnOIJwUq0HA5DlwvW/A2LXDw=;
        b=HWIA6I4Hy+snW+FaXyhLce9buASZQXESwRFmep5DiM0qfYj94WdP1jhKolwgeGpZBI
         Xa8rDz+4g5avsfOodgG2a7iFGL4C6uevszVVgZPKEy1IS8wRm1QWJXYTJ4LIP+4HG5yX
         7gUcQxlv3qgpgtldZnI0h0jVHJyNE2710NiNGaLDdx90KCujSHynO1mdTzRf/ojjrDv+
         fnE7K35vkLTPjV5pDIkJEYQ1PWEZwwRSR3cI2FFFw4zvfNOs0wEUAm00DyFszfhWAnLW
         3+/KuvMjI0s+hcQrn5sg/55I11OkKU9X1+S++ZTgFa3Mzhbk5l1EIUdIri5ObBZaJRY5
         yxgQ==
X-Forwarded-Encrypted: i=1; AL+hErFsq2ERXw2mMvkkl1GoXvaUqY8TGbD2L/NBgIdBpUBZPqvmcdoFavJ6cfvdlRrjDsrzDllRQp8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WTdrQ/k7cIQqe45XW1GRd/73Reiucs3+sz0mXMxaUXJU0A9Sz
	EP63aSqYm5/uN7ZyTxmgU3+xRivwXkpupqK0bU03oeAPsszKJPMSLXhS
X-Gm-Gg: AZFdTZdVKhRF4dCtSF9l/waTlCoj5LqT3rLODjk3bNJBo7cU95hNiJeBG2C73s+t7pk
	9PHlM6C8ccRiha0qmtV++D8wpzb1x0KsynObuQAFWZ6KZJ7/aHHykmsFfxz+T1WC8JKD8LW3k44
	DwJvZ/qP1XGHKcmezIafet2UJykzcF7kxe4dlxrnBC6JoN2eQkOhZasIXGxLyleup6cbgrlAxlt
	FeQTOWHjaCnQ+RwVdtnQaryfkpQ+bXc2NOMlvLK5zESE6xBXOBG3dNByDpaghJyDJhY1bgGQCqQ
	jtwj5izanjmAmyq3oZvwzKS7CBhqLComf6PxfovQAZvoWUDTGSQ3FzldKUwWE851MYB9Z94NLel
	EzZgcfz/ylgpo8UKkWkA9EzRimf6YDN3PpowzWO1eqyL2bl+m3POGb4pxgNuNtFePLL92Hci8vI
	DjG4GbBMqbZPufw6vtXg1tjf2McQ4cfpzRAIBvxiQvJD2uVgfegvA1WJiGDGn4c/6f2DoYYES47
	CvS/stFiKl9qrF7IOLuOJ7dphwy/C9HxEc3mcJAHkayPKog3ZU3z8OhUc8ZGhb+A7mryOBLVkab
	JA0akqpPIPCSgQ2TnimNpmIztg==
X-Received: by 2002:a05:690c:28b:b0:8b3:4122:f464 with SMTP id 00721157ae682-8b735ba75acmr21126037b3.55.1796849014969;
        Wed, 09 Dec 2026 12:43:34 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:4::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366d97efsm14974917b3.35.2026.12.09.12.43.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:43:34 -0800 (PST)
From: Daniel Zahka <daniel.zahka@gmail.com>
Date: Wed, 09 Dec 2026 12:43:21 -0800
Subject: [PATCH net-next 4/4] eth: mpnic: support configuring the RSS hash
 fields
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
Message-Id: <20261209-mpnic-rss-v1-4-76f5baa71327@gmail.com>
References: <20261209-mpnic-rss-v1-0-76f5baa71327@gmail.com>
In-Reply-To: <20261209-mpnic-rss-v1-0-76f5baa71327@gmail.com>
To: Alexander Duyck <alexanderduyck@fb.com>, 
 Jakub Kicinski <kuba@kernel.org>, kernel-team@meta.com, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, 
 Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>, 
 Mohsin Bashir <mohsin.bashr@gmail.com>, Eric Dumazet <edumazet@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 bpf@vger.kernel.org, Dimitri Daskalakis <daskald@meta.com>
X-Mailer: b4 0.13.0

From: Dimitri Daskalakis <daskald@meta.com>

Let the user pick which header fields feed the RSS hash per flow type
with ethtool -N rx-flow-hash. TCP and UDP over IPv4 and IPv6 each have
their own field set; every other IP protocol shares the IPv4 or IPv6
set, and non-IP frames can only be hashed on the destination MAC.

The device has separate enables for the flow label of an outer and an
inner IPv6 header. Both are set when the user asks for the flow label,
meaning the lone flow label is used for IPv6 and two flow labels are
used for IPv6-in-IPv6.

Signed-off-by: Dimitri Daskalakis <daskald@meta.com>
Signed-off-by: Daniel Zahka <daniel.zahka@gmail.com>
---
 drivers/net/ethernet/meta/mpnic/mpnic_csr.h     |  2 +
 drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c | 84 +++++++++++++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.c     |  2 +
 3 files changed, 88 insertions(+)

diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_csr.h b/drivers/net/ethernet/meta/mpnic/mpnic_csr.h
index d7e874e07c46..0f6172cea1cf 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_csr.h
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_csr.h
@@ -384,6 +384,8 @@ enum {
 #define MPNIC_RSS_ENA_L4_SRC			CSR_BIT(2)
 #define MPNIC_RSS_ENA_L4_DST			CSR_BIT(3)
 #define MPNIC_RSS_ENA_L2_DA			CSR_BIT(4)
+#define MPNIC_RSS_ENA_IV6_FL_LBL		CSR_BIT(6)
+#define MPNIC_RSS_ENA_OV6_FL_LBL		CSR_BIT(7)
 #define MPNIC_ACT_STG_EN_PKT		0x7800c0		/* 0x1e00300 */
 #define MPNIC_ACT_STG_EN_RSS_FIELD_SEL		CSR_BIT(23)
 #define MPNIC_RPC_MEM_INIT_REQ		0x780440		/* 0x1e01100 */
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c b/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c
index a299dd785f12..a4ea32c8b492 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c
@@ -69,12 +69,96 @@ static int mpnic_set_rxfh(struct net_device *netdev,
 	return 0;
 }
 
+static int mpnic_rss_hash_opt(u32 flow_type)
+{
+	switch (flow_type) {
+	case TCP_V4_FLOW:
+		return MPNIC_TCP4_HASH_OPT;
+	case TCP_V6_FLOW:
+		return MPNIC_TCP6_HASH_OPT;
+	case UDP_V4_FLOW:
+		return MPNIC_UDP4_HASH_OPT;
+	case UDP_V6_FLOW:
+		return MPNIC_UDP6_HASH_OPT;
+	case AH_V4_FLOW:
+	case ESP_V4_FLOW:
+	case AH_ESP_V4_FLOW:
+	case SCTP_V4_FLOW:
+	case IPV4_FLOW:
+		return MPNIC_IPV4_HASH_OPT;
+	case AH_V6_FLOW:
+	case ESP_V6_FLOW:
+	case AH_ESP_V6_FLOW:
+	case SCTP_V6_FLOW:
+	case IPV6_FLOW:
+		return MPNIC_IPV6_HASH_OPT;
+	case ETHER_FLOW:
+		return MPNIC_ETHER_HASH_OPT;
+	}
+
+	return -1;
+}
+
+static u32 mpnic_rss_hash_opt_fields(int opt)
+{
+	u32 fields = RXH_L2DA;
+
+	if (opt == MPNIC_ETHER_HASH_OPT)
+		return fields;
+
+	fields |= RXH_IP_SRC | RXH_IP_DST | RXH_IP6_FL;
+	if (opt >= MPNIC_TCP4_HASH_OPT)
+		fields |= RXH_L4_B_0_1 | RXH_L4_B_2_3;
+
+	return fields;
+}
+
+static int mpnic_get_rxfh_fields(struct net_device *netdev,
+				 struct ethtool_rxfh_fields *cmd)
+{
+	struct mpnic_net *mpn = netdev_priv(netdev);
+	int opt = mpnic_rss_hash_opt(cmd->flow_type);
+
+	if (opt < 0)
+		return -EOPNOTSUPP;
+
+	cmd->data = mpn->rss_flow_hash[opt];
+
+	return 0;
+}
+
+static int mpnic_set_rxfh_fields(struct net_device *netdev,
+				 const struct ethtool_rxfh_fields *cmd,
+				 struct netlink_ext_ack *extack)
+{
+	struct mpnic_net *mpn = netdev_priv(netdev);
+	int opt = mpnic_rss_hash_opt(cmd->flow_type);
+
+	if (opt < 0) {
+		NL_SET_ERR_MSG_MOD(extack, "Unsupported flow type");
+		return -EOPNOTSUPP;
+	}
+	if (!cmd->data || cmd->data & ~mpnic_rss_hash_opt_fields(opt)) {
+		NL_SET_ERR_MSG_MOD(extack, "Unsupported hash fields for flow type");
+		return -EINVAL;
+	}
+
+	mpn->rss_flow_hash[opt] = cmd->data;
+
+	if (netif_running(netdev))
+		mpnic_rss_write(mpn);
+
+	return 0;
+}
+
 static const struct ethtool_ops mpnic_ethtool_ops = {
 	.get_rx_ring_count	= mpnic_get_rx_ring_count,
 	.get_rxfh_key_size	= mpnic_get_rxfh_key_size,
 	.get_rxfh_indir_size	= mpnic_get_rxfh_indir_size,
 	.get_rxfh		= mpnic_get_rxfh,
 	.set_rxfh		= mpnic_set_rxfh,
+	.get_rxfh_fields	= mpnic_get_rxfh_fields,
+	.set_rxfh_fields	= mpnic_set_rxfh_fields,
 };
 
 void mpnic_set_ethtool_ops(struct net_device *dev)
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
index 40b071ccb259..b28855077f89 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
@@ -172,6 +172,8 @@ static u64 mpnic_flow_hash_to_rss_en(u32 flow_hash)
 		en |= MPNIC_RSS_ENA_L4_SRC;
 	if (flow_hash & RXH_L4_B_2_3)
 		en |= MPNIC_RSS_ENA_L4_DST;
+	if (flow_hash & RXH_IP6_FL)
+		en |= MPNIC_RSS_ENA_IV6_FL_LBL | MPNIC_RSS_ENA_OV6_FL_LBL;
 
 	return en;
 }

-- 
2.52.1

