Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394504;
	b=LmufnzO4vJCrvEzBncWe52k2oTeTDBzpo7+1UUaRfjdspd8YD69Yj1AGKJYVwuOgbX++
	 jRt/93o03bfq7VZjYUt81+IPwHGe0ckFRxbgcMR2zEyylWopf5VYAh/cZYZ9hOqT/w/Pz
	 HM5MYafToz9duyKxNE7lq2pv95yvPfC9YfuWpwo97Gxq+uyKaq31jaY1Ic9kWsJjlon3Z
	 IifDWaqIslNAYHPpEbl8sxZ7suxG9sB9bwmIw7rUe2idHjR/tQOR/y5ExgUkiYjXf9i0d
	 AJyqgkDv4TKdCcLoR5le0BLS4tAORLxzLU5qP8JnI4W8hhgG90sCdq2evcezKw6P3WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NfhjMwxRJOonzL/bIotFes/o4xgV5MGhYolR1OVfj8U=;
	b=bQ9Xp6FtJUcGPyM4YY/lAkr1N8fEinH4XfKe9D5KrmXHERyUUBhPbhEbF0r5rptrMuVn
	 hbcYqvHwvhBRu4HjjPrHNtTc15ngz9zzjcJbGVHYhXltIc9RZlQNySZjwtHguh1xXHbr4
	 pEFCdceB319jUtcn50bqskSbLJ94y6bPjsN4N/Xw3G5tFrG/BTcKEZmzUf3JA5p3jP3ha
	 7u3ONPaCU5GTBpDgJcJd5Qb/14mQlf/14wpo32HsixkcfYvLwrwmMvNmE49tv6qn2oDxP
	 2o0XtveLAIBQO+MQyiuIWL7jX28ZV7kasDOl+EWsf+uf6LAB0HuDikcirKnLjSy7g0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0ogUniL;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2FA5606A31F
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 18:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2FA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0ogUniL
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386bd881d39so7238402eec.1
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 10:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394503; x=1798999303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NfhjMwxRJOonzL/bIotFes/o4xgV5MGhYolR1OVfj8U=;
        b=L0ogUniLUYVKAuBUgKyJBk+zsix0Isg5Ml7K3EdjYHXLaqRp0oVGuIEMKSIGBOcNQ3
         amWt9jFEvXLDwCsZYutZuKM23UC1v+UmXA8ijbfxo/KcVVL3yXrieiaZ4F5AbUad+fFj
         8OgLzB+gMAYtX3jqlNjvUG16RQa8qwZhujMl+YxNRN6k4NfBsM9iS4u6eNhLhfNxgVa6
         6r1Ra+Mro9p6HLOvb8OAvAkvefuH17+QcE+Wqp6IMgkdgX/rBeEplMG1EFt2aVRT/LaM
         IF3m5D6TJQ4ex4ePNavcmdqB+o2THfCrhOBBdIscG6zBGZfjtqjlv/mmkd9SrMeYZoQW
         6/rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394503; x=1798999303;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NfhjMwxRJOonzL/bIotFes/o4xgV5MGhYolR1OVfj8U=;
        b=d7dCpT4iSPZ5OuCdNYzPNpz3CB4CbCr67b7eCCWZk7COWEbJsT8zwnX4CaWEyBQJhK
         seq4RxRMl1ixPw5Wr5UU+fJQMrNpJtaIG7gYR9UNOPMC2XsZuIoZfWPfrsm87haLHJzk
         733rNzsKaciPIaOvyVPMw/38Kfls4EhBgxS+lMRn5oCy9Re2Lek3r9Vgv8CNNqicYmYl
         Kdn9Vl/TPo5gux3AbXtQcU0QjHUVOMEN019O2L9lnnGDSIimPHmLUx/Fk6fKRIufyipp
         NxGQaAXoxihLCD6KyD6lf6hb0iyaHjsjXFZgUl6guVkucX8tmMKXX+3g7cz2a7hMTqBO
         MgkQ==
X-Forwarded-Encrypted: i=1; AL+hErE/oiGKYEwUY7mI+MJCL+S6PjfpaJbxWsfE0GiUU72RFG/c2b+daoZpkSkd2wU1A0LE/EjLkp4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuZz9/saO16c2CA3wzQWC14NZg/iXDLcHPBLYDE7lVC1ZYZlb7
	IgivftqFz5u2bL9DzPmSlGk9faK962RovRtUAY02M5QAhpf6zSxxhqxH
X-Gm-Gg: AZFdTZdWFsRaKZ1lC9fgz4UUaC3i7EgMkOXXXjv/qLtjZTG3fg5PIo0rxYbpl5jb0wi
	4AP7r1mFF8W1Ufxt5tpi9OmhrhjjykoGMDz4EM8xQ9dPrKcMgLsRpFKKIQrA+/bKHilO9CWD1r0
	kzVLTrX2+1g4XxVr0cG0IvRjX70fbNYSY8451CRC6an5hAOnpSlZM4owhTzpzZA+ONu7raLwjXR
	xJFAl3qEkkOIGdYMrR2Kf4tPIGkiN99ZJ3r7K3FZcMQ6MgElXF8nNmlW9HrAd7qqo51s3Cbodx7
	Qywla2eLrNpoJ27K7C0K2qZ9NoMZ5Bz9vzkLrzlgx9y4KxsEP9FKpRxwaBhAfsc1g5DWLuEI/RX
	OsGSy/CpU5w5n9S8Ov0PZWfs2kPAfs/Xxm5VuCzeCRC2ZCpSe+Sm9h6Ub6sa1SnXwtNWITViEkt
	3gX/YKD/CiR9a9afgTEy3e20PcQsjhrXmPGvh8Otnpfhp/Dfkfvp3qFv87cX9nMgI/yZ3LBcF08
	HQI1vq6WOpoHbm2UIwXc4furtJn5s0o2nbQsGq0Pb5cqw6jmVzcwvimYYLsuu8BNbi1a7OyGl9e
	V/u5YgfqWy4J93PYbr+HztVfIz14oRC7fIVDpbtx2Kf9evDrPYoBcR8=
