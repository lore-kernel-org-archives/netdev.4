Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796071630;
	b=EUTaDWSB+FYCInJJnn6HRqic93Dvyad7Iut3fSOskjnU3WbIFmt+y5/LCq/RriS9YOR5
	 Y13dQ1tN9o6Wt6Di6AzSoIm+TE1/tsX76f+Evd0076kpuMj/+qkUOBSK4nW9/9T+fZ/nx
	 kHVRC6eKoFA6TH3uqZjnJ/dBrAEvUayNf6MT9OALsX1PjtSCh0AsFerGMKBsqyMNfzk7L
	 X915LC5ln+/V2z9zWPCYssn8fFF6/qVKudG68Nf8qbFksETzgf0RJx5S375qqzoNIPSIZ
	 fUzrY40VxKHiUQkv4+tn6cqoCrL9AMVomTUHGgMjhT2owwJpOOxvpiWM0vlsZFJh29Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4MYT+UTQoAdjAEiY7OTyyS+NSv/+5hGgLtGpGz+azus=;
	b=3glVtXPlxXC0TR1PSIZMgprjWe62/NurR2VPZ3hmnnYJqzz5gYwbBSL6gQZcUV8ynxWd
	 IBREACybid4Az39r7duSrBp+hGAQEcWlSe+NG6fi7LvRVSMKLHuBzHz7H9inlzrAQ9N5N
	 iMjRoa2i3hIoDhYgAhn9LzNKhP4KGsdU3ZYBfszZ3GgFMlpZ/uLJcCLSavB3H4rw8vltC
	 353wBdryB6B2t1bqxgp4dTLdK6O0kmYbVDcjxT7HntAmy6Q8DyZXgaizuEX8VRqJ3XF5F
	 fdhVamKHd+yZL/9CwDdj8MwK1OdXGGMNdOjzIdZDv0ji+GZhlFqMuDwGLm9fDjQMcmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=nccV8tjt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245CA606A338
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 20:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 245CA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=nccV8tjt
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b5c3288e6cso4324905b3a.3
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 12:47:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796071629; cv=none;
        d=google.com; s=arc-20260327;
        b=kn1FlL0oVagrx2+C2LNFqUufE1+CORHBWSP08pz8vSCcB382Afi9Zy6nJv34V3xzDT
         bVcdxS+IIN1YqpeE2JlLRi/ubkPgZ6tq/kqDU8x1DeyON0QoBqkwnuQBblXytzuulpFG
         aLFpTImg3897U3uwFQiWO004Yg6Qg8w6jJOtzdX5VHIOlr8A1eS+6qEUC1uLIMqdOfVn
         xWj/GQCeCxQjfeAyMBQk3BOzdhKGx7IO/5MIq+8Ai3vI6rckVyF+OvcMptUzZqCCTSdr
         jCqJNl+RILuVhk4sDO3IJRbXDQQ1Z8q1CE3V6p+LPbwM5CogMV0MG86A4cDc6IIHHl0S
         S63Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4MYT+UTQoAdjAEiY7OTyyS+NSv/+5hGgLtGpGz+azus=;
        fh=/agaPOIJ3CwIJHRDISD0mjdcooMIe8GVeXtU7pVME1o=;
        b=pQzA8F1BZIU2a0t3VZndHQsEyaTAh8MdARo89isJ/qDP4Pr3QFYI4phusZsWJipnb1
         bFV1biwRfKOAa22v9A0t7p4Eo090/4zxZBtosZevReNeZ5SF1ck6MSDZO0m8UCQFIwZl
         yyv5W9HoF39EB5pdDH2k2CwJ7BS31eQLmPN8giXu2ejBMTHg245g22xvKKXyAIhUmteF
         IUWMqfPEGyjgnKkfeZyK4cfkiXzra7kuVIS0Efhi6bG4S0tU0qh4KUlpOlvYeOgftOwK
         rQcSt1Mw8WNC88K4/l/aUWhc6b3UdhaD/LMckesMNRo8vH6K1Dw/qaNBprBweUwlkbYH
         wHUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796071629; x=1796676429; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4MYT+UTQoAdjAEiY7OTyyS+NSv/+5hGgLtGpGz+azus=;
        b=nccV8tjtGmt+p7+8cEy1SnoFYp+kQdq1AoPivACIPYchM5Y/nrcE5rMpsODivQSxed
         Kv/UJBL1TOGVQ65cVOnduT4vpnTHOl0v46dEep6Pi9NldcSL0xuStXT3nBQexAuxdyPr
         /l1+P2fWv5P82Bx10asYOXOC8mEX/sR3Q5P3fbPxYwLWgzWZi/28rV4eqp6hd7ZEbGtN
         wbmUvmnGoa7Yad+fFqI/OhQTlFO6HR7xGsbz7a2cbQOZyuxh96HeGrfvhh/QjLDTnTsA
         t+mA1+l4EHN91wnDfvlDQT7AtG8RQn7hRfkWzizqzqzrjhTaKXlz5KEQDN0eoH355M4t
         MHEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796071629; x=1796676429;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4MYT+UTQoAdjAEiY7OTyyS+NSv/+5hGgLtGpGz+azus=;
        b=sxkK0b48fNrDTzkHKFflxBU39RoKydOQiXdKMaPks2rnb/YaJyR6ry7GIpsP+ikwBJ
         fy7aatL8dXSu10jTweKMjuCH00WK7R2bYcZgyVIVzVt08+/9EzKfswIO6ZSAx6Be2UBx
         E3BpOdSluNElylz9xJNo8BDXG3kurZE1NqDoRZvwZNzPVoSAesba5ps/HbRbLP6vKK7n
         k7/JSVHgcKOjHFUav01x+2zr0exEKkg2/dxlC7qwOkGT04Rrf1dyyq7hV3t+0pAJ/afu
         FWz3ZE4uhs8WQ3XKykXxT2AS8Jvt2r9g4TSKFlv52EyNiePgEY55xppijooT84WimCMv
         DkIg==
