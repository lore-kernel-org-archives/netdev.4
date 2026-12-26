Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798264234;
	b=cVXYg/k24FKBPT+mObfGkIJE4Yige2PpthMs5ZY8DbzaayVyI9feD7z70CRubKzQGY9w
	 m0ui4kdxcZGFw8g5KatJKlz3TwRF8+SiMEA+ChUkyigdD0SESgaxqhBRRf14gyuDhH/Gw
	 wRTgPjqE/OdfrRWU208z7v/wSTaa2UeltHQ357qhHp1aPY52I1WKs4GjaQRezvR7ehSK8
	 yK653Kwi/MbCnn0HsxBN/Zh5kZec1I1shHxBZ0+PptSva8+MLEibRSszfD46teEafE1lO
	 wlSei66AP5Y43Xwx+dJqn7NK9hDi+NiNLMon8Aitiq5KLT1wqlL/zu4NbBtCmmgGTcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798264234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KFPgO5G8yEq0HW4FgRPeUjy4ZevjTSztbkKrL/Ja27c=;
	b=CshsYoI/RKcu0Kp+por1gan7JCBm2jkIVx2Oh3PKA9HZD5roJYz9AVpPhmDibe6xGUlS
	 z+8wh4hvgLs7QHBda1yCTQ9hlHds6qSNLnFIXCrNiOduSTsySqL9cLAsN28BTzc71dQGL
	 macxUlhin77jCuQNXRZ0HtUmZYzLy/xmh5tKoJUmMbjSvFPk032ykcR0AFa27Bde3E8JG
	 CzT1312WEUzP1dJinZ+Tp3BVizmbQfrk9ckRo6lIi9IioRnkjNB1e3o/HEWf8yZO7nens
	 If3m8Ke38Y+RsU6XK6F3o+HeoHdGqBUBgjst2RXYqen5xvetVuxnek2Ujqq7EAEL5hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bzh4flO2;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F9C606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 05:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70F9C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bzh4flO2
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ac3ce644dso552973eec.3
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 21:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798264233; x=1798869033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KFPgO5G8yEq0HW4FgRPeUjy4ZevjTSztbkKrL/Ja27c=;
        b=Bzh4flO2eIPhrXr1AH5hsAtNQpok2s16FxRrmf4OrMGNmjSl2Xz0s4W7/pMc7ehIv6
         j5tSFIxKCj/lZSpfhiY0BfXqmpE18fRNe+QdkSG7Q7Z+sZzEmkwGhsWS9Ns1gAgClgv4
         fwHT0ymngK/F+mCsYsN/qBky/K3tGkzt/8cpKOWIFbFyRaioPHOsUNtmEtTPxzEcduXz
         /jHN4C9taGcZtK2WBhANi//1OYr0InvfesqJ4GGLf4oq07Fsu8oby2ACilidQ1tymx/u
         JojbDBiByQjGiX3H9uVXfd4s0zJqs/kQ84XoCgj3MPuqMorxjKjihhhTfxznJRnHSm3l
         3/dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798264233; x=1798869033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KFPgO5G8yEq0HW4FgRPeUjy4ZevjTSztbkKrL/Ja27c=;
        b=CNVF+x6YxR4yvtBK4pRsS3Nodm7Z/G03kq+RZr2DOBqOHxkx1lKNnycpu73337Oh5l
         iQcy3MXWhZVnkbu5Lrs4Ct/R97uejbrNZm711yrH9Mqj06R0hSMg102q2sB1pGXwHj45
         /SIUMnBKC5cMQKgPn7BgVcz7lH3K5nf38Ehiu2Cklog+1TC0uGz93XQ4yYRIMmvbUqHQ
         MFlaHmaRirDWuwiakePNA80SkYdXIgzrm/2x1HeGm7g8uhwuY92imnOQxyutC1gXBfP8
         32k6HtwmYQgSvnAETDcbdbr3AppGmR3i5hCxw/GslEne/YSO7KQM31F8jHm/cAmIgbCO
         goXA==
X-Gm-Message-State: AB4q+uGQnbK5NzF8+qshG1KxhIKtT3ifncVedlfuBX8SiyZ8R6iVr62O
	4fKs5qRAGsGn3qxBk3m8egCgJR8uJ0GOOpzgKGf7mF4hNCu5OcFLWPkL
X-Gm-Gg: AZFdTZfmHhGYAt2s+5aBS/dARs5sNIRie/4sl3s6kDbpnloA5TnBsVvQBSED1QbwV4y
	DoJq10s77PRKOdDr9sLnJZcPZBw9bSEK9NgkL8aZJzuyoZRNBmP485yi+xWXpLkSsHXkdEzXRd2
	FRAwferWDIBZb3ZAzDV/UM5WR4XabPjWZcHUYii+brrpvuDTrvX15aR1YB5VWdFJzbw00oh5/p4
	U9dQPCidUO1UhSnyKtb5PDyuZRs5KFZMNEXvk3O6iHtjGtAhDpe5tMNRYdz4ssJFgWO+3s3IU7t
	QCkx1QtrgKlFwBQoxF/QysluNKXnmuoJDLKY5+R0U58yPPuxZGQ+5Rci7WlYOMUnnvXPjB87TkG
	UClzu1brJhcJ4nAzx41Nw9KzVU2tPVHYYWmsssV3kdZJPf7/PPm/suF176mrPlAFM+b6oAh8Cte
	oLBfiXJW5+HfdrWp4V47oR7ytKjnpVzDgja4M8Di+9X1RCGa1Xf8EkY5+Db7fw6bOgrX3MTBat9
	kpL308Ndwe3tS9XoUJ+pH9pOq0Eg0aRRkVBqx1okhDuOxGiFWIDM2zX6Bhbwh5pE5YQgcUHx3a4
	gV+t1WTtTO13STvWNtBzAz3s1WzjFaKmOtJQtYBXUxvrpzS1NjHs7s1W7mJ4sol3Vxgejp1DAs0
	6i7BKNVJ6E+t82GFhubrg87pEGKS7EmCOr+C4mMFRtI5iIzJCFc4YM7/n
