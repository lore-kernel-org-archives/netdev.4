Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796538415;
	b=2f2ZWpNO/OtM0UluE45lHw1x1ndthnfrW7k7a4oFirKdFdkyw+dLk9X5dQAOi7OyPQam
	 A5TAYCj94WDb+CO9UyTFkzEji8k3w10hOk7dcZ72p3RDsGv2HCJtYXkZwlNG5xmM3mw9Z
	 f0boQkYRfsxwtmfspvsbZMfj+7btA/I1ZPzlGd9w4fzAA2BNO7iW8q0sU32VjHcH+Emnd
	 Zx5D3IypM4lRYu7shH/iSSBDGuaeHFwg0BbAcS/geRZeUssuycpz6pJq4v6JViEeQVhzg
	 j4I3idxom2NQaFpwSDY7VoSAJRUB6IRT4x2BwqLRTQXLKTV+hTZ9B4O6LhyfgoYibsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xQvXsoKKdSuzIx3ZWXXNMQr9zsXBupkM6ckKVP2LSTs=;
	b=Eo5T/rHiQ7ROuSbMLbHzn2HW0007JZhDmN+MbNqSY6o2pqtqJ9tioKoXQCtxVGpXQ/tG
	 ywn/jI2GolTaND5NsvQAzb5jXaMLnvJdDQCBp9h5wQKkPEyMA+1KZbcj4mWS7WLsIxcak
	 7250plXocNSE//SRHySezQ1XPNUqQx2h3gJXxDrKk2JNH6Ye58t4hr+/FBxIeXG5Y044b
	 795E/wdu/+5MUJc1ab9stiH4u+wH9rzVZ4SyOlGUC30mOCnrFwpCxcdWqqEKRwuU4JH3m
	 TBWtzHFwx8x8ydGrReCT2+KnrDy5BU7tGO7T0pgLwhN1o9f7ndqfZwRtWhDlqvh763Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aDvUEMTD;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D80F4606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 06:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D80F4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aDvUEMTD
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0329e57eeso21894515ad.3
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 22:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796538414; x=1797143214; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xQvXsoKKdSuzIx3ZWXXNMQr9zsXBupkM6ckKVP2LSTs=;
        b=aDvUEMTDkrgNfnJAGc/2giy0mWS3i8OrnF6p63oLhgFmLe7qnQB0z01WqFg5Xu4Bw5
         x6f+n7uj3QztrAim3DFAEWXFrxUHj99OsZWLsX1Muix41dzRENO3B0AR6ave3FPks3F9
         UoXmNblEdqvjCvEpnB79rng2DCbA+ux1+aF2ysg0B59rjQVCl58mdlmna3h6DlejZ3Zg
         c6H4oegl+mA/EIuiDWp+T7L+/0WK7JM/81xap77aP+w4Ck9hNMtWlppJXE7u/kGceSCZ
         ZcrtuiVAN6mDSUa/qq6NeblaHuogN1eylNMoOWi1zw+4QaoiyJUu9hwfhyV66wuzf5Tb
         6FfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796538414; x=1797143214;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xQvXsoKKdSuzIx3ZWXXNMQr9zsXBupkM6ckKVP2LSTs=;
        b=X2Qp8Q/wGjhQkqxrGYfcEHGHF8mn/S7eQQTcINhhE2JwmNmpszhT+zHpY4gaMGDiPW
         W03y0Z41h1w8r36X9KZmQQAedVdUVlp+lyOb43kLRCfgq4SPwklgC2BwSCrv15kxvoL/
         X4Nd5VPXRX3C+FpWmYVVnwlrTc28w4+t5iZjDYSFqMdzjaLI5AclXqAnK5fw5naCmT1B
         7sx1DUCSIsTkTDdlJkYZ2KNXgdlCoMPDSTv9PfRx4bujiIRSJ6g58TB0QDnS16+DGqxq
         tK+2YCLDpy8Frbjjc2gqD4zvLPISyr9LvUEShVMdqBFQ0JuTHL1I637dPzpZc6Qz+Fg5
         OZfg==
X-Forwarded-Encrypted: i=1; AL+hErG9RvCzXLZ/1M/XrgKVSKx2tjD7eoGHqzoHjfPi3ruT87eBn6CHt2OoFk5LzC8IEMzN6LoHkCQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMvHKpOnNdRVGpl8kms4/Tur8WmkZiii+mLAIPgPvzcbGppp39
	xiyl/KZPK4WhtDlfSyjuwFQiD26atng9LZyS0DRgci2udVz/1nJxqUgQWGsYyEcLXo6UXT1N0jz
	fRabQe/CUuqPLMp+6Tmb7Juw13A==
