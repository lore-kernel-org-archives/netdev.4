Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405514;
	b=l62OGNXbQEPNLZZCpdBPiI+fetUVwoFZ4itqsCutSzGNP4saI+BIWuO/zUryE+8XBZtZ
	 4g34mgV4sEhDN5waphxzkv+eo4e2qXslZukQpXHub06O3IpWzEoJoL53qAY4ih2195NVj
	 2gmA4rhgsvExnGzcyHUEAAqoX3XvzwzVjghPcdd/H3zP3MdNq7EALM0Ovfusaoe9zBKDc
	 TpCeGKK9ReQ4L1keuhmLQ252diUw/ECv7yaosX379Yaz26ALsx0CBPvHKyFiFwhwTgMM5
	 sARkNnsz+dW76zXdMmq6q4D5zuLjrlurRbFj/dLVZVYrpHaXYO8W6EzFl29jtmAbxag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J5dIW/wTOT38ZoDGxwgL+40y1RAzzSJHKQkEW4iBKfc=;
	b=ARB3ECPOEdFOobaZ53Al2fACY0XsroqLnCP45+RMn/wR4/6oeHQZLtVqUIQfQgD6YX1c
	 MQZSjU41RFvFR1D7e3McYSwThNLCgc2znJKYAawd3zFatRBq6rIsHhGS/A7z7xLSPZX9n
	 LPIDoGpoYc/TGaSQd9eRlmqvMp6N3EzYu1FzfHg5kjc3atsqBJI3WKqzNOwCLNM79dexO
	 l7x8qZuzezQzc98pUTxWS6NZo3uc4exH8nICxdoaQnuRw5q3vQ2qCfrfp/dhEpJqGfK6X
	 usITC2U2o/VoGnzsYPvVtN+ZOw105yQiZbIBm6LDD8cJz9e3sHJsgt1J4GF2zmsjgbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HChh+E1d;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88424606A31F
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 21:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88424606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HChh+E1d
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b9694f4fa1so4095127b3.2
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 13:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798405513; x=1799010313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J5dIW/wTOT38ZoDGxwgL+40y1RAzzSJHKQkEW4iBKfc=;
        b=HChh+E1ddC663Qz05mYGfVSrczqzJYGNpUo63nP++29cfSNGY9gFaAE/c5pN82w7i6
         N2pgwv91tUWhyokZQLhsCfYjga0VhRO/PIdlF90lmD9DHlgwIqbAO55lkX0tgw5/ViIc
         Xiyp9gfg6WBWV6bDbSZXMCcm4jBWB8lPAPlBtG16GWYzRZqJj3U1w61g2agrBZbAAGU6
         dwZen4UCXHGLc/vC+xi4LZPlLK+U4uBIDQQqIcu5kBNuW4nAd7/lzLCC8ohWusszI95Q
         Btx4b5UoAqGM11Gxu3atd/vfrWmZSMYAM6aIC2aJFOE5JtMtOUx/5OMiHyijHwcjkxtC
         yMrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798405513; x=1799010313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J5dIW/wTOT38ZoDGxwgL+40y1RAzzSJHKQkEW4iBKfc=;
        b=uB1FnNjqd7wNU788RHfvbqK66kxn5WvvAjO6A6zQYHt1O3NXwJDv9HK7egQoMFnaqc
         q+a3ZBfRRk/VYVnEXbMRzox/vhFRF8pDckZdNgv8TwMTeEWjMpjRPv4Rw6M+29k6o6mQ
         FIZlSY6EOUakaaufl2a8PWlbgXJ64e+99cFEY4X/iDOVARk12Fd0Jjmd0a1RTJC7bkm7
         5MQVUAji9eWQkS3eDu1zOT/J3ZQsPxFlJ4lMUXs0vyAjzwO9AQAz2CZfVgvOpZI4KWQm
         /ojTZIqqYl9qStw0uRgEer8UiJ9GWm5qQcgbisORTpiVAAhMQPBBj9OSKU5X6uvCibG+
         1nvQ==
