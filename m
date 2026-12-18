Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589376;
	b=l2XsZXXHXzmo83uPyZXCEcUnddafWbS1SVhhkjUxJXLfFfr7TbC6YXh3UN/docUmKhv5
	 g0jJBdtHMjHyZkL6xoh/fsCZQKVLTnbPD75CO/aDiJrbah78Sh/J1cqFKo2jg19aGnMCX
	 gdGw5hbU3w5AeEd7RGeYqHq+rxRojpIjfnXvajHq5KntmhHxG0dgo/Do+8SlW8CoLAX66
	 g8aR06y0SVBTxv9vR+4HwccromV+gmnocixE/6/E90Xftde+5vA+iNaxsxY2vcUFkE3Ah
	 cxAwQT6ijVvm2Z0BkZpHsF8EykbHydafR7PoW4Q7yRPPlIItyHztZLKvUN+td9xxBeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H5hp0ajXeblIsqwQdYKVLxvNAX0J3tkevHU984uCa+0=;
	b=C/xr5EY1F1FFIv65dAxpCBfLNLrsAvuPXRIYyWCjNNlxpP4W9lU9r33ShBjqvs7ix5Kd
	 FkgtHLLMCDRu9poB2rJY0rfZ+wyPgc/71Vx8BZr7f/PqhPEZOXd9RrdlowfKQAi0mstc9
	 9tghDCRdJ/7P9dRjCxhz52EAYmUCadKxXJagw90FAZw9wMnUDvxreNwfEIrBRWqtmmjTl
	 c2LRZm4D6OrX6LG5Cft6rfUZACp3tVpOJb/x3nxUVSCEiRbS8EdN+Tl/VZQpTJm0/820l
	 wbSHjmmo6cufypRflxmRyvKNOYTIty943jN12LH30r98csNu+NZzWqV2fjrA4h5uISA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=RzCtUxvW;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7ED460A2616
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7ED460A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=RzCtUxvW
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so2426880a12.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589374; x=1798194174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H5hp0ajXeblIsqwQdYKVLxvNAX0J3tkevHU984uCa+0=;
        b=RzCtUxvWRoJIrGaM1ZIdpZCcCqtoxkQgVytCzcz0U+LbCsUXl5eqlLTdkjoF82WQG/
         Htibikpret2HgVPrrTH7oZcyEOlF6iUiMSPcY9nMe3bLshI4XBqqEAgVpZRx1/tIINq3
         YrYCQHST5X8c6IaFixWcvdF8ZPnGLpbzrGf1QYeVh6CnbuSY11/V05dxE7eZC+1fhtwt
         BO1wgIXYIC/XtKbcHqq11ii9ZPsgYuhSYB3X/MDWULdF6M14XCrUWvZiPpmzlWTY8fiO
         63KVlOXMFkfdWHiaQtXTLfklqCwUtPlVR1R8tJBP+7B7lzRVGhAElk86ASW0bqo7KTMz
         HBBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589374; x=1798194174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H5hp0ajXeblIsqwQdYKVLxvNAX0J3tkevHU984uCa+0=;
        b=imo4KiNZdvMbC1ZBaKy54qCVRbD6EsSQZLNNdFcYpMPtT1YBzBOG/bPY3Qk9bVc7E4
         Mdf8jjejNXn0TGV6v2kO7QAQs+mL8zNA3Mb1MCYA6j7X/8sNrAghmVK/ir9daONfo5mE
         ugKnZ6W3AOzv1zXjuyQvUsKNs2/EpDbXcZ6ShHPitIpzH0KSQUf5KkoGfg9mERD/A4BG
         aIgJz2oVeORIAHdUyn7G1sy6PyF3zuhsLpCgKc24sIYsAs0T5xhu3WGixw/Tpnkhrla3
         vVXbx3jnxCF9dWe2jWWaBRJ+42hRhXtb1/+9OEhaucRKrpu8c3qQ6cFKOynlIf78OTaZ
         8xqw==
X-Forwarded-Encrypted: i=1; AL+hErGGV7W39QAZF5GhAONHj/raItqYL9nfmPRTMZYHO/8JnjkLofJ2aZaP1qBrzEpGqKyjGYoVzEY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqx/kZEWdQ4q798pRFT89E5VeD4+5Z840eYCa00vA5I/8yPj4I
	zCdjun7gweqHdd+HG4B/s5hEhA60W2h7SVDLgb3HzSnP16ec3c/v7olbF6QenHCVSw==
