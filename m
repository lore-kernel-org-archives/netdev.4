Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466057;
	b=RT75iskfKCJ5dqVaLxL0rJQuWGbovhIyTabKgUzFXwCW2AFergZUKwSdMd86A2jwGEV0
	 f4HLoNTPDsUkzgmDI7NaT/ODmMcAFd0Yjnor0i6QzuMkAQg+dJ0Ekw9qDaUtQZuBEhOzp
	 K64LtH+D2TP3YDswlActli3mzqVqcjFj+hG9gZzSHNcpz7Gv7NvfdWFoTAFopY59vE9tn
	 C842C8Vbc6h+68GR72trrz5a9w/9uGAMPf67d3CFy9DTqOvSzZFwNLs61wKhoeSfn7Jbm
	 yNeFg9MzI4j8y9ITG+Df4YPcAead/aBwjUthPmumEGIv6lRn6fAU/ibNuQXFK8re+Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LGXdxXS/DqbbFjKotwt6tSUTiXXLd4Wsg5ekpwtr93w=;
	b=XDKYg++4jmC3Y8hTKbGh0nLxRXXFU73HaTVLappNFUhTNUWEdbUWsgpyaKoxG8cYE2EF
	 drEvjeEnW/0UcIsTS4TR2ohdSM7moIiYkkwofmZ440z92aUm5ZstMaZKfrukdzSDzYqev
	 +q7T6vF91Fkd9ZKuTSQ3FJ1KakkMc7h8nUWUh+uHvkU4qbTNRUx6FrEFutahejoef3GBK
	 DxSVoTVMFRxPGdN6F8bU38a9PnV71BH/Lo97Y9ZnhzgaH5WyaqBBK8hXoTLW73IxNiq3G
	 P8xd0BYsRya01fB3d92vg4q7AD8yLidwQmbMZWlXu5sdMpqL12qkprRdpzAUXR+iqUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=M0AZyke7;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABC3606A69D
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 13:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ABC3606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=M0AZyke7
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c56bf0629c1so903054666b.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 05:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798466055; x=1799070855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LGXdxXS/DqbbFjKotwt6tSUTiXXLd4Wsg5ekpwtr93w=;
        b=M0AZyke7+PqwxGa22TIaH9H2/0fitRwFyGejXj+WtrVHlPr8CZzsUF0MhZpufq9cHj
         kEq93Yuu3Q3ZgmrQtv32dBxtpAPVYBQQg8umDZV6lQQa7qsX12A4uVCB93Si3+Opz+lc
         VmbVqaHYZLA0YfJhZ9UK05/hvV9vtfsjKPZ2DvAEe68FU+7C65PNTy0FAJEqQh1Bo3hc
         5ly8wom1AWy1ThxtGryVrK44QMIisbFm1Zx6JXUdGbBiz+0DWQzjf2QPxq7gur+I0UVO
         3zWddbbapg1eMAybjG98yi1HuJ0iclggXq0VVJq07loi3j2h+JngXy7vyNIXsIJdPOtC
         RfJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466055; x=1799070855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LGXdxXS/DqbbFjKotwt6tSUTiXXLd4Wsg5ekpwtr93w=;
        b=Qc0GFmG/Mn81gFLeIWUMwDommcJSoxMCLZPALMuHjm1SgBBI6BKst3Ag6wrzzIfMs6
         BcudHjovrOv6VHt9XziQ5yKUZZLYRr0d/4qhPH/GKZ0OlepN6GThIWjk52KQUo053RGA
         vQm0WUzd1bWQXv7Z2MANjAfoXcTEqqEcK/FA/IUBn89ghSszpbPWHczaGI16VRP+wcHj
         SZWIP91+Auocc9VxVWh8ZDk3tpt57NeKxzuRfqL9mbbuYGf4JioF3pLZ71q+v2nV0MhF
         OpKYZ3bO9YMpovu6xX8A8sthFidL0f31k5KUjD/J5WBcGVZQ8wyzS+3l+LsNp+MiZ2ET
         DvBg==
X-Gm-Message-State: AB4q+uG6uDps8gqa4PKKvNKFultLC4/JmKwjhYR6OiXKLo0eBx8d0tXY
	zTRAouVK1LZ+1afKCQRwxH5MhzFWDob9wvoHhsUW+BfEDqu6OvgfNT2XqVqmnEri8fAC+d94gnG
	DA3TuSJXP
