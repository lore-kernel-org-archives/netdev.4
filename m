Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509116;
	b=Kv2qqjQDRPvdAPEd7WAPZOLuBhowk/vVzFzQ8JZEb8/tsIF5KYyjLQcrRXpVsavFlp4n
	 n4BiA8m5qyby0x+fxXFMROXMnQvyAPcFgBZX+8sMNoHZDMafBnqoF6kEceB5q4yPkOBjj
	 2nsX6jz5haCZ0hW4iAI/izSTSWeYEGtjadWugrX0n+fO4sAAQR2yqU1IJRO7tz7Tnowi6
	 K4yMpAikjiNZezoTUbIe6in6u/raUJhLBhWwCdhGzXz4NzYsB83vqUfJjaX+ucnhRZQb1
	 4nLSviB1khSNfG687YcgkwtZ06S+Hp0IUncWwrMBJoqwOlPQ7YssrXkN8mYE5QpgrHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uymdeipPdqXuKn7vekl3G10LpUIRkwtAmrJcWW44rho=;
	b=KOlfPIibXAUE5oUyR+dJHnQcFRwScspnxj005MOvjaaK19xOlXu66EnG1I14J1DowbCU
	 ro5Zp6C3RgMGZX0iwiQbBVZNFRjDTBYokig9DpzoFwzoEuQ/tWzgwtvqHA5tHUGzeMc7Q
	 IIafC6hrvvLkPN0BFqzuZ+BeHpt2DEN3SpnAHeEAnCzBaO1SA5qgT5ZfH8rmcr/+lsn8n
	 RWAtVT5AcTP/sbOT/lTv6z9SOOB6+8vCBPRoj7bv/aczHFAqSs6P8gAB6uA5mr5UTdiNh
	 RQ7FbO4mohMHYIvEHJIhk72NnKtvqxbEO0+q/2dX1BY4v+FbKz6VixGvmLUMDeXR64Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ho4pgZWg;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A9D606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 01:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54A9D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ho4pgZWg
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bca87acdd7so484032a91.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 17:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509116; x=1799113916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uymdeipPdqXuKn7vekl3G10LpUIRkwtAmrJcWW44rho=;
        b=Ho4pgZWgReKlSIUjwt3niWbo416cmq1+CpL7Nt4J813mXlXB8fFHzXlVA3W+DkcfsE
         ZIIfYlLB5WFqsgmK96gsCXqU1v7p6j5SUOBBW6UyXq8T2yFVjSup+9A0sHhejfEpdm2D
         bV0MQLaBXsQiL76HdYsmUxKRXStXzDXOehMYQ0Vds56+Nb3arYDvpSXpsKRYmdeNvfjj
         ZW3TzkhCIr+ODTw9UjDZ+7dsfKm+I+kfmIFRdztG5WXVD/IYD9BvIXLJ2GQJOobmfppc
         r+BBCUDH2FFn0aIyQqAigxAOwwtgGmNkLZJ09R2u67nDxzpyJpYKetXhe0TsFIq6V43G
         S/sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509116; x=1799113916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uymdeipPdqXuKn7vekl3G10LpUIRkwtAmrJcWW44rho=;
        b=EfIUT8e99xttPFj0xBNUBLI2Z/+3m1H74cs9uZem8Hl7t8MC8MhnOX909uhjRs035E
         /pk+HjZOyCVH0i8zeCxYGB4LoAVpsMS8YM8jmYkFOjklz+SO/HKq5CnmYjWJo16RSnCD
         +/zOQMXtcetcgc++5nIUHveKcCBgz9ucfjF0aarUketFST/2WYQE+xwgeyM4Dzgq0rsm
         pKBYn3VqBubSiCNlj5RL23BUiwjEF1tUQlbnwVrOqjMY419jaO+VqV1oXGTLC+YA+pbM
         tDwCsjKIQKnIzfLRE3BPf+cBsvvWj8iy4Bkw1xRqEjnyUSttXH9UB1vCRFlMryJJR6XM
         S2SQ==
X-Forwarded-Encrypted: i=1; AL+hErG31KrlfOpe0bbOf3EtYcI2dSq+Ncvf4z5HBjEHzEqtDKBo/OAwQT2pILoYRQCHCN8YSkFjlgw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2gWb1ogSN1fxfGY3nSCIgqkX6SUrFEn+FN9p4fDN54ZJrkGHx
	FXs0HUZ8/D/OhlxVq/cPq4IdSYAKqUaxN8JMFf71UowJwIkFjrMjv5OE
