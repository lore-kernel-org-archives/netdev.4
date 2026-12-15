Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333677;
	b=zvAD8IfmZMcZDw7bsj7BHaghyGl4KUtK/nePpWY/WiQLI3QK3TDpnuZsP94Dein6EkMq
	 P1GScAyF7lHnFSl2/cEOsrKC4PJdsLTMGh0y4/Sz+7w0ktEd1EToizRJIyIp8N/eBlfLE
	 JvQp6plIsomnTRvyG3JMFItB1TJcIIOZd2zKj4yE3MgT9YIxCLe4+xysFx/sFOM94T+4R
	 ZNKDlOD4/H6zvvb9CxeNDmdL6bCZWvoaFk6JliPClqdp2Hcw/Fc/Y2y1QPcBmkeBBVqwN
	 Kf6cfoj4mObhzbxu0pJw3iwxU4aaY46iW429nZwY1J10PFuUmUuSaIo5lLB0s+y9XvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IC8u0seUfyB70oLrUu3WHh+YXS033OLpuQJVj4NPjUc=;
	b=rm2c672XmIx3zVmPmExD9VBYkIbaUqTGNV+4QyYHHlTfB24dOvEk+/3p/7WpEAdjsups
	 RlNS4MqjZJeTPNlBX77bwQ1I97KfmBP47QeYjBIe1qQzPqHT5JJBqFOZJs0YHM5jY2z9n
	 8Qw0X4qxyg/ueqL8HbRd5AOr7D1UQd+7581Wc0QbVNsGQ4fAqscunC5+8z1yP7t03aht7
	 hmRklnwa7lXgPzeYeMySq1aEd6sFq1bZ+iUDcgCA6mpU8LQB+1w4EB5zO9m6N95eXFNJ0
	 SV5iYk6G2hC6cHdWa4NSkGzAcQYYLhw1pTpT4QPgaed5oXqqJEDQ69rlHNAvpZlfKUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FbOpGL7C;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDAE606A6BD
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:21:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBDAE606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FbOpGL7C
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-921e822b7f1so5244646d6.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 03:21:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797333676; x=1797938476; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IC8u0seUfyB70oLrUu3WHh+YXS033OLpuQJVj4NPjUc=;
        b=FbOpGL7CQ7Y02OKeSYvYDRm++3v8HDRBJvmlaaC8qzYyd1abetlUZk80uQOR7C2LC0
         XNM3vFGk/L0OpNMpOyCrvGwabq4vp88tFVITw6ifQ0/Vtsaur6yrTHFYraXisPrfuujR
         DXFKObvMYXbPIVml1dabXfByCOJAtafSCY+O5sTOdLnoBpahs8t3mfT7tu6pPwNt94L0
         d7vPtpkmr/NG1GGpuInrE/nEWOIC0pa36EOfoICXi3fuERzshiEF3qG+KDLx5oFZN9Lu
         eoyJ6SjJntaQzPOu9caGYM1L4KNK78/I+AfR1wlDawWFarB+LhtGltXIqNuWATwRXyhD
         1mGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333676; x=1797938476;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IC8u0seUfyB70oLrUu3WHh+YXS033OLpuQJVj4NPjUc=;
        b=TwgNUZDBPWxMdklz+LxetBaBrQ4rY/XQeuowsSU+ijMo7I+5lM61j/I9DE7bMkdkx9
         ADnBNr+Sg9FDWBJkOwkfSUJPo7tdXzK0zXsUYG0qDm7KpcYAlmmLYPTPncEeat328fCe
         6TN1hiHCXWz7qf8m+Z6wSDmx6vB656jmn9uXoUMEvVcruhe3Mgyz9ATLtABHap/se9I/
         pMFZqgquOxokkWcXnk/OT7TfltM+JLpPWNwR7fPZ7xw03XBKcEqMx1dg91EcfQ9z/lnQ
         DmWUzNUee8kmPmYyk6D2Q9W74zu6NXvDHuVd3Ip6ZSvNMav+QrhDDm3Bsh2BaHZj3NQE
         SuJw==
X-Forwarded-Encrypted: i=1; AL+hErEFcIkn7kHu5tjdp9I8iqXxgj95NQFn7Iiv1l0BXykU8YFDZrdtnxd/4dg2C566yifJ7UVwVAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJeCkc97ElKDHkPjagVTic0XwonYsJEyzlJJkl24UHrGmdZp/J
	LzBFJ7JQtP70ycbEYV+wuA1sZVwTctumRtm71b3I81LHT7nyhZoBSISZ
X-Gm-Gg: AZFdTZeuKplX+Dq15vKwvcksfahz/K6BAnjpmhQ+HXoSt3xZ6pxMxGTEtPrxqP4lNtW
	t7E3aOQqRrXTCyrJZbfRUd4VkWQWuvWQlhwa4sLYezoZUkhbOwX04Q6oBQQDm3CkreNrOPBcQsn
	wsBduJbCx4piEKu1Vs2Wc+wY60wnoi7DLYigHTgm8jcTORK7iEF+LCUDcTgfxellzSvTulF93MP
	k3K7i8+IH27UhtyIjnxuNAAdBXZntzkWm9CSLgmvoNOBbBI79vGJMKqs/jcTcomS/GXPbb/i9O6
	BvzmJOgjMYry0yQ8/f7evahw66Kk5sWw5FhzCdPtIajkk1PvVmEgdMALhh8KRrA8pxZ1Jh1XOR3
	ScCzdw6VTuF7bZpccSsfVTACPkk0GC778NBMCg+u0V35AmNjSHodc9ZfwEtINyIqma7LlgKZGwQ
	uBSPVDJEdfdrvArq1irT5XNvdGslnCha0jeGRcN1+Alotf94llLNZsMmU9/uIEXJKIfrNooAMwS
	bEXvXIuLt0ljtt1a2P490782R9uQEVwJM0kOIkEP6ckWe1JSsnzDIzCF0Wtmq+/fzwIm4cR888X
	UPTSqsQp8axNw7fgbbFLuF7k8AtnnN30e57LkvocaWb7FK0=
X-Received: by 2002:a05:620a:19aa:b0:942:a42a:78a2 with SMTP id af79cd13be357-94caea41c9amr332369685a.31.1797333675752;
        Tue, 15 Dec 2026 03:21:15 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:2::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2ee068bsm93153085a.13.2026.12.15.03.21.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:21:15 -0800 (PST)
From: Daniel Zahka <daniel.zahka@gmail.com>
Date: Tue, 15 Dec 2026 03:21:03 -0800
Subject: [PATCH net-next v2 4/4] eth: mpnic: support configuring the RSS
 hash fields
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
Message-Id: <20261215-mpnic-rss-v2-4-3cf8fa0481f4@gmail.com>
References: <20261215-mpnic-rss-v2-0-3cf8fa0481f4@gmail.com>
In-Reply-To: <20261215-mpnic-rss-v2-0-3cf8fa0481f4@gmail.com>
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
index 97e9ec8cf55d..3b437121f262 100644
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

