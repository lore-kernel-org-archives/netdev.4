Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729643;
	b=ThICkLyDdNrdVTYoK/3qXyHTnB9ZjlofncEEZOgqU54wVA1243iG6O46dR5qiQdFE/Z3
	 JITvvFWPhO/CPTXHKFQ36YWzNblJVK7KTIaMORJDyAMPu7gCQXXKm5AN6phqphFTor4G+
	 T86iJ6yMabF+0UWXUO35G4Pf7twzVx0jhdTzQzjKnZSjdebTNVVMPTUWo8g8huHDdNmv/
	 USf2WuEbIcWjyLzZUfZ/wozWipbB9mpb9q817AkWjTAsMjrHenzEVzxBhdZvL5pt+YkB5
	 q5tgyP9ydRw0+obeeHVHIkNhVcW4EhqhwX4fNvDW7w4JBfbgS69kma9XfqA0ahbaItw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3469XUjhd2pRLQjXq9tkDUXZvHEtIadPNlVXR9kFJSQ=;
	b=EI2mHbbwyB3UkBDYQXVE5jgNv75av5HP7vK0/7Y3T9V9gSUyxZFcjHrWZfnjQkl+1du3
	 /0UWIA2F0ggSCi1WuCtjgf+C2eDxTCUDXFrZ/tBoiJF0s8HK44iGrjdQt4MpblfBgx5qq
	 39Vd2QtqpQloZ686v9rvtJdx1caVTf0qxnPd7wH0qxOFZ9jtrwstczctzbXpT7moVBTjQ
	 2cvbOEjNonzPBAmFOFXuOeGOLHFfIQkAzyaVL1eNBRAB1DLeYKiEZIu4fx0rZ5lnjvVqd
	 n5yrUX0Ugdh58LkXr93b6h7Rk3yWc9jS4WTgu1AMV7eFtypwG2SNUdxN1SAmwwvMrCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YyRa9j2I;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B2B606A333
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8B2B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YyRa9j2I
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7869606eec.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797729642; x=1798334442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3469XUjhd2pRLQjXq9tkDUXZvHEtIadPNlVXR9kFJSQ=;
        b=YyRa9j2IBuZ0dBD6FtyXNQwc5Z3KxXDqOb7vGnG3DEt166fCBJPGN2ITc0ImLXOWNJ
         utE2njNkVHvSWMFg+r/pYwWopdGO6ORPNv8ShRSde+IQ6OLTpRbY8UZ9qNtprdeEr38r
         Bv602o+Yk33MuZ0jwgFYTbfTl6NXP5QMC8orHRbk0m9hM1du2f6ETrHel1yHXhIrkCZn
         0i5ALfS4vBTzAJfXQDSR2gA35ga78Dl1h+MUljgIr7RGOwEJTDBBi4Gyz7/Ecm28IgVT
         38zzFVCIv1RdUR1NoxRt+9y1WROrHLITJgcZxMmNs+XUs3lgQ4s7q/NytF+EL4zDrtNU
         Wscg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729642; x=1798334442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3469XUjhd2pRLQjXq9tkDUXZvHEtIadPNlVXR9kFJSQ=;
        b=Qt2uOf1B1ug7lVZ7Ruv+DxubdGzx+PjFXdB9CJDLbm2WPCx8OVzvD6swPoYKw8Hr/n
         OiDgxki6cbRXmk2bvfjEUDWwT89bxFYL5iySgxSx6N2gLi18xpnDofiz7fRjhHmnybmm
         +x1M2D5lJAMTUNB4yK1qK8CzFASLvzbSQMBt/10cnQ4QHzMBUMUHlA0R1n0S/oqcL6Tj
         w8XYTwQnQ4Pxp+kDMvslC8VW/L1Fm2q4G7R2I7zlNxw/XjWWZ10dbxrVKZ8inAQF4mOT
         RMWikQ69PNiP3DZuWdlmxpliyU0+5kdy0j4YovzDCHwsnr9ZYUn16CtVIXjreIaiMIV+
         tS+A==
