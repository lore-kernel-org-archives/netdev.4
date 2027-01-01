Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844379;
	b=gPJT+bax8mQrJui2fJ1VO7WVVgmFvOzBu5ByM2hXpkFpq8GmtArakwPy9VpvljFwwhVc
	 nvP8Av20uF5q2hAQF67gbyYh/n9utiermCHb4Ig6wP1zO+YxGVF+n02iGOHK2lrzpfJ+K
	 cee1qc/MF6IW1dP0GlCx+WQhUo792cpynBZPzFgM4KPQbVaMSQrg3Vq+GseqodcO/+SxW
	 v0vT7UBnOgi3s96m01tP5+HEsBho6K/syvaD/34rhAm8nfrYksUQsIdUyffN3ZVhyochD
	 Tj6Jk21YFXdYTQD5pvDO+X2Q1DpaWK1TjDVqg2/SeU2p8a3BHJAdX/ISvor6hvFxnqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5K6Rj3MQv5HtJNM4LZl9kUeldYoaHSbf+S6DYXBHees=;
	b=ZkeD6TX2RtFJalLCIvkzEUoh+i13Kue9gINaIwSn6gqmKMsuiyy7sHotE6m+G5/kebBx
	 u/QcOI80/ats+ab4r++46AsoBMxxPc/L6uG7sqfSOCLHUYY4EqdDsbj9ReSn6M4YXuIwi
	 0udMknpUiz+OW6FVMAUt/Q6EA7PYZD3yuCkbPzWKwsb52W88P3qhA0kWKWkIcwHcBTJaA
	 atjfpw6WKelJgOSJETClx+vA5lOwbelgHkFaGq28TVRcinwQbWtbNTGGyfwGezKKdDUEq
	 qOmCeMISvKTaehFP8pypkwjZ7+8ACuEdbdXUv+Uzczk4GolJlFGpAzYmeL+mX8ouXBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVvBz3F1;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBC4606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 22:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FBC4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVvBz3F1
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bca4bb8f23so1953571a91.0
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 14:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798844378; x=1799449178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5K6Rj3MQv5HtJNM4LZl9kUeldYoaHSbf+S6DYXBHees=;
        b=EVvBz3F1RI5F+rsVvOzVZrJwFpKKI2WKHvxTf+kxwq9pTf3zCfeGboVWkbeIZzIEA5
         hUrzJerFVLNUIYER01hb0P3yVZkU4XGtoiwSSlmeYMjmoRN/JfYK9ihReRWXtwspbAwb
         GjHV9yD6yEBggu67KDbF3t//DZ2QokVSNsvYFlQdUrFLyvxWpdQG1T3s3Ku3VxYlgNGQ
         Zi1wDYNrOZCa0W633g6W9SjWwJiBmMTshlg3hg7gSuaZt1uAnNaZFVfgT1Hi4vxaIA8w
         Os+xh40l7UYqgGvdDuC6pPwgMRhbo/8PFieoCjNIa3HD5bzKo20XvVlbH/dfNdsZJ7VG
         grqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798844378; x=1799449178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5K6Rj3MQv5HtJNM4LZl9kUeldYoaHSbf+S6DYXBHees=;
        b=PGpQV73rVOvBXsu2wEN9+6Qzs4BdgZ5j29XtYJafspNB2G9ejBag2eg4hXYAayJwyt
         Yz2aGZnr75LCBcBTmy9dYCSCiiEvKkr0SbcrLJCByF6XMfPR3v52Y/phKp+DDZsCh8Cp
         8onoTtJ/oJREtZSTMUt2Cw4WLhrmrKqFcYnILkN/8xYGlF0zId+l6QUQ1a4cmsgU0JW2
         O4GKG3XlTyQA6BgQaJF6qyHvHB7KYlO5Vv7UMmb3byJz5Y9dc+K/pTN57E/LPS1Tcx3x
         s52Qdk0ZRRia4/OX0rpaIn+7IU8EWiGno9QFhHRFlmRTFjvRx7y4L0LE3wkR8ClRt3Rq
         lyWA==
X-Forwarded-Encrypted: i=1; AL+hErGu8Xh6upg91yoTkXVQzzF8e0pPpdOTrQFzPdo8PAwxzDmZy/JEBT7MLTvVq/CCuB6k8bco1+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGywjgTG+X4IbDefhmlfgPGZDQeOE1jZrAgaT9vqQfGfpBbCIVG
	iXazS00jg325yRWBh16j/O+tOCSWEXkTv7a9uKfbmmVw6Vy/jARvQc4P
