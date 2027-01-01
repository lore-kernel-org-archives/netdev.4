Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844384;
	b=nqpN/1drTT5gUH6VR8sbHA/AP/paYU/33wDvRbh/USXPCURrh/0LNfKdPCG9z3Byuruj
	 E6B4MwJHWUDQdxndBfTJ3+WfWuS9luvId9oHdChrVWeirgBqZn+E6lK7kcur2+UpJT7pA
	 Q16XvVsHl93n4HpVq2ggzw0lmovg4SPKoMRLlXWsAPK4mo9+T8LGBEXW3xEOyOai+xoFq
	 BYtgW8bDQpK/AcNL7p69u+pq8JlCgEct+hzH1/Wq1orNlmMBCmFoCoBhlZ9wkbiaTeFPc
	 FUoiKHK/vKV4Z6rmAd1/9YwHFhfFO+ZdHhSRlo1DafS6ZOSqSHvOmB180gpmIDZlARQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v+xvlBivyIpoc6dgsXGyxuJVPyQIK9qtNj44/HI3iow=;
	b=0UU73kehF+B8aXHM8ErBx5PDk5zJFFqH+Ghu9zCxIRPRmBJNKe/46bl3/9HJfuH5dyzp
	 q7vpHWd24ETjR+Qd3G1dZKvPBN+SLQ3pyJi4zMTdr2zQXYR+Lpm2aj9+80A+91AtxDkVD
	 neDVhl9j86EgL2tBW/vzW8bP0BKbpttnJdGaMfgg/zva5RacaYeLYdtMfz68s2IBcq2DF
	 Ga3dNYtAXGxIK/uaqS8cZU5YlG04iEv6PgZoVCuSjyychJ34JpjxcftXN/aYor8wJYERr
	 aSWYSSqZUg67lv4kHE1ePXooib3yA5uNDZDmZBjqW9ds7AINGGV+InDGGJTJKmyHKwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMFMjHcL;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BB2606A686
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 22:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06BB2606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMFMjHcL
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f156ce1844so5037439b3a.1
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 14:59:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798844383; x=1799449183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v+xvlBivyIpoc6dgsXGyxuJVPyQIK9qtNj44/HI3iow=;
        b=kMFMjHcLKczaYCSDZhZ+634fAm9xYynRYTVLDcB7P6Jb89a7Kxr63BuomoEy4g9Y0Z
         K1O19i/tDK/JwhQzS55z762/Jt7uMxoaQo8M9FkEXtWWk49TjojsUoRFZAaBTtA9knSQ
         r97AGb+rzPMb6PBsgM1mUWlcx9+mRyeO5xGlrpvX1Wgyf1I9L+qQSg/ESgd33j2TaIgo
         oQCqbX8ayg8jIXlWoebnBt4LL0hF1o940dIGXNGmuqHyRddbNi1sphVpQtcfFKtyczq7
         PX8qvNzVg38fKgTR4TJj7a2ifIVV9MLkB/honUTjNeh+0UZL5L+gw2rROaNxYWNCGxm0
         1neQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798844383; x=1799449183;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+xvlBivyIpoc6dgsXGyxuJVPyQIK9qtNj44/HI3iow=;
        b=XLMp6/uQAlmHUv4PsVNlxmI8YDrVxv17ZOAhElq6ao1RQxZCskQMDcmWXRWmwoYmdX
         pSO8eCNsnTR19lYMhm7qU48hhEnne8OknSJwb8kIZTCn5BDjpuG+xiZHg1+reDyqFU8L
         qpe2Oa95WlzkTB1/J1SetXPdKC27kXwzEcT2VW4PetAJ2N19eG99wItCR8NKRI1WP6IP
         PPvaTwBmvkSRkoxVIgjXe8F00dKzQkVcZ7+B2Uc7XDH22RmJKAKkBo/fyX1Yf4SohRyt
         +rem+P4MeOY2jNEbHPDDmjEURBShNK9TSMB9HdjD9Aan0b9f6mMsRxvIQPIF7Ddn3vBX
         tOfg==
