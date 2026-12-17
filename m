Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521244;
	b=QinYV8y/jVO7fCkG2gwU64zcExAvYrH/n8GOC6AVmulNqSkv6Gz2oSCoPRRsACmaqeCw
	 CrqPYwvR8HBVIYobQu+F2K9IG4yl5htmZRc7i6+ClG7rW0G8qKPxnL7Eb5daI3Lkw0Azc
	 hkrRpfxZrumP8BCMsByR89rjQ/0llmdbX17Msfspe08YxldqjHTToFrYwsm2lPPfnZoOM
	 hbBVTNuwf4dYKtsh/yIlrA9wNXmKzU06q2RjLFtBuB3LpENGAqZvrpVeA8V8Sh6g6ScK1
	 SG/igbTAS8rn6KT7ULfOQ71Uuy/bR3EK1bpJ4Jo69R995OInyh8WGT3TqFAcWQnv2oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521244;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=SkP7EexWnoB5QELeME1GtgjignsqKBEow0nl9BJCin4=;
	b=yBpleFptE+mdLF0L14gRUsFkb/qq1nX0V2t8kXPvafBWgQ+vQPDeXD2qa8rgzJDmYDhv
	 BNPadq1pzlU2lJX5CLZIXQqJA2Ov6XBtVq5/bIAXs8CmjmQchz+Fvm/tuYdzYMR5QmQsV
	 PdqTt+/y2ez8g8lTwM+dV0PqkkqLub8ewKVuQahSNOYzqwD8VN74Ak1569a14cnC5RwXI
	 Dv++lKSmkbu8NTqQjMTcM1CPx4QOF0hWEYydUezMCHzCeiiZbRRgRM1DrzO/Fj4O5eENq
	 CcJ36gy4JyaaDhdrFHsdN2WGTH2xTlvetJTD+DfvwjEd/xShXtOcdk+9hIt/EikjiCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=SezIEc0z;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1908A606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1908A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=SezIEc0z
Received: from PC-202605011814.localdomain (unknown [221.228.238.82])
	by smtp.qiye.163.com (Hmail) with ESMTP id 715240e87;
	Thu, 17 Dec 2026 23:27:19 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Jiri Pirko <jiri@resnulli.us>
Cc: Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Kery Qi <qikeyu2017@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Scott Feldman <sfeldma@gmail.com>,
	Ido Schimmel <idosch@mellanox.com>,
	netdev@vger.kernel.org,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	Ziwen Wang <ziwenwang@seu.edu.cn>
Subject: [PATCH net] rocker: Annotate concurrent accesses to FDB ageing intervals
Date: Fri, 18 Dec 2026 00:27:13 +0900
Message-Id: <20261217152713.2521186-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa2849d6e7203a1kunm25d725bd291b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSx1IVk9KSkNDSE8dSE5OS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUpVSUlDVUlIQ1VDSVlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=SezIEc0zC2zSNSbNpXZoCf5r8BZVtqjVj49yEwUxPkBr8gZ4iK7Ni9cM/NMJzT7TG43gJKMQcf2Wg4zwIYAS1odP9ZHQcLeCEgXyfShIkIX7bTUYLeD8XXM1+tnjK3sFxVurSEVEIc/YqT+ifLco5In4vCmAlvhTKaE7vC+xmZI=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=SkP7EexWnoB5QELeME1GtgjignsqKBEow0nl9BJCin4=;
	h=date:mime-version:subject:message-id:from;

ofdpa_fdb_cleanup() reads the switch and port ageing intervals to
schedule the next cleanup and check when learned entries expire.
Bridge configuration can update these intervals while the timer
callback is running.

Use READ_ONCE() and WRITE_ONCE() for these shared accesses. Keep the
converted interval in a local variable so the setter does not need to
read it back from the port.

The QEMU test also included fixes for port teardown and timer
initialization. No separate test results are available for concurrent
ageing interval updates.

Testing:
- Built this patch separately on net/main at
  41c6ccdec670217047a390d35c2c86289a7cb470 with x86_64 allyesconfig and
  allmodconfig using W=1. CONFIG_WERROR was disabled because GCC 15.2.0
  reported unrelated warnings in the baseline; W=1 remained enabled.
- Kernel selftests were not run. The QEMU test covered a combined
  candidate; no separate results are available for this patch.

Our static analysis tool flagged this issue. An LLM assisted with this
patch.

Fixes: d0cf57f9dddb ("rocker: handle setting bridge ageing_time")
Fixes: 88de1cd457e5 ("rocker: set FDB cleanup timer according to lowest ageing time")
Co-developed-by: Ziwen Wang <ziwenwang@seu.edu.cn>
Signed-off-by: Ziwen Wang <ziwenwang@seu.edu.cn>
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/net/ethernet/rocker/rocker_ofdpa.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/rocker/rocker_ofdpa.c b/drivers/net/ethernet/rocker/rocker_ofdpa.c
index 1e0558bd7..79d6317c8 100644
--- a/drivers/net/ethernet/rocker/rocker_ofdpa.c
+++ b/drivers/net/ethernet/rocker/rocker_ofdpa.c
@@ -1972,7 +1972,7 @@ static void ofdpa_fdb_cleanup(struct timer_list *t)
 	struct ofdpa_port *ofdpa_port;
 	struct ofdpa_fdb_tbl_entry *entry;
 	struct hlist_node *tmp;
-	unsigned long next_timer = jiffies + ofdpa->ageing_time;
+	unsigned long next_timer = jiffies + READ_ONCE(ofdpa->ageing_time);
 	unsigned long expires;
 	unsigned long lock_flags;
 	int flags = OFDPA_OP_FLAG_NOWAIT | OFDPA_OP_FLAG_REMOVE |
@@ -1985,7 +1985,7 @@ static void ofdpa_fdb_cleanup(struct timer_list *t)
 		if (!entry->learned)
 			continue;
 		ofdpa_port = entry->key.ofdpa_port;
-		expires = entry->touched + ofdpa_port->ageing_time;
+		expires = entry->touched + READ_ONCE(ofdpa_port->ageing_time);
 		if (time_before_eq(expires, jiffies)) {
 			ofdpa_port_fdb_learn(ofdpa_port, flags,
 					     entry->key.addr,
@@ -2505,12 +2505,13 @@ static int
 ofdpa_port_attr_bridge_ageing_time_set(struct rocker_port *rocker_port,
 				       u32 ageing_time)
 {
+	unsigned long ageing = clock_t_to_jiffies(ageing_time);
 	struct ofdpa_port *ofdpa_port = rocker_port->wpriv;
 	struct ofdpa *ofdpa = ofdpa_port->ofdpa;
 
-	ofdpa_port->ageing_time = clock_t_to_jiffies(ageing_time);
-	if (ofdpa_port->ageing_time < ofdpa->ageing_time)
-		ofdpa->ageing_time = ofdpa_port->ageing_time;
+	WRITE_ONCE(ofdpa_port->ageing_time, ageing);
+	if (ageing < READ_ONCE(ofdpa->ageing_time))
+		WRITE_ONCE(ofdpa->ageing_time, ageing);
 	mod_timer(&ofdpa_port->ofdpa->fdb_cleanup_timer, jiffies);
 
 	return 0;
-- 
2.53.0

