Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528826;
	b=F5ATIjPSE167umkNSS2qIx/dLvNO48YkOuaSq6rscJPXks0WAhZQflJdPryE7afUqu2s
	 2E9U4tE/vP3kI/Sge5YOLvq+PaKY10iPjeKqtPO5cYZcDptBvdg0CUdg5PQ77LzawOegJ
	 A/59mnwqzUQxwC3Dc787yE8J/W/nlVuPI1Gu0e1pwTa1z5gqCQiaw+gz5NdlYjLlvD1XD
	 Q7jX+qQziMXar40AbqdVfiK4M1M+EN4dC/hz6slCmi7irE1H3iTAw9dM06NNaQMY5OPer
	 D9KIKN5wRkkjgVQwZXPxdRGdkjN6o2Zbg4YvrbMkaKQG7xVEz1y26fcsPNFqwgZCwDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zEetC7MvudaHmizy6fYjrCH7AafnC2+9MAJWFSFRlLk=;
	b=QP+G5kl3Gkn17UqtKxJJMp1QSTb7CYciYy/r6MggEx/h+th9FH3BL5CJWQxI4Wb8ihWm
	 gR/IcsixRiokbczllZmiOV++DpLd0PQ7J4cQjSWQhDzPPnH9NXiiyjm5qMBs9f9pndSp/
	 5I+QlyMmk6UmMAsmL9xgoSVKQcgx5s9s/a98KjjDHau93UeMcngJl7qmn7G5Ompqao7ll
	 SSw9SDZkINuLmo1A1K/6Ox63re7g7OwRFSX+SRPkEadACYo4GTyNJAzxHplVT2U/Ocmmj
	 rfmT8BWxAh5LbukSYc/nNEaQSIDMneSh0VALbbXcnGuRopmPjO4ByyUq+jDAJiVBlxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JnnD5Xi9;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08324606A685
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 07:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08324606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JnnD5Xi9
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f77259413aso31238435ad.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 23:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528825; x=1799133625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zEetC7MvudaHmizy6fYjrCH7AafnC2+9MAJWFSFRlLk=;
        b=JnnD5Xi9tFptTqBEr3bXL+e9D5dTsftAme9YE6idh8T0Ie1Qsi8sz/aicVvkEhOEGb
         otMImk/tVrCDoceksjE5MbSAVhrj8RsMh1y9U/E4UlZsVsxXN1jE9lFNGKlaXeGzeV3n
         oe0Mdrec+5qT2ECVWC6R9Hy/l2ExJ3WgbJiHmy/71IGC68Pecqur3Yu5GdeQ6OcwWG1T
         Nt9pQUkiUshKJgRxEHthUsKZesqgMconVdq1pLOlygqgq8U1ufhmFyhseDCkkvMHNuC9
         JpglpfS2TROeE1zrp9Tfjr2cHCQwRoMuReNpSMeW4JoGNbmPyJMJSQV3oJ431jkN6LE1
         4ZiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528825; x=1799133625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zEetC7MvudaHmizy6fYjrCH7AafnC2+9MAJWFSFRlLk=;
        b=PsPp95w44ZrTodho2A0Ky2DZnH4OFCo2/HyWpRSDh789kZdNGOvkvi7v7iDM3MErlL
         lcNOjRtD7lfoa6Fs8gk1QnmUh0oOPc/t9EbUw9BIcH3ccZbU2L7aqomQlqj1Xq6hVlFR
         FHbzSo0usV7XsI3U9f+wGIIuKe8d11YYiIQjwTy2QnPCMDo4zEM7CJmZ3HiHTH669CfL
         Hu46kTMJFzZqVlJTCKHVO1eCPBkkk4ILzFLv0wsMW4NU2j5t1yTb2fGMCsZ+y8b9u4z1
         yjXt3gzYU1d+fuwFZHJdpmP9L48Csly7n1bYyh0FWSmVhmA+l1+QhTzB1dJ3pVnEmE7i
         3YKg==
X-Forwarded-Encrypted: i=1; AL+hErEKJtpTBy7xo4EP/uWD4Q0Z9jh+2ixUCn5uzfpMF3xsH8L6rMr1vqq91+hySVCJEoAegxWqiyM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfCuRkOyBOZebA9lykq4uo/VYFDwkxsMaJJURa4Uj+C4KypGKt
	RUauB8FpAtFHJIIIjoJO1raQMRHja2cWJcOspSHFXE0VMf190bKc/sOT
