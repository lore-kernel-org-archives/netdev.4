Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093002;
	b=sEsxXpm2Bb91Yp/jPpZ+sambIDj68ASo5bcaoL7goVarsWAIMAMcgNxbYDO1tdlOsfOt
	 umwcyyHpQJsjfFuhkWoo509ULFB2NyzdGZ94/svMvtJBSvYpsekXpNRpuAIGTAChQdUq+
	 873E+M5tkFbXzLfVAHVzDE4PbxSAoHvEWFCCvmvpO+vYv5XIGSFAaN5mMDvcTaoN1NQYf
	 9gnmp4SowLuwhCEnw+07FzosgpX1HaDwMXBTWdrzv63Vg7jaY1KxNFweeigGp3f30izB4
	 JezDJWlZT6v9xL1M3+hunqzW0LmJ43HYkLfe8DziRmdef5AkGrNLBN4YjQB3ZhdL+VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oEY6fkvmmXqK+v2DsaiLNNJGc7afVU3ZniSvvQETnvA=;
	b=W2amm4bh+Okt4TxuKTRIQPr6l6QMsu8A9EbToJQaa6sjU36tCaOM4jN/Iufl0T0DtlH4
	 0VfMmG66EiNA3iquQlMoa+FIkr8sbHnr52++5c90380Qplyrs6/dxhCIaA/inVl8/zd0O
	 t/bPSZCskmt1XvFqEGEnjFWUpfkAjMXbEKT1X5zLGqSIl7Aio3oKqhDfIrOgfCaEd/wAA
	 MPTygy2bAgupj5u8HKMhgxxhgmz438QhfqDZ2Cqm1Q7+XJIjNqAHd4TKAixEJE+RWkwAC
	 wdsBaF/cl9Z/sfG7ltAzngY6cG1dE00JnblxG+BRKixYCOkLDQGWT1Y3QYuhGEdwE2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Gn1xLnio;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A70606A336
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 16:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A70606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Gn1xLnio
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c52640e8b95so385751866b.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 08:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797093000; x=1797697800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oEY6fkvmmXqK+v2DsaiLNNJGc7afVU3ZniSvvQETnvA=;
        b=Gn1xLniozUydX4A8xUxvGiXWwhDlbCRry/tBA5CdBu4hNV48LIoFoD545IbAu+c4fa
         XkQYQ6A3cdYf9tEJt0quT3WLsxb1tZudcFPD9Vv6On29jHeQfLnOj00c15Sdvf903NTx
         BLTQnUezw2R5AHjn/8aL0942oen6Y1Vz9YGODb7rnIakrSyWjhoqMbICplPtSTGjdLhS
         UtK+sYWMYotgElY3fPOYWEd419V6/6YsLCsXf/B4tAtd5jaOv6PhIwHNYQzSgZeuLMke
         ughCmcn5FGg3cZLHGjWca7wJAKNC5yl0yhDHuLIFu0XYb8hhofw2JCCv+uxAT0n2U+0Y
         9jhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093000; x=1797697800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oEY6fkvmmXqK+v2DsaiLNNJGc7afVU3ZniSvvQETnvA=;
        b=0enWMavtLEmlaocBXVAF+WxuFC2MPLEz4x93A46mLcAwowf7R3giDsJt1hkvkqdUHB
         I2QbHRU7RL0RIYATmkpf7VdjHYKbFHwFez2xhBbLr+iDdAJK7J1iKmhZhPWXXqsarskm
         otgwI3YXCQoohOFZEpcigkG1KzqXIGXwr/FLtq6o+WaZHQYI4ofzQPn0trJ91fOVHkc6
         ItmShd7rAOVPvMvg8Ar5nEBjeTJd8GHQQ7x4c1jZFTK/W/EKsKUXZITXo5VY7wrVsng8
         qoHXTmVERfjPEmp4cyMSEaIcuDQha75Vi0d2NF7I2MhAb6IQ4lK9wJjlhGt26EOzbSyO
         NgiQ==
X-Forwarded-Encrypted: i=1; AL+hErEVAvr8cTbc91a2PUj7vpVAnxela7qwOYCsA2zH4o/mkIHLXJ+of7YmWmrR+bDs/N1pI7JRO6g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OyE3etCna8Tw4PZuy2N204wAvtc539TSO+uI4N1iLRjzgJIzR
	yBg7gdnJ8gr1CbT8WAovkvTIxBxxNr29LXKjM20oaDOCRlM6YyAZfHMm4gwStV8vWQ==
X-Gm-Gg: AZFdTZcwNbDRgKeT/jhnaNQ+YM37SuPQ1ZIqIj6kb5i5XNXWeqTa9Ahq8ZGZ8G+taV9
	k9vXbzJ3B0YIqnFlAF1MGCUsRBvZ8AfOiJnPY/JJv5Na1bPuS9ZH+dxWmCHhJq+VLHPMQnBZTQ9
	RM9x+BbRSH/KSdFoIP+L8pyfuMrgXnziesa2PrJX5iP8kdwGL2ZTyPxAPZHcAh4gKnf+fCMY06q
	LH/IkU4MsWllHiSs92u3gx2QRqfuR3vdwZlUrnjxYqGB4meHqVgJuPGgs5c9kH//gHlzaCHX/vX
	DEPsPjXTddVOnVP9sAQImveE4cpFFHqe8mI0XkZqJMVRaW8AVsz4PY0fx4OCbjpf9ejQiR9MdWI
	y+BM/22Fl5XkVijrT5RNMZC32P6cmU7SKhH4Vh9NPqlqR41n2toOOxpjPNSxiYVvJixdXSHujaq
	jtOLx4iHXzLh4c7ljawXXbtylGSGYjIk29xsDKLrdu/RA/li9+wwTVtiO23/CDn776/1ZdSTMLQ
	V4niLuPxDiWk8Q1H+QvV3/ltJKqjnNFoMyiHnxzqa0looSbiL9jTtThjJ0lk+k+GO59+M0/hb3K
	FyzOLLqcv6omtjlOzqwICRqxpte3BCoe1q+0/o/XbsZZp8BvLlnf2q70q7AsNIQbzi87eZH8baG
	SnLqKZdq0Qs13UmTDspuHwOVK2OJgJi5JhPjDO50T/Isyy6qiIgQVJY8VLIQncP5se3lKeKq2Yc
	/UIXKTvksiAJDFbtIgLSAzReSDbhRZHxl1/y36LkL0AvaxTV9rq46glaLKVcT2aqXr9++XOEEVy
	bGNJxDsy4jT2yWIR6wxGzFv8mcdzZ+dw4QXH+fAnCoGZPt27m5WI62w2F7pbhYESyLB4NIoxdup
	YBgq1Vlcyvs=
X-Received: by 2002:a17:907:b41a:b0:c52:701c:eab3 with SMTP id a640c23a62f3a-c55f39c7690mr92787266b.43.1797093000191;
        Sat, 12 Dec 2026 08:30:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55f07459a3sm63919166b.5.2026.12.12.08.29.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:29:59 -0800 (PST)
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
Subject: [PATCH ipsec-next v2 1/2] xfrm: set the inner transport header in BEET mode
Date: Sat, 12 Dec 2026 17:29:52 +0100
Message-ID: <7408c42aa63ab4a777222cc3126034ef815b3a45.1797092914.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797092914.git.julius@bairaktaris.de>
References: <cover.1797092914.git.julius@bairaktaris.de>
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

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: ipsec-next instead of ipsec, Fixes: tag dropped; name 7fb4c1967011
as the commit since which the packets are dropped (Sashiko).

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

