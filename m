Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696571;
	b=c61yWxGtGLGjlrGcTa9rI4SD7Dq4nyOyhjK9WDZC0FzIUPZ/LGwCzhtrhtCXTwxFAL7q
	 JenNFfGu9FFg3jitfDgfv9fqC4dNi0zRAUo7Z0JAU40Uaof2J+zluKhpySsV+aK1eOswU
	 CS5L1BLlib7rFvyaHtMupQSdpwvDdY6c8ncOCI4YTJvuFJUr1tGTwMXAcc9qCOk1r71Zb
	 ZFHG0PfZjdlty8Vi5ppYiVwPD6KChLqX33LKAPPRSjAca/l9RC1O/L+FmA37A2LG7yGln
	 6uSxzm9dTEUI+LP0rpkfP0X6pF8t5LE5BZHgIWneq8Vf8hHjL64NnorpY40AHiRBzig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696571;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=1JmiZIfDFyGszrH0B/FCp1C+2swx2ZJ//T8VKDkVU3k=;
	b=qbe5RRN9zEzIXH/YYPAUyyt0Q7uSclYEDXll+HymA8Z0D3NRHUnJlyBsjyWbwEEWdZXo
	 8Z6Z/BGUgwrIYz5fpLHlGHdldvRFiRRnt4n306sMxl/Xn3buK6zgro+ZU4kFDjYXI/pOm
	 1dntYH4Mfrjp50Cxkpm1x4vkPgY34nbnQCe3uzcZtr8AkdXJtoymRdB+Mky3JOa6lPPPD
	 ugoeBvAXpKQJODHELDwCfhV0ZsrPUFhYDIY0u59O8Z5cctEXDh10jZpjiZVXHMumn8Z4k
	 qNGYS52dTQ2DUico/kerHlYtCIDXcE6T/Ma7rQdnkyE5dFK/eT/Gt0RWFV1vJAS54Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eX97PvN9;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12CBA606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12CBA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eX97PvN9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=1J
	miZIfDFyGszrH0B/FCp1C+2swx2ZJ//T8VKDkVU3k=; b=eX97PvN9X951DkkWXt
	ycdV8B4e7ePeITyloDcb48UlcjoF+pb3RVpUfSkkyutddWQwYrXGSN28f5snlVNd
	mbotl6TWfmc0z+Ey3JAnuZyQ+MWjjEdTqXHAd/Ugb+aFDHSrSjT8lkLD3HBGsk+T
	yi5FKmOBmgmBzUGHduwqecncE=
Received: from colol4bi5.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3F+7YaRdrl0RYMQ--.47039S2;
	Tue, 08 Dec 2026 10:22:18 +0800 (CST)
From: Binbin Deng <18983559317@163.com>
To: subash.a.kasiviswanathan@oss.qualcomm.com,
	sean.tranchetti@oss.qualcomm.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	Binbin Deng <18983559317@163.com>
Subject: [PATCH net-next v2] net: qualcomm: rmnet: wait for RCU grace period before relinking endpoint
Date: Tue,  8 Dec 2026 10:22:14 +0800
Message-ID: <20261208022214.15031-1-18983559317@163.com>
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
X-CM-TRANSID:_____wD3F+7YaRdrl0RYMQ--.47039S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AryxAw4kWFWrAFW8ur4DArb_yoW8Zw4Upr
	W8GFy7GF1qyw4Fgan7trZ7urWfZws3trZrWry5Cw1Fv34UZ3W2vrykt3W2qFn8GrW7ZF1Y
	qrs7Ca1SkF4UAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piJKI_UUUUU=
X-CM-SenderInfo: jprymmytvvmjmrxbiqqrwthudrp/xtbC4BoxFWsXadri8AAA3D

rmnet_changelink() removes an endpoint from its old mux bucket with
hlist_del_init_rcu(), updates ep->mux_id, and immediately re-inserts the
same hlist_node into the new bucket with hlist_add_head_rcu() without
waiting for an RCU grace period.

Re-inserting a live RCU list node in place violates RCU traversal rules:
concurrent readers in rmnet_get_endpoint() walking the old bucket via
hlist_for_each_entry_rcu() can follow the overwritten ep->hlnode.next
pointer into the new bucket and miss subsequent endpoints in the old
bucket, as well as observe the updated ep->mux_id while still traversing
the old bucket.

Call synchronize_rcu() after hlist_del_init_rcu() before updating
ep->mux_id and adding ep->hlnode to the new bucket. This is safe because
rmnet_changelink() runs in process context under the RTNL lock.

Fixes: 23790ef12082 ("net: qualcomm: rmnet: Allow to configure flags for existing devices")
Signed-off-by: Binbin Deng <18983559317@163.com>
---
v2:
- Rebase onto latest net-next/main (which already added WRITE_ONCE() for
  ep->mux_id) and add the missing net-next target tree prefix.
- Call synchronize_rcu() after hlist_del_init_rcu() instead of only
  reordering the ep->mux_id assignment, fixing both readers of the old
  bucket and the invalid in-place RCU hlist_node re-insertion.
  
 drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
index 5453bcafc14d..cb3c7c6346cd 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
@@ -336,6 +336,7 @@ static int rmnet_changelink(struct net_device *dev, struct nlattr *tb[],
 			}
 
 			hlist_del_init_rcu(&ep->hlnode);
+			synchronize_rcu();
 			WRITE_ONCE(ep->mux_id, mux_id);
 			hlist_add_head_rcu(&ep->hlnode,
 					   &port->muxed_ep[mux_id]);
-- 
2.43.0

