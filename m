Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528833;
	b=DZvJ3czdkFAN+IfiC4TCdfYLAOud4FZANoSlGptuy3MPAykg3imwInXy9Ddd6FF6gipu
	 zMEOK5d5izpLtCMRhyhgdPO/OxubR0Xef1JpFDK/2MWs6PQxYRWtjYbZ2DgdXm7dZbcEN
	 dXdTsZzsGgjc2E+Ojbgq/X1XZstSsBjf2tmfw55LfTe/3h0fsCL2pkyBfcNFhPrEJiXsk
	 218tUDzYvuHmGZ4/TNnlaKLp198YFQ5Ey6RjWe2SOEQ5lr7BSyPMaxi6OG0tueygBBrAb
	 S3cMc3CTkerh1d4cb4VBEn86DXKiV5fzQtmlOI4qES1Yv+a9m0z0EbpQVCz3os26HRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fYrPE6N1i2BJj5dhPhN3+nyNnCaZvtIR7sIFv6BXe0I=;
	b=zpxSPDU2Kqt8B+A/EzBUQnTufGYk9lOYdIi1QERWSr7SGZjiWPfeRhPLcZIzfH+R7jPN
	 EWGU+WN2iFfoygQn/fkgfesATsHWxV3oxQ2i4eC17f+ZtgC+Gxq9bFEeiM73MUdko63J7
	 MqLz/IIi9bofiFNs3DYT9am/bNsfMnWcs5fvLjiphO/3nvcsi2tTZjUnk9fb9uY8635LM
	 aPbr5W36rEHE7D3Ck597XRqi6EUjp+ytiOeFPtr5QrqqNqEiBzmVSgvIJ2bQeOGgV2Ylm
	 gGKOIqFfcOdEqm6MHH25jD2zxt7E7z7u89iFsOu0zymbgklabhO6DRAkhUQP5nEohng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F761PB+g;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4301B606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 07:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4301B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F761PB+g
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f717c96531so36028195ad.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 23:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528832; x=1799133632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fYrPE6N1i2BJj5dhPhN3+nyNnCaZvtIR7sIFv6BXe0I=;
        b=F761PB+g2ZV1DVd1FKSe+1qvd65H/7pkZIMyrD2ujlZAZA7rGxMs+0GrQ21ZvydjJK
         roRqVOWIrsjS9E+5hHKhqZBZYk6uLyQEyx/B/NkbS0Ln1Kpa1wK1zxyI07OhDEFmytMF
         lKptwsah1Q2sFi43qlzbj+kYX/xuSfwdJvt+5kvogNHK2zF3Gds6p8/ehbXA6bfcB9F+
         d5QDIsC4bcHIhBvsS65iT2YA/oR9n5aB2seBh+LtQWY5o2gIl/n4VH24PwzNPNKE31w9
         rxzCDvdwTBVqAGNBl9cQmJfO1uEphRAs3uiYOVpDC+wHXCRKAgLUbrL8vNAjT0jBbR5W
         /3RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528833; x=1799133633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fYrPE6N1i2BJj5dhPhN3+nyNnCaZvtIR7sIFv6BXe0I=;
        b=jH2bogOuJk4vnYvQzkWjzSKMsoVqTtH8qXVEO74RF5yKr+YRYMlIpE+EPr/zs91OiK
         fY0Rv+ES6H+dH1T5px6ooPcxvStkkZW6cC+a1stnlILjIFoTB+AmmhhalLAU3tCMiq1w
         dpGclUYOl/sXq3E8sAEfiEvG/LkQbZf184HIUT7r9f413rvVMvKOnhMLo1FBVhtS2qU6
         FKKQHoHybQ6gcx77Ww6XcmDrmyOVjj7BNOuqx6lHD3sBl9M5XSwgtB3AJQOKLLkIcVA6
         7wKds5xZ6Z1QOsxI0yMFmrxzJYGNNUuKHgIzRNNAxmOZaNeeByaXXJHl0D2y3fbuR6f5
         PV/w==
X-Forwarded-Encrypted: i=1; AL+hErGBY8G8oNr3hyo0MG/1fxYdZDVyYgQKNssEBnPKoJLjPX+4dfs+Bfd1T07Jc3ggyWOrD5GR/lU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj4anoGrMS/Usw+a98RmqQqyddw/1/VaLC7HtVHgVT8RGYy76U
	RPeCNQONWe+YK1HOKnFDsJlt5VcShRFpAR4Bc1nT1YF/fpaNo/u/CNJg
