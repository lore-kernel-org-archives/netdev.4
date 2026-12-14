Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264818;
	b=G5HsAWItPsnsnwljYRhUfq6arLG/vebXaaJZuMnM9Lf0k8rNvWTSSZyP9kPvWE5982ji
	 3k/IIUm/jtUv54yovlOYYPYH7gSSoP9F2mca6Fow/gPzLi3b50WskTZHdFHl1uI7gl8kp
	 kXPGs1OGwLTIu5BxkcbWhJ1Hdk2WOVKGH68JhbmJseDsholDm14UBKaNKDVZx03iQEf0A
	 wVWcMEOBnErDIcA8VK0zZCq3JB7QCOmBzU95h3jh8dHfBa39IV2CbQaml2z+ZnDFhJSBm
	 X9R/lPFGfcLnYgxjlxC4BNdDqKgGZb3z6NbmI5ysuiRnXV5fhho15NRHwvx6zhvgEDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2PNU5D6OqMdbujcRjl1cIRpt19mXVC6x5bQQ1GvBqkQ=;
	b=w2/45jNEA1/fcA/CBrHX9GUhZHiFu52N6YjwSQIxjdfDj8aFNONVhB9VLgCTTw7pK1f1
	 BFWcAFCnnal2yXn8BmU2gM6XhwrgiqJs+E7mZzM8C1MnlpCL8wHv8ObCycLA/WxIfahr1
	 e8eWNMV79qQ8n9oNtOsD+ByIdQ3YN8v4VPwve2UD3blCWmNumUcygrFHRHIeaCXRWU2o6
	 05Freppd7wciCNqNG1WHL8lbG6ARvncrf3175K/1FTfspt2Zx7lfAQvB3CfCKHmWsBD9Z
	 DZG05YSOl3iPDOS4zuZskOG1rLX+va2apFhSZHQdIewp6dnvA4cckVP8RID8M5Wvk1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGvBPi4q;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C8C606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76C8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGvBPi4q
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so5086110eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 08:13:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264818; x=1797869618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2PNU5D6OqMdbujcRjl1cIRpt19mXVC6x5bQQ1GvBqkQ=;
        b=wGvBPi4qcApjVKm91MQE9uQDwoaVq+7BmtJWrjiMRfmOZd2r8a0vLBDW7LBHMyHcVB
         HM3xaLAyi+q6uIb/dM0nm7RdZR6k6hQiprvWh2PKJLF0cX01ApOO9C12i+h9M1jszug6
         z6QyGEAJp9ZA+WU3o3eQtUISNd7SVY1+DljPKoub9zBJygpUAOQLJ7cmoQO+LMg+1sKI
         OCu9nK8yNqY/r91UsIpWNsGTCZGzb6O8fdGyNTizJu6SB96n79TMyDpiMCToJv6ffm89
         oz6mbI5oHnjPTl16etzHST6QvvrWoscBGnGPvJnCHXD9Glr9UfQUZ1U4mjlK3oV2UyBV
         q3rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264818; x=1797869618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2PNU5D6OqMdbujcRjl1cIRpt19mXVC6x5bQQ1GvBqkQ=;
        b=V4wqmdVJ2s097Yv12K6eXcXD41WYOu2pF7iOxXByqhfggb9+w0sOtgH5a6Dun1v8ui
         LQkzTdI8tMDK7owUhppTF4Q2sPSAHGpCBKZv4fer3LTpZSTl+uMlc6dJesoFM9sOE/R5
         BB17cPdLBg9Mm68Ehzsk2DaJd549ICBMeFdGASLnVIxNxQ16GnO2SDQgPNu2cA9FAkfm
         /UPR+GHhwhkgWwXFmha2PUoMn2w3/rs2Gq0677BiMsoojc6jgDFzNSvOpe4jiB1c77fv
         b8grrR1gWyzrnkJU3uQBLlpViU3QVAqltiQTSoAbQjHPE8sA7fv6wI2cIBwGqmbjR+T+
         MVRQ==
X-Forwarded-Encrypted: i=1; AL+hErGg5z1m17444ZTkQcdOQ0HUiPu7LfdmwtH+pUxJZYWdioaTbL4zGDHq4KySiTpRSydMEedX5MM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbyI1432A5APE9kkOEuIbVKkseGgO5MpOm0g3yi6PpX6EUYt5e
	1K7HkfhpoRhJBghihdKV8oRGCMV39o05/0mbwPD+tEUtH5WhO9W7zIl4
