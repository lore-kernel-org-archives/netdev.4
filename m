Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798664535;
	b=aOFIEyzlAJUPETVHks4iFFBe1DCqhnqyCHstIDoSzzkgsc16M2Hc0ktkhVlIh1MH1EIv
	 Ydg38ftwFT0EBnE4sfrHwDuV1OtN/wEF9HQ3weQTeq1TsM5T31Hd2+qovjzh97s2dyMmS
	 bsmiZglsd3Q9wcGWkk+eG8xlqTYToEY1XsfaxlnPlyzEZIbkIZolLXMdc3QcDJfek+Zti
	 t3AolmK2fFPpSE3zqQ2WkB3lSBFZgSWTkI0F9PWiepslWZzXcUVKReE9rVnrbBEeeDDfk
	 GnGJ9Xj9ai7b4bYJiORPf6JALgdRsnTSKKj1aXyO6+SYKfBluM6d+heu/hyllnMPlHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664535;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VhYtQX9ERuJygIN28/8zuvrM4cWcbRfDy9QxmX8wluQ=;
	b=cmO3G/JD+v/3fYcegQ2DGisW0Jho77OIGfg1epwFBB3byWvggvkOWEXrfdvT2u860nAL
	 BV7O3YzZeybvioMOQ9pwj6YJ9NFBf+Jfh4Ua7nS5aHtsZ0FpUIRjYrhbnqRLNlWTcEc78
	 PK/FGCxgG+3HdkAyhexkw+dAKE9gsP544V07hG6et7fVR5aUoPEa0nZoOBfa9ojaYdDH0
	 415zNLTgZQwiBA+t11h+OgQesAvOCv+MN54TGt19reT1tycbkM0kFwkRDKWeYPZyQA3SI
	 Z3omYHJ2B/x0NclKThz8ViHrxPJSxh0XuATqK/6lcoZwMZWHxUKu9MlgN+3GuNlvJIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBHOaNtu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B280D606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 21:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBHOaNtu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798664535;
	b=ckKmZXMSy/cNPBvntUH9vjcp+fVeFmKChJEZZITpHkmdrixEjCfb2WbVcRUfcK68XVqd
	 uvdDRclgyE2AU8AIn/VBVTMgo8ayXYhWWxwZR1VPP6e3cSCu1hmAYtaQqCWN1gR0JMlgz
	 kRju39XqbgGfvY/yDRZr+W5m3NL39ipL/iKk13MEwlpA7IHknxxTg4oywDQprcYmjuGwG
	 XooP02UMAorp4/CuPb0gM6LGDgFI0haWfr7xyps+pbcicSnefr46zHEbQr+I/phExf5v8
	 pB3pW9pyv7m47QS0QGeIBRC6bpdNjJCihBloL3wFTqHbPrwXlUiCspq0XvHmYCVYb7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798664535;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VhYtQX9ERuJygIN28/8zuvrM4cWcbRfDy9QxmX8wluQ=;
	b=nlkIHwl7v5u1+qApEsiJX6zxQxBepSSFFSVL/KSgKGoS2FbAfRsRLHocGRusT3mQDexh
	 J2iXRO5txxEG3W84p/Ce2xUYfMkIhwIeFEd7tAd2L3dAWa0ukFrrNpx/nh2CloxRZsc3X
	 Z22a0HSU5zBoGfSn5vW9mNAEkyZoadoGFG6DxzqDsck1SpiXbopet7wIASTKOZTPMik8y
	 H24gwRPTrdAu4dAlTxswmZRZSCJzBnnvv+hZjn7DTEFZTqbW1yA6pDUg/pAi+MQCZr3TS
	 Mlyl+XgAN1qznNQfoRB9tIkfXd5H9cwe+MLjb9/ojfICGkk5LkpxjNV9BBlo7q84w9g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D862B1F000DA;
	Wed, 30 Dec 2026 21:02:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798664535;
	bh=VhYtQX9ERuJygIN28/8zuvrM4cWcbRfDy9QxmX8wluQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=iBHOaNtu0UGg90bO7nersUUTAWFvO+Nj+CmbvuJpZdbYjM4Qla3aOQRGag2/jBZwG
	 cWoXGkUuv+g8RDb28WxHwuw1zIZQ9IHCEon7CR0nXin3i6slVXpNb4tjjr8Ky4Vc+J
	 6r76fO50lVybJgPWTQUbuFJvh7GhFrddgWSZq9mpjutcNLEnPR6bzJpTn0pI1/ZeFH
	 4IMrB4Bpq+8vj4maG/XhdnHYowJppui+aaeiutT4cyKRzXTtSIEHnGJ29zzePoY1yG
	 QROiakDDEvRoJe+o1hhYyxF6Ru4Kf06oGFcBIAyznmEmYb7aPoRWcGYDLRhVqZ1Vhv
	 klOPPtzjCeusQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3858D58C74;
	Wed, 30 Dec 2026 21:02:14 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 30 Dec 2026 15:02:14 -0600
