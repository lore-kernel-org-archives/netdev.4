Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790302;
	b=E34RXnpr2R5k4vLjMhre15WHnznjvbo+MySoxuiN+ksq/HmlnuK+hHPQb9h7frMwqubY
	 taK6B5hDeemfaBTTOLF6KxCWsk7AQJ8uVZbm1mEwlqESJjhLNCDfox3rpN6cKWJ9FFkIZ
	 uavUgj9x2KKWrikqEJCtiEhYBYVEYS+XsfLKFOfMX+/tqQV6yBNOd+BoaFrd6oqzGrdvl
	 Znv/oXBb0O9x8ts7ekiXbh7j57cAyW5rRWXUb+BGIJJmEu29E5KUqah+koLv5qlxJr17H
	 X+s3Gc6QgAyYNdTUun1BGCxIDptECcHTlnVwLHN4acC5zISGqc1QzauBYW/fnB8D7Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=M22SUQlASSTH9Ba9fVkII7ubO4wtdpb6NTvNzEJAOHU=;
	b=VFLqH6iK7kKdPb0VrM7jNTq5waJleEP7OAypTYyhf9RoQNsbFnjEFfomVWgo5Xx5yjtB
	 XKf83vPKrQqiUVBV3rOreFs4CLetiYYoV5CMpQZeX8X0CW5xRIaWYZ1u2898N4Wd7N2Ot
	 K1aoyMfKF4abfJSn/qBLpXfeH4Z9vRQ44CZmoSg1blQQd0mYQonsTYXMUt9hCIHGBWq2B
	 EZ5bFRs93drW7h1ZSOmNY6gkf0jQHjliu/bkneZ9bf+BlVxWd3uYgFmUGwUL/JyD7QraD
	 tVvKzopOgBksL2IND1bhdslyEImxisGkNcVGHYyb/0Qlmx13qZoo9VfBwXUYoqTXnTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RX8IC4nK;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F09606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 04:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48F09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RX8IC4nK
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso383164b3a.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 20:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796790302; x=1797395102; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M22SUQlASSTH9Ba9fVkII7ubO4wtdpb6NTvNzEJAOHU=;
        b=RX8IC4nKSk7iFUkNXrdLQL1XCeO41HlKaTOEepQSNRQHl6cYY+49Lm+JhQQJi8d6m2
         z2op9/79oWW73tzxcdWaFrg08kLVjLLkgImRD1iIrXIn54Me8FGTAE+JJc864DcjHqmd
         o18Is/NU075NkiXjmUEhqcXMbI0Hhl4PZn+DNJN7byCRN4cPhP4Dj+5HgRYf4etizPfM
         uOkKsdCD+U5rExmFJJ8qPoAS8BEID2soe17WbA++h2mzwbPiGfNP/Nq+Mb5M31jps5X/
         bemfXPsdS4EBQJvF/L9kj9i8GQOuBcK+sVkpIM4ImLLOT/D9QmQoNzeVZqsRf3g/ceds
         OmSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796790302; x=1797395102;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M22SUQlASSTH9Ba9fVkII7ubO4wtdpb6NTvNzEJAOHU=;
        b=BVbJCGZHtU8LUDOqRJn6rRyEaMfgc+9LjNoD8xz5vr4BxFj9zPvaBotrF28ev6lR1G
         CIproyyJqh0xERE81rCRyI9XcF51NgVn8m3jYHClDrHZiGXFbLyJdbPE4IzG7Zcbbn9j
         eKnfOj8eHg4cUxfxPGeQII3lCQAF7g/UF0Pdi7teGJFj0Ke8z0TWe5JZ56KnsR8oVVba
         DT6yf54Wv0612hjuMDMCR3FW2+6wDlQAIPwB1O1oG+klVH+iIRBv+6PLpe8A/uGv4Dk/
         MO5WiotwnxmDKYXoNeSiGbktUCRyrwMfvSWzitvFamh2n9tQsjvIAkk7T69+zBlKWxJq
         MPGA==
X-Forwarded-Encrypted: i=1; AL+hErGLeC06wimcbWXLNFF/B7xx8SLLjxZHD0IQnj1l2I7yA3tYroCtg/Fdxw2h2QmQVVQpAfDoC7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvIXUi8Yw8trmkwmZGbNPLKhur0o3HG2BisKWzTKxnARnT89Qx
	+LLgdz5WKE+WhzShdwp48Z2a0xW0Y6qkgtRw/GKcuUHXTvlPPOwct/UxGXunhQ/74ZuJljF62EM
	wL1cyxT05PO7c4yb1W12ZKMYfVA==
