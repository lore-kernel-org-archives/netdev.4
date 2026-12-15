Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346288;
	b=rKPRutN+mme0JTa6HDSOgzfVKwqfnG/IerbLvUF63RvGp5exz5a/Kj3Tzq9kH1hyOtKc
	 lfm3fR02E6xizQcxIXZSITBxbxP57uGX82YEYN980x3VpZc/ONW4PxkEqiIIxX41UdMfT
	 e+NJhfa/Cyg/6VKEJw8323V/7vJcwtAkdQX6vS8w7ZoFqZIWQXf+JzslDIe333q+4CDK1
	 UVyAPLHAmdiozIoVXLlTU3ls0vlX+ycnbyCfOuwZcD4fbOgklwkYET4JZbLen0HeJjsH9
	 3FDyiJ+4KmCmHkbSVlkdNqCWtYFE3Zz/RU/1S9saxD03jFsLIKq3C0QIyECUp4rigSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XzcSvAwMkRGQlNtCI2YU5itsiFqjorgHX8wh1cKJy4Q=;
	b=jyYSUKKBFk1Mz+IOFafh/DGf2a7sHreHizZMBtyhol0covmbhu6sQn5rBbyiOtgKXXoF
	 uaP9eqaKh4B/3DwmjmQSOfnrdejJISAU/dN67xkTHWSaveWy998Gv4Y6+erm4iU8NjiJX
	 3tXFkICeHsUF4+AkIDk7psiwiN/JbB9gk/gg54yT9V8ggvLhh0PqcNSPg5+tTulcQ+rir
	 aqtukaUUcQworpvLQuKtKqpOuduCitwfahC9Ztg0VVbcCVbaQ01OwtckrXOS9x4GIrEKD
	 GoYmSLlXLyyyr1Y0pS9K23/VTQ6Odxlfo1fAoFxCbDx8K9F5mvR+tCXDdEjHZB3lJ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zi9UdH1c;
	arc=none smtp.remote-ip=74.125.229.139
