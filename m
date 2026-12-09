Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849014;
	b=n0Fi9/4xPOCkLbUXQaJWgZGiN2KG7SdbiISyepRAEJyHkIYsF+zigZKfmVBp3xEWj7d8
	 f/ty49416jXCjzuClTX1eMK/wAoaD/vW4BsLm6kaiE+K/3/EKs9CNQL0gjh3Pic1qn0CJ
	 8DCVksV+qXV3SSuyu0KN1jSg6rkvrHnZJK3X9q9dJHRo0XNhivcqCth0sgc7jlGlqV9+w
	 Aa/BgzuaLnBCf57bELa2vB5L2A4k7DU7KoSmTSsxSzx4tDcYk2TOJFCSTTOTXWEzSSqQX
	 F2axKeXXTAdH8I04rJUcTqdZgVvf5pURYGkacjKof7jbM2NBbJjJJhOB6PKOmdCAiJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=3PMyPRRHz3N+OVrwDKOXCl5jLd9RtZnBUoj7WIeRCdQ=;
	b=3PMrexNFDbQMUd++pn5TkujTxciM7aZwg89SHFZD7V0kvAm1qFRqBF7+Ef4z2nhpIlRv
	 Ho3QnXUjaIc1BAubErxg6KmU2rQe+TgzgczbUhB9L5DOw9Kilnb+lbttkpLyFMCuXYZRk
	 UAjrfuLlitfX9fWvm0REEuZymUoIfeVywFCajT3pgcu+Cx8flwGEls4WazuQ8yVP7b6wH
	 DudOAErrfKEf+w/BxtlMaCeeurltC8U483LyrhN4vxqyGOhkWfRSluSAxg0jxozSLO6tf
	 Mz+DLaUKy78R1gYg7ZruZkTQOGSwyfubpJI1HawcY30LheBe6JDpAdf9PPRto9Rny/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFHEeCvN;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C3B606A334
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 20:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C3B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFHEeCvN
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4efdc8c20so10068717b3.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 12:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849013; x=1797453813; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3PMyPRRHz3N+OVrwDKOXCl5jLd9RtZnBUoj7WIeRCdQ=;
        b=eFHEeCvNyrt7tzZBDX4GWcW2+JCHv+3J2hKO7srz5ZE1uiiL4+mdbHk+jLdjqvueVu
         bxEK8SWEz8PyalOnm18FXwYyp9cpRBaaz2nA6Gzf36FN2OIIxrDQRuMj6zwAqzCroamr
         +MNjLl+FHHbf6CL0yxrVpB/+o4moi4koPcW1luyK6fK1YR0tpXnhQ8snIAYRTaZisgwP
         12ZEiyxhNb5cJoLhhSfFuNK6cYCMH1AkBw/kepOHedWkKVymzfppsN/VknC6/963W3tW
         4eKJBV7BvkVFxaQl1EQIc+whPjlQxfQYuNSuC5acGchRrdmUxS525SWo5if5a5a/WWFQ
         mzSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849013; x=1797453813;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3PMyPRRHz3N+OVrwDKOXCl5jLd9RtZnBUoj7WIeRCdQ=;
        b=FTzfMfoHkNvWMKA3trEYwTRjyxAiCbz6+fkkuNELGCxrBZldiGKeE2TCKmcs0mpNGm
         BA6wLb62UgE7OACOzYGaih+hldV31PLza4q2vNM3NDcii4/8MU9bCYw/5FuWcB9rKGIv
         1iv9zch8KfbRp/1CW1DBdWJ1KCDhVO8b6bpKqJFBS8TfiVMAvOU3I9qEbpg2QVKr7BT7
         Or+PGKJa2G1X9qIES6VNrsCx1NhdPI1uOHxoxbKdJk7FAIZYoRXYUSVdOWT/Xhfbhh58
         rkXSYFtV0BfhExTRqOa2zcgQgoZjrbdwDvOxcpBMunC1lDhHF+SUidNvGdWXQz93qvMA
         e8hA==
X-Forwarded-Encrypted: i=1; AL+hErHnRu3FfLiVNTVlkRef4py1eRBgqdhyR2TU3XsIzfpGvTdJucMcra8ksMtCSuUGMSNFp48fZIg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vtSuc9XuHdev2ZoNoy/9KCSVWdgN7TWLP8I9CKQ9cn6f6OV4f
	phkGsBLz9OcuFaJkf6CgQlfAUWcvtUyccsmC5+139rLo2naqCsMvLnzE
