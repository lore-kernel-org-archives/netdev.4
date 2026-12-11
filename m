Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020625;
	b=pk/ZBpVG4c3yW084BNpSXitftrAA0rjnRudoVacIDwNjGeWP392Ty0emeX4lOUCTNyM5
	 TwehmzGHqsxSyzYiPqbnfu0HJ3L4ImGmAY0XmCWm6MJV3bMjrhvolVMACbOmgoorDr3VV
	 SkESY3KREJ+6ucPcuhvbqWHZyQMx5sM0SmViR20L3OPPEg3LjwMtKMibHWD55rf1WSJ61
	 63FIFcrEB3vf+lRulX7VtzoCLe1SG8rwvgpWEAqGYAbSX0sJUUWMVg0oWQT6euKxVjWfT
	 O+5hwjxS4RDBMQc/b4KG83+VKxKKQM59J0b5Sv/9eHMyCHVOyNa8+DWrhiv0y5fF9cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=+p8NqXfr/JO0n3e9LKfgamMrIDLaZsCf0W+vizUuoXc=;
	b=3mmMu20SXo94znJYourReTeaR0/VTq91sSVVtbRurZppMk7V8y3NG80S5U96+5uus/PY
	 4kQJLgNPA7XkF/0ovqnVJlg1DMgOG8lw6I6U+L91a8SDZu9kqek45RP7xe5RUmTrWi6XG
	 8mzG8FzsFYUSJ+ToGlYKoHtW1KHznK15EbOu8G6egbtOm2w8NEi6rYA/ZRXfVnz84bwfE
	 fxxppdntTy9INV3KErgTvsSR0m4zWcqhJlPLdOWf/KCaWLy7mqpxHDtxFg894u2PRlB3m
	 NpINNnAnto3WffTvJ5EVcizPNMp7vOpk8nCzKJ09vOQfC0q+Pz/CwbUfckqi1nxy/yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iui7pk34;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C490F606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 20:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C490F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iui7pk34
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so3561350eec.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:23:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797020624; x=1797625424; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+p8NqXfr/JO0n3e9LKfgamMrIDLaZsCf0W+vizUuoXc=;
        b=iui7pk34I1gFP/bqKnURiiVr/UpcoPkAAHLIAwoGlQgm/OeuttRv3gCT8ITK+MsXIz
         /pdnVUwdiG90DD12OnEQqewHupe8/25osKZ8VDAIdjSPfUJKrzItUgKyttpuot1Q5gG4
         OaJMCcz5LvM+p3ei4WQ4ZSYzzfAjHjNKakd1N9Aux172TCjF+AYcQNiQkyGgCkt1S6fj
         VU0ApNLaD3HxE2kzCvZWZfFE56xcP0p3AjOkx712s7UlWqS3UsuXhcbS/pEEBMzNAeeX
         gidvYvemdBX8sUTusgjCabPVQ70TxJ0hrK0HF6Uj+QSyP5txfQlNfl4Z7qj67xgkgXSm
         aIrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020624; x=1797625424;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+p8NqXfr/JO0n3e9LKfgamMrIDLaZsCf0W+vizUuoXc=;
        b=v5v4omkb/lzVnnBGtLxdacrY5H1hCQE1tyFIeAyxkpuE9wPio6YcMdVzWrnwQ+Ch3w
         UQ/ARVQn1pZ0vxUBE1cWiMPjVL+dEiAQnwd9fG5RDfPSLpFfieEcD4GhYnwwWxIVRdTH
         xzFCMITHV+OCXWuS6PznLN9oahlX48Ss5JzxR5eWv9HgNoGSlOU80b7RULM8pY7EBJKr
         wb3rpFnwDJnRMXMvyqNYZF5wLWazCaXHnXhpjL+ha3rz9p2FiF1qQJEb+xFTjDrY1exC
         FDdGF9+CXh62esb7lcg7XXJTWFZ6FwKdH9+RWcn+s7NrkR+iHaZUFZnnS+UZ5mi0O4b2
         OtUw==
