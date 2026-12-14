Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264806;
	b=4lPoAdNTMXAUUzwCFrwA68IDFbzRqqdyy/7quBMm7tUqQiqyP9hnRtLK0NDyU4T7MdhA
	 agCBcnn6+2OZYxOwg5FWjAmIB35Kl6UvBc1Kq9cvXSipANxAJLXDWgf8hCuNaaUxkrUq6
	 eTa+FoLA46bpG7MAhGUxwaGyEawN5Nprxa7N5bde51EdD4F5SWZDN3PCk0N8ameiNuhs9
	 B/DDc+VbPHkCH0eUFUCP0N+iswm5ztd9kAKqPYNPcdOtfGHQAdTBUnbMpaTulLKHFdoU3
	 XFBtlCDT+O+eBX5fZLE49F2AbICRikXYDuFX5TZ8jEuCm7cCJfccqF87W5DWcsVJZug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/59iydJJzBeGNwHI+3ZmDBxQyiHqs+ls1Taa4KT8uNw=;
	b=kKNWB3GxT5bXPfNUuM9yicF7eCLZKjmRrKk8Fzc+9uZ1nkqMMt/5URFTOf6GntvuGhY/
	 hiZxaAGEek6p0gp/QvxdYZkrQ7KZdImv8gDnqQHSKuye40g2NBcp0tgr2O+aiOMyQtiAh
	 18VNVtLHt0Y6cmKn54M5mWUVlO4ZqUNi1PaTt1vHF5AodVbDx8unWHKxdsFoOB07ASa6A
	 se42JjdiZq5djZCeDrnKV+EMCwmpv0a34xyf5E69sAYNbCMDHc50HHsfOGAEZpZ4Py8WJ
	 /gn/t3yIojzRoKExrQEjAED7JM2UjcMs7wNc7wxMWVB7LCbhEeGZTPeBxmflwGw3QlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmQU5wA1;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B20606A329
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B20606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmQU5wA1
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38699cf08dfso5406311eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 08:13:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264804; x=1797869604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/59iydJJzBeGNwHI+3ZmDBxQyiHqs+ls1Taa4KT8uNw=;
        b=kmQU5wA1MwmEoXQnrxRK0MllVKk3b8kS/k5/OyMSseEx/EYq16qgC7/TDvheWnVUGG
         a3rEvw3bdqyCZ+YWc9w+rkU0vAQkTu7xnOZbq8c9UmhZY7xKvwWgT3rBlVIyY4BMQ8nk
         0DLPWFsbhWbTpNJ0AiE+ZuPaXuvLOynGGM7+XwOpLwh1oHviKBg/5kGcpe/ZVAyM6+oV
         5VS6PY1gCHyB7sPvvIUUYSkE5D08MaHGymF067ALkfgvVZ0lWJEuZ2TPCsD2FSy4DoxF
         g/Ht3klrL2zbspMOC62Mu+2WnpBXOTdmE5X22JZq3EPhlAV8A0FeQrgAQmu4besud2ic
         xAAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264804; x=1797869604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/59iydJJzBeGNwHI+3ZmDBxQyiHqs+ls1Taa4KT8uNw=;
        b=xy3HHrIH2xUhMzoMcedD3L4E4vsYBNTUdI/0lUpddZYwt+atytowHXJQxq3hOThH1P
         fMjNHdukUf9opLJUTXDrgtl18zvgQ7pesPn8QROGBwmURL7TIlY40kMvt2CtZlwK0Kie
         G/OXaxkvGNzFJtOetraKYHnY5O5IYAgc+sfxiqhs27uIEqt3J+js/OSChSMBiqfo60hZ
         VrmAxgSMZevFeos9vFV0pJHuilPLcNhKqsSsj2JhIHh+CecCsMRQ70jaR68ibuZn974V
         vpPg6rCp64k92WrZJ2crlveEDbum00pUh0q1f4etkT14/biNvXwE1/9rTlZc/2t5oyns
         rDQw==
X-Forwarded-Encrypted: i=1; AL+hErG2AXyt8i6aHv1+XKO72JhNg7L4UUW0w4WOCkc5bixkkMOBcB+r/8iqJkF7yrZJClrcPpHGf1o=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/CMABal4gJAS7d4y7HlaCx5/9PdBZ1JTOmV/0Ot4gXaYXIssT
	GDxSLaArCYdMGk2Kg794BFW0hKzDwkTxU3H1jyHTZqqQhR/JoZNH99V4
