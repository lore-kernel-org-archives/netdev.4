Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264825;
	b=eHasNbQx9fqViq0/IfW9vUJcYC/cfV+UpW9PNPCOVT9Pht2U6IIuH7L88zb3bw4zyM1p
	 rYPfZtQyiFTQWc9qiyC6RWQsT5PU6TrKBZU5yLibpj86zo3RNN8fLYsWu8GNu47W9OK21
	 VYLj7VPaq5vdyDzVYfcyl/4toDPXMLORdGYA7jFR8XE3igPAFaIPNXyMvyUykqr1Ck7bb
	 JhyNyEtO4Pl+cjfDU1yg/ecwEiNgjuOE7hZZUWmLnrHpHFVX8YggKqQBL5Lh2Iuu/iXpl
	 b828W5hA0XB7zZleORMWtefJvOmlg4uRlCnE8JeX4+oalE0YPsOElwhx2Dj+lQ6HkOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i/a5g4270r9Kl0ebwV6qWUADR+B8Y5ltQorLul0PQ/I=;
	b=KjvhQbrY5y1cO79VsxrBBcVRUps0fZ/WUTXkBXrv3zsVO78CWGsye8K9pytGxwGLJLjS
	 MdWcuHLhX5qIay3sadArvqje3HzlU6UdHRMCbOIttAsjftmuGYeBhTDCuKNqTZQii5jkm
	 8/xacLLxn6NiEqNoksozB7K/oPoWuVKqPUCnCAOttI7KQONQ+95wJ9pxQ/p4E5gy0QMHq
	 JxjB7F3qevHdYz2FYSlE56/+OAzaEsm2TyMILb8cVPHk+Yh3JNf6hBHbidzqxgGyPXJ34
	 KQTUTzpyoUmkahpTVMF5nVS2QTz2imEwY6przbEPHOaMvVkEniv831rL105dZLa2KEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vLBoQNX2;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B2C606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05B2C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vLBoQNX2
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3869f03af6aso248949eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 08:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264824; x=1797869624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/a5g4270r9Kl0ebwV6qWUADR+B8Y5ltQorLul0PQ/I=;
        b=vLBoQNX2uThFYtSpwWISLEcTbTYNJd4uOx70hPGHSPCkkr+jI9kYObFQAAOxfKMpnT
         IxVsgqy3inX0zA4EMqdz7puAN9PVcJCYGYd5ZzsAlfF3mc1CoheCjpKDGrUn8LHoQqZ+
         K/mHMK7wzVXeFnHH5+9Fs0Be4L0tHRvktJrEYJ92ASrOiBYvZ8nzRnfe0Sy9gVYSuPOG
         300LusSAgtXcWMmn9jG989nTI6QlI8Dirs7ZNMl3dhgb374VYg+sA2pnTbEDHzUUz51P
         MI1bzVtDp7eZVn0wTSryDRQAN1Ho1D1GF70yZA7nYgZ7TaRaFVYdnePyw46tOfIHWK7W
         LP+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264824; x=1797869624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i/a5g4270r9Kl0ebwV6qWUADR+B8Y5ltQorLul0PQ/I=;
        b=WfZT/coSblH2XT4aL8rLYnuro0/4mWQQe/5BD8HMvmySGh5FAid3ndcTOhSFhdq5P/
         Vd3QFZlWe7DG6rymsJ4r8HBT0zi0D6p0nAQeRsUKBWnP6Lavy9TJAbpzc2qs5U3NPmcw
         2yX4AXY6B8BNHXJLnqZRE77evl3m4VPPVmtFq4bnWEZ7EGkezFaWeh3uLzvg6Zl85kW1
         TQ9QfpiuznSoDh0tE4R3bXMe4uA/4Ma+q5Wtc7/4rOdQnQLGsipAcKJ2ZG3WTFUDHx6g
         15EqLPRYHRhX8ZLwO+cVLZC//8orCfFBrbajllP3xuXlE5wmNDSPa+rzZkZ/HD9UKug6
         XFDw==
X-Forwarded-Encrypted: i=1; AL+hErGhFhQHPUdxdsr2T5NhgWxuuxug1Uf7Uk6JIlwhTz7iHBhyakDYzxki5ymcLyCStb548JDRtSE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjUNNr8D9UGVhYPbvDFKtztSPHlojfc0/497bEWknh8nLutKIR
	djPLh/jnuccvW+OtvoSDyttj9J4igqiH49KoGBsGPTXH9SpBZWVjvTJh