X-Gm-Gg: AZFdTZeLfioCppocS5eb1va3ekP6O9H40qIOXo7vWMxUAwYA5IhsL2w87RD8Ueb63YP
	jQDWHn2HpSkz+CE12Z7ms6wCMou9Ney/gosao4LxJwXkqMj9UbkRh/4/cbeeNc02PUUJ4y3o3Jc
	5lwsBUN1Coqkoos5KAi0TH9SWjiWrv1pygEWeBvPyhcX/okjnvIAlqxXcuFPtXvOou2Snv74zW2
	DdGnCDGEvZQ0UOHnJ86lVIKXMuKkIqzmT8N+6AsRf8/1CTUGLu0OhijFjBPhx6GVpA11OTPSiCX
	0YngFFDFaj+4M0EsY2Pg/mDKFRDxPrqXEymM54kDRFUnQ0elpyxlF4woS72odJn/kxN/X51AGC+
	VfA5INpO7tbODgwCi+5Q+1JJk/k4hqbwkqGQH3nmDbeClQ2eJwXIY4vBoWPuJegbWF1HjMIvVQ4
	P3fPEneaQ3TJrZK3EGM9UrqbCGLz3X5MAnFU+whdhrh26eQ2+XcKljQPuSB2b+cD5JW/jR3bt19
	oqRI9lII6q4UAAluhpuwiJUCdw/Lo7vAUiCmmEd7HvqUVR8WcHBxUX4roM52NeY20sB5i+WJuyq
	I37rkK7Wtuc4AtHfgSgYIY5WYOrSDmYVQ2hoW1ZUQ40GTzDWWT0k7P0fNSpOwKvpu18=
X-Received: by 2002:a17:903:943:b0:2f7:2f2e:4286 with SMTP id d9443c01a7336-2f772325eecmr175788485ad.24.1798528825300;
        Mon, 28 Dec 2026 23:20:25 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c58b880fsm82071825ad.15.2026.12.28.23.20.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:20:25 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net 1/3] vxlan: drop the skb state when the encapsulation is bypassed
Date: Tue, 29 Dec 2026 16:20:11 +0900
Message-ID: <20261229072014.143-2-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261229072014.143-1-sbfmt06@gmail.com>
References: <20261229072014.143-1-sbfmt06@gmail.com>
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

If the remote of a VXLAN device is a local address,
encap_bypass_if_local() hands the packet straight to the receiving VXLAN
device. Unlike a packet that goes through the tunnel, it keeps its
conntrack entry, route, extensions and mark. This has two effects:

If several remotes are local, each of them gets a clone with the same
conntrack entry, which is unconfirmed if tc act_ct attached it on egress.
netfilter treats an unconfirmed entry as owned by a single packet:
nf_ct_ext_add() moves ct->ext with krealloc() and takes no lock. If RPS
moves the clones to different CPUs, the old area is freed twice:

  BUG: KASAN: double-free in krealloc_node_align_noprof+0x12e/0x350
  Free of addr ff11000009cf5400 by task swapper/1/0
   krealloc_node_align_noprof+0x12e/0x350
   nf_ct_ext_add+0x170/0x320
   nf_ct_helper_ext_add+0xe/0x60
   nft_ct_expect_obj_eval+0x1c5/0x5c0
   nft_do_chain+0x28c/0x1700
   nft_do_chain_inet+0x183/0x3d0

An unprivileged user can do this in a user and network namespace.

If the two devices are in different network namespaces, the conntrack
state and the mark of the sending side are used on the receiving side. A
"ct state established accept" rule there accepts a packet that is only
part of a connection on the sending side.

Scrub the packet as iptunnel_xmit() does. Do not do this in
vxlan_encap_bypass(), because a path MTU reply needs its tunnel metadata.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71.

Fixes: 9dcc71e1fdbb ("vxlan: Bypass encapsulation if the destination is local")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 drivers/net/vxlan/vxlan_core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index 33a5fabfe7b..e0dbb266e7c 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -2376,6 +2376,12 @@ static int encap_bypass_if_local(struct sk_buff *skb, struct net_device *dev,
 
 			return -ENOENT;
 		}
+
+		/* As for a packet that goes through the tunnel, nothing that
+		 * the sending side attached may reach the receiving side.
+		 */
+		skb_scrub_packet(skb, !net_eq(dev_net(dev),
+					      dev_net(dst_vxlan->dev)));
 		vxlan_encap_bypass(skb, vxlan, dst_vxlan, cfg, vni, true);
 		return 1;
 	}
-- 
2.43.0

