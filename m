Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467888;
	b=zhxy31jJBSppe8gxlAgOIltydImLv2jgedT4RTMVIPJHsm1zeqBzz4/14uG1neUnbu49
	 WC4feXnwGYQA275KjJoQimvJcE2EGK1/emSSUmvst6lRsVjyMWHJ/vbmI9XS+lfICRcAr
	 O/6WhYv3OEnwUknRGAr8sYorj4sk9Znjs04stzWGW5BwBH55TZIntOTBBphutSd/v/dBn
	 lN16J66BZwnhSK7jl7wJqO455H/qqnEN31fJncfiYumJySGhX4vU2HrG6SWUZal3aznuE
	 vAyFnHJ6DnABTFADMZul15uplAvhPNF4eZVT80D610S1N7pSin53yBEOzvH1xE15mHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HE2o/wd0a1JoxqKd5u9sG4fOW4ul3mneN2hm8gHVSGw=;
	b=OLVAnMJ8g/4SQThhw6tLzytmUZeEQfvIgDGyKjxOKx94PNenNr9FFNq+1pCRgst7t+C/
	 PaHrHAGjmOxq9ymWVdYkveSa7/PMRoHc1klHArXBzvh0YJDsbgTDb4ix6ijb/0KgpLyTI
	 dLmoV8f/4H5gb6X9Qq6z9KR5IeXZSantOwhrvoc4ryj34syZF8f9iV2L2Ys2OS7zv8O5s
	 xvEVjipfkyyTGA+xBe6Hu3wsRZNjLynaWZS/GduNtgZMVyiJyvG85RS8YGLCQtn67+9cF
	 Va4QYGMy7OS0UjOMcCz0SfsLP8OUtNu4NXOF+E8M6mzZaCT5z2ClraBXsi4ueURF99g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mqeAVlFS;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13464606A693
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 14:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13464606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mqeAVlFS
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso5565616a12.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 06:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798467886; x=1799072686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HE2o/wd0a1JoxqKd5u9sG4fOW4ul3mneN2hm8gHVSGw=;
        b=mqeAVlFSM71WmW2CA2e5r57NJEW1kwyX7QxdvZ83nOqwm4kN9tB2RHNc4hp6h1dDCi
         Q608i8o5OXmJygkbLsgGSR9uZVOQBppBN6tfiOQzyB2bcBXeNAONsB/tyRdNOAVl80fc
         Ebk/loHZ0YF7rAMQwxrzxBukh1GCGATbDrrYM/o8o6ouWPiwY8UYFI6L1t2zlBzQql0E
         weu5RS+RX3Gq49zSWcXIh7TZm3+B4ltN6q5Cz11lw4oCKdcaAGXUCjj1Y+KbUmgPScx1
         RZ5bONjGRIvH6WfVfsYQjOoQvSEO2AD88tHl/m52Lxar/Sod/PdX788gtZZIMdL6E900
         32eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467886; x=1799072686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HE2o/wd0a1JoxqKd5u9sG4fOW4ul3mneN2hm8gHVSGw=;
        b=yDW5duD60a1mf6iOvQdh+GIm6roscPHPWVhslHkH4SQEUkPUoHVCfg37KnCGsP+Vch
         uyguYcaX/aH4FbG424K3aXx0kz9xHgDBkkfW91lilM60t4VZB07NuxbASR60BAJIX0Wl
         GZC1qezjqr+prunZCKZregls8Xd1cvfvzsn4hStDqNguW1Vr/kRuTC5YwhXF2wYc+yR5
         kgDKCJt8huFXNE1f0uKM/RvNB+8y9URqE9c5ucUJHYp7v3fL4KnV3M+qP6MHsMJU+r1h
         HBy83c9ZCXJDdqzrjGlFzs/X8aMrrBgJQ7kngVwtZtOR9M0lTxGxy0j8M/uHnypPBm2s
         UO1w==
X-Forwarded-Encrypted: i=1; AL+hErHG1i4snL1k22RgmKqumpiAUC1VPq6tA7PtNlpKtTsyQL0Ris6QYWpEhlRuBhqeIHloyMIwjbY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoGofZaE/tx5vJK6dQLvP6KIRgPDNsu9Z3WkcOpPVC8G+Ks36Z
	DdRHOt6y7y5X6d7PP3PeiFdj3FypcEiERO73DbvEuXO/xAEOX+mgEkoZAS3yF64wmg==
