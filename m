Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152407;
	b=eojGUATUQn/RalTFFo8H+vhRLB21zZBJ3S3eTltXhcgv+nGRtFR46yWcbiLdNV3drq2J
	 /NMcsR+lFb4E6g8SMRTRU84Lms5IfRTapNF/01w1knnnTAWCAfzvfJMfRVx3X1hjkeiE4
	 nMiJBviAtriiXhVxB5KWadUbWlaXyywUfGpddta79qQKdaTmMyAPfwTTvQljFSDlMyAe9
	 VhW8q8L+PDtVHo/j0Tuftq/4YEIFbhyWzE+JYcyx4ndStGmi0yB9FU4JzzOVc7EFyCWkX
	 As+oaxTFzbXTioHACRdSKOi2d7OwF0XGgi5mUDfkIbQtJpwU9l9lhm4RmUiUwZRgtHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152407;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GKVd8m9ptId0xuP9BcbS8ORVOkbezgLfy1obtXhNSrM=;
	b=n6yQKxWVdPRwL96MZJYQqtjeF0ST1JxFqC8PThY/fM9ZxQTneHIqwf0J50wJDm2lUzvd
	 lDUnt7irgvdFwImDe6+OMOAyUS7p8BdZe5f6c5Yr+8J+Ss/8gGkkU66iJ1p+kCBckPKHX
	 8nc/yIvWDGk9FHhW1lyWHqjgQN1IJcoa5QzuVhgwlcEQVZC+nFZhlOMldUIcgDErDQlUR
	 ZIkZEpzVWGW3TP5x+WsnyLhRTn+DtfyyzQIWQVQKSigfd4TB7h2R1xiM6IOd+7u1GpMAM
	 w80zcmCTsu5R0Hz4HOr9Ke5teZRX79RjECOWgn7Czf9wWxFgSoaja46iXbtN6XKVV0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMrqMlAl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59FC7606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 19:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMrqMlAl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152406;
	b=T3KTVZEKla/gxZz8Qxq3yeqTXvoQ8mYUWPg9wI/NNVovByX1N2ODv48a0LmbHMeJE1PA
	 3O4pcQUtO7EPNEq1i5EDLhrwYpzIp85RVvhSNevtHRYckIkkqE4/IPLCzrhPpWrNz9ttJ
	 yodz+jLqULK/SvufH7hHbdaylX30+miP13Vh7jO/oNIA+yy6gc1GKrjUihIxqRcC3Vw1O
	 7qA9ovQdfuqj/XBUlxnjzDr8EsWanyFlam4TV49JIt2YSze9+6hlFwtPuMWOHMPGAT6WA
	 eNg3mf2n/UBVbdK0vMwX5oDhZz6zLBNbB/VgVGza8Ddz39GRIgllQDHMVM+Em5qnkwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152406;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GKVd8m9ptId0xuP9BcbS8ORVOkbezgLfy1obtXhNSrM=;
	b=JKhT53I6vm+OmmQPzx8jZoXAKC8U/VfRQ3TOVLsu5QaekOkWQ+1rF13eN82380cAuAMb
	 L1JThOr1quoMsmOkc4F1SED2FdMnQrZKzjlQCtTPFvV+1ThEoBtlAtpfimm75gjA+5tDm
	 iaxRLf7Z4IVRcWiLUL1y7JYQmRn+4gQ8Jp3LZvmTluKsWX85UAGh2b70jnQ7pSw80s9vT
	 Xm9hiWrFje5vulGSUE1wSUagqsCvIw8cBZ0RVq8QTHYmzPFb5pzs2GXgWmJCUmhCDM5l5
	 BuYgC3UkT5foM8nKGjywh7AQWyiCL9sKTgW9PGsGuwNe7LjzPRnxlHdXKeEIN6WbqVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4E88B1F0089F;
	Tue,  1 Dec 2026 19:13:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152406;
	bh=GKVd8m9ptId0xuP9BcbS8ORVOkbezgLfy1obtXhNSrM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JMrqMlAlgs8pA/0MV59mWn5WgMWfMMYCta9owi+1gjA2MfCZWDXBeWd3BWUXt4fbN
	 nm0EY1vgY5gilIjl2aWRboD+P4rRqLgwPokKhSnZuWS6gKz96rk6c/NSzlz3LE4qJE
	 /vE9AJMc+nHC7qIeBHJN1uz5A3cZIHCjdGXRa0cb2EdB16/KeR206PQ2UppnPHBDxI
	 EAb0wWPxvNccY0aSHcbO0HWTz3t/p0ONUyHcBgRx4dWxatE0B8EcaJiV9QznzGLgYm
	 8/Ewq4QkQLLrobyI21xBvlg7rBxVMV9iDuRnPqTrZXR+3G+w3ugIWMAoeD22UKi8Oj
	 zzHdq9UwhXtxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D438F4EF90;
	Tue,  1 Dec 2026 19:13:03 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:13:00 +0400
