Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601448;
	b=eIWDqtD295F0RBqQGMCoJLAaN/nCvUG0oViORvjTxvKypw9e53K/PsKpp+jUNmlRy3Z8
	 NHjefVfMZsxLrsg+4B91uMO1ZjMZGrYGoPLy7sxQy0x3TC5J7ENSKGCQlPQPljsDYV4wf
	 vEz4VwezPmbzcH2uy4fv0vsd2SP7DHdQmqblwMDyf4C0XDo+tjXRT52YkA9RiHiWXrft6
	 +vrh1/055LA/mnDA/6/0U4Ra+eFbuxw0zRp3LXR3ZMZlo19qfY9uQ2gcVaBO90qK4BR4D
	 yhkYffpZiwrn0++/Z0UuvXox3YtQT3RCe/VabJdFQgNDZ2jfF8MIPnzXi8I31kiVg8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=lZHRbwgkVlJrdOSg9ZxoqAsM1EPZ/0BaC1Uvd7AryNc=;
	b=eft9hYMXmMTq3iLfQJ1hwxkn2Q4H2R7jSPdeALF+GHOrwm4OXHm4X2D02SXZyfCW7iE7
	 SaVBe81Y26NdLXOyzH3TdPhNMaSnxm1cCPsXQbC6tzyt1NbQFNVLLuZ0IwJtBbzqEHPzJ
	 wrwR/BJnq8ZiHfokRAaD8ZIMBNDG1dsRYyGYHAJdQ6J7IupBLjgtCz2UX7FVn8HLXih8O
	 AeElABO391OpVFH6mrNZO6afNd1Pt2cAYkYDs1rrgzLJVcKCmF29+7sAwZMY0+DViqA1/
	 d2VZPlMYKwZt82rbbkTv0OSbIV4lLAFHXdNKrIQz+652nh/WA+RXoJ4pQ/g4NMZt8Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4BH+2Gd;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 397F4606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 23:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 397F4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4BH+2Gd
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38747f42472so4480972eec.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 15:57:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796601447; x=1797206247; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lZHRbwgkVlJrdOSg9ZxoqAsM1EPZ/0BaC1Uvd7AryNc=;
        b=u4BH+2Gd5FeAwSnDK4Eo9dHREIvFgnxm+lF20FBUV41/vutdGW/VjCPzATym3GzgxE
         qpoRxQSmjcJK7hlThdP4CZcINuweqjaTbBi8tqD/SVjIvAeCih9GYehzW6C2IfgrfAsl
         aT0A3mu7lhlmCgeb7YvzlqSUy2mS+ht2TKbK7haV5bn1CbQQ6+1AMf9a6yZ6cnE+joAf
         kXIdauU7u5FkikG9zl4mWmP6UKnR5gVUaAjyhnOCfDVUMS6zsEFJohOuMpA3EvCfO4FK
         foM+gYcJxYZv0QNQmeCmj77hHq0byDzFat6d5Suur13XrTkT/3dJ9PCiEh5MRcFXKUSt
         r/dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796601447; x=1797206247;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lZHRbwgkVlJrdOSg9ZxoqAsM1EPZ/0BaC1Uvd7AryNc=;
        b=Ou9ReLxrF8zFs1ZpCQxcz6MgoiNB5MVliRENsZYeGpPSNAgs1ne7gjVgQPXg4J5f/d
         ubS/q2X7ROgNLL9oV2LSGbVP1VL8+7MTCVYHreKuisq5A6oJQoUEljeBhpH8tu6xJ+U5
         EXMNEVVV+IQgq51O/jEjUF+9hsDjpNxezqfXtP7mxz2Cqc8u2Jtyab4j5Hh9auDK8dM5
         Ef3jydoqr+/fbqMwHw3xtge1mB/TDqMfwqqb/ZC9uGTvN2GDo1wME4Wg+HfuZ9pqT6/A
         ZpV2rkZBdEGyrMQlmzX3/747oEFQ8pqFWGNO/HljQ7SOYsmtTEPJQZJW4AoFaZT++Gok
         vyLQ==
