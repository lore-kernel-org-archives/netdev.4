Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089868;
	b=2zwFZTwo6dVMSP5+1D1eOo9Xx7bdE4bIc9hgGyiUUgXbYzqVrCvTu/e6ISO5dtvx5389
	 zRq8aB5H7BUgT6OWM/md//70rxdwJtrTv8u8esJL4lekNRhtYlL3T0TPHUBZZByKYo+y4
	 HhwfZebdRFCYcQrKkQsA9aGz4g5PSXridY0LFuH9/McZ0Lm4I6WX3wtkruYHtbbzw1DSJ
	 NwQat4cZ3jGP9OqIoFpTYdh6s8aHWXyJVyhrp0Vuu6g+t5Olti87QXL+X8Rr3wVWQXKMI
	 fKSw8jO2dhsg7Zjn8Zh+Zj8FxXF6ORMZ3S37OBsW6GdESiHCZlj8KZtd68JzHnNjT5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B8rZ/hPQY65rwt87XRmHQq2SeYWYgwE2w+7cxp5S9tM=;
	b=3DCv7hWfZWpiJOyOPZ7wCd/ALMOKUP5Ea83mlr0NrcSaQWeowVkD4tu4mAiwR35rwaFR
	 bAE61AXdSv/Ak9Z7IU2skZ8YDoHIxpv7G1C181gimx3avwa46VuXBJBGLU+ffsW2d8a/o
	 x+6Y8mcH1d1Xb0ZF/n9yNHKhu1+3/DEIh9FqfEb1R4f4/IJTT+/R9aiS+eNQ3Scd1j4Pu
	 vEgRll2jMAuEq1AUarSKwuFtsiQ+Bv6M/qO8MgyXAAFw0l4DjUctovaNIjvDGSsO7T0LB
	 rmD6sKPSv5RAGgje8IHPn8VY72k+lySA7+yr5XCEsDDSk9Lvi8zoaV5LI+TccNTYTlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoXKuhf5;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B1F606A325
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:37:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59B1F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoXKuhf5
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d60183f9so3071986c88.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 07:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089867; x=1797694667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B8rZ/hPQY65rwt87XRmHQq2SeYWYgwE2w+7cxp5S9tM=;
        b=zoXKuhf57p6njYJClL/w7W0uPzlhobY5FMXxp9b8wBwHxWSCiAVZDN7yZH6qu1WCYb
         woBT6bl1IgoFF/NbFPBilALJPSTAxmi6sqcx/L9DeVXQd8bf7b2ghacm7XH8Za6eVQkG
         BqHJjm+CPt1YB6ehRxhsJdL4ccHhUORjr5b3KzzvX1ESWKM6eJflFP8LtWWR9MBi5Ae9
         yi4YZQlm8qQObt0wx817FyKaOggxYjkquauPPTJ4/AafoPL3y4lLgtveRJZTsKMPMeu8
         +lB6aji0UEbTbb6RayMSXLBiiS7QQMYpGBb9u2RzW5fYMCWYc9Fs4uXF0Mk2TDPSs/mh
         ldTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089867; x=1797694667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B8rZ/hPQY65rwt87XRmHQq2SeYWYgwE2w+7cxp5S9tM=;
        b=XiPw/X//SzxihSxHhWVBUjWY8VUZjrb3zOFTeTPI42SOwvdllH4qktbjsqVJ+rnTqJ
         WzsyCtarMUoyNYqVp7jHp6SHE2S6zQYnKZAkTe5v6qeALjMvQbHMA66rgxaSjQYuJjVC
         hwjvzzYB17hVOxkPy2nAIYhsAeE1wJf5mzNJCExx7p187MYEnwQofL6ObadTGIVow219
         uaVtWhVRaegExql6Jp6r2JduyfKuuFAUdO5rVCioLBdOOt943G4+7rcCWERvLYJ0NDz9
         bkok2vzYMw2ZNZRVgO4TfTlefEdgHf8UmMNpyNgcpccgy5y7OY52/6olJ3JOqW9WvXNL
         KmoA==
X-Forwarded-Encrypted: i=1; AL+hErFDafHhp4P7Y/U+T12NSk44dv40NmaYxSxnNQN8mkaGar/4EkQcW95x/JKWlEzznWm3YQTqtTk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHWtNa5vNSUUQGRgz68xh20+xXp/rHKp0cIy7Zg8/3zuFlMPmT
	ZLGc4TpJYpVVaHOd/OllqL7NZgggPnuTHUjSZ6k3Va3so2Mu9tkZnv1J
