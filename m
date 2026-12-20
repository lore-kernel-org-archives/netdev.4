Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729650;
	b=B5nsocPFWBlDV0DeOtLP8pWtPLnGbmlth9BJKucb8Z2NqQI0Voe/vprX0PisetZNo0w3
	 GME72jU6L0VWjJdJonatQeo177HN40h6XKAIJxByBCPRfMMfwwZS5tzTpC4SnW5KvD9Vr
	 5I0t6VjzWXb8AzCIpGyEDRkM1VxIV6UW2BtPNJsoTrQ6S/W/mhda7Z5E+XpK3wb93TZGh
	 /dt68neC2evuYC5PCMYlADvclIfuM5tcBbXiMqo6QihviFuR5V+k8WYFhYgDWyZDON73X
	 DViWTMBBjbudxPecoeGPJUC5uGx0Aj6rpJzQzNpa4gNkWcfmQFQ1t37iYyN/SK2lVxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2qvJ1940pzCKxwRPkwxo5UGSDPhqcfRXQ5xvsSbGCPs=;
	b=EdNivWKdGUXB0LRsIKH1/7QfwMGevemHOjKrD4LYSPzqUhmnhcn9a/IXrpw4j1Ss4kYq
	 Iba5SJvxyq+y6l6dP1OY0loCO+ARKTlj/F+3xFkD1Tc9G5xbAME5Ra1rmmN6tP0cLNSvj
	 UcBCmdJglb49CFz/XKfhmelwUxUixz8GTX0MfOHpkN7pk4VDZ7Md2t3oBl2TQ+228w7GA
	 t59OuBhT4g9MygwGyO3b/dj0v7xYh0MYuZxkArE1CniBEWXH8hTrpBnPM5izo5bjrUxLg
	 f5jp8j4t3WeTeZhnG/NanoFnibqSRip/iSpPP1AnIoX1qNdfIbye4M+UJx1R94iYABA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qz3Q2v3K;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33D2606A338
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C33D2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qz3Q2v3K
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso712919eec.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797729649; x=1798334449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2qvJ1940pzCKxwRPkwxo5UGSDPhqcfRXQ5xvsSbGCPs=;
        b=qz3Q2v3KJSKFKMOhp2Y2eG00PRIsved5aJfoKSOekLvyGxPyElZF9djcZj8Fhbh3zT
         eKDR6ZjK+FI9MxsENkdKOHmHg8dQNFO9TZLLLf5KfWU/KuG9yo5KqaqvAVLw5QFIkJ6V
         2LGzqECZa+xXdlnJpIA3eYtYYCsyYj55ACXVl1fF4ZILDq1M0On1krWi4H/jBzfSHCqS
         ep4B0Z/4aTF3izWO47dD4iIlpZzImKnf3JUoDpKWTBXsxjxMd69v/bxhyzH4N9TmHp1c
         R6xpngB8qEbIdhPxsTPm384330yNGkhsFl5Ro68u9yhlUfPRPcwwWvloy2xxyUegw9CL
         hNXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729649; x=1798334449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2qvJ1940pzCKxwRPkwxo5UGSDPhqcfRXQ5xvsSbGCPs=;
        b=srswl5WiL+ELr9fOvzpZeNpkWiHZlLRrTINVZy785OtIkU43V+5X2IaFwjcV207JR8
         rwUe4FuaTj/Qunt+36gRIFd19uIf4171TDwXMjyEsWaScNWnN6hsKgTWzQabhvkqZyDm
         abItqzOCd3YhaZGcvHuUqOQDigC4ydnd42NUNVxaMLDpVXE4kIHqZDGlBD4duW4EecBY
         cISGxq3vP3ht5k9j+hBRqPAj5OqE+FaMB3P2vX2SCTgE7KL7Xk4/rQ1srPCBJKZcomSz
         NA1M6tGVXBLTOLYEiRSjLJu7VW5HLwJPGTux6vArQ/za4t1cUghRKR5ImIZ7MIZyk4bs
         j/Jg==
X-Forwarded-Encrypted: i=1; AL+hErF6rxLwwRzjP0nW58TXvFkvFx1+CMih3P8nazc8NanyarguEwr/AaKPtXTUvrw35yiZTjXqfrw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfDv71sNxez71n4qw1AIukc2NRKzDkK0OM/MEcOrnJGGNKg8v/
	3b3lsJgFw6lpPfhdvsM2iUqonCsFYcJZvON34NuUhG2bMfCCWvs7v5Jz