X-Gm-Gg: AZFdTZfO0oxPPL5WKAaPvcm+/b/vCo/rhS0bhVzA8m1Z4mZPt8wW2Zq3xzf+xYLcdjg
	ozRBgvpxxArl9FGXhveJp91d6ePPDtRLcO9uVnofGvHt0XGzTkLG0aZAPypshcHyPehpY8/dX/Z
	HnvxmmIQv7ckoIl6m3bVSfN7Ec0xBoUNSMA8tRZu0r0y6U6gd574HzLJj0+oE+8qqyHYiQH8jKX
	9tf9ZuzRDm0CW2Bn86asoDOxH/1RuyIA9HHSaggRpAJ0n+n/mMOjvtB2wuqiO6Am8SCyqv8+I6L
	rnLdv77+QiIa0CeMsXXnK6KSO5D42fV/qRGWFLNZhqj710p5noj923ytuZ7tsDq/pS19LBI9A1j
	L5b35KUai7h7jkzSkZcv1wvyCWgqeutZ4xKmmBt2MqxopTu/zSJxHKPHM3+pLSqFolQLIiO5fHf
	KiIL7Ojk1HT4uDfF/fCLw2t2PGnoIJxdoJfml6Vn5sYQ23DIbR5CUHBWT5UeClhFnjtCkvaMb1k
	44ktwlyMA9E/Gc8Gyov4aJEaHHSWiOlU1q5044WRn/8WxYMqv///kp8Lm8KkfJJ6sXRZxtaQVEZ
	IbOkAw6w1Xz+uv47+Avs7c6K7+WOuOtm1B2ypntmaXOPcS7WxH8R3J0FW/NnXTx3GAY=
X-Received: by 2002:a05:7301:1c0f:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-38a372fcbc8mr371432eec.15.1797264823901;
        Mon, 14 Dec 2026 08:13:43 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm25985135eec.12.2026.12.14.08.13.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:13:43 -0800 (PST)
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
Subject: [PATCH net v3 5/5] bpf: clear encapsulation metadata after decapsulation
Date: Tue, 15 Dec 2026 01:13:02 +0900
Message-ID: <3e51e024c5bf5dd4846b440df46011e0c166326c.1797260836.git.kyuwoncho18@gmail.com>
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

BPF skb room decapsulation clears skb->encapsulation after removing the
tunnel layer named by the BPF_F_ADJ_ROOM_DECAP_L4_* or _IPXIP* flags,
but leaves the inner protocol and checksum metadata behind.  The End.DT6
action likewise clears only the bit after pulling the outer IPv6 and SRH
headers.  Use skb_clear_encap() in both places.

A non-GSO packet can also carry an inner header record while
skb->encapsulation is clear, left by an earlier tunnel transmit.  A
shrink without those decap flags, with only BPF_F_ADJ_ROOM_DECAP_L3_* or
with none, never touches it.  After two such removals on nested IPIP,
inner_network_header precedes skb->data; an MPLS push then keeps the
stale offset and OVS fragmentation uses it as a negative length.  Such a
record is not used by GSO or checksum offload while skb->encapsulation
is clear, so drop it on every shrink of a packet without active
encapsulation; adjust_room cannot tell which layer an unflagged shrink
removed.

Fixes: ec20dee2f2c4 ("bpf: Clear decap state on skb_adjust_room shrink path")
Fixes: 486cdf21583e ("bpf: add End.DT6 action to bpf_lwt_seg6_action helper")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 net/core/filter.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index 4e1e1b71049c..8faca16950f8 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -3789,7 +3789,7 @@ static void bpf_skb_clear_encap(struct sk_buff *skb, u32 off)
 	thoff = max(skb->inner_transport_header, skb->transport_header) -
 		skb_headroom(skb);
 	skb_set_transport_header(skb, max_t(int, thoff, off));
-	skb->encapsulation = 0;
+	skb_clear_encap(skb);
 }
 
 static int bpf_skb_net_shrink(struct sk_buff *skb, u32 off, u32 len_diff,
@@ -3826,6 +3826,9 @@ static int bpf_skb_net_shrink(struct sk_buff *skb, u32 off, u32 len_diff,
 	if (unlikely(ret < 0))
 		return ret;
 
+	if (!skb->encapsulation)
+		skb_clear_encap(skb);
+
 	if (decap) {
 		/* Match skb->protocol to new outer l3 protocol */
 		if (flags & BPF_F_ADJ_ROOM_DECAP_L3_IPV6)
@@ -7177,7 +7180,7 @@ BPF_CALL_4(bpf_lwt_seg6_action, struct sk_buff *, skb,
 		skb_postpull_rcsum(skb, skb_network_header(skb), hdroff);
 		skb_reset_network_header(skb);
 		skb_reset_transport_header(skb);
-		skb->encapsulation = 0;
+		skb_clear_encap(skb);
 
 		bpf_compute_data_pointers(skb);
 		bpf_update_srh_state(skb);
-- 
2.43.0