X-Gm-Gg: AZFdTZebgSBAMA6wFKmOIJNn4isw5gmB2SZhyumkPvpUEGJXRdECbGMaONpbFHxBHUU
	KLk3yKhzQUDDRauKdCjPkeNfxLp/LLpcQHFQmZdyTqdHMg8eiT9io+I3AfQzUBcehQVvBkTgkjR
	oJ7m4+RMK0Qnh9pEPO+jXENyS4HTyFyB/eYGD6f3f/XF9M8ruYkRTvH1gFaw6dFsZzXWxAByTtD
	xXOmADtchtL9/8YmT0/J7aCJQS+LIOQ1KwEs9kA8TmMhFMGvwq/koCZUpK3SkL3tnBWn8cFcrb1
	/S13rMFoRkshm63I0H28CltxDZImk0djfXtleK+QgCLEZ3dTpLLBpOrbf4BbZaV/2+O0T3mKY6A
	D5dqDWUv6/l4Orl6WLVSUw//OqAJ7lvNkRHtahtogshXLn2AnhV5LzeTqkz/jdWnq14czcNvmox
	5mIW+EusLrqQWEXy5/SKRpfjpF5BIToc9TkyuAugcOSD3OUCG5+tRtt1hw8AggynYmpexlC4cUy
	wj8zBjWN2Bi4hPy5zl/t3/TfRneOADffkgcvnA1INnF5GYZf0q9au515GEX9Jddx84D+DugOWIk
	74S/ZrmqTk0WpX9CoOJoGGTfkNj1uFQKvghbtH/51QbAMkCVARgjhM0/HXgXzoMq3xk=
X-Received: by 2002:a05:7300:e82a:b0:387:312c:1d5f with SMTP id 5a478bee46e88-389f63d12bfmr9696402eec.21.1797264817421;
        Mon, 14 Dec 2026 08:13:37 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm25985135eec.12.2026.12.14.08.13.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:13:36 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	Jiri Benc <jbenc@redhat.com>,
	Edward Cree <ecree@solarflare.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	Jesse Gross <jesse@kernel.org>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	David Lebrun <david.lebrun@uclouvain.be>,
	Alexander Aring <alex.aring@gmail.com>,
	Nick Hudson <nhudson@akamai.com>,
	Max Tottenham <mtottenh@akamai.com>,
	Anna Glasgall <aglasgal@akamai.com>,
	Mathieu Xhonneux <m.xhonneux@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH net v3 4/5] ipv6: clear encapsulation metadata after SRH decapsulation
Date: Tue, 15 Dec 2026 01:13:01 +0900
Message-ID: <5394d52ad7a1d297db74fd491cc453578304ba2c.1797260836.git.kyuwoncho18@gmail.com>
In-Reply-To: <cover.1797260836.git.kyuwoncho18@gmail.com>
References: <cover.1797260836.git.kyuwoncho18@gmail.com>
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

The SRv6 and RPL receive paths clear skb->encapsulation after removing an
encapsulating routing header, but leave the inner protocol record behind.
Nested encapsulation can therefore leave inner_network_header before
skb->data after the second decapsulation.

The stale record can later be reused by an MPLS push and reach
ovs_fragment() as a negative network offset.  Use skb_clear_encap() so
both routing-header receive paths invalidate all encapsulation metadata
when they expose the inner packet.

Fixes: 1ababeba4a21 ("ipv6: implement dataplane support for rthdr type 4 (Segment Routing Header)")
Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 net/ipv6/exthdrs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
index 843f78d2c6c0..ed4d45c6db1c 100644
--- a/net/ipv6/exthdrs.c
+++ b/net/ipv6/exthdrs.c
@@ -406,7 +406,7 @@ static int ipv6_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 
 			skb_reset_network_header(skb);
 			skb_reset_transport_header(skb);
-			skb->encapsulation = 0;
+			skb_clear_encap(skb);
 			if (hdr->nexthdr == NEXTHDR_IPV4)
 				skb->protocol = htons(ETH_P_IP);
 			__skb_tunnel_rx(skb, skb->dev, net);
@@ -514,7 +514,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 
 			skb_reset_network_header(skb);
 			skb_reset_transport_header(skb);
-			skb->encapsulation = 0;
+			skb_clear_encap(skb);
 
 			__skb_tunnel_rx(skb, skb->dev, net);
 
-- 
2.43.0