X-Gm-Gg: AZFdTZcd1C6MIQKnONZE2R3ZZSTZHe0TMkE+StVPaga0AnT+vVEZQOGqtr3wJdVTKWt
	FfCIyhXIsmk0QtRATQV9XlJK1wcZX2ZsP+z5gU7GakNMO5Haf2o1jzeNsFWXxcETaPmZuHqUCNj
	PKyEudkkdbCAnft4ZVhdMcgZT4O0sCArCvVvSGEpjAPxELVsKZyTQcuRq1ODO7oOqSsiF+DZOra
	y9oMmHUmjWyBiBx4YHHHSSXYoZLoJnnaMxbiYV2tBEaqlX4Tbgk88CWuxeZPMnytgJHeRFQblpC
	E+XqSViQFjqIF94BYRvvR95CBWXNww4GO7L7ldIpLYsk7rudO0cv76E26LU+T45xZ5TsSggn2N1
	4K+DNjX1Smg4nIaeI1Omr9RezBCPlQi0p/STikKGDrL99S+FeSEZTVCn+cqHKA7X+HumVQax5ze
	nHpWk9pVyTFDqSf5frpnnnpUAEyC3JHH5ysLFOgrl9li6njZGTquil/yVnr6bqPWkp1urdm1tkz
	UzZd+sb4j21VDui5q72IqKS/YPdJGUz4VpZ23/GPrnOJQ80QlWLtFq2zMboBets+ISkhgmgPVrf
	ca0WabiIC4ilYvKzsqpzsVZe146Njy5S0OdTjyx6hJymApzGFItLyi2fAzfpZuKZg1F21ZTX0mS
	4gmHjDf4VVzva
X-Received: by 2002:a05:693c:41c7:10b0:38a:a191:bfe9 with SMTP id 5a478bee46e88-38aa191c410mr2075017eec.19.1797729648757;
        Sat, 19 Dec 2026 17:20:48 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm11042697eec.9.2026.12.19.17.20.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:20:48 -0800 (PST)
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
	Hangbin Liu <hangbin.liu@linux.dev>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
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
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH net v4 5/6] bpf: drop a stale inner header record when popping header bytes
Date: Sun, 20 Dec 2026 10:20:03 +0900
Message-ID: <09f5a79a613afbc5543c0cac04eb3ad3cd61e1a9.1797722463.git.kyuwoncho18@gmail.com>
In-Reply-To: <cover.1797722463.git.kyuwoncho18@gmail.com>
References: <cover.1797722463.git.kyuwoncho18@gmail.com>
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

A non-GSO packet can carry an inner header record while
skb->encapsulation is clear, left by an earlier tunnel transmit or by a
decapsulation that did not clear it.  bpf_skb_net_hdr_pop() only fixes
up the inner transport header of an encapsulated skb, so its callers
leave such a record where it was: bpf_skb_adjust_room() shrinks without
a decap flag or with only BPF_F_ADJ_ROOM_DECAP_L3_*,
bpf_skb_change_proto() from IPv6 to IPv4, and bpf_lwt_seg6_adjust_srh()
with a negative length.  None of them says which layer the removed
bytes belonged to.

After two such removals on nested IPIP, inner_network_header precedes
skb->data.  An MPLS push then keeps the stale offset because
inner_protocol is still set, and OVS fragmentation uses it as a
negative length.

The record is not used by GSO or checksum offload while
skb->encapsulation is clear, so drop it with skb_clear_encap() whenever
header bytes are popped from such a packet.  The helpers only accept
IPv4 and IPv6 packets, so a valid MPLS record is never dropped.

Fixes: 6578171a7ff0 ("bpf: add bpf_skb_change_proto helper")
Fixes: 2be7e212d541 ("bpf: add bpf_skb_adjust_room helper")
Fixes: fe94cc290f53 ("bpf: Add IPv6 Segment Routing helpers")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179752403189.3147.17573078481350931796@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 net/core/filter.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/core/filter.c b/net/core/filter.c
index 7cf8d9d81346..f2fd74b931b2 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -3463,6 +3463,8 @@ static int bpf_skb_net_hdr_pop(struct sk_buff *skb, u32 off, u32 len)
 		if (skb->encapsulation &&
 		    (s16)skb_inner_transport_offset(skb) < (int)off)
 			skb_set_inner_transport_header(skb, off);
+		if (!skb->encapsulation)
+			skb_clear_encap(skb);
 	}
 
 	return ret;
-- 
2.43.0

