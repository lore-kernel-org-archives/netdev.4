Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783336;
	b=VdxuYnk4Dd/TfZg5anjRpXmHsbKLpppCtCL+To6Qd6DM90/Hum7iIm+MuvXT9V/Ity7/
	 QxZmTWBpi4aHpNy340EWyVjbu4kKubqTOcxEsedCp9aj1v3BKJjhdx1zhNW3B0bAX+9Q5
	 SVS3zVjf7bJWCbcYORNwW22ozljEswios5/Mgg4tvJ3KrFVGZ2RekJ/eA1PIA0lnLJEpH
	 21KKGHBghKaGxsiKKSrqcqDIlUSPg/hfB1+8ruhdQEkGCib8oVBH7ccImHiGuZOxIstEQ
	 SdO7uI6+x60O8zIGWgf3PSlijxszd1rfQTpY6SUEAqnMNnagLbz0RZYcwUbpZWiJcpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=AHpD+ZiHhgyWq7UWVTm91q6D1iY3ueSSwPU2EasdC6k=;
	b=sQIOAFFtQZbeUoPcguNWOzR0FVNbo1f5I/UfQOfMMnDatyMoPeV8dM/nZ1YTZDFzRiJC
	 mJvmeaQBRfoJ6nveWn3fpFk4uMDHuqAYKo6VZtyYGd04opGLucR8geL5kNEjCx+k+M4BV
	 W4mSqFpS6psuVnkXvzJA1GZJZHiFc5QGF/He38dJSFs/bM+lD6p8vyCssEZIrKn6FfMY8
	 qiQe15koFPAyS+nHH5+za2eV7wydg898CAMX2HDEB6PbZ/shachtNdFZIkvcz4F8O+rfU
	 hZ0DbYYwiBqlX/drLi6L42kbg3K9GY3xI2vWzfunt5Rp0y4piJJ5jnL+l0OTLJI5ZRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DjfCW96d;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F95606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 02:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9F95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DjfCW96d
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921e4a71d6cso9679026d6.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 18:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796783335; x=1797388135; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AHpD+ZiHhgyWq7UWVTm91q6D1iY3ueSSwPU2EasdC6k=;
        b=DjfCW96dHApE5LIluF42w75/DsuTg8m1kD8q0XVwrebsrIrM2E9PvZ6HtsoI+XM68M
         GrcOzmf0BdyTtH/oa3Gj9g5yWiazmlLTLdFTZMakKLWolwtoVQiTdFjj/sdKdPeXVvLG
         Zz1MWav0jOuSnzZzyy+IMv0dzrzalIkz7wCperTnDrq/5iFd96DQhWm11+8pgr47pM1z
         Z24qidOuiVi5y95S6buHzLA75B5PGJeIZdpEBDAbJbjRlq4yRstRJYcCltUZZ6f2WiJI
         irs0cOlN/adjS/WSXh4yTM/40SIUlBkoj9cEbCyWG4nAzrF9u0wDnC1VcR30fH/wMi44
         dEHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796783335; x=1797388135;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AHpD+ZiHhgyWq7UWVTm91q6D1iY3ueSSwPU2EasdC6k=;
        b=QLPbyZJ6/hAnuRKK/TO6ObS7MF/CZftu8NcpwD2Tl25M2/H30+AoLZgrFVA17GIhcv
         bM+nnbaCuHX2pEZyn5xw70IRnewMcHAhStpW9Lc/8DGCyTMLnFNg1/A3JjPrvoRKhwu7
         BXrEpli3yu8qIgIluFdiFf4DzyeG3Mmf22Yr+Y9D9mS1rOtsItBf6uHMRyC9pMqEi3zF
         mjW77ClQ2ZMBXjNRIiyy1jrrhcERmgi6oYy6gARASmuhRFZ2ZJpJEoUmIjYbShUy562I
         qO8wHazAsceijPbCm6kpWWeDGiqxaS8LEiBbSuYjBDE9MbL+CYcG8qGLBH7CpceWlbLv
         5Ilw==
X-Forwarded-Encrypted: i=1; AL+hErFplyUlU6M4feT9euVuiMfHed/P7yG3chBMXHh09f8Uq8gihXbwGRI8pdIaHZhOBKE2rnsKSbs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbCZquEPMlQncoBqKE69fRlHfVGmP4UdOCKJRLtuGY5Yylex0x
	cysaVFYMvbDIER1e3i67/IrelZlxqerCCjwvd9TAKCIBQwLoMSsZ1Izii8d7SM1E7LcSLAlk9Mi
	o56AMoDYGEA==
X-Received: from qvpn7.prod.google.com ([2002:a0c:fbc7:0:b0:921:db5a:6d9a])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:19e4:b0:923:c0f3:772d
 with SMTP id 6a1803df08f44-923c370c0d9mr16364766d6.37.1796783334489; Tue, 08
 Dec 2026 18:28:54 -0800 (PST)
Date: Tue, 08 Dec 2026 21:28:53 -0500
In-Reply-To: <20261209020744.3733546-1-sashal@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209020744.3733546-1-sashal@kernel.org>
Message-ID: <willemb.375af883b7a23@google.com>
Subject: Re: [PATCH net] ipv6: ioam6: skip inline insertion when the payload
 would not fit
From: Willem de Bruijn <willemb@google.com>
To: Sasha Levin <sashal@kernel.org>, Justin Iurman <justin.iurman@gmail.com>, netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Alice Mikityanska <alice.kernel@fastmail.im>
Content-Type: text/plain; charset="utf-8"

Sasha Levin wrote:
> Since commit 741d069aa488 ("net/ipv6: Drop HBH for BIG TCP on TX side")
> and commit 81be30c1f5f2 ("net/ipv6: Drop HBH for BIG TCP on RX side"),
> BIG TCP packets no longer start with a Hop-by-Hop header. ioam6_output()
> used to skip them in inline mode because of that header. Now it inserts
> the IOAM option into them, and ioam6_do_inline() stores
> skb->len - sizeof(struct ipv6hdr) in the 16-bit payload_len, which wraps
> for anything over 64K.
> 
> Software GSO rewrites payload_len per segment, but when the aggregate is
> handed over unsegmented, as on veth, the receiver trusts the wrapped
> value and trims the packet to it. With gso_max_size 185000 on a veth
> pair between two namespaces and an inline IOAM route on the sender, a
> 64 MiB TCP transfer doesn't finish in 30 seconds and the sender keeps
> retransmitting. With either setting alone it finishes right away.
> 
> Skip inline insertion when the resulting payload would not fit in
> payload_len, the same way we skip packets that already have a Hop-by-Hop
> header. This also covers packets just under 64K that the IOAM option
> would push over.
> 
> Fixes: 741d069aa488 ("net/ipv6: Drop HBH for BIG TCP on TX side")
> Fixes: 81be30c1f5f2 ("net/ipv6: Drop HBH for BIG TCP on RX side")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Willem de Bruijn <willemb@google.com>
