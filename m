Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509120;
	b=oH3hc/uSm6yhnmOk1B1HGOPY6Fd1KljLLPEidcUqJDG3+6S0YmOUUiraayaIsdQ+u6MM
	 V2Qg4W6Wnltyx24E6mLN0EhU3LwI/E8PF/xqFgU+ovUbFxwac75YaxgCUu680E8fzmoJY
	 5UZ9pU2dmCJDbP1cK/bLepGwheklDmeopbRCk4KHXXo0bAadCHJgDrET++CSSWhiRlnvU
	 ZiRT0hp3IqxdFiQRjT2Hn2ck4EikirWxTw9tdFOrRPj1bFzo7hjLko/Jar5aRdtxQ8Bt3
	 YDmRd8NHpGvHXG9XBAY0eni9u+thS9e7tdaDfsfR9qP5KrMV4vITkfnUbkRB/a6YwfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VFdcTKcCeNwvLMDj3DAnuppA1lD1Uubdbt/i4f+G3Jc=;
	b=41dJodUXOHgc6WXTCh6I4BefYyTO8gJn7QcBKVtuEIkGR45Z4RFcaN4O5k4dF82C+hfO
	 8bSy8qjzOOcUWNAiJHuJoPCuuQ4R1WvmLasLFRuhXpFmUGPHtWp/vFL6a3Sb2ie+IStd5
	 WqEj/ylTeGA21h7Hhuz78sfp0Hj7orDKEaXUXKiqm/Ca1eyFdyeIJyJyz8ea9TVmMd8X3
	 eEA1iWIuvGSsV7u0mzUa4+NC57TkB8Q8VcexI0UmhwyvgVvg1ksHO0ByGbLy5suJ14R0b
	 EXAVXjYqf6LXBiWiHlYQOc0ZHvZXb9w9Hw1+FkghMCXuypO4BPK8n1pR208vx/vNoMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UfsPu3O8;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421D5606A682
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 01:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 421D5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UfsPu3O8
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso2476929a91.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 17:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509119; x=1799113919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VFdcTKcCeNwvLMDj3DAnuppA1lD1Uubdbt/i4f+G3Jc=;
        b=UfsPu3O8lRHghV2OgzqAL1ySP4pZEs/+ERfsaROHwfkxCGq5A3VkAmoKypz9gzuYFw
         eRHPpN/TSZyQGnxbTeMD4SB/mJitmFQrbhYhb81iBNpsobOGSkvVOE7c+g+dp1osmO++
         SCC1XuDj/yffDtiSBCFIJd5YELuvuMPToYuqq2IboGqHcLHLxep0pziGyuFEfzjTtDZg
         ucy/Jtai68qLAFV7XOzg+0a6/iI3xpAvJWEnIJtxm8r0SDFrxqW8hGUMVkxi8Er/exrd
         RIhSXGgkn9von3FBb83kpBNCj8sNCnhAu+vP4YA6Gl+SFfH24Cqp+nZ/xSjwxdc/E5SM
         nd1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509119; x=1799113919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VFdcTKcCeNwvLMDj3DAnuppA1lD1Uubdbt/i4f+G3Jc=;
        b=Cib6fgKv1FArD5kmI86LZZcXHbaMRjAjp9dMb1Ko6nVK47Cj446JWB9f3vPTVpqH0r
         VRbIX9O9hBN/FRGdwsaceApf27PFCs9AW5UV5iI99V7yRd2fLU54cyKk7H1T6vudtXnT
         /8dPlZE3K6nVvCMnp/qiFQtpScN4qC63uKN2WlPELtyzHf6P2Y9HDcKSJHB6hLSjJmbV
         8zvMeyTH6NetEPPrZ/cAcfGZmDPsEUwOWtRWiW6/j/cpEpk+8Ti3mKvYfhbATDblZHEc
         KPipekBc34rb5AbYNVdnLpuTpJtDpErAFr+E9NECB12lLZIp8aBmeCXLIuhbjnkfJYTO
         ZVGg==
X-Forwarded-Encrypted: i=1; AL+hErH4vNF4+Hs2OOdAtXfn8CIEd31yGV+Tb/GrIOrYS0gzKLIFWV08do/XBRlWynQx2f4W2TwGM/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5eulREXDtN88B2aglREoJoib5nwSHgdMpNZSVquPs5hXpVXE/
	gD5XwkPnaTnUNxkO/bglCILy2R5Ne/qKWChTpZFwWiAbK5DcLGjTa+CU