X-Gm-Gg: AZFdTZdruulJZ8ecQIFGdj5NqGpWUrMTYxksOc3QH6CB5QJEOK2v9mI8+2Z09xEl3SH
	dcfFeI4E5BHPnrw65/+ejdj7GlW+tQohn0oWxNO39c/GxOFiKDhIZz8cJ6vEgmaMhRA2sOY/Q+R
	p5z8E1uzWezNYM73h6QVzmRDffPGahzZRRi70/LFHBV7KZYPOxq2yuLT2EQtTIe4S+8n6umBagC
	eDjd8ymHop0/ViiSmRS84tStUBIDTxb38kF5gAbSSGul0cv52nCgzk2WIwSY92X8AvQkDDq+lc2
	zXjsZalF1XTFMsKni+JNnU/IBydKBuY7LATnxm2cxVkqgLwQ0OzuE+A3OiZDFUkTvLvlEfOxXyK
	bERaTu40gusaQsQ3CcToDBPrm/75ez8F7nhZKzENkCWb344soVRoogf/SvCxpvO0kbbtyYGOiYV
	+u2MrU4WepJ9t/VPXwXYLtfLQbJr4DXqetYrTUAAs3k0OpdAGCe4ry6XoUGw+wrJDJiDPKpcDPN
	s6vl38c/QbKLUBvlrGXjvkWwsqV1BeMRNh8Kxo37whJkYOepm1vJDp/udEdrx7+VacVmqyxp2II
	O5DX+BSSYo7s/b+juBGuwemelNrfbf+RUwT/d4fAXKthjD+EM0ULho94r906uzsbaAyCz+8SWGO
	v0QXmUisMQdPMVTmfvW4E8byYJmbjVvmuCraHmmtGoljqTivUo28gMXuo7eaYa68y1r1GWBXJBK
	wsPt2pV8DDkMffOpRIAhOYREwT5AstlB2wEOuvTGk5ol6ccq56k06/SA599UkKNS81+rDCJlKio
	dyDpDYa3bCy6lUDvF0CE64OmzdZQ7BC872ZZuFabcIi4XSYJmZ70PYS8uAjk2hUGBva6UmHy9Xy
	TM7snMiuwgWSiG1xRk+RQSEVGSeR5Ae2RrNfVE97wxBsh51gXBwg3DWN
X-Received: by 2002:a05:6402:1e92:b0:6c8:4b60:c848 with SMTP id 4fb4d7f45d1cf-6cb348bdfaamr2611748a12.9.1797589374004;
        Fri, 18 Dec 2026 02:22:54 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3891592a12.21.2026.12.18.02.22.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Ilan Tayari <ilant@mellanox.com>,
	Antony Antony <antony@phenome.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v3 1/2] xfrm: set the inner transport header in BEET mode
Date: Fri, 18 Dec 2026 11:22:51 +0100
Message-ID: <b0cc9172db1d419494c8d6e0577af085ef3aa6c8.1797588978.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797588978.git.julius@bairaktaris.de>
References: <cover.1797588978.git.julius@bairaktaris.de>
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

xfrm_output() marks a GSO skb as encapsulated whenever
xfrm_dev_offload_ok() accepts the state. That covers a state bound to
an offload device and also every ESP state without one once the ESP
offload type for its family is registered (esp4_offload/esp6_offload
built in or loaded): xfrm_set_type_offload() sets x->type_offload for
every new state, and xfrm_dev_offload_ok() returns true when no device
is set, so the packet takes the ESP GSO path in software.

Transport and tunnel mode save the inner transport header for it since
commit f1bd7d659ef0 ("xfrm: Add encapsulation header offsets while SKB
is not encrypted"). The BEET encap functions do not, so
inner_transport_header keeps whatever the skb had. For a forwarded TCP
packet that was never encapsulated it is unset, and
qdisc_pkt_len_segs_init() gets a negative inner transport offset. Since
commit 7fb4c1967011 ("net: pull headers in qdisc_pkt_len_segs_init()")
that drops every such GSO packet as SKB_DROP_REASON_SKB_BAD_GSO, with or
without crypto offload; before, the header lookup failed and only
qdisc_pkt_len() was wrong.

Save the inner transport header in xfrm4_beet_encap_add() and
xfrm6_beet_encap_add() as transport mode does, unless a tunnel layer
already saved it.

Fixes: f1bd7d659ef0 ("xfrm: Add encapsulation header offsets while SKB is not encrypted")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3: Fixes: f1bd7d659ef0 back: forwarded BEET TCP GSO worked until
7fb4c1967011 (Sashiko).
v2: ipsec-next instead of ipsec, Fixes: tag dropped; name 7fb4c1967011
as the commit since which the packets are dropped (Sashiko).
v2: https://lore.kernel.org/all/7408c42aa63ab4a777222cc3126034ef815b3a45.1797092914.git.julius@bairaktaris.de/

 net/xfrm/xfrm_output.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index f1f612cd7b438..b77c2dbf30e02 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -230,6 +230,10 @@ static int xfrm4_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	struct iphdr *top_iph;
 	int hdrlen, optlen;
 
+	if (!skb->inner_protocol)
+		skb_set_inner_transport_header(skb,
+					       skb_transport_offset(skb));
+
 	hdrlen = 0;
 	optlen = XFRM_MODE_SKB_CB(skb)->optlen;
 	if (unlikely(optlen))
@@ -364,6 +368,10 @@ static int xfrm6_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	struct ip_beet_phdr *ph;
 	int optlen, hdr_len;
 
+	if (!skb->inner_protocol)
+		skb_set_inner_transport_header(skb,
+					       skb_transport_offset(skb));
+
 	hdr_len = 0;
 	optlen = XFRM_MODE_SKB_CB(skb)->optlen;
 	if (unlikely(optlen))
-- 
2.53.0

