Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798758774;
	b=3M0SIYpMBDGnRY383BgJUrTkYtK2LlphljfQCPQp9jdfsq3bujDOJjfR/lMsHGbB27OU
	 KJW0098oY5U3Gg+ICBgmCupgk7ney+37aZA9WtzChqivwu5yq/jNTRhBemVzW+dwB+etl
	 cOt0poXwC2HepODeCOvC2x1fbujiVSuodRjzlbplP2uMA+nEixmEg/6WBLaXTBz2kBJrS
	 jBxwQpfbg/3kE5DmWr53Qa3az73MIR36GmKuHjl5o819+ZC1jFQWuYa6YQ4Ij/Q6JVFUf
	 SYnlTy1uLybJ9McHN7z3ozuj4nj4HujX7enfSq5AjEPETnFr630IoLlezBrYpMPSzlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798758774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8m7ZO8rgW1GMe2cU1XeETbiaCv5+rGVdhsFUy9s9tMg=;
	b=jXX77vse6dunQD1JlY8i1NExu/njsuzOnHlLIdvS1xfTNXpvENM2664SmCwfLpYQbAhw
	 rIK//SR25KX30fxzJ/ff6Rpno5RL8TqeKFji5YgBncBC3FdUHNsfWoeT7lj3Ckrtim2Z2
	 MIUROQ/l8HRI0cYGE2zWwgZXuxMafsQ5AuoVFTB6SVQ6wMhsh6ZCPznyPYCeLqwtXN20g
	 QwM86KvgnfSuahT92kfRUwjIYgId/LGy6aVzQ81zUYA0u1dQScuZSCOCtPQ00yKPDpPDr
	 hQJzDTx2yY6D/lkGKXP63zh8sFOvym1cnwkvSMpRex6rSLflUg5GrcbUW0Ex7pGJyMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VRLmacq0;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1941606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 23:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1941606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VRLmacq0
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bf4883872eso5645015e9.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 15:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798758772; x=1799363572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8m7ZO8rgW1GMe2cU1XeETbiaCv5+rGVdhsFUy9s9tMg=;
        b=VRLmacq0pP/stXXSsrsPxGqx0LIHZVhByj7I0XqkTIOPAxhLjZDF1w5tzZXs0FJi62
         ZJX4VNicB8x6OW6Ny1RZi1Bx4xLxqpuA8KMXfPDiRAtOjiZ65HeEP50ijJwXS419ZqBW
         o8vHDeTMNhvRNsGW9Uvk2yaFbhIGNIudVgsFUeCNQRl9FHf0++rn066vANYxIz26BXhX
         EB260MVxvKuLA4yv67kJHrsof0LJUsOT7jg+gYrfQVQTjgzdnM13QFbRBmKBf5pJ0lFE
         aUAYKbh2gKDIcVV+o38YtOcVvUx+EmjAHYy5YUlkOjyKg5Oo2W2FfgYJGErBT00U8+cJ
         Z5pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798758772; x=1799363572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8m7ZO8rgW1GMe2cU1XeETbiaCv5+rGVdhsFUy9s9tMg=;
        b=D04S5LT4CT7KrPQx2r4mxURO90ANXECKTpjEvdFyYGV9J1nhZA26nuYlLfuu9Y+tXc
         zYIjPYaTnBDwpmdw1cK3EzZP/nZ/M9Ri/dtOiVJRbaZb8qk6W4Ip27CKlKdWKFthI587
         ZnEjGH6XUNvspRPayavWeybXY++FLku5fZKYOFf3uf/hnlIvtDeIyCHy26lkp4RT2nXp
         3KI9JAQX3FOCvj+CPrgYjdbd9xH+pF6VcWp3Tfc1DGlS5u4FthYEFqA+BieuDbCEvYkY
         ufuUPK5HSoxZ/KGtsh3luNeykPLmIdfMe0h5/4VEHP8JDHE6sXOqdVvO7dhuUXIZ7M1z
         PdhQ==
X-Gm-Message-State: AB4q+uEfxZso0ihC8NaFBTUrvjSjlNS+XXl7RRpdH7dRbPhFnUkPdb+d
	pRhNv8Zyjbn1q0y3SuJQfa0Mrui1Nk8i0TT+imc1812oIx5EUUTk4F2duqdz7A==