X-Forwarded-Encrypted: i=1; AL+hErHDddhDrFkUf8OB9d3eFpXSbHr8s98OKyQNI9o76wHT14Vbysvc36P9bUUsqZThw0WnJlAomSY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRo1AeDrSzzNEqEdgFEhtNlpLmRjT9nbqBWHo+kUNJeouDe66M
	lW2Jl/YEqNNWcZQcYV3HeJq681QFp0I21HriJjNYmGAYwuacMaT1xLRz
X-Gm-Gg: AZFdTZe9IVBqVKp3IDqjvJXgGT/T3TVc83ANwh6Z4zd8nN/WlDh4su6hfSTLNS9+NsK
	CuHtZmT+ysXEvUvYpEoahQtl8pMbk7UmOyA8C4+zDghOhptmSPNGbsTobu2NUASDCe+7kWS4vaZ
	J9/EBiVjJugrUV5Gbm4Wdl0Mmtm6CT4raCDF9JUJdkRtxFyjVyxfjMxeE15dMs4gF07hVvp+AG4
	+SgaoipnqLxdYh21Cpmnt3enFGAquW6cWcCFoXdwrOnqVn33btcy6f18x2rkufmWYx9gtg9lYi7
	tIMZqZ39wGpaVql+CB0V5NkWRCjFHGbOa5HHiK2XTZkgVdqHoPNwrjjzuhwX5bGPP4C4R1MuUkg
	3lyjwD7jAtv12FnNruDlviRmp0XOIZv28PtAPnmg2U8lzKAqJYtTt76LBS+vCK6cBa0WYIQ9mTQ
	43OEQVjsANL9Ttl5zhEeIOwhH7/mmPQPMl4+uH1PkRkSJMGSrfXntkV8WD9pTYCs82I+8sK8Cj+
	ZO5dBzI39qgW7F9LvpoluG1idxWkhnGbJsmE4TArsC1cZ9fRwk41qNYet2C+e5DlXLOO1ZjmzdG
	zdTf4kkZ0+fqpqSBVAmkhMpEubCAPszSNMrlZvwz2ob3/Wp51tpJDDEtvCH0DIK+Ag==
X-Received: by 2002:a17:90b:4a12:b0:3b9:7cd0:2eac with SMTP id 98e67ed59e1d1-3bbbb0e89bbmr23951389a91.9.1798844383242;
        Fri, 01 Jan 2027 14:59:43 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm65150905a91.1.2027.01.01.14.59.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:59:42 -0800 (PST)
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
	Stephen Hemminger <stephen@networkplumber.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	toke@toke.dk,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2 3/4] net/sched: netem: leave an unconfirmed conntrack entry to one duplicate
Date: Sat,  2 Jan 2027 07:59:21 +0900
Message-ID: <20270101225922.1546-4-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20270101225922.1546-1-sbfmt06@gmail.com>
References: <20270101225922.1546-1-sbfmt06@gmail.com>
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

If netem duplicates a packet, both copies have the same conntrack entry.
netfilter treats an unconfirmed entry as owned by a single packet:
nf_ct_ext_add() moves ct->ext with krealloc() and takes no lock.

lo and VRF devices put a sent packet back into the receive path with its
entry. If the copies leave the qdisc on different CPUs, they are also
received there. The old area can then be freed twice, or one CPU overwrites
what the other has set up. Here the helper pointer is bad:

  BUG: unable to handle page fault for address: ffe21c0481ee7614
  RIP: 0010:nf_confirm (net/netfilter/nf_conntrack_proto.c:187)
  Call Trace:
   nf_hook_slow (include/linux/netfilter.h:165 net/netfilter/core.c:633)
   ip_local_deliver (include/linux/netfilter.h:280 include/linux/netfilter.h:323 net/ipv4/ip_input.c:268)
   ip_rcv_finish (include/net/dst.h:481 net/ipv4/ip_input.c:503)
   ip_rcv (include/linux/netfilter.h:325 include/linux/netfilter.h:319 net/ipv4/ip_input.c:623)
   __netif_receive_skb_one_core (net/core/dev.c:6504)
   process_backlog (net/core/dev.c:6617 net/core/dev.c:6968)