X-Received: from pfbjw3.prod.google.com ([2002:a05:6a00:9283:b0:8e0:661b:2e5a])
 (user=yuyanghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:2ea6:b0:8a3:23c1:c0e3 with SMTP id d2e1a72fcca58-8e5004a08bcmr1974677b3a.59.1796790301323;
 Tue, 08 Dec 2026 20:25:01 -0800 (PST)
Date: Wed,  9 Dec 2026 13:24:46 +0900
In-Reply-To: <20261209042446.4109467-1-yuyanghuang@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209042446.4109467-1-yuyanghuang@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209042446.4109467-4-yuyanghuang@google.com>
Subject: [PATCH net-next v2 3/3] net: walk dev->mc under RCU in mc dump and dev_mcast
From: Yuyang Huang <yuyanghuang@google.com>
To: Yuyang Huang <yuyanghuang@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Eric Dumazet <edumazet@kernel.org>, Henry Martin <bsdhenrymartin@gmail.com>, 
	Jakub Kicinski <kuba@kernel.org>, Nicolas Dichtel <nicolas.dichtel@6wind.com>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Stanislav Fomichev <sdf.kernel@gmail.com>, Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The AF_PACKET RTM_GETMULTICAST dump and /proc/net/dev_mcast already
run under rcu_read_lock(). Still, they take the address list spinlock
with BH disabled while they format every entry of a device. Both can
be triggered by unprivileged users.

Entries are already added and freed in an RCU safe way, so walk
dev->mc with list_for_each_entry_rcu() and drop the lock. Read
refcount and global_use with READ_ONCE(), and use ha->addr_len for
the address length.

The refcount is printed as read. An entry that is being removed can
show 0 users for a short time, because its refcount is set to 0 before
it is unlinked. Such entries are not skipped: i40e can store a
short-lived 0 on a live entry, and the locked readers printed those
entries too.

One round can see entries that never existed together, or a refcount
in the middle of an update, e.g. from __hw_addr_ref_sync_dev().
Changes between rounds are still flagged with NLM_F_DUMP_INTR through
dev_mc_genid. A change during the last round can be missed, because
writers unlink an entry before they bump the counter. The IPv4 and
IPv6 address dumps have the same window, so this stays best effort.
The output format does not change.

Signed-off-by: Yuyang Huang <yuyanghuang@google.com>
---
v2: drop the refcount <= 0 skip and print the refcount as read;
    commit message says NLM_F_DUMP_INTR is best effort for the last round.

 net/core/dev_addr_lists.c | 11 +++++------
 net/core/net-procfs.c     |  9 ++++-----
 2 files changed, 9 insertions(+), 11 deletions(-)

diff --git a/net/core/dev_addr_lists.c b/net/core/dev_addr_lists.c
index 992e85a3acdc..e2b1525da921 100644
--- a/net/core/dev_addr_lists.c
+++ b/net/core/dev_addr_lists.c
@@ -1248,9 +1248,10 @@ static int dev_mc_fill_addr(struct sk_buff *skb, const struct net_device *dev,
 
 	if ((netnsid >= 0 &&
 	     nla_put_s32(skb, IFA_TARGET_NETNSID, netnsid)) ||
-	    nla_put(skb, IFA_MULTICAST, dev->addr_len, ha->addr) ||
-	    nla_put_u32(skb, IFA_MC_USERS, ha->refcount) ||
-	    nla_put_u32(skb, IFA_FLAGS, ha->global_use ? IFA_F_GLOBAL : 0)) {
+	    nla_put(skb, IFA_MULTICAST, ha->addr_len, ha->addr) ||
+	    nla_put_u32(skb, IFA_MC_USERS, READ_ONCE(ha->refcount)) ||
+	    nla_put_u32(skb, IFA_FLAGS,
+			READ_ONCE(ha->global_use) ? IFA_F_GLOBAL : 0)) {
 		nlmsg_cancel(skb, nlh);
 		return -EMSGSIZE;
 	}
@@ -1281,8 +1282,7 @@ static int dev_mc_dump_dev(struct net_device *dev, struct sk_buff *skb,
 	int addr_idx = 0;
 	int err = 0;
 
-	netif_addr_lock_bh(dev);
-	netdev_for_each_mc_addr(ha, dev) {
+	list_for_each_entry_rcu(ha, &dev->mc.list, list) {
 		if (addr_idx < *s_addr_idx) {
 			addr_idx++;
 			continue;
@@ -1293,7 +1293,6 @@ static int dev_mc_dump_dev(struct net_device *dev, struct sk_buff *skb,
 			break;
 		addr_idx++;
 	}
-	netif_addr_unlock_bh(dev);
 
 	*s_addr_idx = err < 0 ? addr_idx : 0;
 
diff --git a/net/core/net-procfs.c b/net/core/net-procfs.c
index 7dbfa6109f0b..f128adf1acdd 100644
--- a/net/core/net-procfs.c
+++ b/net/core/net-procfs.c
@@ -372,14 +372,13 @@ static int dev_mc_seq_show(struct seq_file *seq, void *v)
 	if (v == SEQ_START_TOKEN)
 		return 0;
 
-	netif_addr_lock_bh(dev);
-	netdev_for_each_mc_addr(ha, dev) {
+	/* dev_seq_start() holds rcu_read_lock() */
+	list_for_each_entry_rcu(ha, &dev->mc.list, list) {
 		seq_printf(seq, "%-4d %-15s %-5d %-5d %*phN\n",
 			   dev->ifindex, dev->name,
-			   ha->refcount, ha->global_use,
-			   (int)dev->addr_len, ha->addr);
+			   READ_ONCE(ha->refcount), READ_ONCE(ha->global_use),
+			   (int)ha->addr_len, ha->addr);
 	}
-	netif_addr_unlock_bh(dev);
 	return 0;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

