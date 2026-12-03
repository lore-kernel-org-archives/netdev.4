Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332165;
	b=q/fGs84cPACO5mxaalBniHtfksI4DalwNeodTSOVfEJ9eOh6X634EeVo2W057o0qOiAV
	 m+fSZ79LB+wDjQbo2fNDVk6/STRU/Bg4Mld00Z3zoJNEDIwyljxcDFJnUEOIzpMHO7aeL
	 UfWKNiIMzPluq7ims1r04gAYuWO/8COgje+5iajvLSeKkSC2O3TuTuMV/QxwfAcRc566Z
	 N4P84PU63Zh2EUVFs5l7vRReyrYwDQm3rjXsKxmHLSXrtwUZ3O2ZSpkt+eQFgO3uVSy0y
	 ME3e1PEkCmntbcedqXnccZZt+9zBWW2A/yXTiFtv6h23f7R0SvgRPdFuD4s40nwk/CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Yce54bLoCgqDmhEnXJB3/Iiu/x+u7mPGFbhwW8xW5W0=;
	b=doBKtyZZgFSH5MFuHj9cyxJXAqAHTIYXtuW2W/JMwc10hx106G2u8Zu6nOjfLALbDua/
	 e761Wjfsq2EEuYZQLqFiiBuHgUcjDHk2yEiXDMIVCIFRyTbdHD8MiCzLQyKV+qXwYVSSd
	 ++7vnh5QkDCpAHbBkvQG5j1khnK/P9Ai5OwJSuhw1A2S6vv2GWAkGP5AFWUuRI8oNtnRO
	 wy4OrbBT+OTJpICTRR1GzehBRIAabEhGN6CGaPaIBCQ2rC9PymStzgv8Lg3ItD4QOJVeI
	 6o6DkqoJp662MltI0PYQciq8z33SuYcFsj2n+iOhO875HfWPzbx6pEys/47BrRJZlbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gKHK0yEI;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCBD606A69E
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 21:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CCBD606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gKHK0yEI
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71aca016fdcso309326eaf.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 13:09:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332163; x=1796936963; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yce54bLoCgqDmhEnXJB3/Iiu/x+u7mPGFbhwW8xW5W0=;
        b=gKHK0yEIF8ez7lzXzO6hrB7oxJrKigJvaYkCEeRBFsGiKPtv/372SQEzF95HV3Utf3
         WPVszjQTTlcLq5x+9463Px/vj4UYXZCNC2LHtf/1Of83vZLBA70iFd27laiaTTrYltN2
         Uphg41EgvJ3kNm410nsBWlWbwCKmq/2/795Ogtso4j8Wvy5JyFhjW/rwwKeT+R7FVL+o
         V2K0RI3pYBw2wcxXYSGcs/EIt20oQ1FdYPIvn1xYTZ9IWCqeoF6Wb7dpXtoIBYHOZPsU
         0UGpzVg+VIRrbhLOJeF09rPRdoOkIqqo5zTIJBi7kYDutuggE9JNGYnfoEmzFAPdNB2c
         j9LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332163; x=1796936963;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yce54bLoCgqDmhEnXJB3/Iiu/x+u7mPGFbhwW8xW5W0=;
        b=ptYvNkFeUtyG+hon9T+aYYW+crjVK4WTU9wHuqTa2uQJCRM8XiZvTuLhZavywpM+R+
         qrjugoulHfMTQyI+BOP8jZ/fA0C9GC/GeF18ePobrBjYlJL0uMYWF4dXYT5BFv/rrzYA
         kd4mpjQGLVplkKMyEwdDWKFwV2GtyiqIn0fLkzEIbqpTw766pEfN76xrqKtLk94GpIUC
         yyJWo09UXZ2hqXYnvOBQIZy6uivY3Eg3uQ8fDFeZvJXu4jyDprU33bRx5B2TWpC08QbZ
         waVNnJAYF6163+KF/ijqkqOGjUex2dEdJyllJmwnuxBMw8eEiuKFZKD7laSgqEKeAM+x
         R2Xg==
X-Gm-Message-State: APuU4Z9BTjB6wmmZ+o1rTCzP7OcIteJo/3oWQKdmT8GqaxBLcxb1fxSl
	pTzlAEgsRhAdycVfsb/LSwtk1zKBeZxhKX1ejJ5p/M7wiK9/3z+4lvG2tbeYy8KAAtNRb4P3BGZ
	yiPJikzZHOe+VOiUJmX7jiKerAk1YxmfukXm3LuTgbZQN4YlQxiok44Ka9C0XDKwvSp1/iyALGn
	m/5KujwQu1Ilvhu9B+ecV8zrXam227MFE=
X-Received: from ilben9-n2.prod.google.com ([2002:a05:6e02:5109:20b0:522:8039:f8b4])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c0cf:20b0:71a:f794:49ab
 with SMTP id 006d021491bc7-71b39538a2bmr29203339eaf.61.1796332163178; Thu, 03
 Dec 2026 13:09:23 -0800 (PST)
Date: Thu,  3 Dec 2026 21:09:12 +0000
In-Reply-To: <cover.1796329894.git.tavip@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796329894.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <808e0a7c2cbb252654d1d55368858b774cf48853.1796329894.git.tavip@google.com>
Subject: [PATCH net 02/10] net: gro: reset unreadable and pp_recycle in napi_reuse_skb
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Mina Almasry <almasrymina@google.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Drivers using napi_get_frags() and napi_gro_frags() cache and reuse the
fragmentless head sk_buff on napi->skb whenever incoming fragments merge
into an existing GRO flow. When an unreadable or page_pool-backed skb is
cached and later reused for a normal readable packet (for instance across
queue reconfiguration or shared NAPI instances), leaving skb->unreadable
and skb->pp_recycle set on napi->skb leaks stale state onto subsequent
packets, corrupting readability checks and causing skb_gro_receive() to
refuse GRO merges due to mismatched pp_recycle state.

Reset skb->unreadable and skb->pp_recycle in napi_reuse_skb().

This issue was found by code inspection while developing per-socket
devmem RX and reproduced and verified with the accompanying net_test
KUnit tests.

Fixes: 6a5bcd84e886 ("page_pool: Allow drivers to hint on SKB recycling")
Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Assisted-by: LLM
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/core/gro.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/core/gro.c b/net/core/gro.c
index fb730017fd3ba..c1d07bca1b4eb 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -697,6 +697,8 @@ static void napi_reuse_skb(struct napi_struct *napi, struct sk_buff *skb)
 
 	skb->encapsulation = 0;
 	skb->ip_summed = CHECKSUM_NONE;
+	skb->unreadable = 0;
+	skb->pp_recycle = 0;
 
 	shinfo = skb_shinfo(skb);
 	shinfo->gso_type = 0;
-- 
2.56.1.915.g69d5ec7298-goog