The entry is unconfirmed for a packet to a local address in a VRF, for the
TCP reset or ICMP error that answers a packet which was rejected in the
OUTPUT hook, and if tc act_ct attached it on egress.

An unprivileged user can do this in a user and network namespace.

Leave an unconfirmed entry to the copy that is queued first, and drop it
from the other one, which is looked up again when it is received. Do this
in netem, because once the copies are sent, nothing tells which one is the
first. If both lost the entry, the first one would also lose the address
translation that was set up in the OUTPUT hook, and the answer to a
rejected packet would no longer be related to it.

Fixes: ecfab2c9fe55 ("[NETFILTER]: nf_conntrack: introduce extension infrastructure")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v2:
 - Drop the entry from one of the copies in netem. v1 ("loopback: drop
   unconfirmed conntrack entries") dropped it from all packets in
   loopback_xmit(), which had two problems (Sashiko):
   - VRF devices were not covered
   - The answer to a rejected local packet lost its entry. A firewall that
     drops invalid packets then dropped it, and connect() hung instead of
     failing
 - The segments of GSO packets are now a patch of their own
 - The Fixes tag was too narrow, act_ct is not needed for the bug (Sashiko)
 - Decode the stack trace, which is a new one from a VRF device, and move
   the note about the AI assistant below the ---
v1: https://lore.kernel.org/netdev/20261229072014.143-4-sbfmt06@gmail.com/

If NAT in the OUTPUT hook changed the destination of the packet to a local
address in a VRF, the other copy loses the translation together with the
entry. A TCP connection still works when netem duplicates all packets.

The Fixes tag is from reading the code.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, with KASAN, on
net main and 6.18.71.

 net/sched/sch_netem.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/net/sched/sch_netem.c b/net/sched/sch_netem.c
index 1dc2924890e..41f96030b41 100644
--- a/net/sched/sch_netem.c
+++ b/net/sched/sch_netem.c
@@ -26,6 +26,7 @@
 #include <net/netlink.h>
 #include <net/pkt_sched.h>
 #include <net/inet_ecn.h>
+#include <net/netfilter/nf_conntrack.h>
 
 /*	Network Emulation Queuing algorithm.
 	====================================
@@ -429,6 +430,18 @@ static void tfifo_enqueue(struct sk_buff *nskb, struct Qdisc *sch)
 	qdisc_qlen_inc(sch);
 }
 
+/* Netfilter changes a conntrack entry without a lock until it is confirmed, so
+ * only one packet can have it.
+ */
+static void netem_drop_unconfirmed_ct(struct sk_buff *skb)
+{
+	enum ip_conntrack_info ctinfo;
+	struct nf_conn *ct = nf_ct_get(skb, &ctinfo);
+
+	if (ct && !nf_ct_is_confirmed(ct))
+		nf_reset_ct(skb);
+}
+
 /* netem can't properly corrupt a megapacket (like we get from GSO), so instead
  * when we statistically choose to corrupt one, we instead segment it, returning
  * the first packet to be corrupted, and re-enqueue the remaining frames
@@ -509,6 +522,10 @@ static int netem_enqueue(struct sk_buff *skb, struct Qdisc *sch,
 			WRITE_ONCE(q->allocation_errors, q->allocation_errors + 1);
 	}
 
+	/* skb2 is queued first, so leave an unconfirmed entry to it */
+	if (skb2)
+		netem_drop_unconfirmed_ct(skb);
+
 	/*
 	 * Randomized packet corruption.
 	 * Make copy if needed since we are modifying
-- 
2.43.0