X-Gm-Message-State: APuU4Z8rEs8PsyjbaToyT5HtyZYqXz6PA5SqSVpku3akMd469k4fbBHf
	cBWP4yqP5LtRmMgQnOxqZjWXU2yxS0g4cTcJ+phjs60SE1qJlPMQyPZtYdjBoq+TP5hQhu+Mjqk
	8mjjJyRwn31AMQwdIiozAsSI7F1oF6AkLKxQk8NFg
X-Gm-Gg: AZFdTZfET/MOqKTFxzIwsGMwtT/To+/kI/LdThgh8riv06EDKVbKE57Nxz3Oi6T/1rW
	xKl7eB2VEXZLJMGN+SlJSVzOTHze4HQXpozZiMbYAWKiW8qb1FbV4xzUIKtyfRCEFblv8LehNFJ
	pN1a/tFRXhh52nUHXSFSBqceMrog5B09U13yrnvlr7iLUs2lqSQMAiv0xIPvjdeHcyuPas1OyeD
	eeZOi4r6cgnEqH8ukTtzoVKQsZXWmdVRnuyrLrViygtqqbPEBs7z7URc6SAMokiAKRhQWDtPmlk
	WguFFWQY9sQ9EMaZaEOorAcmMJ4AqXRlR6WwkVvvQZJizQuL+krVGg+tGrITdDjYq2E1s/2XFtO
	4Kujs1jysdqj/hGoKgz89742Nk8PJIw058xHY0GJMclkbOI2sFLvttg+uH4S5jrWGQnqE
X-Received: by 2002:a05:6a21:48f:b0:3fd:16e3:5868 with SMTP id
 adf61e73a8af0-4014db57f2emr35867948637.31.1796071629263; Mon, 30 Nov 2026
 12:47:09 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130204412.632027-1-xmei5@asu.edu>
In-Reply-To: <20261130204412.632027-1-xmei5@asu.edu>
From: Xiang Mei <xmei5@asu.edu>
Date: Mon, 30 Nov 2026 13:46:58 -0700
X-Gm-Features: Aa3M54q3MFF_I-8zdmIivhYohXxNuVcDE_Tox4eTQLUR-ipeLvjyeDqQB9xgumw
Message-ID: <CAPpSM+RR2CobHuRXuXhE4ozF780jB45RTU2bXoE2jeiCmeEucA@mail.gmail.com>
Subject: Re: [PATCH net v2] vrf: pull the full IPv4 header on xmit
To: David Ahern <dsahern@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, nicolas.dichtel@6wind.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, co+bfd69dd4e073f1e9@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

