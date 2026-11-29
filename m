Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984466;
	b=LdiKLy7SNxik+TC8Epnd/iyfirDpnjaHF4gEXr5yXJGTUGJz+jHWNDfs1VX+gRNaEYOw
	 V1D0zxvjzmQ9aS45tutMqKk8qclRvy6QVAYANh1TKnOsOYLU2cESA4Y3YCBvZoBKW6TEj
	 6L1xY0ueBkPcrE4BeW1sroo1mj1ft862zuAStd6Z0x4ijCGoH6BsdvzxGObMI4qpjAxsJ
	 C2b9/jqbnVOxR44bsUvhHF599MP3Elfr8EdFehoHafglCvrNstslxmyVmnxIJBhRbopwQ
	 OzlzDubkBgd1q6vIshYfpT04QHtnLC6ZLH/h5QMZeRF4MoHRFViwI9B/3Od2HpVtuuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yFspi58N1GPS0rLd4rRw+vooWBlDA/OBdNszlqJ3BjQ=;
	b=2/uTmIGJiSvmnJJ9Ceip5dapZb89zIxAyKawSaj1xiO/c0ItijkowQWiSfpB/CF50Yug
	 PqSmuo0v7rG31bzd+ovBvgeaB8dSCKmr9eB5q4iUVHonlpgDgVIvQvdmyPHRjx/NCbJr6
	 yxmuffpHVvQz+KJ+V/E31slCn5jGFPoEuBd6LRv39iquonMa0sRzH/iMxV26XdWZGmwBR
	 AJNCOFD1w9PaPrDm0zXaCTr0OWVkmroayjcmt/BoMGT4ggbh6Ttngeb3ooAracF6H5kSe
	 x5bprBozxdm3sOraaC1Nd6+uIL2RCOvAgntwgmMEQxCxgeCYSC+7gbZmWj9InnDruQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=iZzwCZVY;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D00D606A327
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 20:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D00D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=iZzwCZVY
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-38692f62b22so14299225eec.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 12:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795984465; x=1796589265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yFspi58N1GPS0rLd4rRw+vooWBlDA/OBdNszlqJ3BjQ=;
        b=iZzwCZVYyDVGJ05tUSNN3J/XnPx29JdL9af0j5K30nBebojw7Fs2xnXGymMqyPjyvX
         NU7uQmrLQ7vvCVx9jMA2S26DYWTfA2pncyg2Gp7QipD9iPUlfxBF+Ao6IKVbVV1cBP2q
         buqs0b9CrZ3VdRoRIUMh/k7XS4WeWBc5iPxvOrla7QEQlLnl/qo0P4SkxhBFxGR+6nZy
         tJEqR8LLmdpcsc9S+V2nEVpnIU887FuciLa35ctNlp2oc7Mn3O6YuXxE2slvs5wR8Yp6
         WsfQxcmhPMvrm2RSdwoxqC0fylZRLaMJF5pF3GkUmHmVPRGFUrjaYtc+9L04wWBu4562
         B5EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795984465; x=1796589265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yFspi58N1GPS0rLd4rRw+vooWBlDA/OBdNszlqJ3BjQ=;
        b=Z6VNKIMj1tKU5/N4tEDgWuVcS9gqr8/OYfyQVatOJrJDF20r9dC45f4YzsXVFikNBW
         x5HfbjjhyImfGSgqh39QeYew6CUxyBqPHzuX+bT3I2XZrgsIssSbWnWwom/oW8ljXTNJ
         GEEl9bV7Y56fnFbyGdl454bGJR5U6xEi5TrTQhrCy2iWv2rWDqdPCzgclWRqZ2BcR6hN
         fo3/v6OOzjACkZ5490zdLzAluI8n1lA5FV6w/KvSr+D3QxjGpMqfpxDeJE75ZqVcUK8N
         lNB5YbyvbThDp0uLHdabhmMsF3fn4sBr2slQ7THJzC8qx0SjyY4FY9KN7rJJfqCWsJmX
         BJMg==