X-Received: by 2002:a05:693c:2d91:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38b2795c505mr28127963eec.31.1798394502903;
        Sun, 27 Dec 2026 10:01:42 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm84192936c88.8.2026.12.27.10.01.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:01:42 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	netdev@vger.kernel.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH net v2] net: airoha: ppe: program egress MTU across all PPE instances
Date: Sun, 27 Dec 2026 10:01:36 -0800
Message-ID: <20261227180136.75068-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Each PPE checks the length of forwarded packets against the MTU
configured for the egress port in that PPE.

Commit a7c6debfec17 ("net: airoha: fix max receive size configuration")
replaced the initialization of all egress MTU slots on all PPEs in
airoha_ppe_hw_init() with per-port MTU updates. However,
airoha_ppe_set_xmit_frame_size() only programs the PPE selected
according to the calling netdevice's LAN/WAN role.

On EN7581 with PPE1 enabled, packets received on WAN enter PPE1,
whereas a LAN netdevice only programs its egress MTU in PPE0. On a
Gemtek XR1710G (EN7581) with GDM2 as WAN and GDM4 as 10G LAN, the
MTU for GDM4 (slot 7) remained zero in PPE1 after NPU PPE
initialization, causing WAN-to-GDM4 traffic to fail hardware
forwarding with EXCEED_MTU.

Program the egress port MTU on all physical PPE instances. Read
sibling MTUs with READ_ONCE() to pair with WRITE_ONCE() in
airoha_dev_change_mtu(), and serialize the scan and packed
REG_PPE_MTU read-modify-writes with a dedicated spinlock since
airoha_ppe_hw_init() runs under flow_offload_mutex while netdevice
MTU/state updates run under RTNL.

Fixes: a7c6debfec17 ("net: airoha: fix max receive size configuration")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
Changes in v2:
- Program the port's egress MTU across all physical PPE instances
  instead of aggregating MTUs per PPE. Hardware testing on EN7581
  showed that the ingress PPE checks the egress port's MTU; with GDM4
  used only as LAN, v1 programmed PPE1 slot 7 to VLAN_ETH_HLEN
  (18 bytes), which still triggered EXCEED_MTU on WAN-to-GDM4 traffic.
- Read sibling MTUs with READ_ONCE() and serialize the scan and
  packed REG_PPE_MTU updates across RTNL and flow_offload_mutex paths
  with ppe_mtu_lock.

v1: https://lore.kernel.org/netdev/20261225025717.103336-1-yyh94306@gmail.com/

 drivers/net/ethernet/airoha/airoha_ppe.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ethernet/airoha/airoha_ppe.c
index e1f7a90ec..b50f16083 100644
--- a/drivers/net/ethernet/airoha/airoha_ppe.c
+++ b/drivers/net/ethernet/airoha/airoha_ppe.c
@@ -20,6 +20,8 @@
  */
 DEFINE_MUTEX(flow_offload_mutex);
 static DEFINE_SPINLOCK(ppe_lock);
+/* Serialize REG_PPE_MTU updates across RTNL and flow_offload_mutex paths. */
+static DEFINE_SPINLOCK(ppe_mtu_lock);
 
 static const struct rhashtable_params airoha_flow_table_params = {
 	.head_offset = offsetof(struct airoha_flow_table_entry, node),
@@ -104,9 +106,11 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
 {
 	struct airoha_gdm_port *port = dev->port;
 	struct airoha_eth *eth = dev->eth;
-	int i, ppe_id, index;
+	int i, index;
 	u32 len = 0;
 
+	spin_lock(&ppe_mtu_lock);
+
 	for (i = 0; i < ARRAY_SIZE(port->devs); i++) {
 		struct airoha_gdm_dev *d = port->devs[i];
 		struct net_device *netdev;
@@ -116,15 +120,18 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
 
 		netdev = netdev_from_priv(d);
 		if (netif_running(netdev))
-			len = max_t(u32, len, netdev->mtu);
+			len = max_t(u32, len, READ_ONCE(netdev->mtu));
 	}
 	len += VLAN_ETH_HLEN;
 
-	ppe_id = !airoha_is_lan_gdm_dev(dev) && airoha_ppe_is_enabled(eth, 1);
+	/* Each ingress PPE checks the MTU of the egress port. */
 	index = port->id == AIROHA_GDM4_IDX ? 7 : port->id;
-	airoha_fe_rmw(eth, REG_PPE_MTU(ppe_id, index),
-		      FP_EGRESS_MTU_MASK(index),
-		      __field_prep(FP_EGRESS_MTU_MASK(index), len));
+	for (i = 0; i < eth->soc->num_ppe; i++)
+		airoha_fe_rmw(eth, REG_PPE_MTU(i, index),
+			      FP_EGRESS_MTU_MASK(index),
+			      __field_prep(FP_EGRESS_MTU_MASK(index), len));
+
+	spin_unlock(&ppe_mtu_lock);
 }
 
 static void airoha_ppe_hw_init(struct airoha_ppe *ppe)
-- 
2.43.0

