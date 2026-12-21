Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829976;
	b=Fypr81ULBQQnrHa8Z6KfLaLyTZ/vl4eW1wOdfmmRiH35rg8+1v2fAuuWe+Tt7kZGRiUC
	 FwgxcdOsm8ZA58tf+lgafb+qWzJIFO5Ie8L9eNcrvwporfSCBpByCBvnKzWwQ2QTRU0nX
	 ULZMXxoGbIkzPtlx5BuD/NAuogN2BA3QCwoQtPShHThUzxmTGuqAgJW5LahzbHxTa9da/
	 a8FgdKJmmZ4rqF7wYApM3H63ECW4D0nBiwNMI9Lou50k0KCKAA6pVxBqF26TnudMrlysL
	 IrBZcMtry7/ISHopjBHp0lzT/VMuIlhnvPPrNhw6mBYMMVtCyGqHHrWMkd625uvo99w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829976;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=4z4W11sSd6HQxZHQj1Ebkfi7DTHxvQqtn+qjkG+5N1I=;
	b=n26+nr1nP4Hr7gqkvrRUrVlpg54mSF22xwUjKBmH99+AE7Xf0JLV6kBKtNung1FT6NAS
	 l6yruOOyn1jqQBnWcJx4JXUe8T8VyZScQudFaSU2p3f4IYplCi8SkAhFKfrJGYAwKdr+u
	 I5zDbRn1Q8iKN33bFiN647x5Zl3xbpoEK00BNuQhG4yAKQAWWIcF26CmMSUD3Lqosz1/E
	 goumM6h5C1np0gJvP1VZA9KiVZv+TOwMLdtqppl/GsCJzV3OLnOplWtr7l5dwayUz9YC7
	 aPKFO08/36GpYSsrMrYgTm3f9PPg4RyEEar3cFxHulSpOa8oTs2WC5m1Fp/ke38deKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A4EF606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 05:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A4EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAAHLUYmtShr6Z6BAA--.2313S19;
	Mon, 21 Dec 2026 13:12:50 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To:
 Jon Maloy <jmaloy@redhat.com>, Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: netdev@vger.kernel.org, tipc-discussion@lists.sourceforge.net
Subject: [PATCH] tipc: order bearer initialization before b->up publication
 and acquire on read
Date: Mon, 21 Dec 2026 05:12:06 -0000
Message-ID: <179782992660.3852368.13184417298145808980@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowAAHLUYmtShr6Z6BAA--.2313S19
X-Coremail-Antispam: 1UD129KBjvJXoW7Cry7Zw48Zry3XrWUWr45KFg_yoW8ZF43pF
	4UKF97KrZ7Jr4qgr4SyrWv9FWIkFWYqay3Cay8ur1rXrs5tF93Jr48WFW3Z3W5CrWqvFs8
	Xw1Fg34fCryUXF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52
	x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWU
	AwAv7VC2z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrw
	CY02Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2Iq
	xVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r
	126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Ar0_tr1lIxAIcVC0I7IYx2IY
	6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2js
	IE14v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU5-vKUUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Add `smp_mb__before_atomic()` before `test_and_set_bit_lock(0, &b->up)` in `tipc_enable_bearer()` and replace `test_bit(0, &b->up)` with `test_bit_acquire(0, &b->up)` in `tipc_l2_rcv_msg()` and `tipc_udp_recv()`.

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `net/tipc/bearer.c:665`

```c
{
	struct tipc_bearer *b;

	rcu_read_lock();
	b = rcu_dereference(dev->tipc_ptr) ?:
		rcu_dereference(orig_dev->tipc_ptr);
	if (likely(b && test_bit(0, &b->up) &&
		   (skb->pkt_type <= PACKET_MULTICAST))) {
		skb_mark_not_on_list(skb);
		TIPC_SKB_CB(skb)->flags = 0;
		tipc_rcv(dev_net(b->pt.dev), skb, b);
		rcu_read_unlock();
		return NET_RX_SUCCESS;
```

Analysis:
release/acquire ordering defect on `b->up` in `net/tipc/bearer.c:365,665` and `net/tipc/udp_media.c:387`.

Verification:
Verified directly against the target source tree; full project build and hardware test were not executed in this environment.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/net/tipc/bearer.c b/net/tipc/bearer.c
--- a/net/tipc/bearer.c
+++ b/net/tipc/bearer.c
@@ -360,6 +360,7 @@
 		return -ENOMEM;
 	}
 
+	smp_mb__before_atomic();
 	test_and_set_bit_lock(0, &b->up);
 	rcu_assign_pointer(tn->bearer_list[bearer_id], b);
 	if (skb)
@@ -662,7 +663,7 @@
 	rcu_read_lock();
 	b = rcu_dereference(dev->tipc_ptr) ?:
 		rcu_dereference(orig_dev->tipc_ptr);
-	if (likely(b && test_bit(0, &b->up) &&
+	if (likely(b && test_bit_acquire(0, &b->up) &&
 		   (skb->pkt_type <= PACKET_MULTICAST))) {
 		skb_mark_not_on_list(skb);
 		TIPC_SKB_CB(skb)->flags = 0;
diff --git a/net/tipc/udp_media.c b/net/tipc/udp_media.c
--- a/net/tipc/udp_media.c
+++ b/net/tipc/udp_media.c
@@ -384,7 +384,7 @@
 	if (!b)
 		goto out;
 
-	if (b && test_bit(0, &b->up)) {
+	if (b && test_bit_acquire(0, &b->up)) {
 		TIPC_SKB_CB(skb)->flags = 0;
 		tipc_rcv(sock_net(sk), skb, b);
 		return 0;

