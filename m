Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402856;
	b=w+iqA9AN5EsgAwIhtB6IyjqdE48CM0E7GNt1XxwYsJ83eDn/HygZsdOrQYnX+BjArukt
	 vg2XpEl4HsnAF4kqhuda9PINxvk9HozVZpJoPNm588RYvrtJThIxGO7UZ7am3wIATozuO
	 Zb8a6gU7gBGU1XyPgkpg3UDeHLW/mBilAh4KGa2QcwSL/FIc296/k0jqupB6t+6wZaBgv
	 OONBR3dWJH6WMFg3ABF3jsgD6uUAfZbK7Z6u8lr/wxzaphEYo62bxfDHa+c9TWqjZoG3s
	 5XrflUhlunZaNPYRnZypiCWmB3KoGFQAftC5ZIttUPchJqVibCSSyeP9mnR5Llzux0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402856;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=ykRcL2yyhCLMVFGxXvnMKJK5OMgPNkXkjENCHUgLhug=;
	b=D/YIiHrFvNx/HvMo68VGOZCp2DC03utFInJ40Sg+ZUyhy4f6/sbrvTYjspOvDapI5uTs
	 wt+kLUsFJ43MkMQdBL4+xSobPHC1M6dZu6T1YPwOfT0BLwfCHcu+rxx+cHMqIGuC9I81b
	 iBZeGE/NDdPeMxV0oi+McyxQQfDVwXm4YoDPiF11BV3UPyxI1I+q+2cuwHRzXGfdbN0n4
	 vUuZG+9NjRh0WoHDdMwM85hnbWvt6hLKRImBLlvT74atK2BS0OAySxxai2HcC7DyQJPIB
	 l4T8K3t0IojPkRIqoXLTLC/V8CCnGTyXtnTAD+2571RS+w+ULyWSOkMY+GJHoRUXOng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NZwhyh9n;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A4E606A33B
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 16:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A4E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NZwhyh9n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=yk
	RcL2yyhCLMVFGxXvnMKJK5OMgPNkXkjENCHUgLhug=; b=NZwhyh9n1ZnyQGeU+1
	nlkBryPEgbTP/qMchb0GZb17bGExXf3S7TIQIJV+TQZw38WW6E2CGPrC7uYQxjMr
	8MYiDe2dj4hOz/OgS9fONXOJZf2N5I7hksNQwXYuzR8wuaqdZW1XIPLVUq/9ktAx
	88mjeU2OybEm8M14Isnyls6mo=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDH8J8V7hJr_016Jw--.55687S2;
	Sat, 05 Dec 2026 00:45:11 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: geoff@infradead.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	mokuno@sm.sony.co.jp,
	dcbw@redhat.com,
	jeff@garzik.org,
	linville@tuxdriver.com
Cc: netdev@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH net] net: ps3: Unregister Ethernet when wireless probe fails
Date: Sat,  5 Dec 2026 00:45:08 +0800
Message-Id: <20261204164508.2083305-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:QCgvCgDH8J8V7hJr_016Jw--.55687S2
X-Coremail-Antispam: 1Uf129KBjvdXoWruryxZw4fWr1xAr1rKFWxZwb_yoWkKFcEga
	4v9ry3ta15KFsYkw4qyrs7ZryjyFnxX3WxZrsFqa4rJ34xJr4v9rn5urnFyrnrWr1xArW5
	tr12qF4fu34qgjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU15rc3UUUUU==
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7hcgv2sS7hcppAAA3r

gelic_net_setup_netdev() registers the Ethernet netdev before wireless
initialization. When wireless initialization fails, the probe error
path calls free_netdev() while the Ethernet netdev is still registered,
triggering the registration-state BUG_ON().

Unregister the Ethernet netdev before entering the probe cleanup.

Found it by self-developed static analysis tool and compile-test
passed.

Fixes: 09dde54c6a69 ("PS3: gelic: Add wireless support for PS3")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/net/ethernet/toshiba/ps3_gelic_net.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/toshiba/ps3_gelic_net.c b/drivers/net/ethernet/toshiba/ps3_gelic_net.c
index d35d1f3c10a1..dc660326bc12 100644
--- a/drivers/net/ethernet/toshiba/ps3_gelic_net.c
+++ b/drivers/net/ethernet/toshiba/ps3_gelic_net.c
@@ -1801,6 +1801,7 @@ static int ps3_gelic_driver_probe(struct ps3_system_bus_device *dev)
 	result = gelic_wl_driver_probe(card);
 	if (result) {
 		dev_dbg(&dev->core, "%s: WL init failed\n", __func__);
+		unregister_netdev(netdev);
 		goto fail_setup_netdev;
 	}
 #endif
-- 
2.25.1

