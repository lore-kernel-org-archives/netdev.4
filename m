Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798690479;
	b=ABnN3YAxa/+8tiC70S3x17TGzeWcYyUUpQQ8jFq833RtWxgQKRcrJlEAqZZ/P/uv25ak
	 xvHN0VXpMVwrfbebQ2HAlKxOwsiITaR2HWtD70ovFxOZJ7/ErO/5/dvYXY3/6kEMahu9P
	 SVKsuVgAiAVoqbhakuaB2wfm0GUbeqiAzvLk5amyneltIQq29mZaSB/Vku9GddkU2eVcC
	 9sMCzb0qCf8SZ4+HPukh1K264nA6SX7AuG5o8DQa79lfbAFB57jn3DL3xIjs2Bg6g8oi1
	 YS+5CrrEKVYl1oSS2FI76bgCkX36jQLmsOlPIRf6TX3zmPtv+koPZRzPlMTYiQWof7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798690479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4Or3YxNlhFM9E6A4s3pW4ZO57vLoicCEz/9t2cjrHjM=;
	b=JREoWo7OfO7uQ8c/3o2m/80tPU4A7XeL8XBvuJi++SMm/n43DCwjAXlfPQKHQMUg3vkC
	 mQX5MVhEGYbKzL2BBnLsICVX7LpvAiWuYD70kSeJNm/eFRYJRnYVpuYAaHxNS3vxSfYj8
	 ihGkEd2pItdStYt3BUB6qn18K7Lgx9bKonKT+HiQlY0hBPnrIv6eKuvu9gV1t1uZQo2gz
	 C9BDqzbeXoggrB1TcpNV4qgR1RUbO1ltWguWNRGDPSPRe4y9vhWFnN6Sv0+Hc+uDydJJF
	 VnUIdWgVaCbDBt9Wh2PnwlPZqikUu164Z/qNtDe8zVo0VB3rVVFNViA0aMyilVmlVbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZJ2/y5Md";
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DEE8606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 04:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DEE8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJ2/y5Md
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-68253fd6136so2568140d50.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 20:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798690478; x=1799295278; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Or3YxNlhFM9E6A4s3pW4ZO57vLoicCEz/9t2cjrHjM=;
        b=ZJ2/y5MdU7qihuFjaUIJXe7MApFb0SsY/qhkDXx+/3AXmJm7I00tq6Flpj/yd22T9J
         VzXX+BY8KdZ2UJUsHoABJRzgHrXAsrJHp4BLVHpFkCSddbpegZNZxalIBJ6JhdqkDd5c
         ERnDjXbkF+19N2EB6a/Xj4A5AT7dCWuScL3OGRX22UOIcvUT6CPuzm8fFJglSlKupwGv
         XfffsQALpnZv27pLSBpAByDE0ftfBqvWsEjLqfyG0+DC2po7NQ1i5637Lcy2ts5Z5qys
         +wraAhMfMgO5Z/y14IFuLcGnP77X/+TyDEAqYHdOefUNK8SUUmY83vuhb4Jm9Uy21EVC
         /B8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798690478; x=1799295278;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Or3YxNlhFM9E6A4s3pW4ZO57vLoicCEz/9t2cjrHjM=;
        b=kx6LjaWp7pQtk+r5vcRUIJELBqileYuOEcQNmujs/XB33rRXIBvb0uE6ZQDUxyYZ4b
         Vhfct1RTHecmZ237VKJSwreXNilcISvxau8MtAJBwf714VdyIXu4E4bTFfcWcAHqhNre
         Eok0rxKySfrWteNzq2OnMhweDnJp45PJvlDpGHtVFjgamn0SVgv+5T6ypez+DbwDdge/
         4hdq0EdAjR2j5qItgaMUobp61b2zQj/SmplfYKJVfLScCFHfIKD3O2ha7PB0Xz8or9GN
         1jVFT3qG4StOrMpKgOt2epAb4XO1iP5uSN5uSf//pxQYQySAHeBV+85qWcjkabwsqezU
         gRBA==
X-Gm-Message-State: AB4q+uGrMJ6rFxROtcwyM5XM/cz5cy1CFE1mMtGJrnN5XlzvSk4qVrbc
	0fKxAyJBGwX2sQzGjdc+J33/TqUARCnYquF1Jy1UsMZSucvvQwLbeZCEs21scyuEbCnEhA==