X-Gm-Gg: AZFdTZcQWYtQLFa9havJZXatvEiISXdFUp/+LD8WFWB5B4EF8dWaMRnyj1uUnBpsRy3
	+Dtsyh900l4iOQGiypwRbLDqFM3PA4UEG1I7DLR4mtKPqqCZ5ZITO+3ThOxPRxFWwB47FjCZCjG
	8zlTJ4mclwxDg7SJjaXNrycEbNf3YAnVnpO/6lT/3VhU/raUjIWruKDY8ItgxWkYyeeJIZUrrve
	46sVX2OUvFRN94OD+lWFRtAkSImlo/wHaFnp3U9091wD3VKFVNyp1qFKgOlIiRfAhsWroezUQXx
	8ucsgER1vZ5oA7t+gZszTh4IV3OQlFh33r8cqP8N4Xc6nNxFYYDVt1I1lFnWGxxosW/GPj0SJDI
	0r2PL6iANOLy77kpWEVc2JjFt1TX2W/mQuRtJrqXVC6eIxVgx1/WRHMX7OknYZnEwHpCm1NboIi
	+ZbZ1IECrM+szRddpMHgqdaXZcd+Nw8nfN5boJ/IkVwUj+9uzEgACHA7vDfHyvZgd4NmGtH+GZD
	ThT6Qc3uEiBEzaHsS5HpYmTqWjRjHcIYqHnYjCvV3Qlfe8riN/Yv0H0tjcqg99+NGnRcxybLIni
	/0gUeoQpu9goW8BYgEeAhm26DDAYYedF4HT+Og6nBlKAoykzrNLdOVqmGKSyQ2eurNCnNrlvbxW
	To+925NunrNRE
X-Received: by 2002:a05:7300:8cac:b0:387:428e:611e with SMTP id 5a478bee46e88-389fc9526a5mr7404739eec.23.1797264804211;
        Mon, 14 Dec 2026 08:13:24 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm25985135eec.12.2026.12.14.08.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:13:23 -0800 (PST)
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
Subject: [PATCH net v3 2/5] geneve: restore inner protocol after GRO-hint decapsulation
Date: Tue, 15 Dec 2026 01:12:59 +0900
Message-ID: <8dc29511d9b7d948a19834d200019ebd379fe5f5.1797260836.git.kyuwoncho18@gmail.com>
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

geneve_post_decap_hint() marks the skb as encapsulated again because a
GRO hint describes another UDP tunnel below the removed Geneve header.
It restores the nested transport header and GSO type, but relies on the
inner protocol surviving iptunnel_pull_header().  That value and the
inner header offsets come from GRO, or from virtio_net_hdr_tnl_to_skb()
for a packet written by tun, tap or vhost.

Decapsulation now invalidates the inner protocol together with the outer
encapsulation state.  Save it before the Geneve header is pulled and
restore it before marking the remaining tunnel metadata valid.

The hinted ethertype cannot be used instead.  A virtio packet has
inner_mac_header equal to inner_network_header and an L3 inner protocol,
so restoring ETH_P_TEB from the hint of a nested VXLAN tunnel makes
software GSO parse the inner IP header as an Ethernet header and drop
the packet.

Fixes: fd0dd796576e ("geneve: use GRO hint option in the RX path")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 drivers/net/geneve.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/geneve.c b/drivers/net/geneve.c
index 0ab729f055ea..ee60449ffdbd 100644
--- a/drivers/net/geneve.c
+++ b/drivers/net/geneve.c
@@ -576,7 +576,7 @@ geneve_opt_gro_hint_validate_csum(const struct sk_buff *skb,
 }
 
 static int geneve_post_decap_hint(const struct sock *sk, struct sk_buff *skb,
-				  unsigned int gh_len,
+				  unsigned int gh_len, __be16 nested_proto,
 				  struct genevehdr **geneveh)
 {
 	const struct geneve_opt_gro_hint *gro_hint;
@@ -628,6 +628,7 @@ static int geneve_post_decap_hint(const struct sock *sk, struct sk_buff *skb,
 	 * After stripping the outer encap, the packet still carries a
 	 * tunnel encapsulation: the nested one.
 	 */
+	skb_set_inner_protocol(skb, nested_proto);
 	skb->encapsulation = 1;
 
 	/* GSO expect a valid transpor header, move it to the current one. */
@@ -671,7 +672,7 @@ static int geneve_udp_encap_recv(struct sock *sk, struct sk_buff *skb)
 	struct genevehdr *geneveh;
 	struct geneve_dev *geneve;
 	struct geneve_sock *gs;
-	__be16 inner_proto;
+	__be16 inner_proto, nested_proto;
 	int opts_len;
 
 	/* Need UDP and Geneve header to be present */
@@ -701,6 +702,7 @@ static int geneve_udp_encap_recv(struct sock *sk, struct sk_buff *skb)
 	}
 
 	opts_len = geneveh->opt_len * 4;
+	nested_proto = skb->inner_protocol;
 	if (iptunnel_pull_header(skb, GENEVE_BASE_HLEN + opts_len, inner_proto,
 				 !net_eq(geneve->net, dev_net(geneve->dev)))) {
 		dev_dstats_rx_dropped(geneve->dev);
@@ -713,7 +715,7 @@ static int geneve_udp_encap_recv(struct sock *sk, struct sk_buff *skb)
 	 */
 	geneveh = geneve_hdr(skb);
 	if (geneve_post_decap_hint(sk, skb, sizeof(struct genevehdr) +
-				   opts_len, &geneveh)) {
+				   opts_len, nested_proto, &geneveh)) {
 		DEV_STATS_INC(geneve->dev, rx_errors);
 		goto drop;
 	}
-- 
2.43.0

