Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509150;
	b=nnWp0Rdi/GQqrC5n63Z2R9qa9MpVYJPkcmehWiSosLMlt2GX+BMHHLBVlwvrMUEEISBL
	 gohMqj8xd/3xkVtD2LPSi9ukU6nnhKkb8HGOKEu29cpwQF/UvUrR1leTJYgfc6yQ7ISjj
	 yYjAL/h8x1jRvBV7Fwz+X+tIMNHuaBjIvNvoDqH6R2TQAqELEpAOhC7Oav2/VaUGmoukG
	 qge3DdIYNcAjb+5T8kRi8HNH8t01rkpiZwrY0IHdXrI2t2FoZzqQ/AlmtsbcGTO+RxPmS
	 JvQ+EScZRmKwlx30LiLnanNJ4PchLuN7SmGrfXy+nxQ1vZIYQD1BBtr4qaB7I7HfSFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AwFVH30PESufwCidKh1QAdVCmIeGFD3sUKJGsHi96Hg=;
	b=KBsgNrDo1cnDZ4Of+QfnzZ0xz0aNLojYREEpDXD690Gn7ayowIJo03rS21ezWSReTVhh
	 zqn6iczdl4hdUnqVfSyz3EplZIsO9eLx3EPPVLGgQ9qGRC1kARQarrpyDXDBNnP1N94yu
	 GNbZpcBcvHrrCXaALBbE8BmJ43WNo8V+A/6VeQkqL+cF1sumEnmXmcdp/JB1m5W/kb3JM
	 HbsxUY8hv+9TK9quHJwlThWoumC7WFwFYskm8GfRXHkfUTNkyt6lYe+ROc5/04yDFWkrU
	 glHbVu4zpj2K9lixnHAt4jv/zv98NWSlCxVoW2RIxIBjQyYgeOWTFXTvEXflCAl2qzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Evk8SMFb;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69764606A330
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 01:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69764606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Evk8SMFb
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cd69954c755so4466766a12.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 17:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509150; x=1799113950; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AwFVH30PESufwCidKh1QAdVCmIeGFD3sUKJGsHi96Hg=;
        b=Evk8SMFbY2Cax29u/YdH3GXEJSEN5SAKnhr1d3ZQWTQgCU+4yFsdBxGGySSvOLH9V2
         8k/abUJqRwdOQQY+h7ybiLNUGUC7YYENW41CPiab1RRC8+mvJcZ4yUsBmGF61GX3Xrkg
         TmWnVrB7zuFbzt+vYXUxaqd/wFJguXWjZogb7A8MOEEVFmWZ9fRFnuQqotDLsxe2gNpC
         50AnqjJ0TjVkIFp+qLyUxG0ae1terFy8MH8T673MmrQJpNF9trOZrxBQ0va3VdASvePt
         znTeEbiJh04xVmC1cguOi7nf/w30oQnAvSnaAZw5i0h4U7GdSvkndjP3x5VGxMYWfnmf
         2NHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509150; x=1799113950;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AwFVH30PESufwCidKh1QAdVCmIeGFD3sUKJGsHi96Hg=;
        b=PiKJaxHPH6yKWEheHTncPS6Dyp+0R5b7lpUC5Ype3krXc3Ktx3iKqT1P1CO3LzdJEg
         LAWQXId3RJ7Pi/INcU5E1Yso3h1w4URgEqv8rJa/WS0YlZFh9YN9U4QWu7MIZI7XvyuQ
         NIPAN22ga7zK2fTNqR/ErGSEXzPovlr9hj9oB89d9/l65Akb/Ln9q3UvYXPDF5kaeSJZ
         yrPe4Oj8CHyCykR8FBsJaya9x5F6K67vD5LEL6tpYpP/+KZFO7PIU+2sQAm2jq150fap
         442zqNpq+oghvEeoM5f5Qa2X/gZgYl3y5HCaff9CK17X7GjVzQ8Vc2vKoAcOp1uOOY5X
         T8tg==
X-Forwarded-Encrypted: i=1; AL+hErHY9Pod6U4ddhJySVBn692z5eoVONU2kvfy0NKHq5jg0UUv0M4oSHpJyCaTH61umhiY0L6keZg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVKoU+7q6ZlmEJNUxeS4rVQ+Kop58UIjEsF9GrMYGQjVaYx9Ng
	hKtflxGr3SwZc4YrTTJsOKmjdSEi0IxfirQAf/LTuQc3vODsT8d6kIlW