X-Received: by 2002:a05:7301:6495:b0:35f:ea17:d171 with SMTP id 5a478bee46e88-38b18236349mr17175586eec.2.1798264233418;
        Fri, 25 Dec 2026 21:50:33 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm28076904eec.8.2026.12.25.21.50.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:50:32 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	Ilya Maximets <i.maximets@ovn.org>
Cc: netdev@vger.kernel.org,
	dev@openvswitch.org,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Paul Blakey <paulb@nvidia.com>,
	Yossi Kuperman <yossiku@nvidia.com>,
	Zero Day Initiative <zdi-disclosures@trendmicro.com>,
	Aaron Conole <aconole@redhat.com>,
	Eelco Chaudron <echaudro@redhat.com>
Subject: [PATCH net v4 1/3] inet: frags: keep the tc and nf egress state of the completing skb
Date: Sat, 26 Dec 2026 14:50:09 +0900
Message-ID: <20261226055012.2343-2-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261226055012.2343-1-z2ad0nam@gmail.com>
References: <20261226055012.2343-1-z2ad0nam@gmail.com>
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

When a fragment that is not the first one completes a datagram,
inet_frag_reasm_prepare() morphs it into the head of the queue. With
that, skb_morph() copies tc_at_ingress, tc_skip_classify, nf_skip_egress
and tc_depth from the first fragment. These fields tell where a packet
is in the tc and netfilter hooks, and the first fragment may have been
queued on another hook: act_ct, the openvswitch conntrack action and
the netfilter defrag hook in PRE_ROUTING (outside a bridge) use the same
defrag user for a zone, so they can share a queue.

If act_ct queued the first fragment at tc ingress and act_ct on the
clsact egress hook completes the datagram, the skb leaves
sch_handle_egress() with tc_at_ingress set, although __dev_queue_xmit()
cleared it before running the hook. A mirred redirect in a filter of the
device's root qdisc then takes the ingress path: it does not clone the
skb, passes it to the target device and returns TC_ACT_CONSUMED. The
qdisc classify functions do not handle that verdict, so the qdisc
enqueues an skb that has already been transmitted and freed.

If act_ct queued the first fragment at tc ingress and the netfilter
defrag hook completes the datagram, the skb is forwarded with
nf_skip_egress set and skips the netfilter egress hook of the output
device. The flag is also wrong when one fragment went through act_ct on
clsact egress and the other through act_ct in a qdisc qevent block (e.g.
RED early_drop): act_skbedit queue_mapping then sets the per-CPU
skip_txqueue flag from the qdisc, or does not set it on clsact egress.

A stale tc_depth makes netem duplicate a packet that mirred has already
sent to ingress, or not duplicate one that it should, and mirred uses it
to stop redirect loops. tc_skip_classify, which IFB sets on the packets
it sends back so that they skip tc classification once, belongs to the
completing skb as well.

Take these fields from the completing skb after skb_morph(), for all
users of the reassembly code. Fragments that stay on the frag_list keep
the values they were queued with.

This was found with the help of an AI coding assistant. I reproduced the
use-after-free on unmodified x86_64 kernels in QEMU with KASAN, with a
reproducer that I can share privately. With the series applied it shows
no KASAN report, and mirred redirects a clone of the reassembled packet,
as it does for any packet on the egress hook. I also tested the
netfilter, qevent and netem cases above, the netfilter one with IPv4 and
IPv6: they go wrong without the series and behave as expected with it.

Fixes: b57dc7c13ea9 ("net/sched: Introduce action ct")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
 net/ipv4/inet_fragment.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
index f809ba8b5f..4f10e26db9 100644
--- a/net/ipv4/inet_fragment.c
+++ b/net/ipv4/inet_fragment.c
@@ -606,6 +606,18 @@ void *inet_frag_reasm_prepare(struct inet_frag_queue *q, struct sk_buff *skb,
 			skb->destructor = NULL;
 		}
 		skb_morph(skb, head);
+		/* Where the packet is in the tc and netfilter hooks is a
+		 * property of the skb that completes the datagram, which fp is
+		 * a clone of, not of the first fragment.
+		 */
+#ifdef CONFIG_NET_XGRESS
+		skb->tc_at_ingress = fp->tc_at_ingress;
+		skb->tc_skip_classify = fp->tc_skip_classify;
+#endif
+#ifdef CONFIG_NET_EGRESS
+		skb->nf_skip_egress = fp->nf_skip_egress;
+#endif
+		skb->tc_depth = fp->tc_depth;
 		rb_replace_node(&head->rbnode, &skb->rbnode,
 				&q->rb_fragments);
 		consume_skb(head);
-- 
2.47.3