X-Forwarded-Encrypted: i=1; AL+hErG5ckULDOV1EiqJDClmpMtXvmBIhqgtfMiSxnoaImxjeDnSV/8MUbCWK3eACnGjoc//DHsuxUs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/73tXsDDaJzWCADxAJagGzJPX1I1LagAnuHyndwU/LZa+QC+K
	xxVIXVO4mYaYIWwW2l+SkxNS5OEJ6tJfkX1dIk/t0g2pTmYFA3sEE7ox
X-Gm-Gg: AZFdTZfhhuXfOLpeD6GLKsd/TdQKZuZNHRQtFcXHSSxHR8NwSwuZJpd0fBT0055N4Y/
	vnzLYbVO2lQg2cZURQaJAGKU15si/CzkOGhTu4H87ebBKhdezazxg5jximDbOxPZJyrvKUYs1lb
	Ue1PyKBlMGgQlrZHoWsaqkcYaAypRH4nyuJTn8UjfvPATSkstX/QToJVu70hNlDtbCFwUGzTYCT
	Il7y+sxnCVLZOL/29s8kVxXoaWSuv3bNNEVJzGqiY+UDisihH2ZMO+7CwtpJtQPF0ddzUH+qi7l
	Mf2trgTvqjYuf8O/y6FvmB4prGivxXfgHlEZqiacDtgk6LuaUEER6B6j9Glkb2ItCbaDzsbhcnl
	nxjAbwFZNGJ614niVn0AnTZu6K30cGv2nHea3ePdUFSbPcGy55xDI49m0ynY3037DQofOvWgk4V
	xV/aONl3/xYW47Bc4z4aVJNI8FNb+J/tWG7RnPgodl3H7nv1cKjwSucC8ReVeo/RUBksYxcv30M
	KNT1j+smFAIF9E1poL3E44MiV4THA0JxYpNiZFK8TEcQt/MJsgQm3ahjxB0Top2Qq+cMUdOojeK
	XFPfXpKDJX3gQjyrhHh9j9fJgXx6aPB8cTL8A06F/nLiPdmpjn2JbeT33E6+1cGztY6h2oaXjVD
	0un6A08EvlHeH
X-Received: by 2002:a05:7300:3b1f:b0:386:da66:671f with SMTP id 5a478bee46e88-38a9cfd5802mr4212336eec.28.1797729641803;
        Sat, 19 Dec 2026 17:20:41 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm11042697eec.9.2026.12.19.17.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:20:41 -0800 (PST)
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
Subject: [PATCH net v4 4/6] bpf: clear encapsulation metadata after decapsulation
Date: Sun, 20 Dec 2026 10:20:02 +0900
Message-ID: <eea346c34c2c544303b1b0c0a06c7fa39b5476d3.1797722463.git.kyuwoncho18@gmail.com>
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

BPF skb room decapsulation clears skb->encapsulation after removing the
tunnel layer named by the BPF_F_ADJ_ROOM_DECAP_L4_* or _IPXIP* flags,
but leaves the inner protocol and checksum metadata behind.  The End.DT6
action likewise clears only the bit after pulling the outer IPv6 and SRH
headers.  Use skb_clear_encap() in both places.

Fixes: ec20dee2f2c4 ("bpf: Clear decap state on skb_adjust_room shrink path")
Fixes: 486cdf21583e ("bpf: add End.DT6 action to bpf_lwt_seg6_action helper")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 net/core/filter.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index 4e1e1b71049c..7cf8d9d81346 100644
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
@@ -7177,7 +7177,7 @@ BPF_CALL_4(bpf_lwt_seg6_action, struct sk_buff *, skb,
 		skb_postpull_rcsum(skb, skb_network_header(skb), hdroff);
 		skb_reset_network_header(skb);
 		skb_reset_transport_header(skb);
-		skb->encapsulation = 0;
+		skb_clear_encap(skb);
 
 		bpf_compute_data_pointers(skb);
 		bpf_update_srh_state(skb);
-- 
2.43.0

