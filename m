Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990701;
	b=L19IKKPzqtXfFBC9eoOgyS7a9gu2LzyNnMQMEOF+kQOcIgiHjSi3fuESdD1XyvUDM01P
	 fv0gC8xad4jB7CiHP0QupNUnqmg04XG3hGHUq2MzK62W2VMw2GcogldSwgoyZSm6utkQD
	 HddC2RvuBtE66pZmcuLvvL2ZeKmZJbayh3Kmp90FAPQGuRddps+kLzsnletH1N/iWgOld
	 nXOajajuC4N1SW10T/hEk70rlJeT9x0DQlzmJSxVN2VlCKppM2YXcSQ04FefYr7RudYAn
	 Jc3hvTozl7WCEKUFt6dpG0d/z9KpKz5AVsF4h452o2UmtmY5lpHd6W6bFKNJm0LB3Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4ccLXsGuBc1poN70M+OJJVS/SCzWcmH+Hnbh5BHHov8=;
	b=5ZNsspvY4y9V94IxVjlwsFErag99tzxaC/ahtgWQEe6EYW3qcuQp8MEGEqh7AE/3IDN5
	 ioGDhxqBnwwn3E9n0jmkRFexC2DY/xrmErW33Cj4lUhH5FNZYCtTe/IPbd3lzMHtmFQvk
	 1hPGaQ85ieahhdcyUqQFFJfGfP+nzVcf5yajECFo/h+cRBuBglWVpwhvmSoWQXRcyuEhG
	 xh/IBZe5ztW+D3XBT6T22/w4y3k9usBOmqKyuCjLwSwLPzubBhLZYVtQdDTsn1FXMSIKg
	 gvJVO+QP1uyTzIvCy5WnNUx/x4uLk2OO3Bx3xzSw224SjE8Rrn6/iF9Ex6sC58a2XSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNoJL4aO;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E348606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E348606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNoJL4aO
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso465358a91.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990701; x=1797595501; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4ccLXsGuBc1poN70M+OJJVS/SCzWcmH+Hnbh5BHHov8=;
        b=iNoJL4aOgcV3QiNZTRebA442iPl45HcPg7D5k16VbjDE49EZ7nptQp6kQwt0NgvVxb
         ojTFJ53YD/OTer4cRgLBXi/xF3azsa/b4lHqzSlfPjU4LhZBn/bZU3tfoInGzYeGhk95
         gTp+PJzVxVvotc2GJg4tJME5BoES3XEh2y1DLhRs9C5dXj0sWa9aRezidm5/PRGLzRdj
         mg0p3jRKLDoxvqG+SKB6sFF5j/ctozPy8cxdK9CFbBQVgXd8H3VjnUWZ771oHBHifSAL
         eajJebefsUrKWTV7bX08QbVParQyCYu+HARbZcTpAeAIFy53lIawEo4Lm1FfBXxeHXzP
         ZkcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990701; x=1797595501;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4ccLXsGuBc1poN70M+OJJVS/SCzWcmH+Hnbh5BHHov8=;
        b=0iXVv+DHyu1F9tuitF+fFFkZMB/2Of6inOJDgP0j+rKOBEHWv7wSxFqbLfzaZvFLpI
         Kr7J6euF1BTCE2lZ9bifYHTiJonhFm9dpNXtVPzX/GDvfcQabzAuuSFkkTd5iVB7k/qr
         1xIYGUX9N2rygo5+lc6XcBEl9nvkxasNy9biaajeoY+PQGv6boCKsNubtlHAsOi2C5WU
         BWOdfQz9tnXNqGeoQVkeVTGNvBZPbsO9s1S9+Yq8Y4rRFcyUIROA/ybPTNl0Lr66bUgs
         qiVztcKzXiiEPlqpLqjqzYj8/o0vu8l5+ZFRRLCXAiSA7GJMnrusbQu9Qm5yCAGZwoPT
         t9ag==
X-Forwarded-Encrypted: i=1; AL+hErFhcbesr15oavA333mPHHUE5Q2P3GoCYLGesrJsOObuIKt4SfI87fb/MTDj66j05qlHwMT1SmI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGv3AqMMLjRFj4NpqEPnOSJkYYhBj7tgQbwBLgVkdN/IUAc4m1j
	H3ISv/w4VDcxjuRu2U5d/cb7GsqPuOhewynIfVdJ5zk6xdE3vrJLH5/5
X-Gm-Gg: AZFdTZeJPUMPek7Xa3SzCq+SVdBP2lqDH7uP3VSkMygpTZj2lu2z0CBBvBWsZa12HYC
	WO/lTSx1EkqlvLKsfn9mTS69oIVyK6qtHRGCNpvmCVYWyEYwdOQvwiNiJHBwS6QZM+198P92O/3
	1lW+AqUk9HcrVBCR03oE9OvliaY1YAjZOeBEpsxl95+tfKT4Y9NtYFLW3Zolnvh6ODpg55FfRtw
	S7qnJS2DvzMENTZzWmMLNCw+lbD7g5frhAqLG3bhS+YaGo9Lnr2tUuWznwKDuoH2MGu2Wu4CHX9
	9mmXS3eGq5f6F2RS34VSdOvhxiLFqVFXWDtOOwbK5pdV9iREpyRfZy0blY/z+BWQTyxR0gWePKY
	fhsCaGW61yoLvtzP5dEmvwyJftcCLbpalwXl1R6nOq2tkt++53JRm1xxDFZjME0Tae9AK0QnciB
	/A7gfONtDS+DyG8pvJU4oT0BHA5OtfQxLNbufCQX67wbjEVMdjK4OAQw9/QPejp1kb2x0s/wKSA
	+DWB9HqDZYBkEu8HuXG8ApAp8Su6096U8oeXGpbPPwt7GqMY8XTDQhazkoDrME5UYsT0RdW4MOZ
	7uajlviFa6uWZZjTLfHBYI/b+H1O8vQmOijiYFGUHfbLbjBDewYLoDHZ48Iw44R5kyFVDg6qa9g
	dFgSwDq7mleXN/2RoJC+trN1V5doD6XEx96I+zwn1rCTO51v0jVuOnmgWoIuon7rUijLeT14WoO
	3a