X-Gm-Gg: AZFdTZcBEpSvxzC73G32gByyWBd0PXLFpSwoDbV1NX1eFogbrdvLH7EyLrTH7Bogwf1
	eFRg51qpGfZBmROrgIbSHc6JWA2D8s4R/a+pfW/yig6G0X1IQavOVoOwy70HJkZzrB5ALxg/Zsm
	yJ++lZjEsU0F0r39PeNytDqbtXSTRuCHh2yjizG0Iw8K6gwA5aOgCJuMDSoMLKhIL9P0K1JPcm8
	7RMxGRYxYwcflv85zX4slUxAw0HYJk8QoJl4X3GjMGwqMGRx4dFUEayv8QIkrVZG7GuSDpTIzcu
	UXKpGwWVaNhA2r+5sLyNuhVR/duCFoGO6U3sueMWBQ1h8OYhCBHLEgnFHlRBnMNNbPgEpNjhkbv
	HvKnsQqBtwn4XYpfp4x5zH1HX/CYd1wI7nV+oCv8P8yDSPExw18zFABckqpChKTZ9iUpp9fPaaj
	kQ5dOkMWkrqLf12/AML/zbOWYUPLSvySPbGXWpyqu4Qvfz1CkGJp1fwY9gHKD9YlVWlporkVl2n
	h/6Q6vIn8p3V1SZLkAG3qKqQIxSKt48+1/7bBM635qpfcQ108G3gFompRIUAPs5Nx8dIyLd9wor
	3Pl6gXqbk1ew04DWEhbMf9EzkdiXCLcyG2OjTYv3rHuKJypIzPZ3j6ibfE1p8ffG5Brc8iW5XQN
	sAm9OdVZ3/6lUWkewtHyvUGBqBYWXtGkXH4qXynq4/BsHWYvmwcg0Hu4/QUHYD60mjBQ0nPVVOF
	VW/yyb255ULxWDo5wMTb8Az79U65ENpmkVt1Q2+RMv/LfcbUui2Zd0GQQFtN1Yo896L2m8r6ZWG
	rdoy7/Y4jxc+amn6JsYh04fgZ+GAKmvvI9T2CzJFYFcuY8P4CJW+ZqXKitfwEGSiWmnM6L6MIBE
	mzHXRP9pDHoHoXGPUqU64TPSrPSz0IouAjKyqE3/+yN3hs9gNZeMFkrU5wSwOpsMPyIcYAJ9v/C
	7giavGdBi
X-Received: by 2002:a05:6402:1ed3:b0:6d3:e9b:f3a4 with SMTP id 4fb4d7f45d1cf-6d30e9bfb5cmr9033287a12.40.1798467886379;
        Mon, 28 Dec 2026 06:24:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm5725027a12.18.2026.12.28.06.24.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:24:45 -0800 (PST)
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
	Sanghyun Park <z2ad0nam@gmail.com>,
	Antony Antony <antony@phenome.org>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v4 1/3] xfrm: set the inner transport header in BEET mode
Date: Mon, 28 Dec 2026 15:24:39 +0100
Message-ID: <2d9e524409bc3a44a767d6d0d7f795587dc24f09.1798466595.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798466594.git.julius@bairaktaris.de>
References: <cover.1798466594.git.julius@bairaktaris.de>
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

The bug was found while chasing GSO drops on forwarded tunnel traffic and
confirmed in QEMU on an unmodified kernel with the BEET cases of the
selftest that this series extends, with which the fix was tested as well.

Fixes: f1bd7d659ef0 ("xfrm: Add encapsulation header offsets while SKB is not encrypted")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4: message says how the bug was found and tested; the call moved below
the option length, clear of the check that ipsec adds to
xfrm6_beet_encap_add().
v3: Fixes: f1bd7d659ef0 back: forwarded BEET TCP GSO worked until
7fb4c1967011 (Sashiko).
v2: ipsec-next instead of ipsec, Fixes: tag dropped; name 7fb4c1967011
as the commit since which the packets are dropped (Sashiko).
v3: https://lore.kernel.org/all/b0cc9172db1d419494c8d6e0577af085ef3aa6c8.1797588978.git.julius@bairaktaris.de/

 net/xfrm/xfrm_output.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index f1f612cd7b438..3a0e8ab44b388 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -235,6 +235,10 @@ static int xfrm4_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	if (unlikely(optlen))
 		hdrlen += IPV4_BEET_PHMAXLEN - (optlen & 4);
 
+	if (!skb->inner_protocol)
+		skb_set_inner_transport_header(skb,
+					       skb_transport_offset(skb));
+
 	skb_set_network_header(skb, -x->props.header_len - hdrlen +
 			       (XFRM_MODE_SKB_CB(skb)->ihl - sizeof(*top_iph)));
 	if (x->sel.family != AF_INET6)
@@ -369,6 +373,10 @@ static int xfrm6_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	if (unlikely(optlen))
 		hdr_len += IPV4_BEET_PHMAXLEN - (optlen & 4);
 
+	if (!skb->inner_protocol)
+		skb_set_inner_transport_header(skb,
+					       skb_transport_offset(skb));
+
 	skb_set_network_header(skb, -x->props.header_len - hdr_len);
 	if (x->sel.family != AF_INET6)
 		skb->network_header += IPV4_BEET_PHMAXLEN;
-- 
2.53.0

