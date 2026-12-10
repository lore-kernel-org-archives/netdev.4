Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912375;
	b=quweGkORRiLtOJ7LZwhbx3mORMYCM2r8B1oR8t7ZS3YXRPzofq4LsaB8qJwhB4Hvxw5Z
	 oISYF0rCYBHdBY4Jf40cLTUqdpILz7KKDeJNo3VXbL+JYK+WMjZriGVqkGfjEuXBKbBjy
	 aw06ZB6sLlzNLM7+6RxXCSZGqCRoUmYkCuYp8IpJ450vvle9NBH5nXTLNzjqpHAFnh4RR
	 ztCN18bejX3hwEOedwzbYitXCXewh5u2hiETdrMWoOlIxvcP7TSk6ICkuGuTpGeox8VPm
	 NB7jhSxG5PCSyGLwWkCHozzp04mmprtIrepV/960uE4zb5a+EFoX7VJ4VVBy3DZEIxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=42ujWoYdRDFModTmuRAbaPVzCdy2qet3BfsYdZQ7i/8=;
	b=0bE0dUTkIrfl3LF8SYm74PQVdo9SKoHehgHpT6OzdweZMwCvbhaOWPb2jXTmUY7h0kZe
	 PvZTDoU44OyoYeRoUWrMZHils2Ak2vsP0DrALVV/QDIZLkj0av31A99k47wY3pBdhm9jE
	 8BaG7r++uq1UrsY5l5dMXQA3Px3UmGYZNnj4kDFWhXWIgzPC+dILji3yACu3HTavEi65K
	 7KkuVvjfmqPCsaMNK1G3TvIcdIkL/gnCcnBvaaSbDs4UD50FEhzwWRs72XINrczcmRbZA
	 MrdstlpBSKzbJKF2Y68Lj/iKpGMJ6fNxmx5znM2m38glq7PDBbVoTOSPHxdY+HVbkSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C41oq1kp;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B8EE606A327
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B8EE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C41oq1kp
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so631073a12.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912375; x=1797517175; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type
         :references:in-reply-to:message-id:subject:date:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=42ujWoYdRDFModTmuRAbaPVzCdy2qet3BfsYdZQ7i/8=;
        b=C41oq1kpISoqjmNBAD6zfztPjml9GesV1j/ZV+TyXcZ2h8rzBvMQe1bABz/qaRYjE0
         /uW528hkNuebxXCrCkVfLB4gcC99izKbKM2nZm2SYsDFKDa4gNLwlHGCwH35oypSnBUB
         oAbNy0RAR1t0XuSUUqDyjH4I4gv25krFQgWw19J53tGS1G7pPkHQ5SpSvUC1T9FWAj/C
         Pdn98VTt5toUjhOSXf9Ejz6sY25m3V8STpdG2iBtMkaH7wcRmZ6RT52UYB4aZsF68hRs
         gIQnEoA9cswfzSzp8MjD7ki9rRhJz8TAR8ZK38M4PsQsFIIdFhrmeg8aWs598uUOGRUT
         a65g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912375; x=1797517175;
        h=cc:to:mime-version:content-transfer-encoding:content-type
         :references:in-reply-to:message-id:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=42ujWoYdRDFModTmuRAbaPVzCdy2qet3BfsYdZQ7i/8=;
        b=feRP5G8TGZUfPag74XipGaFejwQ12e6vgL292l/8Uh3OnjAoennNLYDYgLPv21Oqjy
         cxmYPabNFYcJs/9JRIbOUtV4TC8BinCP1ZhZiVWdUr3kTzvIucA6KPkNTpSng0HLyyK2
         iTglkNGWO5rUHmv8xi9ktMpPgjxA08UXBkt6Y7l2q1fHo7/z0hzUNjtMPM+D1lOEyplT
         ywsKxZ/re1gJ+vxd27ndl5hR3DyADkrlx1dWFv0RmtI97PPz2Hsry/U2E3yKLar+vWw0
         MLvf9+3T3lO/+OynR6YXXgoXOX8n/MbYX+DLTHHijuNiDn52iL4wDo70Rdqrvu2rJrIg
         8mbg==
X-Forwarded-Encrypted: i=1; AL+hErGiJ561pHZuapIKh9AJCu1vEuSnbr8pp3khbVsZyupV0Z0JsrHEM0TY1DZv4GQmYovCsjE0dJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYnhVmd1tMOUyNcCA4pqs301BXqJmPZQR3rvNGzzcr2AOm5fzW
	9kVhANYV7jtWH3q3r8yHv+f/NZVzZetWrXUo7yMngVaXQ3hoDqlNcyq5
X-Gm-Gg: AZFdTZdor8cun1HXcqDsnsamv22cAw1jZR4jbRd2k/xobeQ+8RYRatTiTsiL31ku8O+
	3MQ3TzfaZmAj2/edV+lrBO4QnuslKCMeZ9mQvfUtGo6A1w7t4AqLzM11+xZ2JcoZOWOpY3uoVJx
	7BkYdH1nhkT7IMSnUkcDw2UczdZT0bUWaGJoq4gjENkuRYB7rLV3wknMZbQkgALfiMSb5AY+oNd
	e8G8X9o3zpiyCsJhsETzgZDzAEuFStpFl9uclji0ww18299ajs1HLgwb28UjlvrH2dCjYMYn7xe
	LPRW7B2CCDzsysk4ByWOviimVLK3be8yhzsMubE6GIG35KsByfA1NS0FMzQZvQJTW3pcwDHSQo3
	G6VyC9A0lVqrWaUd6eMQlJ9eEFfKnB8dJ8efPMdwHxyLSjXAhriQJhFGU1j8HbNMb4vkdpKYxOU
	B5gfIbj43l/HOfUG1HJg/vs5MtQcQTBJ64DgV41qAYgN4mIU8ReEbL6HuIdy6ydQ6eZXOHrQ+Iu
	L3CvDsRBUl+fXl6qLk+nrI2bHU93hmfd+BfunhPUYzkK2gRw7EpomipewDi8L9CdQff2tiqiuvd
	u6g5eIpzb379637tWes4m/uErxnrq0ql4gXWvKx0zN+3
