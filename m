Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455476;
	b=Do4gMrbmpKeXbJEw2p+maVEWTrhbDVzq8vCXP/ivl3catbzJZzXFj0TPIx4Ib/ofHIwk
	 baGL1Phhmm3kK9pbmOoEd8/de9+EJUI1XBcNRvZD5+gM8wGfU+uXWIPkSvrv69BYAkqkb
	 3g9A/MIA2zreaVb66udFfeI3ktdY6udzxQzvBpTOEt/NZ6lnf4YWsvtTUbBmd374xxHCs
	 64Q4VxphF35eqFjbdZR0pW3UpRZbwSSPRGs0L8T9OXU3cVcASa05R4vFy4rA8EZW+Xgmx
	 mTt5eiHgm2C/Owh7xnvI5zo6KFBizFO3VtkG4nrcluJWdArDKFC44Tvs20jWiY3sKeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=zr3e9QjVVDfrRiR4NuomLzU5dsi36M2uM2fiMNLGSXE=;
	b=IpqFAaDoab7fu3bAUCEHxapP76cDiPInMcxP8PGoBDMLi06S6yQ+iSciA7cW0BJ8fhYS
	 pxeo4eX4vk+epVxSeSg7gg5KdR7zXylH1/O1PTZaFhig1NgYGx35Eg9pjZ69OAoGbI1oN
	 xmWGOQp5ehDj3btqt9WozN2fmN0g+JypI1Dqp+SzaRm5YYQVEtX459xLmJpgVkhZBgXGv
	 wJpeHANws1jFuxdTwAOXxru0vDYxzBcq1KLtSCyS2JzP08mLdBrytpb0tL51ScxblDF9c
	 olFJEpZViBeAOqvrMQxsuy1hHw/TKLBe0vcWApz3JDEfC+yuqEAtl72wpLU4XB0sq0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wBJ8qkm7;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABD9606A330
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 07:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ABD9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wBJ8qkm7
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cdb75699c7cso658030a12.2
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 23:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455476; x=1797060276; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zr3e9QjVVDfrRiR4NuomLzU5dsi36M2uM2fiMNLGSXE=;
        b=wBJ8qkm7CEuGiLsgE7iBPNnor5/mFiJXllEU6bTPb1Ii4nBU1yhaHw0IAz2gwd0anM
         /tvaw2eWLgC1bzI2RX7z6iInwzNTTTR8/D0aKzLHRUeLTmnYhjj/NHKoBOdpe8Lu9e8H
         7Q4oa8As802HmwTPN+3M+O3y+qCVAlzgJ2/QMN8UsTTUiihq9h3LpCLnNz7z86lkKyKo
         a4l2aj0rjFpTAZ0oVFCDVqFOunqsbQRmWr2iwiMF0jGnaXSiUD2MgkdLIRq9SVO71Y4u
         etr7UxdzfajeRzhMXTkpvbnUWhQPa1X3vGXfLp/zj40WadJIw3Qt2Ix4HcZAsYqrC12i
         o9VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455476; x=1797060276;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zr3e9QjVVDfrRiR4NuomLzU5dsi36M2uM2fiMNLGSXE=;
        b=b1mKPGGjGoL+WqtmcyXYriCbmL8pAkfqfZp7tKeSQlwql4nRFmIbCz3eWwpC/IJTqs
         hwS/WmbZmkXsBo4X4IZHcalPAC4asK42XpMR2siEHWNK7iRn2tUO0CfoqnGeR3auZtOv
         EFrq+xhkGFEoPTCzN327mKdrYU/frv/a3cm9v7bmrBDodE0EEJZHvhvGX8dJtJrp9Mj8
         3sDU+R2BS+Y/OB+CY+U7+mVp5Y9gVG9hU54Q8WKkmHqcqd6pz5+LCgD6ifXbS1ERfQOG
         xrlj9E2l8js/7e/NtTX9je3Y7bKQBTIbn3IG6ivsXDvF9UY48bG+elfo/Dm4YZW6Q/GR
         exbA==
X-Forwarded-Encrypted: i=1; AL+hErH+hbk0i+uIXWtaWGVucpLATFQUTGiYACwzO1sO99Lx00Cg1jR4L1S3cfiiCsL4twJ4c3QUgu4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9iIidsprVBianojrK874lP/9jPrGfW6N4lqJE5pILephRR58/+
	l1vgqxVqeTxyk1ytXH1Q/xwD+a2qY4Z1OIrSCZxXRf3LG1IiuwvPgE5a