X-Gm-Gg: AZFdTZdW3JmTWUiLab4+mK18YGnPh9lhlrFgpi9oJ4r8X1d8aKj3XQGCZ9+fF/eR0vD
	sX2+28zrPt0IL/BSyw7qraTgpFqclCBBAd6O0a1tuQWnDv84tkob8S0mcv23O/HkFBu9ZEKOog/
	t56xTYVtjDZN8f+Jx0HBwjJEgQ00YGKebUgaMBPAonso+hlrH1RodRhGwze0vYjwHtVwqxZdpQ+
	//auihWXNNxi4hDVzgRY/RR9dwuIzbI9q3sVL6OvBndFgQMODQTN6t34CjvtOdIqc7LJNXGfZAY
	6cAkCSfcmlhRsqo7erTrM9iLwg9Y1QoMt54H6OG3Ub/xjhHH4jdsYtndb+ovq8eg0H2aFSqdLV1
	8cPw6j3SklcfCpgnM75V7M0Dp+MBZOVLWktPWCn8hnffzTas9lBps4EJQttycwCQ5k/pFfGF/ei
	c8rdUBc6Ofn0g/ptT8snoO47z2S/+/jtrdnUv0MIguXb2D9VIUa7tF9SZ+VUa/NSI/Uho7C0rvI
	lMfyGr9QOGW8jLuvSipFPgJeie/ebtSVBZaZr8UgYh1YliT52a6hwnnxH4BxIwDyBsYypwH2876
	7MMXslxOE+YSGSZcK7vRPxppWw==
X-Received: by 2002:a05:690c:60c5:b0:8b5:6873:52c2 with SMTP id 00721157ae682-8b735789ca7mr22860247b3.0.1796849012866;
        Wed, 09 Dec 2026 12:43:32 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:3::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ea58asm14941617b3.37.2026.12.09.12.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:43:32 -0800 (PST)
From: Daniel Zahka <daniel.zahka@gmail.com>
Date: Wed, 09 Dec 2026 12:43:20 -0800
Subject: [PATCH net-next 3/4] eth: mpnic: support configuring the RSS key
 and indirection table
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
Message-Id: <20261209-mpnic-rss-v1-3-76f5baa71327@gmail.com>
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
 bpf@vger.kernel.org
X-Mailer: b4 0.13.0

Let the user read and replace the RSS key and indirection table with
ethtool -x / -X. Only the Toeplitz hash function is supported.

Signed-off-by: Daniel Zahka <daniel.zahka@gmail.com>
---
 drivers/net/ethernet/meta/mpnic/Makefile        |  1 +
 drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c | 83 +++++++++++++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.c  |  1 +
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.h  |  2 +
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.c     |  2 +-
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.h     |  1 +
 6 files changed, 89 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/meta/mpnic/Makefile b/drivers/net/ethernet/meta/mpnic/Makefile
index 1910df806d77..d31969343d57 100644
--- a/drivers/net/ethernet/meta/mpnic/Makefile
+++ b/drivers/net/ethernet/meta/mpnic/Makefile
@@ -8,6 +8,7 @@
 obj-$(CONFIG_MPNIC) += mpnic.o
 
 mpnic-y := \