X-Gm-Gg: AZFdTZdOWR3t/aPCmXxJl5NLCkB8++4+0gXO2He4hNMcR++DkWfSp8joI93+i+iw2UO
	4pi90h+2BbTu9fwtM6bYuGZLt7ZkBWgnJvJL8KJ3OLM/MOmrc2Gk48tzk2uwf1TTX/CZ9Rwm1La
	728Rvj0l1adRx9ONc5KH4dYYIuq1uUpUC2op1kehELFkU1toC74Z9TdKT5JyVep8nKdxbxoaRJN
	5J8Fs0BYHSDT4N8swSL9xkRX9EsPae0mMXpsrcfu/FhIyqZ1+fDhez5P52/ErZ3pUluxTkUaotr
	YeS03iYlgwb3VP7XVaji31FfzN+TjH+TQYqY2EMdijDKcu/beqAByurbXqfixCHvyv0Wyfj7nB5
	a2L0Ny9i/dyWGux4JsNrauO2IaJheJQ0n8dlZKKDd+DB5zh4ezYj+6ZrDbKAqw6WRDjrE42fILu
	U6ATpDXkLkH8DGrzOxtn77OSc1fsFiRNCfeS9oyKgGb912gyeG92Ugdrc/CL4hv+bOGr3FKj1Zm
	M/+WTBPuhKGGEDZgucS6DQ+lh2JWWiZfMNj7//2yF2Y4f49dYA0wQXDzqj7ZWcn/PRsk0dzEtLd
	r9G8SSlpAc4AMe4YYwWgS4yOniX6U72eSJmtXeHokfP2/GD7WhKOXmkdKzyPkwBa/pnYBMi3NoE
	=
X-Received: by 2002:a05:690e:118a:b0:67e:9b9c:e8bb with SMTP id 956f58d0204a3-6820eb2a418mr8454475d50.47.1798690478156;
        Wed, 30 Dec 2026 20:14:38 -0800 (PST)
Received: from VPN-156-211.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94d6818sm16646864d50.16.2026.12.30.20.14.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 20:14:37 -0800 (PST)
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
Subject: [PATCH net v2 1/2] tcp: condense reassembled skbs
Date: Wed, 30 Dec 2026 23:14:26 -0500
Message-ID: <20261231041427.10745-2-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231041427.10745-1-juanagusnicco@gmail.com>
References: <20261231041427.10745-1-juanagusnicco@gmail.com>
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
about 4 MB, and they can repeat it on every connection they open. This is
a problem because most servers stop reading from a connection when the peer
doesn't read their replies and the packets then stay in the receive queue.

Fix this by copying the data of skbs that have a frag_list to new pages
before they are accepted above the limit, if that uses less memory. If
the allocation fails, drop the skb. Leave skbs that would need high-order
pages as they are, only GRO can build those.

Fixes: 76dfa6082032 ("tcp: allow one skb to be received per socket under memory pressure")
Cc: stable@vger.kernel.org # needs changes on 7.4 and older
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
v2:
- do not copy skbs that need high-order pages, so that BIG TCP skbs are not
  dropped if the allocation fails (Sashiko)
- use skb_head_truesize() to check if the copy uses less memory
v1: https://lore.kernel.org/netdev/20261227210458.69889-1-juanagusnicco@gmail.com/

The notes below are almost the same as on v1, I redid all the testing after the
small changes and updated the numbers.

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
The attack took TCP memory to 3771 MB without the patch and to 437 MB with
it, with tcp_mem[2] at 383 MB. I also checked with KASAN that the data that
is copied arrives intact over IPv4, IPv6, and MPTCP.

I also have backports for 7.4, 7.3, 6.18, 6.12, 6.6 and 6.1 and tested them
with the same results.

The changes needed for stable are that 7.4 and older do not have
skb_head_truesize(), so the check uses SKB_TRUESIZE() there, and 6.1 and 6.6
do not have skb_frags_readable(), so that check has to be removed. In 6.1,
tcp_data_queue() also has to call tcp_try_rmem_schedule() before it makes
the exception for an empty receive queue, as later versions do.

 net/ipv4/tcp_input.c | 54 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index ac236ec958a8..ef555d0d1f57 100644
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
@@ -5767,6 +5805,22 @@ queue_and_out:
 				NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPRCVQDROP);
 				goto drop;
 			}
+			if (skb_has_frag_list(skb) && skb_frags_readable(skb) &&
+			    skb->len <= MAX_SKB_FRAGS * PAGE_SIZE &&
+			    skb->truesize > PAGE_ALIGN(skb->len) +
+					    skb_head_truesize(skb_headroom(skb),
+							      GFP_ATOMIC)) {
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

