Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099582;
	b=W0o/vUDDkvEGPAAuhI/PDIlLztwjKQ9gAnpbARwWev43m87k6mMWJLFXw3CmFUdYf8NQ
	 pjyVlZcHOLat+17QQPOKxJo42jAfqcrkKeaNqhgGDtyLsOaiM8sp0Tf3x5KmYWup5ObHJ
	 oDNZTDjubPC1aL208AQKD49yfT7Wm9UIVZKzcfG89ODHbSN9NjOg16kKMWu7O3chSh+/p
	 Wx3leTY15mm3bDNJngIb7ANrEFTZLam2RMz/lYirhdlAWqRxB1GxjAs+awwXyIWU+aMew
	 U68xfL4V4xwZxu62AVJvCAB9FC12ONHRioSE7DvDNYpLeVu4eaCIOABe23oK6xKgnaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6LwtjLwOLOdOeLrosCFp/Spbp8NCHIihpbIgizTV2e0=;
	b=LWS0YewFw9m6GmN/BfiT8DYbauRadvm72xjCqQccPIL960GEgd2AJCz77s//9hlTK6co
	 qkYYnBx68lO+8DcN9W6gcBy14hmxKpr736gH0quHcePLFTQAc9domO+2CAzcYJ36ifUry
	 50hlYvDqIOP3D6kprmVBeQvej51TrEkAg6U/GCzYnwZJkVY6JrABPRSWpaomGC1reUXrF
	 XzisxhO4VjxzgghnEN39vExLUgij0Jf6vCyYfxYkkCudrios3kmNjLpOLcrKZCNj6EQUb
	 oGoaBuFZWlkR11N9d5Bocnj2VzoZu5G0dsWT/k+BEYaKTpbD5blO/4sEdYg853MagCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MWXSyYTT;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA3B606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 18:19:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BA3B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MWXSyYTT
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f020d0169eso9761435ad.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 10:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099582; x=1797704382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6LwtjLwOLOdOeLrosCFp/Spbp8NCHIihpbIgizTV2e0=;
        b=MWXSyYTTKxQu64xdy0hbvCevgQfnoS8cUq0sO3im8szm4oU9ijQ+bJaW1rhAo1L6In
         GsJM4bcxfhPk5YOFG7W2gDeljG8tOmzL35MzLh/RzuK4Cqg0txu6B9y1cOPDCLW1Ss4h
         7W97+eWVVVWoLEzhVSBGKHNxTkhc0D3lOB9ocUQnFN8FtMnL40Bvu2yBxmLC4ZHj9KWf
         hZNSjR2XfKIW0x0lbwYej1xoSQtCSd/tOBzEQyBoTm+j9xQ/QDubFvCBptM8tsGuxd3w
         htVqKGFCNFa6gxKRpt5OzbDz/M+pE9bmz8zxMWx8FKGGGdUZoN/KIhHGzRH5g7i9RulT
         BFTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099582; x=1797704382;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6LwtjLwOLOdOeLrosCFp/Spbp8NCHIihpbIgizTV2e0=;
        b=bewwinV7ECVnyuq0yqkH0jCRTtTl2/S7gtd+WLfon88nPbzfyaplGpwEh3yRA+hHPD
         usjX2KmsDLolkTBnFyaz58RCBe3B/DT2HRpeHNQJ5ncePac7UT7eE9sNDoMatIPc1zTs
         M2coemCNZFKx47V9409kvUllJHH1cFK1NY8ICuvGw0ulGKRQ/307YABmui3xmrGCiiFA
         z6OVpXK0iX7F/brvMIxMbSWmI1ef6+faqyIzjfPUDnxa75goyEXDZlvLdEkkMaSzei4B
         WlyMflOs4ijBwoJR5KtlX84gORIieavoslLaIdtYBOJZCqXXpSRzmqLhy2zXOdlhdogm
         OHDw==
X-Forwarded-Encrypted: i=1; AL+hErG1doVVKfZyzbQlZ9pOSK1EOoMAzPKN9t9FE2omxkreasuraujRPXiyWDU0svP3pFO5VgrpxeE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrKzJ+N4OhOcNe9KBQHwZE2N34maFcbMqUcdt1XTQ4HwuuanIE
	9fjY9/61B8U3QbLqtGOScy3hKclJGi8o610NOLvrVYMSkXVyjqNz1+Q5