X-Gm-Gg: AZFdTZd3MMM4Go2QAaATgF6ue/44gNEtAbqDwPrbvKE+6MT4V6Dn7Bw27H2Gq2NB1vL
	nldn9/H9SIA4DIKgZYINeP11xzauM8KOm1/98xr3wNmyb26JCtmRZh69CvtxQWDqB5OhBzlWKxA
	4j++0ceLVsoc7aggnSKs+SE/Pcl7EfOSt/JXYjcjq1h+m4fscZJ0tf2SphKYzNsPqEmDXFFNzw1
	OorSEDkZTeWuQKtZYdz5FgYn3Ki45dSJxN6AX0CF6tB4wAoXhrR9/QtklErSwZsXbqDGRTdXpmc
	Iobxt9rmfZGSjx4tm8Ye5iohKbuD3p3tvDiVdAMvK2b4NyXiDcbX/tdtWaD/FYgLjQN7xVUij6D
	ldL6w3JeIgMAW/tFMfuqmvf8WIita37mpc1WT/qle9SCSahtpuwRBg3yvbHSy3h8StEBQjlzNVZ
	1he3Zkzc9dkZrbcRfOCyG8uMWNKKDZuM1CKDZYTzci2iaSZ3TxCarsCnEu8Ud6XhAIfMFFHtJ92
	6nIYlCp7idTHsX4lJClmJsgPeHgl3ZhnpYW1UxyB6Ciks3hmsGfmTJ28APVrduD7QN5RZIOJQwL
	wDvXfmMJWLH5eS0sgacyMorxJPyOe+xVaodybA0od/8VLMJvTa2A8Fh/McQUQUz/os0TVI2SxAJ
	NoaPuO6W0xi5rjOl/tds8CDA5c5bbvkFXBx0NDtwJaHDBwHqu19Ek1DKQJSQB1cqOIPUS2pM/lb
	k+UUuqGBgzNcA/CV/KsllalvXofGvgPUJERhOZMLwvBfYeirs12ZTRVNskXmQY9jeCr7g6xHH6S
	AspE7UVAhSHnFOGNYfRN2c0edlSP194sBXSqEQrJbc877CeiBYIAmYQSJMOan/kJPdP2n9Oz+Gi
	xRhv7qijIia+Kyb+nS0w/g++4VlDqh3B0lv6p/V4IToPRrJ0TQ5OZQUH5EcMjTI=
X-Received: by 2002:a17:907:d0b:b0:c50:8612:d441 with SMTP id a640c23a62f3a-c59ea8266bdmr1191423266b.21.1798466055443;
        Mon, 28 Dec 2026 05:54:15 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f789sm781973766b.12.2026.12.28.05.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:15 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	steffen.klassert@secunet.com,
	nbd@nbd.name,
	kuniyu@google.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 1/2] net: gso: give every fraglist segment the TTL of the forwarded packet
Date: Mon, 28 Dec 2026 14:54:09 +0100
Message-ID: <65e4a0a4ad863a8d0147b5d040fd0ca5b3d505f4.1798465950.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798465950.git.julius@bairaktaris.de>
References: <cover.1798465950.git.julius@bairaktaris.de>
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

With rx-gro-list, GRO chains the packets of a flow into one
SKB_GSO_FRAGLIST packet in which each keeps its own headers. Forwarding
decrements the TTL or hop limit in the first header only, and
skb_segment_list() copies the MAC header to the other segments but not
the network header, so all of them leave with the TTL they arrived with.
A DSCP or CE mark set on the way is missing from them as well.

Copy TTL, TOS and DF, or hop limit, traffic class and flow label, from
the first segment to the others in inet_gso_segment() and
ipv6_gso_segment(), which already rewrite the network header of every
segment. GRO chains only packets in which these fields are equal.

Eric Dumazet asked about this in a review. I confirmed it on an IPQ8074
router that runs OpenWrt (kernel 7.3) and has rx-gro-list on its LAN
port: of a routed UDP stream of 4000 datagrams, 37 to 78 per run arrived
with the TTL that the sender had set. With this change none did, over
IPv4 and IPv6 in 3 runs each. The selftest in the next patch fails on an
unmodified net kernel and passes with the fix.