X-Gm-Gg: AZFdTZd8r7JOeCZ6tYZYlao1sTRC1CH+gbqMmZOlIPINB0jf4jve1ncCSh71km/ODlz
	QHIDqY9CaeRyDK4eYuQJg31xKG2xVHq3DW6v26D44JQ9Yl5lluE2S61v0O8pzvIkuxHOaco2UeX
	HSuwcmWlhfnIyQKFPWToGUV5Gvt7B2TSaSiWy62LSiLTzkj5OfmSLCqV/nKBL3HG73g+qXY4DSy
	H0eMccjWar+5fY/fzm+5SUP1LDESjs6jUEY6eNoWoR+qnXiNMVDVWldAqoin7EdjFSNZqVN2FGy
	sLRlhF/HBl9Pv9rehKdL4YmmLrFwQvmlMLw7V0N4L/5unSOY50AiS1D5oMXiEQDMJm1imhkyGAw
	xFb6bVvdR2ZK46dwtb80JgJiyJ5qnmjy0sCUeL7VqG4YsPmqUtvUZIdA/t7k/T/spdp8Gq+DmWm
	opCfkvGqy+e5hLcdgjTAFtaYfOyHLrysWvR1guYojG25xBfbE8fyFLXgfqk4DVikusCJ93ue7Cb
	kr1+6KTRqJgiH3kwWv9OFfdiC2Bxm0CsubagQWyECCXLqIJAdWnkDaDHBzxR50teESPg8pz49XX
	wlO4M7IKfKS3z66BcvWMQ1ka4bJ+B+n1bI2ZZLm8OZWKwwRqWG8MF5EoH+Y5aKLZUQ==
X-Received: by 2002:a17:903:41c5:b0:2ed:83f9:bba7 with SMTP id d9443c01a7336-2f7722705e8mr170609455ad.68.1798528832600;
        Mon, 28 Dec 2026 23:20:32 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c58b880fsm82071825ad.15.2026.12.28.23.20.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:20:32 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net 3/3] loopback: drop unconfirmed conntrack entries
Date: Tue, 29 Dec 2026 16:20:13 +0900
Message-ID: <20261229072014.143-4-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261229072014.143-1-sbfmt06@gmail.com>
References: <20261229072014.143-1-sbfmt06@gmail.com>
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

A qdisc can turn one packet into several that share its conntrack entry:
netem duplicates packets, and netem, tbf and others split GSO packets. On
the loopback device, the entry stays attached when they are received. It is
unconfirmed if tc act_ct attached it on egress. netfilter treats an
unconfirmed entry as owned by a single packet: nf_ct_ext_add() moves
ct->ext with krealloc() and takes no lock. If the packets leave the qdisc
on different CPUs, they are also received there, and the old area is freed
twice:

  BUG: KASAN: double-free in krealloc_node_align_noprof+0x12e/0x350
   krealloc_node_align_noprof+0x12e/0x350
   nf_ct_ext_add+0x170/0x320
   nf_ct_helper_ext_add+0xe/0x60
   nft_ct_expect_obj_eval+0x1c5/0x5c0
   nft_do_chain+0x28c/0x1700
   nft_do_chain_inet+0x183/0x3d0

An unprivileged user can do this in a user and network namespace.

Drop unconfirmed entries in loopback_xmit(), because that is the one place
that all of these packets go through. Packets that the host sends to itself
keep their entry, because it is confirmed in the POSTROUTING hook.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71.

Fixes: b57dc7c13ea9 ("net/sched: Introduce action ct")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 drivers/net/loopback.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/net/loopback.c b/drivers/net/loopback.c
index 1e6d1b7d71b..5fcbc2f0fcc 100644
--- a/drivers/net/loopback.c
+++ b/drivers/net/loopback.c
@@ -54,6 +54,7 @@
 #include <linux/percpu.h>
 #include <linux/net_tstamp.h>
 #include <net/net_namespace.h>
+#include <net/netfilter/nf_conntrack.h>
 #include <net/netdev_lock.h>
 #include <linux/u64_stats_sync.h>
 
@@ -64,6 +65,20 @@
 struct net_device *blackhole_netdev;
 EXPORT_SYMBOL(blackhole_netdev);
 
+/* Copies and segments of a packet share its conntrack entry.  That is only
+ * safe once the entry is confirmed: they can be received on several CPUs.
+ */
+static void loopback_drop_unconfirmed_ct(struct sk_buff *skb)
+{
+#if IS_ENABLED(CONFIG_NF_CONNTRACK)
+	enum ip_conntrack_info ctinfo;
+	const struct nf_conn *ct = nf_ct_get(skb, &ctinfo);
+
+	if (ct && !nf_ct_is_confirmed(ct))
+		nf_reset_ct(skb);
+#endif
+}
+
 /* The higher levels take care of making this non-reentrant (it's
  * called with bh's disabled).
  */
@@ -85,6 +100,8 @@ static netdev_tx_t loopback_xmit(struct sk_buff *skb,
 	 */
 	skb_dst_force(skb);
 
+	loopback_drop_unconfirmed_ct(skb);
+
 	reason = eth_type_trans_careful(skb, dev);
 	if (unlikely(reason)) {
 		dev_core_stats_tx_dropped_inc(dev);
-- 
2.43.0