X-Gm-Gg: AZFdTZdwULtZeGI+QKvgNHIgl/0B1Ydnrq//dvlaan5to+tzO9YYfrFX8gaH7gG0LgH
	6t5XRyhEZgVSFgsd294tGcA+/uXQGYsqnRG1vnw3hu2LgYLBElh+BiBxepWwCg7e+AbmA2CizKA
	KRGgm0J8j0lMfZhFg1yiZBFR0tdZpjwNRXHz8g3s2s9/HT5K1fKl4q/rrxDKBBYJUru4/IPEzFu
	w6hUhKar9rK4seuS9hFHt7yVZkZ/q2nH+Zta0zXyyVKwd6V5U5r/ghTMzqcaQT5+OcY1CTC9sWf
	CpQtqgKO6ydeEEZLMeWWODe0K2eGQ9F6SJXMktLiu/eOHXWeOZ+EzKzvVOxjOl8q3XE4HzWrrry
	bTJxYPhP4u3blgOIHwqSr0NcOFMQo2z2IJQEyAmj79DhKdFjKb+KjM8CBbspO/X0QDZmvMVIHjt
	vu+a2DZMgv2260DGzXAxIMR8mUgxcTgnAb5Q+T7/w2AMhNsDNRVo69iFsy3Rq1Hw0hx32uX9SoT
	2xj3efq9mzQjif/nFoVKEQLKoUfy1hLKlkm4RAokp4RAitN58vj0vyx7BceA0L08lu9MBiBK+qS
	0T4onTeBIMX9vTXQR1iMLuNGt8x7nT4G43C83/3LdtubW17cSpUVI/HdKw6ue8ZhLP642JYFYuY
	BuTTQuXXzmGSPeiSt7CJfPcLPcSpln+dJm8U7qIJrTBQCRpg+otQGaho=
X-Received: by 2002:a17:902:dace:b0:2e9:5714:6087 with SMTP id d9443c01a7336-2f4a91f1e82mr13474055ad.5.1797099581832;
        Sat, 12 Dec 2026 10:19:41 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm6490155ad.18.2026.12.12.10.19.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:19:40 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: davem@davemloft.net,
	dsahern@kernel.org,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	Damiano Melotti <melotti@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.18.y] ipv6: fix potential UAF caused by ip6_forward_proxy_check()
Date: Sun, 13 Dec 2026 01:19:23 +0700
Message-ID: <20261212181923.59445-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Eric Dumazet <edumazet@google.com>

commit 7aaa8f5e45a92678256c1e17f1fa2c2f45c61dd1 upstream.

ip6_forward_proxy_check() calls pskb_may_pull() which might re-allocate
skb->head.

Reload ipv6_hdr() after the pskb_may_pull() call to avoid using
the freed memory.

Fixes: e21e0b5f19ac ("[IPV6] NDISC: Handle NDP messages to proxied addresses.")
Reported-by: Damiano Melotti <melotti@google.com>
Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: David Ahern <dsahern@kernel.org>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20260505130056.2927197-1-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---

Notes:
    Build-tested only: make W=1 net/ipv6/ip6_output.o (x86_64 defconfig + MAC80211/IPV6=y), no warnings. Not runtime tested; no reproducer was run.

 net/ipv6/ip6_output.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 9abbf9129e1..35577f5ddc7 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -463,6 +463,7 @@ static int ip6_forward_proxy_check(struct sk_buff *skb)
 		default:
 			break;
 		}
+		hdr = ipv6_hdr(skb);
 	}
 
 	/*
@@ -577,6 +578,8 @@ int ip6_forward(struct sk_buff *skb)
 	if (READ_ONCE(net->ipv6.devconf_all->proxy_ndp) &&
 	    pneigh_lookup(&nd_tbl, net, &hdr->daddr, skb->dev)) {
 		int proxied = ip6_forward_proxy_check(skb);
+
+		hdr = ipv6_hdr(skb);
 		if (proxied > 0) {
 			/* It's tempting to decrease the hop limit
 			 * here by 1, as we do at the end of the
-- 
2.53.0

