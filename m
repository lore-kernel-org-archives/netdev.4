Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089852;
	b=QnvE3tlpa2jY0ebl0cThGOu6uOcaFj85DuRZdQ6gydimeh1eMe9BdnAx7Uri9q3AkuEN
	 722X92CHgSFgdxQ2CLDU2AZ0Mt8cqT8xdlPfQiZNhH9L6cvLHaVFvgMYMqEPPCNaJZ9MD
	 50qPSmFkli7k6aY/1x8EIcYEeF9VyO4gxK15dGYOA3UEvAfvMPsh9ZPo6sRYb90E6pukT
	 U4XwAP1l9JIyxa+oavaI0YYxnNUiaOjq9LY5vJl59yf0Agpf/15Fb01iENUm4vocDX2dC
	 pdRyAL8fsVArvXCsmixwrmuNE6XYSLoZ45I/wZbZJ54vbWony08w4CAHD27iKkgIuKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DLssP7BsUvousVK9n8JFBORbe83z6zTVUFNiKh8YxuI=;
	b=E9X+MXJXlhNIxc8R5s22Eixr4bmiiekkPfA12Nf7RzJgnx7lyZuDPfBeE0aGcZ6fLAED
	 9g9eJhitcn9nqmR4EUdAqTVsShNBDvt2NU0sjZDy/jp67r0yIPVelzQ94cfQAGh/g7LUP
	 E4s+lEspyXpLLG3Mny17g+CDbTEv31wQ8raDmpbqajavuN95pfkIBE9OszDhc4pSthjqy
	 ADPLtGtfYpD7FDOl/dtGhOLE2CSh9HABVjI4/Q8ST4kRWYXCklr3j9J02aJRvFhCn6sHU
	 qfoV0mZKzPv19vVwED+boxHmTHDKtZdS1KRyPw0nfAqyUl8lOdBzvYnR6SUhE9X+F0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Jz390u/X";
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9BB6606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9BB6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jz390u/X
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-15ea896ddc8so2634918c88.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 07:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089851; x=1797694651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DLssP7BsUvousVK9n8JFBORbe83z6zTVUFNiKh8YxuI=;
        b=Jz390u/XvElSHz77vBlrQIs4i3RhGRN9JzizqFJzGmfwzMXPouvhP0nJ0f2pOhmvnV
         dncohTw4NQSvqUTrqNna5mIlJdxQAJIGrKdDe6NHMsbLxckGPT3PJ0yIRsWjC8pr8FQ5
         KqGSa1SDUsMZUhIZxo5Agv51Hm589eUs8GD/3o/RWxNqNjBM1Ot0tX5KPjt41bn3ZTix
         xk9eW4E83j0DYBwr5gSo3wA8dsqQ1/RLeQyhTaE54sfuo6Qnw/vEWfqoXO4Qd7GoKh4y
         rJm5MLflt6D9ZadSz9SMjBl5X1q5IDNbF88NKHyId9TFY2JrNr3Zq9AMWKIIuJaTEWtG
         MFUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089851; x=1797694651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DLssP7BsUvousVK9n8JFBORbe83z6zTVUFNiKh8YxuI=;
        b=zrQGKTxHv2ZJlKKFKH1tmcwnQEJghJ0KPoZ8+JnImy3YhU8a6n5P8jD3NejMncj9L5
         G5dZUhCa5IUmK635h4YnAqpT/h/svz65aNPWfBRbAPi1lLk+55tlKgfVdt4T8nq8QNJT
         BJ9x/TniiA+5OaeGnesTCugZdI89WO7EjWvzpRoyDoBW+PT7OyLCGSTDPMJbnRrXT0Mi
         vfrVrG3sZBvo/qW5wt4YVPlO92+WoBGQNXR0vBNEDBgdrlCtpH2c2OJ0aNszIXYWKCRY
         aK2BPTI8TQB5vzQlg0MsNraN8+LhdolvG4CgiHENcqLf+KmHk9k2EAwVA+3RUTvsvKg5
         fRNg==