X-Forwarded-Encrypted: i=1; AL+hErGu7/YYZnc96xwNwKHbSrv0VrYbu6Ifz1D499bzCBlZLvjlZBUI05hDcKmGP+WLQYRHxlmPA7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHB5H44f2kxBQbirQ+enHAWiWo73sw5vFWjlFg8EeXnenpkEqTc
	uVbAxX7xm55KUQ+cXE1cV50dIvkLspudSibJDq5IShtTarEx5G/F8gek
X-Gm-Gg: AZFdTZdgu6WfV6fXB07Wim6Q0BW3Yzf0LKKjcOjirQFROEB4uw8G/LLv1PZDutz9hJ1
	ncX8xYi4H5ebGf+KsZ0UPpfssnNrslFC67dQ4ty8LUMDDs8EG5XueBVJT94PeOAKsjwAZhpg/bj
	WxJNQw5VSfYxfcww3xCpVaAeaeUdtv3vrlADRjr/Y2NJZrNuLt0zBkCKJmSIZIlVf6TYuBY6s7W
	1CWtPA7UTWrbVAJVvlAE6hN4IcC6UUnnzmKlWi4zgUJ56izLbWhvH+Dk9XrxObIQo875C2ChNFR
	WkvkWO2oR5m9xN6t+H9zw0GqOoHAedN1mnAGoGOQPgCb7UmiD6qEG63Af1XpY773Zjd32E54ikJ
	u/po7/9LGkgnN7N+QLGRs3993dPHtbkU+NnicF/02japQSH6HMnul/lby8MEYBQ7GSg+3Ig1PMZ
	CGitgCP1vbPDO816S2D3vSHa/TKwU0RQdeenWAgmoCx2Cv8qFOtngmVQWDXM8nbo/7btccB1+Hm
	otd4PpT1WJHxO8xx4QLaq6s8lh892TKGE+hIdwa2mcsSbgPn266QV4vk/zEbqqkUEFL1DmDPjxZ
	d1Kk7KGRugqVC4yEJ1kpYSd2CBqKKyFX1YK4RIQ1oA2ih1jKlKnMUGyZUw73WKmag13CJ3SjHH5
	YkeNEDbvSRBtZ2xV/vHB22kzYfIbgkPLSZerIuc+wMWlQf10qy7nxwv+p1E2zb7A/DXWIJM32/e
	+t7OgkKioHK7g=
X-Received: by 2002:a05:693c:63ce:b0:387:492c:9c69 with SMTP id 5a478bee46e88-387521fe48fmr7303494eec.36.1796601447171;
        Sun, 06 Dec 2026 15:57:27 -0800 (PST)
Received: from SeungJong-Mac-mini.local ([210.117.237.143])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm31977982eec.17.2026.12.06.15.57.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:57:26 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Mon, 07 Dec 2026 08:57:10 +0900
Subject: [PATCH iwl-net v2 1/2] e100: fix use-after-free of the CB list in
 e100_clean_cbs()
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
Message-Id: <20261207-e100-cbs-uaf-v2-1-0bc54dff5d0f@gmail.com>
References: <20261207-e100-cbs-uaf-v2-0-0bc54dff5d0f@gmail.com>
In-Reply-To: <20261207-e100-cbs-uaf-v2-0-0bc54dff5d0f@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 SeungJong Ha <engineer.jjhama@gmail.com>
X-Mailer: b4 0.15.2