X-Received: from plblc4.prod.google.com ([2002:a17:902:fa84:b0:2f0:27c0:ff97])
 (user=yuyanghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:1109:b0:2e5:c563:c0dc with SMTP id d9443c01a7336-2f1ba1ca3bcmr80420745ad.42.1796538414063;
 Sat, 05 Dec 2026 22:26:54 -0800 (PST)
Date: Sun,  6 Dec 2026 15:26:39 +0900
In-Reply-To: <20261206062639.1384561-1-yuyanghuang@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206062639.1384561-1-yuyanghuang@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206062639.1384561-4-yuyanghuang@google.com>
Subject: [PATCH net-next 3/3] net: walk dev->mc under RCU in mc dump and dev_mcast
From: Yuyang Huang <yuyanghuang@google.com>
To: Yuyang Huang <yuyanghuang@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, 
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf.kernel@gmail.com>, 
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The AF_PACKET RTM_GETMULTICAST dump and /proc/net/dev_mcast both run
under rcu_read_lock() already. Still, they take the address list
spinlock with BH disabled while they format every entry of a device.
Both can be triggered by unprivileged users.

Entries are already added and freed in an RCU safe way, so walk
dev->mc with list_for_each_entry_rcu() and drop the lock. Read
refcount and global_use with READ_ONCE(), and use ha->addr_len for
the address length.

An entry whose refcount reached 0 is about to be unlinked. Skip it, so
we never report 0 users. In the dump, the skip comes before the resume
index check, so the index only counts live entries.

One round can now see entries that never existed together at the
same time. It can also see a refcount in the middle of an update, e.g.
from __hw_addr_ref_sync_dev(). Changes between rounds are still flagged
with NLM_F_DUMP_INTR through dev_mc_genid. The output format does not
change.

Signed-off-by: Yuyang Huang <yuyanghuang@google.com>
---
 net/core/dev_addr_lists.c | 24 +++++++++++++++---------
 net/core/net-procfs.c     | 13 ++++++++-----
 2 files changed, 23 insertions(+), 14 deletions(-)

diff --git a/net/core/dev_addr_lists.c b/net/core/dev_addr_lists.c
index 93765997c28d..2861d9795d44 100644
--- a/net/core/dev_addr_lists.c
+++ b/net/core/dev_addr_lists.c
@@ -1229,8 +1229,9 @@ void dev_mc_init(struct net_device *dev)
 EXPORT_SYMBOL(dev_mc_init);
 
 static int dev_mc_fill_addr(struct sk_buff *skb, const struct net_device *dev,
-			    const struct netdev_hw_addr *ha, u32 portid,
-			    u32 seq, unsigned int flags, int netnsid)
+			    const struct netdev_hw_addr *ha, int refcount,
+			    u32 portid, u32 seq, unsigned int flags,
+			    int netnsid)
 {
 	struct ifaddrmsg *ifm;
 	struct nlmsghdr *nlh;
@@ -1249,9 +1250,10 @@ static int dev_mc_fill_addr(struct sk_buff *skb, const struct net_device *dev,
 
 	if ((netnsid >= 0 &&
 	     nla_put_s32(skb, IFA_TARGET_NETNSID, netnsid)) ||
-	    nla_put(skb, IFA_MULTICAST, dev->addr_len, ha->addr) ||
-	    nla_put_u32(skb, IFA_MC_USERS, ha->refcount) ||
-	    nla_put_u32(skb, IFA_FLAGS, ha->global_use ? IFA_F_GLOBAL : 0)) {
+	    nla_put(skb, IFA_MULTICAST, ha->addr_len, ha->addr) ||
+	    nla_put_u32(skb, IFA_MC_USERS, refcount) ||
+	    nla_put_u32(skb, IFA_FLAGS,
+			READ_ONCE(ha->global_use) ? IFA_F_GLOBAL : 0)) {
 		nlmsg_cancel(skb, nlh);
 		return -EMSGSIZE;
 	}
@@ -1280,21 +1282,25 @@ static int dev_mc_dump_dev(struct net_device *dev, struct sk_buff *skb,
 {
 	struct netdev_hw_addr *ha;
 	int addr_idx = 0;
+	int refcount;
 	int err = 0;
 
-	netif_addr_lock_bh(dev);
-	netdev_for_each_mc_addr(ha, dev) {
+	list_for_each_entry_rcu(ha, &dev->mc.list, list) {
+		/* The last user is gone, the entry is about to be unlinked */
+		refcount = READ_ONCE(ha->refcount);
+		if (refcount <= 0)
+			continue;
 		if (addr_idx < *s_addr_idx) {
 			addr_idx++;
 			continue;
 		}
-		err = dev_mc_fill_addr(skb, dev, ha, NETLINK_CB(cb->skb).portid,
+		err = dev_mc_fill_addr(skb, dev, ha, refcount,
+				       NETLINK_CB(cb->skb).portid,
 				       cb->nlh->nlmsg_seq, flags, netnsid);
 		if (err < 0)
 			break;
 		addr_idx++;
 	}
-	netif_addr_unlock_bh(dev);
 
 	*s_addr_idx = err < 0 ? addr_idx : 0;
 
diff --git a/net/core/net-procfs.c b/net/core/net-procfs.c
index 7dbfa6109f0b..915beefa2a08 100644
--- a/net/core/net-procfs.c
+++ b/net/core/net-procfs.c
@@ -368,18 +368,21 @@ static int dev_mc_seq_show(struct seq_file *seq, void *v)
 {
 	struct netdev_hw_addr *ha;
 	struct net_device *dev = v;
+	int refcount;
 
 	if (v == SEQ_START_TOKEN)
 		return 0;
 
-	netif_addr_lock_bh(dev);
-	netdev_for_each_mc_addr(ha, dev) {
+	/* dev_seq_start() holds rcu_read_lock() */
+	list_for_each_entry_rcu(ha, &dev->mc.list, list) {
+		refcount = READ_ONCE(ha->refcount);
+		if (refcount <= 0)
+			continue;
 		seq_printf(seq, "%-4d %-15s %-5d %-5d %*phN\n",
 			   dev->ifindex, dev->name,
-			   ha->refcount, ha->global_use,
-			   (int)dev->addr_len, ha->addr);
+			   refcount, READ_ONCE(ha->global_use),
+			   (int)ha->addr_len, ha->addr);
 	}
-	netif_addr_unlock_bh(dev);
 	return 0;
 }
 
-- 
2.56.1.915.g69d5ec7298-goog