Received: from mail-dl2-f11.google.com (mail-dl2-f11.google.com [74.125.229.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBF1606A322
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 14:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFBF1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zi9UdH1c
Received: by mail-dl2-f11.google.com with SMTP id a92af1059eb24-1b5e3f5d364so85814c88.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 06:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797346287; x=1797951087; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XzcSvAwMkRGQlNtCI2YU5itsiFqjorgHX8wh1cKJy4Q=;
        b=Zi9UdH1c+wOJ9LuK7yU6Z7Vq/h+ylRZNFE2y0Mbg0BRtUn5zY+AIrod8jDGva4p1WU
         FTAd5upYvElkDWGmYHgnQ4/B7OV1xRGG9FMc3Mz9e2z3vEO+Iy27lh4swK/pvNYcl+xr
         nd8txuSkigYuBHr8qBDaLWPyz7dPWyV//xWxlchPK9zoDHvOuzmks0sc7acpCjZ8xn1c
         OtVrogwNyYuud7g79PM31HN06GBiBPs8QKUb77TVZ2goaCC3ZNYwDXL5vNYI4LY+t3fx
         hlvpsObJK3yEk4N1pi2bXmUUWxE8YYEUTM8uYP4U+t9vBEMq9jbzoNDBD9mTRb8ZpqOG
         czEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346287; x=1797951087;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XzcSvAwMkRGQlNtCI2YU5itsiFqjorgHX8wh1cKJy4Q=;
        b=Vta4H3GX1rsTwpGpLRujaw9oeq/EhXCU0AEheYrFiwMLYPJlwM3852H6FlbFdnxuGX
         044p8wldqHA4+DPUKlkHgqYszwzPCNqCrHyg86sVZo/3RD2KoDV+a9h4Rebcc7QKoRO+
         UtHEtPMyq/NKLVU2chtBQ1+ja2BTt6c2wNUN96zWB6JRiMs5RdLlk/sXhB5Qrdgq7DS6
         SqyyqAhVF8XyTXOPdKMzLUai3EPmUTzif3viq5lTZKrImFMiiTFFeNRUrW+/g1neJSEo
         ml+lE8R9oljlYTLgcLDZGZGtn5KJ/bbN9wLL47xtCU1S7EnQw//MyPsGf22BrYZ5MSkV
         Tw4Q==
X-Forwarded-Encrypted: i=1; AL+hErEp4oubnJMGssMPjHaTfATG2zP8qFIqmBNswVlm01NwSAAsk3lrseZ7JknA79capG6xzgSnP2g=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/sNhzJGirqIVFbbbqR8AEQdIjeqtubR6EkDSnZpyzlxoNGj26
	2dWFhxIcSg6RgvGXzO9mv8Z7/FKM2n1/fPesxZhBFFc/1hxlLbAlL9bA
X-Gm-Gg: AZFdTZf89JIyloOBFAftZgVDm9RCQuDRDGJnYbrnP0NLUQ0pd34vRROHARPCikQMlKW
	xDIUFqJ/AThfR5BEnQZeXBXXeBgnp6Ztvy4UpsBe7VJbmo5x1isr8GXbut44+QYAlJ6zwFRmAUE
	ITxRsPSfgE7CMJDez8uFqxC69iFmI8vTg0bVUA+0Csf3QadBdNbGO1FPOYGPaJP5z+c6jIyH/wF
	pUcph+7H/XpAhrW92Q7CEvrHX+QZtauujyMCAw0JqqBLlTXlbRXKwXsV/kVXAgCmKKnRaSoYudg
	Uaf8qI94V3Ac0KdCV1QZIdaU4IzvfwvwTAVgd3B6aBRqO0DzM/sG2RogC7gw+5kS1XC+xSbfnAy
	BMyaNFO3z1gWO0j/Ysg78NPa3HFa+lf1vXpHJACCBXgtvKZLzOuH9uMqHMp63kKwUJ4yi253nVU
	oyJxpGk9LWhf1NGrrL8PR7L25gqHuP5Hj6dbiYbAXbdvNf09KHvM8K5Qu2fgYzm+VLL/4SvzVZP
	b0PwOzI4DY9uIUGJmI2Ru/aH4EVx/6UMRQPG1mzFSQj98mlIPN25wpFnu/gZ6q3DviitS0iF7Vq
	6xysofMaGiz9f9DXsX8WmcJTyX85JSconreSBuz/g4DDGKGznMDqxexZ0NjmRwxCDjluuN/AmV4
	vcl3JAMI=
X-Received: by 2002:a05:701a:6982:10b0:1b7:750e:6036 with SMTP id a92af1059eb24-1b7750e6214mr4854469c88.12.1797346286715;
        Tue, 15 Dec 2026 06:51:26 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm4488740c88.7.2026.12.15.06.51.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:51:26 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Michael Chan <michael.chan@broadcom.com>,
	netdev@vger.kernel.org
Subject: [PATCH net-next] netdevsim: fix use-after-free of peer cfg in nsim_start_xmit()
Date: Tue, 15 Dec 2026 22:51:20 +0800
Message-ID: <20261215145120.3617490-1-flashhhhha@gmail.com>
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

nsim_start_xmit() reads the peer's HDS settings from peer_dev->cfg to
decide whether to linearize the skb. dev->cfg is protected by the netdev
ops lock, not by RCU: every ethtool netlink SET, and ETHTOOL_SRINGPARAM,
copies it in netdev_reconfig_start(), swaps the copy in and frees the
old one with kfree(). The TX path holds only rcu_read_lock(), so a
packet sent while the peer is being reconfigured can read freed memory.

With a linked pair, two threads sending 20000-byte UDP datagrams (so the
skbs are non-linear) and four threads sending ETHTOOL_MSG_COALESCE_SET
to the peer, KASAN reports:

  BUG: KASAN: slab-use-after-free in nsim_start_xmit+0xc4f/0xe00
  Read of size 1 at addr ffff88810bcf6d04 by task nsim_cfg_test-s/343
  Call Trace:
   nsim_start_xmit+0xc4f/0xe00
   dev_hard_start_xmit+0x1b6/0x700
   sch_direct_xmit+0x1a8/0xa50
   __dev_queue_xmit+0x252e/0x4170
   ip_finish_output2+0x13e7/0x21f0
   ...
   udp_sendmsg+0x1761/0x2330
   __sys_sendto+0x438/0x4d0
  Allocated by task 337:
   kmemdup_noprof+0x29/0x60
   netdev_reconfig_start+0x77/0xf0
   ethnl_default_set_doit+0x4a9/0xe60
  Freed by task 337:
   kfree+0x160/0x5c0
   ethnl_default_set_doit+0x6c2/0xe60
  The buggy address is located 4 bytes inside of
   freed 32-byte region [ffff88810bcf6d00, ffff88810bcf6d20)

Keep a copy of the HDS settings in struct nsim_ethtool and use it in the
TX path. Only ETHTOOL_MSG_RINGS_SET changes these settings: it writes
them to dev->cfg_pending and passes them to ->set_ringparam(), and the
core commits dev->cfg_pending once that succeeds (ETHTOOL_SRINGPARAM
passes the current values). Updating the copy in nsim_set_ringparam()
therefore keeps it equal to dev->cfg.

Fixes: 32ad1f7a050d ("net: provide pending ring configuration in net_device")
Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
32ad1f7a050d is the first commit with the bug: 3c836451ca90 ("net: move
HDS config from ethtool state") had already moved the read to dev->cfg,
but at that point dev->cfg was only freed together with the device.

The other option is to make dev->cfg RCU-managed in the core (__rcu
plus kfree_rcu() in __netdev_free_config()). The other users of dev->cfg
I could find run under the ops lock; the netdevsim TX path is the only
lockless reader, so this patch keeps the change in netdevsim.

Tested in QEMU with KASAN and lockdep on net-next (078098e3d3c7):

- Without the patch, the reproducer above hit the report in its first
  60 s run, within a second of the traffic starting. With the patch,
  five 60 s runs with the netlink SETs and one with ETHTOOL_SRINGPARAM
  gave no report.
- The linearize decision is unchanged: with a kprobe on
  __pskb_pull_tail, 100 datagrams of 20000 bytes and 100 spliced
  datagrams of 500 bytes are sent after each change of the peer's
  tcp-data-split and hds-thresh (netlink RINGS_SET, a rejected
  RINGS_SET and ETHTOOL_SRINGPARAM). The counts of linearized skbs are
  the same with and without the patch.
- W=1 builds of x86_64 and i386.

The same results were obtained on net (4f5fcf28ef40), where the patch
applies as is.

 drivers/net/netdevsim/ethtool.c   |  2 ++
 drivers/net/netdevsim/netdev.c    | 12 +++++++-----
 drivers/net/netdevsim/netdevsim.h |  5 +++++
 3 files changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/net/netdevsim/ethtool.c b/drivers/net/netdevsim/ethtool.c
index e0c4c96209c4..3d65be44a04e 100644
--- a/drivers/net/netdevsim/ethtool.c
+++ b/drivers/net/netdevsim/ethtool.c
@@ -89,6 +89,8 @@ static int nsim_set_ringparam(struct net_device *dev,
 	ns->ethtool.ring.rx_jumbo_pending = ring->rx_jumbo_pending;
 	ns->ethtool.ring.rx_mini_pending = ring->rx_mini_pending;
 	ns->ethtool.ring.tx_pending = ring->tx_pending;
+	WRITE_ONCE(ns->ethtool.hds_config, kernel_ring->tcp_data_split);
+	WRITE_ONCE(ns->ethtool.hds_thresh, kernel_ring->hds_thresh);
 	return 0;
 }
 
diff --git a/drivers/net/netdevsim/netdev.c b/drivers/net/netdevsim/netdev.c
index 9fe3d58030af..a817df112f6f 100644
--- a/drivers/net/netdevsim/netdev.c
+++ b/drivers/net/netdevsim/netdev.c
@@ -128,8 +128,8 @@ static netdev_tx_t nsim_start_xmit(struct sk_buff *skb, struct net_device *dev)
 	struct net_device *peer_dev;
 	unsigned int len = skb->len;
 	struct netdevsim *peer_ns;
-	struct netdev_config *cfg;
 	struct nsim_rq *rq;
+	u8 hds_config;
 	int rxq;
 	int dr;
 
@@ -163,11 +163,13 @@ static netdev_tx_t nsim_start_xmit(struct sk_buff *skb, struct net_device *dev)
 		rxq = rxq % peer_dev->num_rx_queues;
 	rq = peer_ns->rq[rxq];
 
-	cfg = peer_dev->cfg;
+	/* An ethtool SET on the peer can free peer_dev->cfg at any time,
+	 * read the copy kept by nsim_set_ringparam() instead.
+	 */
+	hds_config = READ_ONCE(peer_ns->ethtool.hds_config);
 	if (skb_is_nonlinear(skb) &&
-	    (cfg->hds_config != ETHTOOL_TCP_DATA_SPLIT_ENABLED ||
-	     (cfg->hds_config == ETHTOOL_TCP_DATA_SPLIT_ENABLED &&
-	      cfg->hds_thresh > len)))
+	    (hds_config != ETHTOOL_TCP_DATA_SPLIT_ENABLED ||
+	     READ_ONCE(peer_ns->ethtool.hds_thresh) > len))
 		skb_linearize(skb);
 
 	skb_tx_timestamp(skb);
diff --git a/drivers/net/netdevsim/netdevsim.h b/drivers/net/netdevsim/netdevsim.h
index e53da201eb30..ed93b9e21a0d 100644
--- a/drivers/net/netdevsim/netdevsim.h
+++ b/drivers/net/netdevsim/netdevsim.h
@@ -111,6 +111,11 @@ struct nsim_ethtool {
 	struct ethtool_coalesce coalesce;
 	struct ethtool_ringparam ring;
 	struct ethtool_fecparam fec;
+	/* Copy of the HDS config for the peer's TX path, see
+	 * nsim_start_xmit()
+	 */
+	u32 hds_thresh;
+	u8 hds_config;
 };
 
 struct nsim_rq {

base-commit: 078098e3d3c79b629bcc59bec0ee7f3f260b4d93
-- 
2.43.0