CC: Nicolas

Thanks for your review at
https://lore.kernel.org/netdev/32381389-f6ae-4a1e-b3ed-bcc445430a5a@6wind.c=
om/
V2 is attached to this thread with your suggestions.

Xiang

On Mon, Nov 30, 2026 at 1:44=E2=80=AFPM Xiang Mei <xmei5@asu.edu> wrote:
>
> A frame sent on a VRF device with AF_PACKET carries an IPv4 header
> written by the user.  vrf_process_v4_outbound() makes sure the first 20
> bytes are there, but never checks that the packet is as long as the
> header says it is (ihl * 4).
>
> With a transport-mode ESP SA, xfrm4_transport_output() strips ihl * 4
> bytes from the front of the packet.  If the packet is shorter than that,
> skb->len wraps around to ~4G and ESP walks off the end of the
> scatterlist.  An unprivileged user can do this inside a user + net
> namespace:
>
>   Oops: general protection fault, probably for non-canonical address ...
>   KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
>   RIP: 0010:scatterwalk_ffwd (crypto/scatterwalk.c:191)
>   Call Trace:
>    crypto_authenc_encrypt (crypto/authenc.c:201)
>    crypto_aead_encrypt (crypto/aead.c:91)
>    esp_output_tail (net/ipv4/esp4.c:600)
>    esp_output (net/ipv4/esp4.c:675)
>    xfrm_output_resume (net/xfrm/xfrm_output.c:562 net/xfrm/xfrm_output.c:=
597)
>    xfrm_output (net/xfrm/xfrm_output.c:656 net/xfrm/xfrm_output.c:837)
>    __xfrm4_output (net/ipv4/xfrm4_output.c:28)
>    xfrm4_output (./include/linux/netfilter.h:314 net/ipv4/xfrm4_output.c:=
33)
>    vrf_ip_local_out (./include/net/dst.h:471 drivers/net/vrf.c:485)
>    vrf_xmit (drivers/net/vrf.c:537 ... drivers/net/vrf.c:568)
>    dev_hard_start_xmit (net/core/dev.c:4084)
>    __dev_queue_xmit (net/core/dev.c:5101)
>    packet_xmit (net/packet/af_packet.c:274)
>    packet_sendmsg (net/packet/af_packet.c:3209)
>    __sock_sendmsg (net/socket.c:818)
>    __sys_sendto (net/socket.c:2283)
>    __x64_sys_sendto (net/socket.c:2286)
>    do_syscall_64 (arch/x86/entry/syscall_64.c:89)
>    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:130)
>   Kernel panic - not syncing: Fatal exception in interrupt
>
> Drop the frame if ihl < 5 or not all ihl * 4 header bytes are present,
> the same checks ip_rcv_core() does for received packets.
>
> Cc: stable@vger.kernel.org
> Fixes: 193125dbd8eb ("net: Introduce VRF device driver")
> Reported-by: co+bfd69dd4e073f1e9@bugs.sh
> Signed-off-by: Xiang Mei <xmei5@asu.edu>
> ---
>  drivers/net/vrf.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/net/vrf.c b/drivers/net/vrf.c
> index 79d433f49f80..d90b7e8fb158 100644
> --- a/drivers/net/vrf.c
> +++ b/drivers/net/vrf.c
> @@ -499,6 +499,10 @@ static netdev_tx_t vrf_process_v4_outbound(struct sk=
_buff *skb,
>         if (!pskb_may_pull(skb, ETH_HLEN + sizeof(struct iphdr)))
>                 goto err;
>
> +       if (ip_hdr(skb)->ihl < 5 ||
> +           !pskb_may_pull(skb, ETH_HLEN + ip_hdr(skb)->ihl * 4))
> +               goto err;
> +
>         ip4h =3D ip_hdr(skb);
>
>         memset(&fl4, 0, sizeof(fl4));
> --
> 2.43.0
>