Subject: [PATCH net 1/3] net: natsemi: xtsonic: fix release of the register
 memory region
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
Message-Id: <20261201-s2p-net2-v1-1-53345764a1dc@mbzuai.ac.ae>
References: <20261201-s2p-net2-v1-0-53345764a1dc@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-net2-v1-0-53345764a1dc@mbzuai.ac.ae>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Chris Zankel <chris@zankel.net>, 
 Dominik Brodowski <linux@dominikbrodowski.net>, 
 Po-Yu Chuang <ratbert.chuang@gmail.com>
Cc: netdev@vger.kernel.org, Max Filippov <jcmvbkbc@gmail.com>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152382; l=2351;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=qYdk6K8lhEJQ7+AVXeepLtHfHoUe623m/UXRqs50muk=;
 b=DoWPjGySMmlF8obiuhTdrQjNHRluB87oEkhaz8DpDVyTavl9iu3AeJvCTgqkpRM0rVoeDRcNb
 sLsw/mCIp7QB2/SOE9UZhjCknqumh6Mn6QRdxV9Yh4P5SAyALBGKt1I
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

sonic_probe1() reserves the register area with request_mem_region(),
but the error paths of sonic_probe1() and xtsonic_probe() and
xtsonic_device_remove() release it with release_region(). That looks
the range up in the I/O port resource tree, where it was never
inserted, so __release_region() prints "Trying to free nonexistent
resource" and the memory region stays reserved. The next probe of the
device then fails with -EBUSY.

sonic_probe1() also returns -ENODEV without releasing the region when
the silicon revision is not a known one.

Use release_mem_region() in all three places and leave through the
existing error label when the revision check fails.

Fixes: 74f2a5f0ef64 ("xtensa: Add support for the Sonic Ethernet device for the XT2000 board.")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 drivers/net/ethernet/natsemi/xtsonic.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/natsemi/xtsonic.c b/drivers/net/ethernet/natsemi/xtsonic.c
index ca229c688a71..d727bf3eae76 100644
--- a/drivers/net/ethernet/natsemi/xtsonic.c
+++ b/drivers/net/ethernet/natsemi/xtsonic.c
@@ -146,7 +146,8 @@ static int sonic_probe1(struct net_device *dev)
 	if (known_revisions[i] == 0xffff) {
 		pr_info("SONIC ethernet controller not found (0x%4x)\n",
 			silicon_revision);
-		return -ENODEV;
+		err = -ENODEV;
+		goto out;
 	}
 
 	/*
@@ -187,7 +188,7 @@ static int sonic_probe1(struct net_device *dev)
 
 	return 0;
 out:
-	release_region(dev->base_addr, SONIC_MEM_SIZE);
+	release_mem_region(dev->base_addr, SONIC_MEM_SIZE);
 	return err;
 }
 
@@ -238,7 +239,7 @@ undo_probe1:
 	dma_free_coherent(lp->device,
 			  SIZEOF_SONIC_DESC * SONIC_BUS_SCALE(lp->dma_bitmode),
 			  lp->descriptors, lp->descriptors_laddr);
-	release_region(dev->base_addr, SONIC_MEM_SIZE);
+	release_mem_region(dev->base_addr, SONIC_MEM_SIZE);
 out:
 	free_netdev(dev);
 
@@ -258,7 +259,7 @@ static void xtsonic_device_remove(struct platform_device *pdev)
 	dma_free_coherent(lp->device,
 			  SIZEOF_SONIC_DESC * SONIC_BUS_SCALE(lp->dma_bitmode),
 			  lp->descriptors, lp->descriptors_laddr);
-	release_region (dev->base_addr, SONIC_MEM_SIZE);
+	release_mem_region(dev->base_addr, SONIC_MEM_SIZE);
 	free_netdev(dev);
 }
 

-- 
Git-157)


