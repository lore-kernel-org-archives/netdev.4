Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094909;
	b=kcBcZNKi7BitG6l4zLEQU+1WmKRkUwsVJdc8cdcZ7pQhpMPAah6QTQKmg8qYt4E6hwc4
	 GmSq82gQBZdgn0ocYwepkZ3cqsQ6ddXzro6pSn3mblqqFlWRRpPF1AXvQfVC5Arfz9HuA
	 1huAPWAKEnHLCpHMatN1x1Xy3NT7E3Y9qgGnnVhcCHvnZtTSl4Xobs/2GAICmMoieocnf
	 bzKO6x/NFRXtunorWZAKzSy9CHILs8vIGZYVzDHYHOjb7172p6Qfl3qz4M9AN98fcnGoO
	 B5ZPSaA1kP6Jk6yQRxzek1Ssy9l3Z4Ohp02RJY6jYPOBNISsPrMWvmYreVYZnJRB/NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=dwclfH48U1oNVyndud9H5sGKFqZqeODBaJskrQRohUU=;
	b=dT0aE4izqJLx1Q9oMl6+uBVlfUhlc4WiFAigYZAEZxAj4T0KJBRH0w+opxNSQZH+at0Z
	 LXFS4goQXFEcwVSPuOKb/95esoNb+m/05ZQJsyfOoM5YUGVxc0r8V7I+GoUvy2/NrUYP+
	 8FZwfp+m4X5oZ6wkmdGlHHcnPYPywhqTmzdACLdAgLEwTAHwa5oT7w7wvPmfIFgQP8i+y
	 OxZ7SltT4Y3aev36+8t81RjhA6XX/nEsB0jg/MTieobIK5WyT5PIsJwfB8kxoF4R7h4+A
	 jvpUKnt5SOwSTocCYvlVi8KbiIevItBfbPB6Gkw0fwdvdPDX2H4k4uAPIccwrobLhzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SSxKZKAj;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91EC8606A325
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 03:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91EC8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SSxKZKAj
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso4898183a12.3
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:15:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796094908; x=1796699708; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dwclfH48U1oNVyndud9H5sGKFqZqeODBaJskrQRohUU=;
        b=SSxKZKAjofnPrajbNm0musGhKfe29qIv1Xrt/7zDQMUe+SrKjaZnHDmh/T/XxDKxWC
         WsrxlrlTw5+pySfAMJgMiVVeMtgANhYHaGiExppkflqJlfxOoZcvzXzHL1ONWBqQe5w5
         SSBa5lumkj9fLveaUD6FFCJbHBXjcox55gWHGdNOI0XpeWwsJN9Am8CD1vgzkmZKHaY/
         pBNjz1+7moPKi2Z3edhvNraKKsEbmLUykPLZUE5jhEZhQOpZTtrsu18BnApidPRHWf/X
         3X+z/M9mE/MrC87OWZUXowxmkDzbJ0q5leWj72wDgUtyUdQdMHqMrMl6py2cn7lU8oK1
         hcFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796094908; x=1796699708;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dwclfH48U1oNVyndud9H5sGKFqZqeODBaJskrQRohUU=;
        b=Szc4Hn+eMG0//AewwVl/RuDGnsaYYIHlkJVChS4xbRuJCWaWpjfYKj6f3s6o0LYHHl
         Q6B28GxogwJZpbbdAwp6sYbJH5gurax/1Tnlir7+5ydfzDHohXPKwCji0Rak8tD+vBwJ
         LW636xXB7/WgtT3d2PckmtKDFRF9ZLmGXYCXdUKfQRV4GLovfDCxC6C5gco9RQurlYKL
         TGGjykfSt24xl7npPGNNYgsccYVhEPqWUoMK0VwI6ZZ5urJwxs9xRs1x58IhaYcVww6k
         UMqsH96H5xvm0oWue58xehYOBbw/ndDI91GxEkYsrRdf2c1UUHYiiomrqTGdL/CNgq4l
         8Hcw==
X-Forwarded-Encrypted: i=1; AL+hErED6HTS5MPgBZUgsKYUy7EWyKkx1YmRZNawxEEJxSxbnYMeIL1s8A2uDuKHAltOqzpOtGW5gW8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LrJ278MGb+PvqUV/lHllP3virHAKXv/gjsxRd9VjOHPs/DBRA
	iukA4IMuF6+5oHjHlTRRtsc7abSCHS8hRLx1u7zKwXu/5hJb8umH2Z5C