X-Gm-Gg: AZFdTZfsN0V3VsVQcZl05lICpvFtFO1KYHgAhvBXKWG3yBOxTyNJlNG892pbeRESw0I
	seRN1/7CoJeiFMNPDKLGUIYmJd+vthLXbf4CsFA0jsjlyoht1n0zhRE234U+Zsw2hYOjKqwL+Rn
	oUhn7x6Fabf8Y38WhOywyfTl+zYvzdSJRlG03CJyY3FgB9jKZfwkDilkjxopwP0CepXuBl1WXY0
	0QDH0Pgf21aBdn/ITkqeHitrDAvjyXnq4bH0VhxBzYoeGshkBEZV8nY05fhvJq+dcT/j0gaB1Y3
	oFrs0U8qhuCtwAMHErxIE3uf4AH6TEkmfT8HICmOAvDWoEMw1ylq9ju14SEMAPlkd7rW/ooQt6q
	jjynITo71gXrhPxcnv9NTMOeKRKxPX8hrxsuoIc9d0zRjPiaFH/8a3wIYTW58sU1nFvV66b5wUt
	0XZLfMlinOOym8+XLqeXDxIHV5fFLtwhj9TwsdhA8Gtip7ctWoPbiFjE5jLzUTA0El4xY5rXmDb
	AfI5RCmqh2rjhH0TUEsGwlgUPa55NJHwLoA3UvxKT4LYHRibMJEcdFA3LcXP7t5u2emT8QqbFfo
	zNjtXQlHiNp6J9NkjZAHJgkMAgAeRq8KJ6t9O9ODWumAch/sdCvMDIZHL0PrQzrUcvtNVBfsFVd
	MOtZ4GWwWC/7z
X-Received: by 2002:a05:7301:6506:b0:386:b827:de97 with SMTP id 5a478bee46e88-389f63d76e3mr2392712eec.34.1797089867349;
        Sat, 12 Dec 2026 07:37:47 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm9497461eec.3.2026.12.12.07.37.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:37:47 -0800 (PST)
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
Subject: [PATCH net v2 5/5] bpf: clear encapsulation metadata after decapsulation
Date: Sun, 13 Dec 2026 00:37:12 +0900
Message-ID: <e345da1051735dd38570d067b0b5e1f7aba7a0a4.1797024885.git.kyuwoncho18@gmail.com>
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

BPF skb room decapsulation clears skb->encapsulation after removing the
requested tunnel layers.  Its helper returns early when that bit is
already clear, even though inner_protocol can still hold a record from a
non-GSO encapsulation.  The End.DT6 action likewise clears only the bit
after pulling the outer IPv6 and SRH headers.

Keep promotion of the inner transport header conditional on
skb->encapsulation, because only then is that offset declared valid, but
always call skb_clear_encap() for an adjust-room decapsulation.  Use the
same helper for End.DT6 so neither path leaves protocol or checksum
metadata for the removed encapsulation active.

Fixes: ec20dee2f2c4 ("bpf: Clear decap state on skb_adjust_room shrink path")
Fixes: 486cdf21583e ("bpf: add End.DT6 action to bpf_lwt_seg6_action helper")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 net/core/filter.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index 4e1e1b71049c..84f26e256206 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -3783,13 +3783,12 @@ static void bpf_skb_clear_encap(struct sk_buff *skb, u32 off)
 {
 	int thoff;
 
-	if (!skb->encapsulation)
-		return;
-
-	thoff = max(skb->inner_transport_header, skb->transport_header) -
-		skb_headroom(skb);
-	skb_set_transport_header(skb, max_t(int, thoff, off));
-	skb->encapsulation = 0;
+	if (skb->encapsulation) {
+		thoff = max(skb->inner_transport_header,
+			    skb->transport_header) - skb_headroom(skb);
+		skb_set_transport_header(skb, max_t(int, thoff, off));
+	}
+	skb_clear_encap(skb);
 }
 
 static int bpf_skb_net_shrink(struct sk_buff *skb, u32 off, u32 len_diff,
@@ -7177,7 +7176,7 @@ BPF_CALL_4(bpf_lwt_seg6_action, struct sk_buff *, skb,
 		skb_postpull_rcsum(skb, skb_network_header(skb), hdroff);
 		skb_reset_network_header(skb);
 		skb_reset_transport_header(skb);
-		skb->encapsulation = 0;
+		skb_clear_encap(skb);
 
 		bpf_compute_data_pointers(skb);
 		bpf_update_srh_state(skb);
-- 
2.43.0