ndo_set_rx_mode() can run without RTNL. An unprivileged IPv6 multicast
join reaches it that way since commit 1767bb2d47b7 ("ipv6: mcast: Don't
hold RTNL for IPV6_ADD_MEMBERSHIP and MCAST_JOIN_GROUP."):

  setsockopt(IPV6_JOIN_GROUP)
    __ipv6_sock_mc_join()
      dev_mc_add()
        e100_set_multicast_list()
          e100_exec_cb()

e100_exec_cb() queues a CB under cb_lock if cbs_avail is non-zero.
e100_clean_cbs() frees the CB list without cb_lock and zeroes cbs_avail
only afterwards, so a concurrent e100_exec_cb() writes to freed CBs.
This hits every e100_down(), not only ndo_stop.

Looping IPV6_JOIN_GROUP/IPV6_LEAVE_GROUP as an unprivileged user while
toggling the link down and up crashes within seconds (QEMU -device
i82557b, SLUB_DEBUG_ON):

  Oops: general protection fault, ... address 0xf4f4f0f4f4f4f53a
  KASAN: maybe wild-memory-access in range [0xa7a7a7a7a7a7a9d0-...]
  RIP: 0010:e100_exec_cb+0x219/0x410
  Call Trace:
   e100_set_multicast_list+0xf1/0x2b0
   dev_mc_add+0xb3/0x100
   igmp6_group_added+0x145/0x5e0
   __ipv6_dev_mc_inc+0x60e/0x8a0
   __ipv6_sock_mc_join+0x3da/0x620
   do_ipv6_setsockopt+0x16cf/0x1f80

Free the list under cb_lock, as e100_tx_clean() does when reaping them,
and use dev_consume_skb_any() since interrupts are off there. Publish a
new list in e100_alloc_cbs() under cb_lock as well, so cbs_avail is
never seen before the list pointers.

Found with a prototype static analysis tool I am developing. The
analysis, the reproducer and the fix were written with Claude Code
(Claude Opus 5.5).

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>
---
 drivers/net/ethernet/intel/e100.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/e100.c b/drivers/net/ethernet/intel/e100.c
index 29960762e64a..9408f1528107 100644
--- a/drivers/net/ethernet/intel/e100.c
+++ b/drivers/net/ethernet/intel/e100.c
@@ -1849,6 +1849,9 @@ static int e100_tx_clean(struct nic *nic)
 
 static void e100_clean_cbs(struct nic *nic)
 {
+	unsigned long flags;
+
+	spin_lock_irqsave(&nic->cb_lock, flags);
 	if (nic->cbs) {
 		while (nic->cbs_avail != nic->params.cbs.count) {
 			struct cb *cb = nic->cb_to_clean;
@@ -1857,7 +1860,7 @@ static void e100_clean_cbs(struct nic *nic)
 						 le32_to_cpu(cb->u.tcb.tbd.buf_addr),
 						 le16_to_cpu(cb->u.tcb.tbd.size),
 						 DMA_TO_DEVICE);
-				dev_kfree_skb(cb->skb);
+				dev_consume_skb_any(cb->skb);
 			}
 			nic->cb_to_clean = nic->cb_to_clean->next;
 			nic->cbs_avail++;
@@ -1869,12 +1872,14 @@ static void e100_clean_cbs(struct nic *nic)
 	nic->cuc_cmd = cuc_start;
 	nic->cb_to_use = nic->cb_to_send = nic->cb_to_clean =
 		nic->cbs;
+	spin_unlock_irqrestore(&nic->cb_lock, flags);
 }
 
 static int e100_alloc_cbs(struct nic *nic)
 {
 	struct cb *cb;
 	unsigned int i, count = nic->params.cbs.count;
+	unsigned long flags;
 
 	nic->cuc_cmd = cuc_start;
 	nic->cb_to_use = nic->cb_to_send = nic->cb_to_clean = NULL;
@@ -1894,8 +1899,10 @@ static int e100_alloc_cbs(struct nic *nic)
 			((i+1) % count) * sizeof(struct cb));
 	}
 
+	spin_lock_irqsave(&nic->cb_lock, flags);
 	nic->cb_to_use = nic->cb_to_send = nic->cb_to_clean = nic->cbs;
 	nic->cbs_avail = count;
+	spin_unlock_irqrestore(&nic->cb_lock, flags);
 
 	return 0;
 }

-- 
2.54.0