X-Gm-Gg: AZFdTZdO41x7sITC4iM9fihW60K8givyhYITFKHX7N6LLS1LxbHXHKyqOnAoYWtl3Yb
	mf64aKPN8T8b+5QZmQv7PO917zUoJlSzXz3HrY9f100Pkf6BAC47WuNVXRoik9kF8BS/PhZt0l9
	8zCpMYIyxJebR/v0d6ELcSYvDnqqFu2+CWR3UGHjigffV3OCp8RreodAuWYF+DGFyZrqQ8Rl1ay
	40xui4lrG6jWxFppyp6/GEpzFbJO4cVMG3JDql35oFXfTN+1K9JU2zEopQpKjKyuh3o8EmFVZf5
	maXxOuW6UGey07nbnEKfIjPCM/kF5aknBDTM1oQr1051obnWhWxmPqW33uvOk32rZzAxVWpgJeh
	HNlRuWt6ewsfOa/r68wwQQ9cVlvhfHjdS3A+JERZVJryScMr7Ie2DmGwh8Vnkt6jcl1zojO19zm
	sSuSaW+pV0UcEWxLm+1qMB6466hAcGw+igUZW/alyeVwJNoAkgcg+i/s6z2UOpWd2T20KzaWowV
	eOZ68NOm1m453PwwBFatd+noRfAkLfNtKPXZzOBuX/tCPA5+znPzpqCzZ9Xdchyf41XFCMIoUTU
	jKeBhQ0BH/MWG8frxCKO5t64zUGKxwMdCIXy7quVpiCt0JnHq/qjvtrHfBBYjO2eN3IrkTvSYYo
	OnIS8o9ScgRaevFlr2OTMX0NTTM7oTC7hjw==
X-Received: by 2002:a17:90b:57c4:b0:3b0:9cc6:62ba with SMTP id 98e67ed59e1d1-3b41caead33mr35817456a91.38.1796094907723;
        Mon, 30 Nov 2026 19:15:07 -0800 (PST)
Received: from localhost ([153.61.198.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b828ab9sm21558065a91.2.2026.11.30.19.15.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 19:15:07 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 03:15:06 +0000
Message-Id: <DN92I9DOA37V.E50EY1A57O2O@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, "Eric Dumazet"
 <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo Abeni"
 <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>, "Martin KaFai Lau"
 <kafai@fb.com>, "Daniel Borkmann" <daniel@iogearbox.net>, "Joe Stringer"
 <joe@wand.net.nz>, "Kuniyuki Iwashima" <kuniyu@google.com>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf] bpf: orphan unsafe prefetched sockets in
 skb_do_redirect
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nikolay Aleksandrov" <razor@blackwall.org>, <bpf@vger.kernel.org>
In-Reply-To: <20261130182424.2879469-1-razor@blackwall.org>
References: <20261130182424.2879469-1-razor@blackwall.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Nov 30, 2026 at 10:24 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
> +	sk = skb->sk;
> +	if (!skb_at_tc_ingress(skb) || flags != BPF_F_INGRESS ||
> +	    !net_eq(sock_net(sk), dev_net(dev)) || !sk_fullsock(sk) ||
> +	    !sk_is_refcounted(sk))
> +		skb_orphan(skb);

Can we orphan every prefetched socket instead?
tcf_bpf_act() does that for every verdict but TC_ACT_OK.

diff --git a/net/core/filter.c b/net/core/filter.c
index ea20fd2..1f4641e 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -2565,6 +2565,9 @@ int skb_do_redirect(struct sk_buff *skb)
 	ri->flags = 0;
 	if (unlikely(!dev))
 		goto out_drop;
+	/* sk_assign is for local delivery, same as in tcf_bpf_act() */
+	if (skb_sk_is_prefetched(skb))
+		skb_orphan(skb);
 	if (flags & BPF_F_PEER) {
 		dev = skb_get_peer_dev(dev);
 		if (unlikely(!dev ||

Also imo bpf-next is fine for this bug.

pw-bot: cr