X-Gm-Message-State: APuU4Z/LbK5phFWfsdMpMLRACK8jJ5ajyeafmq1h3MqFxlucQGwj/cho
	MF8L8vmW3neZGjZMJE/SCJ5HKrLHQA7UfOc3qpYu8oPlrXrGaGedPlnmnNoXHFBOk/y1YPx/UF7
	OBa/2WeNryAl3dhqvxGV3WCoZtwvP1p8IXCFuOjFZOezB/4N2q39Sqi3LF68cv1bkqTi/dDDR1W
	8kk4lxT2Q+JSqF84RMF92pNPIcalOqN9VUf3VdyM2VcjVKzVpS+Fcwg/10AW3+/qc=
X-Received: from dybsl12.prod.google.com ([2002:a05:7301:730c:b0:387:4781:f61f])
 (user=almasrymina job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:aca8:b0:387:48df:e851 with SMTP id 5a478bee46e88-389e366067amr3694393eec.36.1797020623454;
 Fri, 11 Dec 2026 12:23:43 -0800 (PST)
Date: Fri, 11 Dec 2026 20:23:42 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211202342.2015074-1-almasrymina@google.com>
Subject: [PATCH net v1] net: fix skb->unreadable propagation in skb_split()
 and skb_shift()
From: Mina Almasry <almasrymina@google.com>
To: netdev@vger.kernel.org
Cc: Mina Almasry <almasrymina@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Henry Martin <bsdhenrymartin@gmail.com>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, Stanislav Fomichev <sdf@fomichev.me>
Content-Type: text/plain; charset="UTF-8"

skb_split() and skb_shift() do not accurately maintain skb->unreadable
when moving fragments between skbs:

- skb_split_inside_header() moves all fragments out of skb into skb1
  (leaving skb with nr_frags == 0 and only host-readable linear memory),
  but leaves skb->unreadable set on skb.
- skb_split_no_header() unconditionally copies skb->unreadable to skb1
  even if 0 fragments were moved to skb1 (k == 0), and leaves
  skb->unreadable set on skb when splitting at skb_headlen(skb) moves
  all fragments into skb1 (!skb_shinfo(skb)->nr_frags).
- skb_shift() does not clear skb->unreadable after all fragments are
  shifted out of skb.

Leaving skb->unreadable set on a fragmentless skb causes readable linear
skbs to be erroneously rejected or dropped by paths checking
skb_frags_readable() (such as validate_xmit_unreadable_skb(), skb_copy(),
or coalescing).

Fix all three cases so skb->unreadable accurately tracks whether the
remaining fragments in each skb are unreadable.

This issue is theoretical and was found by manual code inspection and
LLM review; it was not triggered in production. Compile-tested and
boot-tested with the net_core KUnit test suite; not tested on real
hardware.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Signed-off-by: Mina Almasry <almasrymina@google.com>
Acked-by: Stanislav Fomichev <sdf@fomichev.me>
---
 net/core/skbuff.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a1..54bd8e1fea23 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -4253,6 +4253,7 @@ static inline void skb_split_inside_header(struct sk_buff *skb,
 
 	skb_shinfo(skb1)->nr_frags = skb_shinfo(skb)->nr_frags;
 	skb1->unreadable	   = skb->unreadable;
+	skb->unreadable		   = 0;
 	skb_shinfo(skb)->nr_frags  = 0;
 	skb1->data_len		   = skb->data_len;
 	skb1->len		   += skb1->data_len;
@@ -4301,7 +4302,10 @@ static inline void skb_split_no_header(struct sk_buff *skb,
 	}
 	skb_shinfo(skb1)->nr_frags = k;
 
-	skb1->unreadable = skb->unreadable;
+	if (k)
+		skb1->unreadable = skb->unreadable;
+	if (!skb_shinfo(skb)->nr_frags)
+		skb->unreadable = 0;
 }
 
 /**
@@ -4469,6 +4473,8 @@ int skb_shift(struct sk_buff *tgt, struct sk_buff *skb, int shiftlen)
 	while (from < skb_shinfo(skb)->nr_frags)
 		skb_shinfo(skb)->frags[to++] = skb_shinfo(skb)->frags[from++];
 	skb_shinfo(skb)->nr_frags = to;
+	if (!to && !skb_has_frag_list(skb))
+		skb->unreadable = 0;
 
 onlymerged:
 	/* Most likely the tgt won't ever need its checksum anymore, skb on

base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
-- 
2.56.1.987.g2ec0ab4260-goog