X-Received: by 2002:a17:90b:4c0f:b0:3ac:9176:e836 with SMTP id 98e67ed59e1d1-3b86f308c22mr6848321a91.21.1796912374662;
        Thu, 10 Dec 2026 06:19:34 -0800 (PST)
Received: from [172.21.0.2] (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174719609sm3629811a12.16.2026.12.10.06.19.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:19:34 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
Date: Thu, 10 Dec 2026 23:00:53 +0900
Subject: Re: [PATCH net] ip_tunnel: clear inner_protocol on decapsulation
Message-ID: <179691125356.2317279.2129787103248758828@gmail.com>
In-Reply-To: <179680550482.3148.3977482052125443948@kernel.org>
References: <179643988093.2222342.18243841781566981638@gmail.com>
 <179680550482.3148.3977482052125443948@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: netdev-bot+sashiko@kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Ilya Maximets <i.maximets@ovn.org>,
 Jiri Benc <jbenc@redhat.com>, Edward Cree <ecree@solarflare.com>,
 Edward Cree <ecree.xilinx@gmail.com>,
 Julius Bairaktaris <julius@bairaktaris.de>, netdev@vger.kernel.org

On Wed, 09 Dec 2026 08:38:24 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> Does this break the Geneve GRO-hint path? geneve_udp_encap_recv() calls
> iptunnel_pull_header(), which ends in iptunnel_pull_offloads(), and
> then immediately calls geneve_post_decap_hint().

Yes. geneve_post_decap_hint() turns tunnel GSO back on but relies on the
inner_protocol set at GRO completion (or by the nested sender), and this
patch zeroes it right before. A forwarded nested-tunnel GSO packet that
needs software GSO would then be dropped, so v1 regresses GRO-hint users.

> [Severity: High]
> Is this enough to close the bug? The commit message says this "also
> covers the other tunnel decapsulation paths which share the helper".
> However, several decap paths don't call iptunnel_pull_offloads(). They
> only clear skb->encapsulation by hand.

Right. ipv6_srh_rcv(), ipv6_rpl_srh_rcv(), the BPF End.DT6 action and
the bpf_skb_adjust_room() decap all leave inner_protocol behind, and so
does xfrm. Clearing it at every decap site does not scale; the next
decap path would bring the bug back.

> [Severity: High]
> This isn't a bug introduced by this patch, but ovs_fragment() in
> net/openvswitch/actions.c doesn't reject a negative network offset:

Pre-existing, and already proposed by Lin Jiapeng:
https://lore.kernel.org/all/20261126083218.55429-1-ljp1205831794@gmail.com/
Jiri asked for the source to be fixed instead, which Lin's v2 does in
skb_mpls_pop():
https://lore.kernel.org/all/20261204070712.82311-1-ljp1205831794@gmail.com/
Ilya made the same point on my MPLS patch:
https://lore.kernel.org/all/8842a086-aa7f-4d2a-936b-59dc35724d5c@ovn.org/
So no check in ovs_fragment() from me.

Given the above, I'd drop this patch and fix it where the MPLS inner
record is written instead:

--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6800,7 +6800,7 @@ int skb_mpls_push(struct sk_buff *skb, __be32 mpls_lse, __be16 mpls_proto,
-	if (!skb->inner_protocol) {
+	if (!skb->inner_protocol || !eth_p_mpls(skb->protocol)) {
 		skb_set_inner_network_header(skb, skb_network_offset(skb));
 		skb_set_inner_protocol(skb, skb->protocol);
 	}

Since cbe7e76d94f5 ("openvswitch: Fix GSO with multiple MPLS label."),
inner_protocol != 0 has served as a proxy for "a label is already
pushed", so that a second push keeps the first push's record. Every
stale source so far (mpls_forward(), nested IPIP, and the SRv6, RPL,
BPF and xfrm decap paths above) reaches skb_mpls_push() with a non-MPLS
skb->protocol and a leftover inner_protocol, and each one breaks that
proxy. skb_mpls_push() already refuses encapsulated skbs, so with a
non-MPLS protocol there is no label stack whose record could be worth
keeping. A received MPLS packet with inner_protocol == 0 behaves as
today, and the excess POP_MPLS case, where skb->protocol stays MPLS, is
what Lin's v2 handles. With only this line on net, the nested IPIP
reproducer no longer triggers.

Ilya, Jiri: you both preferred fixing the code that leaves the bad
offset behind over guarding where it is used. Is this acceptable to
you? I see it as the producer of the MPLS inner record deciding whether
a record already exists, rather than a check at a point of use: it
writes the right offset regardless of what an earlier layer left, and
outside skb->encapsulation only MPLS reads these fields. If you would
rather keep the fixes at each decap site, I'll do that instead.

pw-bot: cr
