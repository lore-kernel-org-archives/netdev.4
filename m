Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089863;
	b=ZLl8wo7VHtICVWBZ7HRHg+85xnXyxl2V5QI8SMfJ3ksgh2IQhrNGe8n4tMK/Di2hda6r
	 PdPmFGYLAX4J0k7UR4SQ4IL7fixJFNPRl8YHJHs+deMb53iBLyWzh1jmybQvdorB5jJp/
	 REOqaSciSBz3xyJ2mtKSBD9iOJj9MRX5Tch5TOXK7Y+ubySfy8da4+GapiA/BUmkewOlp
	 PTayiUuv+qgEJI7YIV8Ua4rVVvxEzVp/P/Tk2NYVWVlEdnYY1PxEsB1Jg6YBXMIiIq12b
	 SDdK+VujXbfkU8JFdUnvYLnfII1gb/Ef+K+4RpunQ1tz1Ul9/4u1V88rPqVzpiAH18g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2PNU5D6OqMdbujcRjl1cIRpt19mXVC6x5bQQ1GvBqkQ=;
	b=FwY8br0AmzRaLCLPkuokHikhm9FCk6qEwZlm6AGlaPE1zb8hnlfQMbt3EpjPH1+iugTy
	 8elRv+GsAlGDFDbyEth9pN1pRffijecIggoGQpBmj9kVmhv2YYZ0EglmUzodgRCPOBm3q
	 yORTTgMIJ1SkVYcGPu8sHmV+QuKFbYP7xHp58EJO8F18dvvqOqSjZuWerdztXSyY0dQmk
	 M9ouqch/6McmgJU2FXwwtUIdxbZaojmrA34vqm0QqVFUZFtJR1QgtiniA/+Ky4bCOgBGj
	 lTKXF2WeoCl86UlAVjOUa2kajcO0gtMGmaFE9sQUM2hT52mhraVJPQqYDI4CXbEX4rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XVD1DZyF;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B719D606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B719D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XVD1DZyF
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387609bc451so1540581eec.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 07:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089862; x=1797694662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2PNU5D6OqMdbujcRjl1cIRpt19mXVC6x5bQQ1GvBqkQ=;
        b=XVD1DZyFkc/BFyRzDOmKJY5W57einrLVabs9urFHcp8BfGmG1sXLKzr+BuwJbB7rkY
         Pja9rprKQW7fC2wZ9ZxY6oCdwcI9BuxqYvWGLnTLohrGRUaRyBEja8pwc7+kamGQxjI6
         vpKmeJLmyKOZ2C+0O4rL/Aj/jTW1qYRe+vnKABnqS5rsKwx+s/hgKN2x0Fl9IzBW6v5V
         o2VpQ/JqGYG1+1WKtocAqUKu6NN996VNJ1+ApN3/lKw1ZNeuMP0nkivojb44fIxCnNlK
         iPXt9E/dnafHn8LQ4Q+kKRoFrJ+IlJv3r5gIzGFdLnJEHPQtyCzq8rb4EEni3PilBSju
         Nmcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089862; x=1797694662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2PNU5D6OqMdbujcRjl1cIRpt19mXVC6x5bQQ1GvBqkQ=;
        b=klWf8EayI8dLbvM2WpNHHonZXUh5Yd7IvqP03rsCSALbwUAY2OX6KAwUt40WbThLZv
         NZOJ3bzyrxK3cPdldCDYUe7BgDd/qcdgD0+K/p4QhwxsZzUPM3K3BqUY4cnFMdVCLdam
         2jPDKLURKhK00GYU0D7w+bHGph2+exi1ZWAtymTiv2/Fl80IVfS2vwS8OueTHDxRwRul
         o+CMxtD2R2MyFQzB+5ozfWTKC5j6aUpXcTLzkhEECqhxQdIUMpZrCzvUg9V+9A2G4C7d
         6IkGuwfERgujutaVeefqBMPZtjuGBzLFUPxpIHhejjAxsHU2r8372Ens+QaF3vEgaakl
         88Kw==
X-Forwarded-Encrypted: i=1; AL+hErEfZpbMl0PhDXLTANiSLkqFxG1mRbMnwRebU26s9NDz79pey9kYvfGU3ntiMqJJISh3kO5A2tY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEU1/KwL4EjWQGBQHw97r6kHbeKUw8P9E52xv/jwlRQhwE0Z4Yz
	I1xFw6O5hNl8niMIpB2nQJ86m3rH3BJsycqo0wCqucNnShyUsBIoohuN
X-Gm-Gg: AZFdTZfs3Ev0PXOLAounsjFvQ92Nd5dRjJpHCjqWh0VVenneNznst7zhBvGF3d0E/f0
	/Tv2zvv0ZJq2wsTKG47ZBHzuBx84GnPXNKTSmzfDaDhezgGl9gHYt5X+nA0qkhKCTSPUH/jPRZe
	N2tnksoYsy12yCoFbtKKMZxLBx2y70Qwk+nJlIO0wpHNbo9kF2rs42D+x1rAVmCs01Iu+15smnP
	aU9eAnSPRCq7Z/oYqmt9peefcQV5dA4+m1QwP6OK6af4Pog0WL6/HB+7mfcVEG22vSELOK7O1Nd
	2sJZfet46UNjN9Q0+T3IRTkzW+uGEWAUz4zAiRm1R9zxrx55C8wpvW+0AnCNwzIhuapi4QyP9z1
	Usgkb4yhsbjRxAjIVywo1+dHFsRlucDTiMhMWFvjMlg+lXQP0am34+MksoZgewc+uv7Of0ciR21
	oPiZ7Nce5qi7vQAXGD6L8gFQxjY1zyZ9jVqHpe/AKsdbf9SNVkE6kfxoeZvjaSa8ODE2Wo+h4B7
	K0iXQS/r4VWu7hckoOoifOejGukg323oW7lhGeJIMW3iR1mC1BIO8OYParDl2oZzZ8NQ0Sqg3HQ
	K3oAsHscro0ybqfXpCpA2TqKt/nsP4kWjKmpL/IWyj/GR/9Bbh5Eh5vkA9xrjnjTnIA=
X-Received: by 2002:a05:7301:4e8a:b0:386:1901:d994 with SMTP id 5a478bee46e88-389f4beefa5mr2875641eec.5.1797089861885;
        Sat, 12 Dec 2026 07:37:41 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm9497461eec.3.2026.12.12.07.37.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:37:41 -0800 (PST)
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
	Mathieu Xhonneux <m.xhonneux@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH net v2 4/5] ipv6: clear encapsulation metadata after SRH decapsulation
Date: Sun, 13 Dec 2026 00:37:11 +0900
Message-ID: <a0d0f1222e2893746fcd592a9934783e4a9fe268.1797024885.git.kyuwoncho18@gmail.com>
In-Reply-To: <cover.1797024885.git.kyuwoncho18@gmail.com>
References: <cover.1797024885.git.kyuwoncho18@gmail.com>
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