X-Gm-Gg: AZFdTZduhbJQC60BXO66jF0s1pRZplTDZETDj6nSOJJMn+pE/yVBxBF9E3CTslNMmab
	TU6BbV2ZOgsYm2D6GtQV9cdwycVXoIlmt5S2v5ezJYTfnd3XAtkXf6JTmQyq84r33HLVIfK41xR
	G+k+Jme1FLkcRJ527u3gFrI59LR/D4n14FWohmBPs0Jr6XXbvMTIYO5vKQZPQ2MIdV3JF26yhyE
	cKpGdPyVuGgE2WzF7ctrclD94MtFyzkTlmt6+9nVKglo+zNJF4hRfTqVmW8cs49gWOn63DsdxPO
	2BkF/XdNPk6xgS8aeCGYIqiM0aWc1Vh3lpsctS9HqnKcby0gwbL5QnDVgkCm0p+ySpPWS4bMfng
	KoSXE9fgmSbS4H9M8Py9iYpR95C6ySqU+it4wzByiSNbtScQsovKw0jrNHgu0zol02YX0/2u8PS
	zi19ncve5ZwRjvuLAkuUOfg6j8P9PjAtjzf1QqKPAis157ipy1kObVt89YA3hxxPX/eVJRslltA
	WL/eSxUFCrky2/X9Qu2+jR5571asowkcxvRnL9RWZRisdjbgqaZXYqpR8q5IOXVwWgcJzqP074E
	hEkyU+zpaYPl2/20Ga2ou38a78kddvTFwAvLvbkYXdr5aPKSxxESW6Ypw8X1yv3j
X-Received: by 2002:a17:90b:35c8:b0:3bb:ce1e:62cd with SMTP id 98e67ed59e1d1-3bbce1e63e7mr15930735a91.67.1798509119456;
        Mon, 28 Dec 2026 17:51:59 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4ed87bsm30327164a91.2.2026.12.28.17.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:51:59 -0800 (PST)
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
Subject: [PATCH net 2/2] ip: fix use-after-free of sockets when fragmenting a frag_list
Date: Tue, 29 Dec 2026 10:51:45 +0900
Message-ID: <20261229015145.221-3-sbfmt06@gmail.com>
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

ip_do_fragment() and ip6_fragment() have a fast path for skbs with a
frag_list. Each fragment gets the socket of the head and sock_wfree() as
its destructor. This is only right if the truesize of the whole skb is
charged to the socket. With netem it is not, because skb_orphan_partial()
replaces the charge with a reference to the socket and sock_efree().

A vrf with a netem qdisc passes such skbs to ip_do_fragment(). If the user
has closed the socket by then, the first fragment drops the last reference
and the others use the socket after it was freed:

  BUG: KASAN: slab-use-after-free in sock_wfree+0x70/0x580
  Read of size 8 at addr ff110000069f4aa0 by task swapper/0/0
   sock_wfree+0x70/0x580
   skb_release_head_state+0x72/0x2a0
   sk_skb_reason_drop+0xcc/0x430
   ip_rcv_core+0x64b/0xd20

An unprivileged user can do this in a user and network namespace, with one
large UDP packet.

Take the slow path for these skbs. It charges each fragment to the socket.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71. There, is_skb_wmem() is still in net/core/sock_destructor.h.

Fixes: f6ba8d33cfbb ("netem: fix skb_orphan_partial()")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 net/ipv4/ip_output.c  | 4 ++++
 net/ipv6/ip6_output.c | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
index cc192ced800..89fca30fd58 100644
--- a/net/ipv4/ip_output.c
+++ b/net/ipv4/ip_output.c
@@ -826,6 +826,10 @@ int ip_do_fragment(struct net *net, struct sock *sk, struct sk_buff *skb,
 		struct sk_buff *frag, *frag2;
 		unsigned int first_len = skb_pagelen(skb);
 
+		/* sock_wfree() below needs a truesize that is charged to sk */
+		if (skb->sk && !is_skb_wmem(skb))
+			goto slow_path;
+
 		if (first_len - hlen > mtu ||
 		    ((first_len - hlen) & 7) ||
 		    ip_is_fragment(iph) ||
diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 9efc336e3a0..b79d4921e45 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -965,6 +965,10 @@ int ip6_fragment(struct net *net, struct sock *sk, struct sk_buff *skb,
 		struct ip6_fraglist_iter iter;
 		struct sk_buff *frag2;
 
+		/* sock_wfree() below needs a truesize that is charged to sk */
+		if (skb->sk && !is_skb_wmem(skb))
+			goto slow_path;
+
 		if (first_len - hlen > mtu ||
 		    ((first_len - hlen) & 7) ||
 		    skb_cloned(skb) ||
-- 
2.43.0