X-Forwarded-Encrypted: i=1; AL+hErEIIH9tw4nkxXmhBpdmysuQqq7QFaHd7kVI/Xa8fW/aimAQjl2mb6VoBHsx8hpZlzS/C9OA+OM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9q+JvqbCzEWkjMKxZnAkOFmvQvIrc+gHeFmgsHHxUrF+qmkCRW
	aQKxRLBHdoanvOlXatcdSN5rwLD3uY9aAb4pAWk5RY7GHlNLZ639uzXUxnBEOyD895XljDvdguT
	KI8/gs08Jw8i6Q1/t/RX8NUXNbcBt9h9shqqi+hSG0aTgfJVvZsnZ
X-Gm-Gg: AZFdTZfCN7tawW6Cg2mWD7fkWQ7gIvFqUJR6bkX6GiPLpDutyJb63ondTSjtmRkhGjz
	r2/TGgSMz6OntUZA/BkcvgYwX2uTr6aHIBzUVIrt96ODwF6VOtPuLvvqzqRk0t4Z+l+OlnOP6/f
	n6YgY8MQ+rWTP4XSpll7WvYdrOAjKYNwvW5F/ncyb7OGksq9B28Q935TVsD2biIlZfnahQLw8c9
	rMy6qZOvajkpI/sIuN6bpRg94Axakur/+k4jX1xQfmtPRYrVzzi/4rdfV4l2pdVSkhFRTORdChP
	eszesC+7wfVqzjpR/eY13yDLtvg/EVVb93Ai6k2otGL7DbeoLctYOGGc7i4tYrjqITFKSS//QaX
	SehayLwocW0NG+sO12AlOzOgAS/g=
X-Received: by 2002:a05:7301:fd06:b0:369:f05d:6c5c with SMTP id 5a478bee46e88-3856f549471mr30537328eec.28.1795984464677;
        Sun, 29 Nov 2026 12:34:24 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385667decddsm5163204eec.9.2026.11.29.12.34.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 12:34:24 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Dmitry Safonov <0x7f454c46@gmail.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH ipsec] xfrm/compat: pass on the translated length of a socket policy
Date: Sun, 29 Nov 2026 13:34:21 -0700
Message-ID: <e1f89dcb-9236-4232-814e-7504205508b1@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <5249741d-fa84-4d54-bf77-45f48dbbb169@mid.andrii.net>
References: <5249741d-fa84-4d54-bf77-45f48dbbb169@mid.andrii.net>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

The netdev AI review [1] raised two older issues, outside this patch.
Adding Willem de Bruijn, whom I missed in the Cc.

Sashiko (netdev AI review) wrote:
> This is a pre-existing issue and was not introduced by this patch. Does
> this translation also run for x32 tasks, whose layout already matches the
> 64-bit one?
[...]
> Would compat_need_64bit_alignment_fixup() be the better gate here? On x86
> it is in_ia32_syscall, and net/ethtool/ioctl.c already uses it.

Yes, confirmed on ipsec master with X86_X32_ABI=y: x32 requests are
translated as i386 ones, so their SA and socket policy requests are
refused and a NEWPOLICY loses its template. Gating on
compat_need_64bit_alignment_fixup() fixes it.
x32 readers of dumps and notifications also get the i386 layout, through
af_netlink's compat copy; both fixes will come with the other xfrm
compat fixes.

Sashiko (netdev AI review) wrote:
> This is a pre-existing issue, but should this translation be limited to
> IP_XFRM_POLICY and IPV6_XFRM_POLICY?
[...]
> As a result, a compat task's PF_KEY socket policy shorter than 164 bytes
> is refused before any key manager sees it:
[...]
> The gap came in with 96392ee5a13b. That commit replaced the
> in_compat_syscall() -EOPNOTSUPP refusal for all optnames with the
> xfrm-format translator. Could an optname check be added to this fix?

Yes, it should. I have that fix ready as a separate patch, which runs
the translator only for IP_XFRM_POLICY and IPV6_XFRM_POLICY, and will
post it with the other xfrm compat fixes rather than fold it in here,
as it is a different bug.

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/5249741d-fa84-4d54-bf77-45f48dbbb169%40mid.andrii.net

Andrii Tereshchenko