X-Gm-Message-State: AB4q+uGZ/+hqibNOva5xczvnTK+cv7XLNhgEILMUZDXAEDDT/ifKCkaH
	mP/Y1mE1DFJ9BoJFt2OlndE0DRHlKArhcw0VyMcebHY3uoHO5adG7bHigU0+k6Nhd0nO6A==
X-Gm-Gg: AZFdTZe0eFc422LlsXRtoBS1rtDrmC6e4ugv2u4yI64FfbzEDoHpPVy6sSJwecUi2hE
	Le97BTxndP123graP9aqWz25PhhJskPnDEU6HNGE9uGDZxnOgQRHMv1EGo8OOortbBIxivhLkVc
	e8BOyDOfubcnNMxqNjpUToyM68pXH7PXdLgpAmf6u0npYNspepfqu0jCtBlSqgNoT9AYe5nDu8I
	Cn4bckXZUhGzG0HA1Ks4kV8mNzBOaFticsbCeyT/NnxFmNHFseNZzEUFe7twt5+KSoFlNYbBn4R
	kip9LXqnFvV1ly5mlbQXZ68hhEDU3MU2ZwxBSorKmFOXw9GTiOJYEmOKDNFKxI2Qa3W8zZQPlex
	672N2NTqXzZKaz5ggMx+NqYdEk/9IQblogX8jdRzRDON6eXdZFlfazVBIMmZj19yfESAwOJyRcu
	CydXPvBrMMYZ8UfqCZDK2ggsFYODnM3TRO6p43F8QV4N3nqsio8rs6vTd+HfVh1+Mtpp7vzRKwX
	vVuDBC9pa1ghD/OQeHSc7rvtBEozAmOUMpPlcNy68nduYNYRG3q/7cyFpe4vr/1M4qinMajiWS2
	w5LrN5vOxdZrFlwM22Uq0PFw6hQ1pa7cJl/RyD0s7KaNR3h7r06ozPfzgXhn1HYUm4TcEhqZX40
	=
X-Received: by 2002:a05:690c:e007:20b0:8b7:afb9:ca03 with SMTP id 00721157ae682-8b9192c5e32mr29996197b3.17.1798405513217;
        Sun, 27 Dec 2026 13:05:13 -0800 (PST)
Received: from VPN-156-211.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd4asm113343817b3.5.2026.12.27.13.05.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 13:05:12 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: netdev@vger.kernel.org
Cc: edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	hkchu@google.com,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>
Subject: [PATCH net 1/2] tcp: condense reassembled skbs
Date: Sun, 27 Dec 2026 16:04:57 -0500
Message-ID: <20261227210458.69889-2-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227210458.69889-1-juanagusnicco@gmail.com>
References: <20261227210458.69889-1-juanagusnicco@gmail.com>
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

tcp_mem[2] sets the memory limit that all TCP connections on the machine
are not supposed to exceed. Once above it, tcp_data_queue() still
accepts an skb if the receive queue is empty, no matter how much memory
the skb holds.

The peer controls whether the receive queue for their connection is empty
and they can send tiny IP fragments that each make the kernel use about 1
KB of memory to store 8 bytes of data. A single packet can then hold
about 4 MB, and they can repeat it on every connection they open.
This is a problem on servers where the peer can make them stop reading
the receive queue, hence not clearing the packets.

Fix this by copying the data of skbs that have a frag_list to new pages
before they are accepted above the limit, if that uses less memory. If
the allocation fails, drop the skb.

Fixes: 76dfa6082032 ("tcp: allow one skb to be received per socket under memory pressure")
Cc: stable@vger.kernel.org # needs changes on 6.1 and 6.6
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
GRO can also build skbs with a frag_list, from small TCP segments, so those
are copied too.