Subject: [PATCH net] forcedeth: clear the RX ring slot when the skb DMA
 mapping fails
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
Message-Id: <20261230-kbug-l2411-v1-1-d779f673ae73@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAFVxNWsC/yWM0Q5DQBQFf0XOs03sxSq/0vQBvbgqS3aRJuLfu
 +VxJpk54NkJe1TRAce7eJltAB1HaIfa9qzkHRiUkNGUJurTbL2aKNNa5Q82qSkpy4sSIVgcd/K
 9Zk9YXvG6pd+akdv1v8F5/gAWJ9SvcwAAAA==
X-Change-ID: 20261230-kbug-l2411-58e636924579
To: Rain River <rain.1986.08.12@gmail.com>, 
 Zhu Yanjun <zyjzyj2000@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 netdev@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798664534; l=1894;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=OdjGs0ovBFj8t0opI7cst20oCkkIvB+mO6u3AHDz/zE=;
 b=wZKYuR4mOPmsO/8/si/cvQS9u6rEea+sxX97jgpZ++F+YD2NrCXHqQ6Ama+4xceRtB4W3fr5i
 zo8fcK52LGgCfSODbIomHqmf6aNvxk7ZgTc2IBCzU535sPi1GNLAA4X
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

nv_alloc_rx() and nv_alloc_rx_optimized() store the new skb in
np->put_rx_ctx->skb before mapping it, and free it on a mapping error
without clearing the slot. If nv_drain_rx() runs before a later refill
overwrites the slot, it unmaps and frees the already freed skb again.
Clear the slot after freeing the skb.

Found by a static analysis tool.

Fixes: 612a7c4e73f3 ("forcedeth: Fix WARNINGS that result when DMA mapping is not checked")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code),
then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/ethernet/nvidia/forcedeth.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/ethernet/nvidia/forcedeth.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/nvidia/forcedeth.c b/drivers/net/ethernet/nvidia/forcedeth.c
index e8e2aa34ddc4..462de8396738 100644
--- a/drivers/net/ethernet/nvidia/forcedeth.c
+++ b/drivers/net/ethernet/nvidia/forcedeth.c
@@ -1825,6 +1825,7 @@ static int nv_alloc_rx(struct net_device *dev)
 			if (unlikely(dma_mapping_error(&np->pci_dev->dev,
 						       np->put_rx_ctx->dma))) {
 				kfree_skb(skb);
+				np->put_rx_ctx->skb = NULL;
 				goto packet_dropped;
 			}
 			np->put_rx_ctx->dma_len = skb_tailroom(skb);
@@ -1866,6 +1867,7 @@ static int nv_alloc_rx_optimized(struct net_device *dev)
 			if (unlikely(dma_mapping_error(&np->pci_dev->dev,
 						       np->put_rx_ctx->dma))) {
 				kfree_skb(skb);
+				np->put_rx_ctx->skb = NULL;
 				goto packet_dropped;
 			}
 			np->put_rx_ctx->dma_len = skb_tailroom(skb);

---
base-commit: 14fad56fae1997855d9dc227ba62e4c2a6b36416
change-id: 20261230-kbug-l2411-58e636924579

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