X-Forwarded-Encrypted: i=1; AL+hErFJQGQVKlngQOrETFYQEiJO7LtcEdEW3k+ipa2BgcVGHIJLc6Ig1JBGIrxmteAI9qhLPtOtov0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPfYWdrlQbovb/Bt6utRMFW16vsyQXzWcLrr1512w4Q7UIY9Ma
	b5DKiN4UGB/e7IO3leuPERUDr+1HL28DjN2op99dEuAxTPNxFSm15s01
X-Gm-Gg: AZFdTZetCK1xV+1UVEsZguGvDrWQTV8UIOabTaLq51Sn11+hYChKR4cvcpCrmrW+H4g
	Oy14Ya0KezAtwmHDTSMokF4cSEqAaeoJ58lk89FltZ4bmM5RvvylgrsaraNxzFN2RwyXDXC1DLB
	UDbRHBLOvWM9TvHIqiZGEM75GN5zBfO7caAT2el2RrhMHvk6yjC1uBL4Ssup8oKHoEPNG7ya/nS
	IU0k1FnYsPqe1Q3uFRX3bv1BVMVMEeuWEdrQ7HqlYgCr5P0aXcYCshyA4arcVMMBTXG3zAVVf7x
	XkVmaFo+L5O095lR2MmPenNKFJ5NQCXsYvjZZL/urgZDo2maVVuj2EQTdNIKda5coVeFi/a8iob
	aJj4gxo+ThmfX/25D8yZ9QO1PMyktgzK/K8XJz0tV9Ahm1hlNR0lpl3+KIUOIM/XkFdzDPgim7I
	Y4SM9onOyqTVICcHSlfaqMe8AJBHB154+yQ8J0xj6awDKQz3QuTmROw7rV6mtcw+S3LgxI1wS0g
	UJG6y6IKAi+EuXy4z6HzG9EkH9dmnHkjDIpgTSR5b3N5zW3KdcgwmRr7sGyBvbz7dzP4ZAiz8A9
	NGHrYHJTyaE/MBct0Rydev/vMLzyCAETh/omVd6D2iw3P9U+gjMWMugTvHXWXkW7U1edJx/YPP8
	fWTSOYlzrwgbj
X-Received: by 2002:a05:7300:4350:b0:389:cb97:4b9b with SMTP id 5a478bee46e88-389fc807428mr1391868eec.5.1797089850967;
        Sat, 12 Dec 2026 07:37:30 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm9497461eec.3.2026.12.12.07.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:37:30 -0800 (PST)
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
Subject: [PATCH net v2 2/5] geneve: restore inner protocol after GRO-hint decapsulation
Date: Sun, 13 Dec 2026 00:37:09 +0900
Message-ID: <24cee3924d3b97573cdd5b22c30c2f4a4e3ea615.1797024885.git.kyuwoncho18@gmail.com>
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

geneve_post_decap_hint() marks the skb as encapsulated again because a
GRO hint describes another UDP tunnel below the removed Geneve header.
It restores the nested transport header and GSO type, but relies on the
inner protocol from GRO surviving iptunnel_pull_header().

Decapsulation now invalidates that protocol together with the outer
encapsulation state.  Restore it from the validated hinted ethertype
before marking the remaining tunnel metadata valid.  The inner header
offsets still describe the packet aggregated by GRO and remain unchanged.

Fixes: fd0dd796576e ("geneve: use GRO hint option in the RX path")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 drivers/net/geneve.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/geneve.c b/drivers/net/geneve.c
index 0ab729f055ea..d638da6d0529 100644
--- a/drivers/net/geneve.c
+++ b/drivers/net/geneve.c
@@ -628,6 +628,7 @@ static int geneve_post_decap_hint(const struct sock *sk, struct sk_buff *skb,
 	 * After stripping the outer encap, the packet still carries a
 	 * tunnel encapsulation: the nested one.
 	 */
+	skb_set_inner_protocol(skb, p);
 	skb->encapsulation = 1;
 
 	/* GSO expect a valid transpor header, move it to the current one. */
-- 
2.43.0