X-Gm-Gg: AZFdTZegnluV4dQqXbgmXw5vk5xaVhyEUmswRiJzrq4facqJK2VNOVCuiATCFWrCxo3
	e59AUcB0xIddvThl06mWc/vz2HYBhuGPiyDoLjEe8xOdLYBlDYZrD438DG0KgB94hevgHth7+Eo
	EsicNfmXSTfXp3I9oPD2S89QbxrdI38ALdyRlaPj8fmYRxjDiSvbcO75Qt3b3WV3cJdiKqvd3y3
	S/9Fzw9z16YdYFFtYnXynD9PG7ZO5l34YM0MAUQ/dh8vXblmRcdcn4xTBFG4aaMzG+HxVCG3n+G
	F9O7VU81fhlMJfEVcVvP30obeWQ3yoyihlj1zmHsINZKMvxDifeiJyiS0Xhnhf/S82PKufc5KUL
	bMhv4ARGsqSbGXsNLOEovQvSikFgnkuZUjWZa68cbd6fqUcbCSotWcKLcQnkwi6iM2bW+KJDMNP
	33oljejAb2vIFTL2p/Dja6rNOfayx93syCDcNUUMQKqT+Z9WC0vCjO3WNjIHUQcAL88GQJljogR
	zFIexMOlfDkAJcLBfYGIz79XSuAa4qoJpMDTA5KV9Ml4yYNC4qIur5njYXf3GVCs90xZOSffevi
	6ovfCXPC4g/QKQ3fwJk1ME63x+fa0hO6dEO6irT8mc2LA0zTq6sLXlRQIZ64Tcu/zA==
X-Received: by 2002:a17:90b:380c:b0:3bc:3119:10f9 with SMTP id 98e67ed59e1d1-3bc311914d4mr9114532a91.0.1798509149655;
        Mon, 28 Dec 2026 17:52:29 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm50038407a91.16.2026.12.28.17.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:52:29 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Jon Maloy <jmaloy@redhat.com>,
	Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] tipc: orphan packets that arrive from a device
Date: Tue, 29 Dec 2026 10:52:23 +0900
Message-ID: <20261229015223.359-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

A packet from veth can still be charged to the socket that sent it, for
example an AF_PACKET socket, when it reaches TIPC. TIPC keeps the reference
and tipc_buf_append() then breaks the accounting of that socket. It adds
the truesize of each fragment to the first one, but the fragments in the
frag list stay charged to the socket as well.

When the message is put in the receive queue of a TIPC socket, the first
fragment is orphaned and uncharges the whole message. If the sending socket
is closed after that, it is freed. The other fragments still point to it.
When the message is read, sock_wfree() calls sk->sk_write_space() from the
freed socket and writes to its sk_wmem_alloc:

  BUG: KASAN: slab-use-after-free in sock_wfree+0x15b/0x580
  Write of size 4 at addr ff1100000895c294 by task tipc-frag-uaf/61
   sock_wfree+0x15b/0x580
   skb_release_head_state+0x72/0x2a0
   kfree_skb_list_reason+0x1c4/0x700
   skb_release_data+0x44f/0x5f0
   sk_skb_reason_drop+0x105/0x430
   tipc_recvmsg+0x571/0xde0

If the tipc module is loaded, an unprivileged user can do this in a user
and network namespace.

Drop the reference to the sending socket when TIPC gets the packet, as
ip_rcv() does.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71.

Fixes: 9c4c325252c5 ("skbuff: preserve sock reference when scrubbing the skb.")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.
 net/tipc/bearer.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/tipc/bearer.c b/net/tipc/bearer.c
index bad8a513d91..faedbe6a82f 100644
--- a/net/tipc/bearer.c
+++ b/net/tipc/bearer.c
@@ -716,6 +716,10 @@ static int tipc_l2_rcv_msg(struct sk_buff *skb, struct net_device *dev,
 		rcu_dereference(orig_dev->tipc_ptr);
 	if (likely(b && test_bit(0, &b->up) &&
 		   (skb->pkt_type <= PACKET_MULTICAST))) {
+		/* A packet from veth can still be charged to the sender.
+		 * Reassembly changes the truesize and would break that.
+		 */
+		skb_orphan(skb);
 		skb_mark_not_on_list(skb);
 		TIPC_SKB_CB(skb)->flags = 0;
 		tipc_rcv(dev_net(b->pt.dev), skb, b);
-- 
2.43.0