X-Gm-Gg: AZFdTZe/07oY6sT++ddbchhYr6lm6CVWzgaMFy8inGBZXhgilIZA7yP2gZ8RDEbg/MN
	K0YR8oAsAuehda1UXkHw80GuUReeqi1isOlkgq46hCrpEOBlJA+XzVUdumMsubGfOKz3QV16ZoR
	7p+6Toa+LNW+0X/gPTCb8LfH0LRXeA27SGvegy+HN3tQ6Gqin1nMxoETFMn3iF9eq2CoGYsrPfv
	8xV1eAT1BuhAZrBkYivvuVN0jKkqAr6PaI8NHRCaRvuuzWUbsiouycYs5KgR8D4TDNViZbcNA3r
	UHJVdv5dFCfJSFEeR9ckVqhSdeIjhurHh3wfjyvKxFitf9lFVBz1mFvlALwrJ3mcWjaPnU8WKe4
	TAd1ala8xk/M7ECHchaLKefZm0MkzLNV0bFb7NDHjA6WWvvLi0dKp5ssyTObt4LZI1AqTHLbdw/
	yKu8lydP7AmVqM01pbjjKDpLsR57H4t/l2aUOzMkXI8aae/7CrKGMYAjofOKPm8RZTo4xWSajQT
	hxgMzPHRaVwuliTqbgk+EbBGsB1537mH778plWUXOF9ZU+BOzqPFF1S/CciqR05d+0/uCyP/uec
	GE14A3FbsDMjAbOfrnoKY4MjW8LfFwlOIKoZh1kTi4wcc4CrMjEOL42HWgzRy/3hY5IFMpU+ydA
	u8Dtzmsr1G6Y=
X-Received: by 2002:a17:90b:3fc3:b0:3b0:9409:6969 with SMTP id 98e67ed59e1d1-3bbbb484e95mr16734963a91.19.1798844378434;
        Fri, 01 Jan 2027 14:59:38 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm65150905a91.1.2027.01.01.14.59.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:59:38 -0800 (PST)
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
Subject: [PATCH net v2 2/4] tunnels: drop the conntrack entry of the packet from PMTU replies
Date: Sat,  2 Jan 2027 07:59:20 +0900
Message-ID: <20270101225922.1546-3-sbfmt06@gmail.com>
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

If a packet from a bridge is too big for the tunnel, the ICMP error is
built in the packet itself, and the conntrack entry of the packet stays
attached to it. This has two effects:

If the bridge floods the packet to several tunnels, their errors share one
entry, which is unconfirmed if tc act_ct attached it. netfilter treats an
unconfirmed entry as owned by a single packet: nf_ct_ext_add() moves
ct->ext with krealloc() and takes no lock. If RPS moves the errors to
different CPUs, the old area can be freed twice, or one CPU changes it
while the other already confirms the entry:

  WARNING: at nf_ct_ext_add (net/netfilter/nf_conntrack_extend.c:99)
  Call Trace:
   nf_ct_helper_ext_add (net/netfilter/nf_conntrack_helper.c:187)
   nft_ct_expect_obj_eval (net/netfilter/nft_ct.c:1474)
   nft_objref_eval (net/netfilter/nft_objref.c:22)
   nft_do_chain (net/netfilter/nf_tables_core.c:237 net/netfilter/nf_tables_core.c:285)

An unprivileged user can do this in a user and network namespace.

Also, conntrack does not look at the error, so it has the state of the
packet, for example "new", instead of "related". A stateful firewall on
the host then drops it.

Drop the entry, as commit b58d74963320 ("tunnels: Drop stale dst when
building an ICMP error for PMTUD") does for the route.

Fixes: 4cb47a8644cc ("tunnels: PMTU discovery support for directly bridged IP packets")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v2:
 - No change to the code
 - Decode the stack trace, which is a new one from net main, and move the
   note about the AI assistant below the ---
v1: https://lore.kernel.org/netdev/20261229072014.143-3-sbfmt06@gmail.com/

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, with KASAN, on
net main and 6.18.71.

 net/ipv4/ip_tunnel_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/ipv4/ip_tunnel_core.c b/net/ipv4/ip_tunnel_core.c
index dbf6bbf2511..a5788fbec62 100644
--- a/net/ipv4/ip_tunnel_core.c
+++ b/net/ipv4/ip_tunnel_core.c
@@ -280,6 +280,7 @@ static int iptunnel_pmtud_build_icmp(struct sk_buff *skb, int mtu)
 
 	if (skb_valid_dst(skb))
 		skb_dst_drop(skb);
+	nf_reset_ct(skb);
 
 	return skb->len;
 }
@@ -386,6 +387,7 @@ static int iptunnel_pmtud_build_icmpv6(struct sk_buff *skb, int mtu)
 
 	if (skb_valid_dst(skb))
 		skb_dst_drop(skb);
+	nf_reset_ct(skb);
 
 	return skb->len;
 }
-- 
2.43.0