X-Gm-Gg: AZFdTZdtidvYB3P2U47dNhYjFUI1Xz3sBO8G9PMoPJrPgjmaGHkp3KxoJny6muGMT69
	nomDQxmzXJQDAhvKr1NjP+XJ+Y+jd+7AKv3EnbAv86uAQEoYnddxtZppqglPQe1xyPATz58Ly71
	y35GZZbOekgB7Hewz2qtjHszubWZ6M6OU8ByIC8ShIof4WrDefpy16IsrORp4gxA+rM20/o1ISi
	QbncyNUEgHIdy3yfGIb3TrgA1koLyhalQFLu9o2fRhPb957+J/5K5RRzoJNi7cyHT5tY6GVPPXk
	7nf1V+BJ/NouMAXKelc0wNbwT0CHAtVe/1zhWMTRXAY5PSJPOYDfjm8wB+rmQIwppVdDQVDqKCR
	teN6Pj/bEw+bITUwqWxUWQat6L0NxGLjVV0U4bQj/LvRo0B3sZcOr87OcPd7lh48zspeZeEeBqu
	QDNylPok+/i4aylASQFCvS2a+TSOusAIMfCr+EU36UfWonJjf6N5UWPMI4XG0orIcUmqF09+/wy
	XDxJLoyJOXw2XXAAFZHkyls2b9X27McrV7IHJwwf7z7XKjNHaCZ1txp+kXVBIUcj4mnHoPUFMtI
	3ro3q+SN12PZCt9p54lYWKYqwwGrqRWeKeydSBOHWfTPJfVe2fcqgszijjg0odu+
X-Received: by 2002:a17:90b:28c6:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3bbbb6be043mr10661531a91.29.1798509115553;
        Mon, 28 Dec 2026 17:51:55 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4ed87bsm30327164a91.2.2026.12.28.17.51.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:51:55 -0800 (PST)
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
	Magnus Karlsson <magnus.karlsson@intel.com>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net 1/2] inet: frags: fix use-after-free of sockets in reassembly
Date: Tue, 29 Dec 2026 10:51:44 +0900
Message-ID: <20261229015145.221-2-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261229015145.221-1-sbfmt06@gmail.com>
References: <20261229015145.221-1-sbfmt06@gmail.com>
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

Since commit 18685451fc4e ("inet: inet_defrag: prevent sk release while
still in use") the fragment that completes a packet keeps its socket. This
only handles the destructors that is_skb_wmem() knows. When act_ct,
openvswitch or netfilter reassemble a packet that comes from another
device, there can be others:

- xsk_destruct_skb(), from AF_XDP copy mode through veth. If the first
  fragment arrives last, it becomes the head and keeps its socket. The
  destructor uncharges head->truesize, which now includes the other
  fragments, but these were not charged. The socket is freed too early:

  BUG: KASAN: slab-use-after-free in xsk_destruct_skb+0x71f/0x970
  Read of size 8 at addr ff11000008ad6568 by task ip/68
   xsk_destruct_skb+0x71f/0x970
   skb_release_head_state+0x72/0x2a0
   sk_skb_reason_drop+0xcc/0x430
   __rtnl_unlock+0x8a/0xe0

- sock_efree(), from netem, see skb_orphan_partial(). If another fragment
  arrives last, skb_morph() drops the reference to the socket, but a vrf
  has already passed the socket to the output functions:

  BUG: KASAN: slab-use-after-free in __ip_finish_output.part.0+0x505/0x5c0
  Read of size 1 at addr ff110000082ea012 by task swapper/0/0
   __ip_finish_output.part.0+0x505/0x5c0
   ip_output+0x2a8/0x620
   vrf_xmit+0xdcb/0x1690

An unprivileged user can do both in a user and network namespace. The
first also reaches the host from a container that only has CAP_NET_RAW,
if the host sends the packets of the container through the ct action of
openvswitch.

Charge skbs with sock_efree() to their socket again, so that they are
handled like the others. Orphan the rest, as ip_defrag() did before the
commit above. xsk_destruct_skb() can't move to another head because it
needs the shared info of its skb. AF_XDP sockets are freed after an RCU
grace period, so callers that still use the socket are safe.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71.

Fixes: 18685451fc4e ("inet: inet_defrag: prevent sk release while still in use")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 net/ipv4/inet_fragment.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
index f809ba8b5f7..afe71b940ea 100644
--- a/net/ipv4/inet_fragment.c
+++ b/net/ipv4/inet_fragment.c
@@ -571,6 +571,16 @@ void *inet_frag_reasm_prepare(struct inet_frag_queue *q, struct sk_buff *skb,
 	struct sock *sk = skb->sk;
 	int delta;
 
+	if (sk && skb->destructor == sock_efree) {
+		/* skb_orphan_partial() left a reference without a charge.
+		 * Charge skb again, so that the code below keeps sk alive and
+		 * ip_do_fragment() can use sock_wfree() for the fragments.
+		 */
+		refcount_add(skb->truesize, &sk->sk_wmem_alloc);
+		skb->destructor = sock_wfree;
+		sock_put(sk);
+	}
+
 	if (sk && is_skb_wmem(skb)) {
 		/* skb->truesize is already charged to sk, and is part of
 		 * q->truesize. inet_frag_reasm_finish() settles the charge.
@@ -584,6 +594,11 @@ void *inet_frag_reasm_prepare(struct inet_frag_queue *q, struct sk_buff *skb,
 		 */
 		orig_truesize = skb->truesize;
 		destructor = skb->destructor;
+	} else {
+		/* xsk_destruct_skb() uncharges skb->truesize too, but it also
+		 * needs the shared info of skb, so it has to run now.
+		 */
+		skb_orphan(skb);
 	}
 
 	if (head != skb) {
-- 
2.43.0

