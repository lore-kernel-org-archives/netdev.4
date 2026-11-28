Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884472;
	b=Czpj0wd0//vsYF0SFYW1R2w+5r0DuYVTXLgxQGU8oQqezcymQyoNqtRCiG7ptDTwS3mt
	 Tq0H5R9SedSeu9cdCa35O0sQR7A0pz/rcVsdy1ltFUM4DxSU346zHF25n5mW/aUfn6w4b
	 6MlqmFfNuIcA/kHR7ocvgMvIHVc9XeapbVrSQ3+gr5VDMaHCXVsjd1DTqPjz88pjd2TbG
	 dxJf9ljaGHuUhnnhodlqZxbzoGIqXPF6wC47m6WT2WP+Oc/oHFFqmLXioYRTadI/U4K+4
	 weLcfJL6JYVokHSnRivk2g5+R2rk9kbGyJA5qd5jaSrxCHkYv3rznhOEDsWsV3973cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f2r9+FCVyPkHex6FfjRzLxjMiA+vC9seRAG3g3O8Wd0=;
	b=OD0sXv95eod6EsYUiMf76MQGNjY3gXU7AcgEeE4yBWgFoK4ZtZw/64/6n2odP4R7fMTN
	 Zr/cPohqpBDma/3E3RxUIl3KqsBqoMohX/cqdBiLL4y0Xc1D9+YEut03MWNjiw5ePUn45
	 5iQRLsk1clCe18dONFsw/gG4XTbGnJMeYJh67WbZyoi7EzLINMAvwxlP2kqKg3jnlgZ1n
	 aXA/om8ex6siNfrPiLrGFPxzbRc6hbwcIgPpUarl7GANlac1U2t/A0CXeJhlYYgc0bsoi
	 G0sRkMsvPCBy99kFnJemywKy8f0PelLA8nvFf+LwueWmWlNz44kjMUK4zc7Z6Nlx0LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DzyklIwS;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB0C606A321
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 16:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB0C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DzyklIwS
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c511c0e2826so1037216866b.0
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 08:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795884470; x=1796489270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f2r9+FCVyPkHex6FfjRzLxjMiA+vC9seRAG3g3O8Wd0=;
        b=DzyklIwSl/Qxd6F2Zfe7wrQ8RjKVnfURD3A01hqQ59/aXsoXu7bo970PHJzKzMCWGV
         r4aOZq8H1Jp6UXFVhHP5IWxEjcvPoQUMGHt75HOWLGhIxPMqDk1mshb6hoeZhphuvyvU
         bFVwk+ObbXgJrMEgx9uCZQmeW5d7UmVn3XRPiO8sxFnRF/xaGgYluk/rlFTolD8WsdCq
         ppDRic577C/j/yXcJKg2UGW+cT9iViY10cm0slhugLOXqfejEJNsAxnT5zXi/k68w1ID
         ntfMfnsPRBFuLMmShH/gjC5GtMyKBmvS8nZ7F7DkoZwWILYSg+WXnfEdp4MMRA0/dWgS
         OILg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795884470; x=1796489270;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f2r9+FCVyPkHex6FfjRzLxjMiA+vC9seRAG3g3O8Wd0=;
        b=LH/bImC6hZ5AdyApc0VGfeTz3Khon8km/N5P4U0+6NETTYCvWHI+3LAswGuCdo/Xh1
         zQuq1PfF8wrn41CP2cpIkJBXm4TR8Xr5SuKK6XFyECEnHn+TgBBSasH9NflG/8DWfeLd
         4dJktksdvX6TEcTQSE+6zmmK2NVh2q+E7asYrzDwslnfidlRqBjPHL0HmtiYhNEW4m8A
         6142KwkcPXuY/6X1Dh40fJAMh05hUrQpx0W7/+AOXbgRJOxb3UxOR3j33QPUnGEL2kKL
         8X3AMU7hBnFa8GEbrS9Vc93sfVqEkmSZpV8n3HSdwX/mQAkH5WrDYRek6yZhBFcOQe2U
         gDrw==
X-Gm-Message-State: APuU4Z/7yJLOPu8vxzuoWkVCV3wLkZTRpNvxvbTcAWeNS1XnQcttIxMd
	38UHAYSy3Kqhv10Nu+sQ93tYCTS/7y8s9UpX+b5Wnuc1lyJPKyZHAHSIy1eMkeO8R+FUa0leayy
	v5prALMBN