X-Gm-Gg: AZFdTZcOrVGkyS7xMd/Z2vOJr0PUNub87ChMaPpl2SYBFiFhHvwV4+/ajsm6YbTY9iD
	ETcosgkJzF10T/YKKg8ImZI6KlpAvIFDXGrP5YFUnG0Zzvl9fz7dn3x2eEcGf3o+zz8PN4IeUKp
	gFF6h8ZNr0e7jntTw4o1d2L99PH4DI0gH4+feqhJ3IOgsnDKms04E3c9rXv+z0hmcO3Px7kWQYl
	smpQCBgQ9Lna7x+0P3TlvIkGHcYbAkPKgsNyPWxNTzRt0v81f2g7kXlJ2fYYoCAbygm+x/UsGZM
	OESedbbzM/tmYQZi/UvPQuEyEU1+jIK6LM438ZLevZbhBW8wzJHZ9mzIJxc+Wf/ntNRU7CuW85h
	M9lfw4Tb6kzhsOmh31wBmKKaNwI4wy6e5QLLJbhKB9RWUTyl7PCDkZ2toelysbOHJwP/mlSOdgA
	tVELkDu3vsrV4QEeflmEygFkllvj18t4dWp9lUjJrjsv4r8QaS0QcKl8RbOWcP8HiN9IbqGaJX/
	0rLuaWutz3pT/gyVB6mOKpIC3vWfCrPkU6hjiIykOe/Ed3lIqOv+ph/3xvCf8rCNNQ0QhG2Btw5
	+W8kVe11UZdlVY9KkqXNQ5MHZXlNpoAvNqmF6K4uaoh4S2p5mTjp8H9qw1KxXDFqisuylSqYrz7
	WzC/Md+wvCOpUbWWwGCcCvO8nmONrkGW42kmiJIKpn2AFrqTvl07nZdXtD2tpIEVtAb5569vRDS
	unnes88qSi9KA5Wne2Yq6r
X-Received: by 2002:a05:600c:4e86:b0:4bc:316f:8cba with SMTP id 5b1f17b1804b1-4bdcf8cf3admr533162425e9.18.1798758772014;
        Thu, 31 Dec 2026 15:12:52 -0800 (PST)
Received: from localhost ([2a0d:6fc2:4f8b:e900:f4c6:a18b:74c0:ebdf])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bdc96c7b69sm329288815e9.3.2026.12.31.15.12.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 15:12:50 -0800 (PST)
From: Rani Hod <rani.hod@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	rosenp@gmail.com,
	Rani Hod <rani.hod@gmail.com>
Subject: [PATCH net] net: ibm: emac: don't offload the checksums of packets with IP options
Date: Fri,  1 Jan 2027 01:12:11 +0200
Message-ID: <20261231231210.749647-2-rani.hod@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The TAH does not support IPv4 headers with options. If it is asked to
generate the checksums of such a packet, it treats that as an error and
terminates the transfer (PPC460EX/EXr/GT User's Manual, UM2024 revision
1.22, table 30-1 and TAHx_TSR[IPOP]). The driver asks for that for every
CHECKSUM_PARTIAL packet, so these packets are lost.

Add a features check that lets the stack compute the checksums of such
packets.

On a WD My Book Live (APM82181, Linux 6.6), none of 10 UDP packets with
IP options arrived at another machine on the same network. All 10 did
after "ethtool -K eth0 tx off", and so did 10 packets without options in
both cases. With this patch on 6.18, all 20 packets arrive with the
offload enabled.

This patch was written with the help of an AI coding assistant (Claude
Opus 5.6).

Fixes: 1d3bb996481e ("Device tree aware EMAC driver")
Signed-off-by: Rani Hod <rani.hod@gmail.com>
---
 drivers/net/ethernet/ibm/emac/core.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/ethernet/ibm/emac/core.c b/drivers/net/ethernet/ibm/emac/core.c
index 612961ef2..98e28361f 100644
--- a/drivers/net/ethernet/ibm/emac/core.c
+++ b/drivers/net/ethernet/ibm/emac/core.c
@@ -41,6 +41,7 @@
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/slab.h>
+#include <net/ip.h>
 
 #include <asm/processor.h>
 #include <asm/io.h>
@@ -1414,6 +1415,19 @@ static int emac_close(struct net_device *ndev)
 	return 0;
 }
 
+static netdev_features_t emac_features_check(struct sk_buff *skb,
+					     struct net_device *ndev,
+					     netdev_features_t features)
+{
+	/* The TAH aborts IPv4 packets with IP options */
+	if (skb->ip_summed == CHECKSUM_PARTIAL &&
+	    vlan_get_protocol(skb) == htons(ETH_P_IP) &&
+	    ip_hdrlen(skb) != sizeof(struct iphdr))
+		features &= ~(NETIF_F_CSUM_MASK | NETIF_F_GSO_MASK);
+
+	return vlan_features_check(skb, features);
+}
+
 static inline u16 emac_tx_csum(struct emac_instance *dev,
 			       struct sk_buff *skb)
 {
@@ -2989,6 +3003,7 @@ static const struct net_device_ops emac_netdev_ops = {
 	.ndo_validate_addr	= eth_validate_addr,
 	.ndo_set_mac_address	= emac_set_mac_address,
 	.ndo_start_xmit		= emac_start_xmit,
+	.ndo_features_check	= emac_features_check,
 };
 
 static const struct net_device_ops emac_gige_netdev_ops = {
@@ -3001,6 +3016,7 @@ static const struct net_device_ops emac_gige_netdev_ops = {
 	.ndo_validate_addr	= eth_validate_addr,
 	.ndo_set_mac_address	= emac_set_mac_address,
 	.ndo_start_xmit		= emac_start_xmit_sg,
+	.ndo_features_check	= emac_features_check,
 	.ndo_change_mtu		= emac_change_mtu,
 };
 

base-commit: 8666f51d72f4bd0908994ab12eb4d3e011b8f480
-- 
2.47.3