+	mpnic_ethtool.o \
 	mpnic_init.o \
 	mpnic_irq.o \
 	mpnic_netdev.o \
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c b/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c
new file mode 100644
index 000000000000..a299dd785f12
--- /dev/null
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c
@@ -0,0 +1,83 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) Meta Platforms, Inc. and affiliates. */
+
+#include <linux/ethtool.h>
+#include <linux/netdevice.h>
+
+#include "mpnic.h"
+#include "mpnic_netdev.h"
+
+static u32 mpnic_get_rx_ring_count(struct net_device *netdev)
+{
+	struct mpnic_net *mpn = netdev_priv(netdev);
+
+	return mpn->num_rx_queues;
+}
+
+static u32 mpnic_get_rxfh_key_size(struct net_device *netdev)
+{
+	return MPNIC_RSS_KEY_BYTES;
+}
+
+static u32 mpnic_get_rxfh_indir_size(struct net_device *netdev)
+{
+	struct mpnic_net *mpn = netdev_priv(netdev);
+
+	return mpnic_rss_indir_size(mpn->num_rx_queues);
+}
+
+static int mpnic_get_rxfh(struct net_device *netdev,
+			  struct ethtool_rxfh_param *rxfh)
+{
+	struct mpnic_net *mpn = netdev_priv(netdev);
+	u32 size = mpnic_rss_indir_size(mpn->num_rx_queues);
+
+	rxfh->hfunc = ETH_RSS_HASH_TOP;
+
+	if (rxfh->key)
+		memcpy(rxfh->key, mpn->rss_key, sizeof(mpn->rss_key));
+	if (rxfh->indir) {
+		for (int i = 0; i < size; i++)
+			rxfh->indir[i] = mpn->rss_indir[i];
+	}
+
+	return 0;
+}
+
+static int mpnic_set_rxfh(struct net_device *netdev,
+			  struct ethtool_rxfh_param *rxfh,
+			  struct netlink_ext_ack *extack)
+{
+	struct mpnic_net *mpn = netdev_priv(netdev);
+
+	if (rxfh->hfunc != ETH_RSS_HASH_NO_CHANGE &&
+	    rxfh->hfunc != ETH_RSS_HASH_TOP) {
+		NL_SET_ERR_MSG_MOD(extack, "Only Toeplitz hash is supported");
+		return -EOPNOTSUPP;
+	}
+
+	if (rxfh->key)
+		memcpy(mpn->rss_key, rxfh->key, sizeof(mpn->rss_key));
+	if (rxfh->indir) {
+		for (int i = 0; i < rxfh->indir_size; i++)
+			mpn->rss_indir[i] = rxfh->indir[i];
+	}
+
+	if (netif_running(netdev))
+		mpnic_rss_write(mpn);
+
+	return 0;
+}
+
+static const struct ethtool_ops mpnic_ethtool_ops = {
+	.get_rx_ring_count	= mpnic_get_rx_ring_count,
+	.get_rxfh_key_size	= mpnic_get_rxfh_key_size,
+	.get_rxfh_indir_size	= mpnic_get_rxfh_indir_size,
+	.get_rxfh		= mpnic_get_rxfh,
+	.set_rxfh		= mpnic_set_rxfh,
+};
+
+void mpnic_set_ethtool_ops(struct net_device *dev)
+{
+	dev->ethtool_ops = &mpnic_ethtool_ops;
+}
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c
index 634d8c8006e1..28147870d3c5 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c
@@ -417,6 +417,7 @@ struct net_device *mpnic_netdev_alloc(struct mpnic_dev *mpd)
 	mpd->netdev = netdev;
 
 	netdev->netdev_ops = &mpnic_netdev_ops;
+	mpnic_set_ethtool_ops(netdev);
 	netdev->stat_ops = &mpnic_stat_ops;
 	netdev->request_ops_lock = true;
 	netdev->priv_flags |= IFF_UNICAST_FLT;
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h
index cbc397dabfc1..26eb06c5dd15 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h
@@ -74,4 +74,6 @@ struct net_device *mpnic_netdev_alloc(struct mpnic_dev *mpd);
 void mpnic_netdev_free(struct mpnic_dev *mpd);
 int mpnic_netdev_register(struct net_device *netdev);
 
+void mpnic_set_ethtool_ops(struct net_device *dev);
+
 #endif /* _MPNIC_NETDEV_H_ */
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
index 8f47188eff89..40b071ccb259 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
@@ -132,7 +132,7 @@ void mpnic_write_macda(struct mpnic_dev *mpd)
 	}
 }
 
-static u32 mpnic_rss_indir_size(unsigned int num_rx_queues)
+u32 mpnic_rss_indir_size(unsigned int num_rx_queues)
 {
 	return max(MPNIC_RSS_TBL_MIN, roundup_pow_of_two(4 * num_rx_queues));
 }
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.h b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.h
index ab3de1139aec..0b051e4abc75 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.h
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.h
@@ -60,6 +60,7 @@ void mpnic_promisc_sync(struct mpnic_dev *mpd, bool uc_promisc,
 			bool mc_promisc);
 void mpnic_write_macda(struct mpnic_dev *mpd);
 
+u32 mpnic_rss_indir_size(unsigned int num_rx_queues);
 void mpnic_rss_init(struct mpnic_net *mpn);
 void mpnic_rss_write(struct mpnic_net *mpn);
 

-- 
2.52.1