X-Gm-Gg: AZFdTZc8wkqppCBlMBO0BirxqYvdXn+RijCaeLsqzFAr1q8jMeF6qLafydfFNUuIT8C
	Xb3qw1HC/HCo7/DAvGWfTywcll5aAuAVgcqnTLmhU8BuN8wvBH8hWO9V2HKDh6jzHvFvTmi5k/i
	nNoMPkWu6BFP0I9cuBo6+XiL4JbjDQdgeADZCjOnQFfMeZ2Z4EMOiB+qhzX+tlkmdq+fRtWTxkZ
	OtJg6wfcHUkEqnvTi3AyrjUakqYWNPQCOrz4ZrCFi8BtG0EC+hF6p9Lb7a65fyu7Q2fnoa6U5bx
	diHEOvjB5ikEWUKL9QQaxMz4UkDoPDmhWRG0/tdo2J4uF78GBb6mMvVI11yI9pc4O1TDZF1UVVz
	Q1PtOk8ZrK2OGBt58afF18ZsrbtNgjIXfDdU4i7mQh0d384FLkF74rpwL2diHpf9BkihmoHGEdu
	0g+wlV+WZ8Yztrm6yfDa+kaxRNJwAWS4WefcO8qnEQfviO+csmoFExnkJ23eiIw2g5xTf0/XlNq
	HFpMve9gIv+TMJrivuTaUbtRluETWHy3d3BzOUSEh2vibbX5hToYZuKdaQVjlH+sjQuV/4nnm0O
	/u5UAy13LXmDe/MUSnAhviBdaOll1GkNtnIl5IMHxmzwWvXK+zb0UbeLvXZj5nTE+dkhRSCPMJa
	J1c6QV3W9EdbC/HMfCJy8kLFEFmTkbf4vUBWS6gICTPTQg8PdHzZYvt8Tv7WPgD2/wHyiILaM5K
	Xyj4e3qtsJ9fg75fao4iW9eHWjopKxddNmt6QsT/kWZ2GZeX86f14KRkjHEb7NQ1mf7a4aQYVjG
	DG+lNmhNY+rMD7Rrdn9PlJ6GhFgH5Yasu1P2kHP2bJaS7P6ScHdzzcEwWuYmb650S2XkdOao6i5
	HkgT+SuBMxSH1g==
X-Received: by 2002:a17:907:ea90:b0:c50:5e90:5ea7 with SMTP id a640c23a62f3a-c513ac9dac3mr2257987466b.49.1795884470582;
        Sat, 28 Nov 2026 08:47:50 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea3537sm954356166b.36.2026.11.28.08.47.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:47:49 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	ncardwell@google.com,
	kuniyu@google.com,
	alice.kernel@fastmail.im,
	wang.zhan@smartx.com,
	marcelo.leitner@gmail.com,
	lucien.xin@gmail.com,
	linux-sctp@vger.kernel.org,
	dsahern@kernel.org,
	steffen.klassert@secunet.com,
	nbd@nbd.name
Subject: [PATCH net 2/3] net: gso: count the inner UDP header of encapsulated UDP GSO packets
Date: Sat, 28 Nov 2026 17:47:42 +0100
Message-ID: <15b45da01382f8b3f96765ed07033aca4083a857.1795884313.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1795884313.git.julius@bairaktaris.de>
References: <cover.1795884313.git.julius@bairaktaris.de>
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

skb_gso_transport_seglen() adds the inner TCP header length for an
encapsulated GSO packet, but not the inner UDP header for
SKB_GSO_UDP_L4, whose gso_size covers the payload only. Every segment
of a UDP GSO packet in a UDP tunnel, built by UDP GRO behind a tunnel
socket or sent with UDP_SEGMENT over VXLAN, is counted 8 bytes short.
The MTU checks of ip_forward(), ip6_forward(), ip_finish_output_gso() and
ip6_finish_output_gso() then let segments that exceed the MTU by up to
8 bytes leave whole.

Add the inner UDP header as the unencapsulated branch does.

Fixes: ee80d1ebe5ba ("udp: add udp gso")
Reviewed-by: Simon Horman <horms@kernel.org>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Changes since ipmr v6 3/5:
- Name the IPv6 users of the segment length in the commit message.
- Rebase onto net.
- v6: https://lore.kernel.org/netdev/25682585bdc914eaba2f9c5ee7473722bb2ddc10.1795295554.git.julius@bairaktaris.de/

 net/core/gso.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/core/gso.c b/net/core/gso.c
index b5bd269e56e4..eb95c9d2819b 100644
--- a/net/core/gso.c
+++ b/net/core/gso.c
@@ -156,6 +156,8 @@ static unsigned int skb_gso_transport_seglen(const struct sk_buff *skb)
 
 		if (likely(shinfo->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6)))
 			thlen += inner_tcp_hdrlen(skb);
+		else if (shinfo->gso_type & SKB_GSO_UDP_L4)
+			thlen += sizeof(struct udphdr);
 	} else if (likely(shinfo->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6))) {
 		thlen = tcp_hdrlen(skb);
 	} else if (unlikely(skb_is_gso_sctp(skb))) {
-- 
2.53.0