X-Gm-Gg: AZFdTZfIdXDI8lTgUcNmGlVFzdsV/uqD6P+ZntQb4uKeOt3o3H3WqUiOKB4nbaRhDT5
	Q1Dy3Ds1brdcx2f/bPAQQeCmoi9U6fAisEX48ynGPo6tCA8bM1JhlneKUKsKP5V2goFimz4yvIs
	U/O4clxbHGnTtuo06jq1zZ7RZ06gl5gBMM6BT2Aw4n2O6uRGJSHpPJwKFI2mFhqgjcc+ZEdbVtf
	/HV18ku9Y/n7tEACrxCg51f3tM4qwjXkGtvXFGFFyMVdjMUUAjT8Eu5//2rX5VCbFfXAYUSL6/A
	NQUjYc7ZR61elUKCJ9ew2Kuq9Fulz1cTnhvi0mrKvY8oX5vPnubJecUSngvI3NHO5E4GZ3rK6iT
	UIlJNGETrK1ckilYT8UNepQWjTP+qilKlLe7eLLj0Zwh82v/czDjiE6xAZP+k8D2ZIGsi1BT37c
	Vbxd/E/DNImqRiQrflVNxLnvLCaAsYRLutSz3KPSvFKp5AfOb239UIiqt5QRGftt7UU0s5xPwQr
	RsAVZRfA/li6UUO1vTYsJ48wcXznhjUo1V2MPSvcEA1+tyF1SxcC/ROMqtyL7pKVZXqZMaIBmps
	uIlEBq+9qG78hW6LXB8ydFtMd5UqX+w7EGihSPoeSz46lWVf0URX++cxcjBTt1MFLT1DpfzNfRg
	IlaSbq+u2y+PO5k40ksqgwvDPLc0EOLJG/1c=
X-Received: by 2002:a05:6a21:1f8d:b0:3f4:79fa:414 with SMTP id adf61e73a8af0-4156163d678mr4877487637.13.1796455475336;
        Fri, 04 Dec 2026 23:24:35 -0800 (PST)
Received: from localhost ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1234649eesm2689919a12.4.2026.12.04.23.24.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 23:24:34 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 07:24:33 +0000
Message-Id: <DNCMBFMJW17C.36HNP6GCWA26K@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, "Eric Dumazet"
 <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo Abeni"
 <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>, "Alexei
 Starovoitov" <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Shuah Khan" <shuah@kernel.org>, "Fernando
 Fernandez Mancera" <fmancera@suse.de>, "Junseo Lim" <zirajs7@gmail.com>,
 "Xuanqiang Luo" <luoxuanqiang@kylinos.cn>, "Leon Hwang"
 <leon.hwang@linux.dev>, "Yuqiang Sun" <izaiahsun@gmail.com>, "Peter
 Oskolkov" <posk@google.com>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf 1/2] bpf: lwt: fix NULL deref in IPv6 reroute
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261122041401.189733-1-jiayuan.chen@linux.dev>
In-Reply-To: <20261122041401.189733-1-jiayuan.chen@linux.dev>

On Sun Nov 22, 2026 at 4:13 AM UTC, Jiayuan Chen wrote:
> After an lwt prog pushed an IPv6 header, bpf_lwt_xmit_reroute() hands
> skb->sk to ip6_dst_lookup_flow(). When the flow has no source address,
> the lookup reads inet6_sk(sk)->srcprefs, and inet6_sk() is NULL for
> example when:
>
>  - skb->sk is a request_sock, e.g. for a SYN-ACK.
>  - skb->sk is an IPv4 socket, the IPv6 header was pushed on an IPv4
>    packet.
>
> KASAN: null-ptr-deref in range [0x0000000000000040-0x0000000000000047]
> RIP: 0010:ip6_route_output_flags+0x279/0x4c0
> Call Trace:
>  <TASK>
>  ip6_dst_lookup_tail.constprop.0+0x26e/0x1050
>  ip6_dst_lookup_flow+0x101/0x1e0
>  bpf_lwt_xmit_reroute+0xc18/0x18b0
>  bpf_xmit+0x28f/0x400
>  lwtunnel_xmit+0x2a7/0x620
>  ip_finish_output2+0xa67/0x1f80
>  __ip_finish_output+0x510/0x7e0
>  ip_finish_output+0x2f/0x320
>  ip_output+0x171/0x3e0
>  ip_push_pending_frames+0x200/0x260
>  raw_sendmsg+0x114c/0x3680
>  inet_sendmsg+0xdf/0x100
>  __sys_sendto+0x3ef/0x500
>  __x64_sys_sendto+0xe0/0x1b0
>  x64_sys_call+0x1375/0x27e0
>  do_syscall_64+0xe7/0x630
>  entry_SYSCALL_64_after_hwframe+0x76/0x7e
>  </TASK>
>
> Pass the full socket, and no socket if it is not an IPv6 one while the
> flow has no source address.
>
> Fixes: 3bd0b15281af ("bpf: add handling of BPF_LWT_REROUTE to lwt_bpf.c")
> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
> ---
>  net/core/lwt_bpf.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/net/core/lwt_bpf.c b/net/core/lwt_bpf.c
> index 72c86ff2a847..33f710d92106 100644
> --- a/net/core/lwt_bpf.c
> +++ b/net/core/lwt_bpf.c
> @@ -278,7 +278,11 @@ static int bpf_lwt_xmit_reroute(struct sk_buff *skb)
>  		fl6.daddr =3D iph6->daddr;
>  		fl6.saddr =3D iph6->saddr;
> =20
> -		dst =3D ip6_dst_lookup_flow(net, skb->sk, &fl6, NULL);
> +		if (ipv6_addr_any(&fl6.saddr) &&
> +		    sk && sk->sk_family !=3D AF_INET6)
> +			sk =3D NULL;
> +
> +		dst =3D ip6_dst_lookup_flow(net, sk, &fl6, NULL);

Is this still needed? Resend if necessary.

pw-bot: cr