The alternative to this fix is to drop skbs that have a frag_list instead
of copying them. It is simpler, but a peer can keep TCP at the limit on
purpose, and connections that receive fragmented packets would then stall.
It isn't unheard of though, the XNU kernel drops every packet once it is
above its hard limit.

I tested the attack between machines on different datacenters. A 4 GB server
with Ubuntu 24.04 and nginx ran out of memory in 48 seconds. The OOM killer
killed nginx and it stayed down.

Also, the OOM killer does not count socket memory. So it murders any larger,
innocent process before the one under attack. Pretty nasty.

I tested the patch on net c7e9456f54e0, in a VM with 4 GB of RAM and nginx.
The attack took TCP memory to 3771 MB without the patch and to 440 MB with
it, with tcp_mem[2] at 383 MB. I also checked with KASAN that the data that
is copied arrives intact over IPv4, IPv6, and MPTCP.

I also tested it on stable branches 6.12, 6.18 and 7.3. It stops the attack
there too.

I also have backports for 6.1 and 6.6 and tested them with the same results.

The changes needed for stable 6.1 and 6.6 are that there is no
skb_frags_readable(), so that check has to be removed. In 6.1,
tcp_data_queue() also has to call tcp_try_rmem_schedule() before it makes
the exception for an empty receive queue, as later versions do.

 net/ipv4/tcp_input.c | 52 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index ac236ec958a8..4cd4f46f0f27 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -5707,6 +5707,44 @@ void tcp_data_ready(struct sock *sk)
 		READ_ONCE(sk->sk_data_ready)(sk);
 }
 
+/* Copies the data of an skb with a frag_list to new pages, to free the memory
+ * held by the skbs in the list.
+ */
+static noinline struct sk_buff *tcp_condense_frag_list(struct sk_buff *skb)
+{
+	int headroom = skb_headroom(skb);
+	int i, err, offset = 0;
+	struct sk_buff *nskb;
+
+	nskb = alloc_skb_with_frags(headroom, skb->len, PAGE_ALLOC_COSTLY_ORDER,
+				    &err, GFP_ATOMIC | __GFP_NOWARN |
+				    __GFP_NOMEMALLOC);
+	if (!nskb)
+		return NULL;
+
+	/* Keep the headers at the same offsets for skb_copy_header() */
+	skb_reserve(nskb, headroom);
+	memcpy(nskb->head, skb->head, headroom);
+
+	nskb->data_len = skb->len;
+	nskb->len = skb->len;
+	for (i = 0; i < skb_shinfo(nskb)->nr_frags; i++) {
+		skb_frag_t *frag = &skb_shinfo(nskb)->frags[i];
+
+		if (skb_copy_bits(skb, offset, skb_frag_address(frag),
+				  skb_frag_size(frag))) {
+			__kfree_skb(nskb);
+			return NULL;
+		}
+		offset += skb_frag_size(frag);
+	}
+
+	skb_copy_header(nskb, skb);
+	*skb_hwtstamps(nskb) = *skb_hwtstamps(skb);
+	__kfree_skb(skb);
+	return nskb;
+}
+
 static void tcp_data_queue(struct sock *sk, struct sk_buff *skb)
 {
 	struct tcp_sock *tp = tcp_sk(sk);
@@ -5767,6 +5805,20 @@ queue_and_out:
 				NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPRCVQDROP);
 				goto drop;
 			}
+			if (skb_has_frag_list(skb) && skb_frags_readable(skb) &&
+			    skb->truesize > SKB_TRUESIZE(skb_headroom(skb)) +
+					    PAGE_ALIGN(skb->len)) {
+				struct sk_buff *nskb;
+
+				nskb = tcp_condense_frag_list(skb);
+				if (!nskb) {
+					NET_INC_STATS(sock_net(sk),
+						      LINUX_MIB_TCPRCVQDROP);
+					reason = SKB_DROP_REASON_NOMEM;
+					goto drop;
+				}
+				skb = nskb;
+			}
 			sk_forced_mem_schedule(sk, skb->truesize);
 		}
 
-- 
2.53.0