X-Received: by 2002:a17:90b:1a87:b0:3b4:52b:4dd with SMTP id 98e67ed59e1d1-3b8ba810b2emr2160828a91.65.1796990700748;
        Fri, 11 Dec 2026 04:05:00 -0800 (PST)
Received: from [169.254.3.1] ([143.248.188.96])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce19621ca2dsm1363929a12.14.2026.12.11.04.04.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:05:00 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Fri, 11 Dec 2026 21:04:52 +0900
Subject: [PATCH iwl-net v3 1/2] e100: fix use-after-free of the CB list in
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
Message-Id: <20261211-e100-cbs-uaf-v3-1-4e9f8b1380f8@gmail.com>
References: <20261211-e100-cbs-uaf-v3-0-4e9f8b1380f8@gmail.com>
In-Reply-To: <20261211-e100-cbs-uaf-v3-0-4e9f8b1380f8@gmail.com>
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
never seen before the list pointers, and set cuc_cmd under cb_lock
there and in e100_load_ucode_wait().

Found with a prototype static analysis tool I am developing. The
analysis, the reproducer and the fix were written with Claude Code
(Claude Opus 5.5).

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>
---
 drivers/net/ethernet/intel/e100.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/e100.c b/drivers/net/ethernet/intel/e100.c
index 29960762e64a..29f203261025 100644
--- a/drivers/net/ethernet/intel/e100.c
+++ b/drivers/net/ethernet/intel/e100.c
@@ -1340,7 +1340,12 @@ static inline int e100_load_ucode_wait(struct nic *nic)
 {
 	const struct firmware *fw;
 	int err = 0, counter = 50;
-	struct cb *cb = nic->cb_to_clean;
+	unsigned long flags;
+	struct cb *cb;
+
+	spin_lock_irqsave(&nic->cb_lock, flags);
+	cb = nic->cb_to_clean;
+	spin_unlock_irqrestore(&nic->cb_lock, flags);
 
 	fw = e100_request_firmware(nic);
 	/* If it's NULL, then no ucode is required */
@@ -1352,7 +1357,9 @@ static inline int e100_load_ucode_wait(struct nic *nic)
 			  "ucode cmd failed with error %d\n", err);
 
 	/* must restart cuc */
+	spin_lock_irqsave(&nic->cb_lock, flags);
 	nic->cuc_cmd = cuc_start;
+	spin_unlock_irqrestore(&nic->cb_lock, flags);
 
 	/* wait for completion */
 	e100_write_flush(nic);
@@ -1849,6 +1856,9 @@ static int e100_tx_clean(struct nic *nic)
 
 static void e100_clean_cbs(struct nic *nic)
 {
+	unsigned long flags;
+
+	spin_lock_irqsave(&nic->cb_lock, flags);
 	if (nic->cbs) {
 		while (nic->cbs_avail != nic->params.cbs.count) {
 			struct cb *cb = nic->cb_to_clean;
@@ -1857,7 +1867,7 @@ static void e100_clean_cbs(struct nic *nic)
 						 le32_to_cpu(cb->u.tcb.tbd.buf_addr),
 						 le16_to_cpu(cb->u.tcb.tbd.size),
 						 DMA_TO_DEVICE);
-				dev_kfree_skb(cb->skb);
+				dev_consume_skb_any(cb->skb);
 			}
 			nic->cb_to_clean = nic->cb_to_clean->next;
 			nic->cbs_avail++;
@@ -1869,16 +1879,14 @@ static void e100_clean_cbs(struct nic *nic)
 	nic->cuc_cmd = cuc_start;
 	nic->cb_to_use = nic->cb_to_send = nic->cb_to_clean =
 		nic->cbs;
+	spin_unlock_irqrestore(&nic->cb_lock, flags);
 }
 
 static int e100_alloc_cbs(struct nic *nic)
 {
 	struct cb *cb;
 	unsigned int i, count = nic->params.cbs.count;
-
-	nic->cuc_cmd = cuc_start;
-	nic->cb_to_use = nic->cb_to_send = nic->cb_to_clean = NULL;
-	nic->cbs_avail = 0;
+	unsigned long flags;
 
 	nic->cbs = dma_pool_zalloc(nic->cbs_pool, GFP_KERNEL,
 				   &nic->cbs_dma_addr);
@@ -1894,8 +1902,11 @@ static int e100_alloc_cbs(struct nic *nic)
 			((i+1) % count) * sizeof(struct cb));
 	}
 
+	spin_lock_irqsave(&nic->cb_lock, flags);
+	nic->cuc_cmd = cuc_start;
 	nic->cb_to_use = nic->cb_to_send = nic->cb_to_clean = nic->cbs;
 	nic->cbs_avail = count;
+	spin_unlock_irqrestore(&nic->cb_lock, flags);
 
 	return 0;
 }

-- 
2.54.0