Fixes: 9fd1ff5d2ac7 ("udp: Support UDP fraglist GRO/GSO.")
Fixes: bee88cd5bd83 ("net: add support for segmenting TCP fraglist GSO packets")
Reported-by: Eric Dumazet <edumazet@kernel.org>
Closes: https://lore.kernel.org/netdev/CAL4Wiiq+z9rcCXUWyscc1=EJPaDwvHBNbXRbFunSurVy2wiuew@mail.gmail.com/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2:
 - Read SKB_GSO_FRAGLIST at the declaration of the flag. v1 did not apply
   next to the pending "net: keep the TCP fixed-ID flags on the header
   they describe" (NIPA).
 - Shorten the comments, and say in the message how the bug was
   confirmed and the fix tested.

 net/ipv4/af_inet.c     | 14 ++++++++++++++
 net/ipv6/ip6_offload.c | 13 +++++++++++++
 2 files changed, 27 insertions(+)

diff --git a/net/ipv4/af_inet.c b/net/ipv4/af_inet.c
index 5d03a9149b40f..4dc5041c6656d 100644
--- a/net/ipv4/af_inet.c
+++ b/net/ipv4/af_inet.c
@@ -1364,8 +1364,10 @@ void inet_sk_state_store(struct sock *sk, int newstate)
 struct sk_buff *inet_gso_segment(struct sk_buff *skb,
 				 netdev_features_t features)
 {
+	bool fraglist = skb_shinfo(skb)->gso_type & SKB_GSO_FRAGLIST;
 	bool udpfrag = false, fixedid = false, gso_partial, encap;
 	struct sk_buff *segs = ERR_PTR(-EINVAL);
+	const struct iphdr *iph0 = NULL;
 	const struct net_offload *ops;
 	unsigned int offset = 0;
 	struct iphdr *iph;
@@ -1424,6 +1426,18 @@ struct sk_buff *inet_gso_segment(struct sk_buff *skb,
 	skb = segs;
 	do {
 		iph = (struct iphdr *)(skb_mac_header(skb) + nhoff);
+		/* Forwarding updated the first header only. GRO required
+		 * these fields to be equal.
+		 */
+		if (fraglist) {
+			if (iph0) {
+				iph->tos = iph0->tos;
+				iph->ttl = iph0->ttl;
+				iph->frag_off = iph0->frag_off;
+			} else {
+				iph0 = iph;
+			}
+		}
 		if (udpfrag) {
 			iph->frag_off = htons(offset >> 3);
 			if (skb->next)
diff --git a/net/ipv6/ip6_offload.c b/net/ipv6/ip6_offload.c
index 01642900c0fa3..be43e88cd6467 100644
--- a/net/ipv6/ip6_offload.c
+++ b/net/ipv6/ip6_offload.c
@@ -100,7 +100,9 @@ static int ipv6_gso_pull_exthdrs(struct sk_buff *skb, int proto)
 static struct sk_buff *ipv6_gso_segment(struct sk_buff *skb,
 	netdev_features_t features)
 {
+	bool fraglist = skb_shinfo(skb)->gso_type & SKB_GSO_FRAGLIST;
 	struct sk_buff *segs = ERR_PTR(-EINVAL);
+	const struct ipv6hdr *ipv6h0 = NULL;
 	struct ipv6hdr *ipv6h;
 	const struct net_offload *ops;
 	int proto;
@@ -156,6 +158,17 @@ static struct sk_buff *ipv6_gso_segment(struct sk_buff *skb,
 
 	for (skb = segs; skb; skb = skb->next) {
 		ipv6h = (struct ipv6hdr *)(skb_mac_header(skb) + nhoff);
+		/* Forwarding updated the first header only. GRO required
+		 * these fields to be equal.
+		 */
+		if (fraglist) {
+			if (ipv6h0) {
+				*(__be32 *)ipv6h = *(const __be32 *)ipv6h0;
+				ipv6h->hop_limit = ipv6h0->hop_limit;
+			} else {
+				ipv6h0 = ipv6h;
+			}
+		}
 		if (gso_partial && skb_is_gso(skb))
 			payload_len = skb_shinfo(skb)->gso_size +
 				      SKB_GSO_CB(skb)->data_offset +
-- 
2.53.0

