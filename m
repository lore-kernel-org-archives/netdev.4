Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439691;
	b=FoYQCH4isAPwWTU4kbJzTKiMTCBM4zbdK5oiIybFtrKICkjXV8HsHd7giGwoXwp004v4
	 KIik7X5Uz4g15NRILPj4ydog0eCFJATnW4aF5D4TYZ4Qf6AM6XJiLDTbTHitQOFiL4yuV
	 DwsPkihZCndNMSsUpqMlkh1Ii0JR6MGn9ZBrMrEJTjZGLKjZ9ELeivCiIgtwXa65jMcsm
	 JRFzAhnMcMZw+fVYEdfVWJ1Ey+8XmA11FqsKLhJBTnhHTOpIytn204EwSXBnc+e3phV90
	 x/++pGZgQYWmZ74ebvGRdbI7ihdHf4pfWAp+ITznB1pudGtfnBaf/B4WBgeqGvu+HTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=2l/Ta+DkXF1Mkz0K79qdfVOpQGP8k6BEJj/YNqteGqU=;
	b=OmJ18xzSfoUDjLn6814uEBWKMdHL0Saks8noiaZOkVUTb72kuChIzm1/cq1STnPrn3Sa
	 JgiJ122c0zPxpIB5ncmBFuZQ1szrX8gn0GNElfsbPyI7pZLBRJ5h/k1WsA/sqGwKIN+ZT
	 XqUasFUQdySI9yQt98+cop7eUCY+Eg531e42AoBAKa9lxyHYHIvlgkQlWXSArmMFMRe1D
	 2ZGzqM4hbUzAdossRWL5TfOyHwqGqkHhjYb4r4qiv9HxG0KMRZv7S5VZQ1Z5hVWaeoQbX
	 bRbdHGE1GsaNRiVOgYNZupRoTH5A120naGK1U4Hjx7+ArWQW3ZqeqkO4RuWYlkweYDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=bY099J2U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D50606A327
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13D50606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=bY099J2U
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5678b92ac1so118873966b.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:48:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797439689; cv=none;
        d=google.com; s=arc-20260327;
        b=Fbgjw9dbbvq80ADQZh2r6N7mh5X2MkrEGYvcKwBrAsdSv4pIhyGTob3SD6RExZH+Cn
         dzhn4NuMPSrOWFLpnQgvRn9526q2a25VtpGWVZNkWOa45e3jyc/HPi3asKmpH1jbxya4
         x3/FGJ3lzW/nWSKDLD8kVrcOoWS3h4YddrFB46+UADTFLIlUNh6hgYDAnTvU3o6JetRD
         oE4M3DOgE96N8butdT2v6pYePUvkdFQrvu0b8ATJcf9L4rrsuGXrpsyhq3I2WHclu1Km
         mRzC8vE7ycrCmIQxejgeGKYQM4vGZXJUvhjf9MGUapbe0qR+05DkRy7NjL6v0d9NE3bF
         cMrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2l/Ta+DkXF1Mkz0K79qdfVOpQGP8k6BEJj/YNqteGqU=;
        fh=itk9CrdJuqYHaUYCSmZGSLo8KbxLLrwUpfoKByDvU10=;
        b=Lxd22rdhJfznDt95+P/Rg+PnlZ2Wx4DZwemsWd1+YlnQkY5M4fPYzC712Uut+sTYgG
         34JbBfHGCoElUhXORuOB1gCQsVM1hxBOYg9HX3eT2LUR/KdpBGsZlsIFFJu7WlgZSKDy
         KiMMTHMb9AMNUZw4l3gvjmMfDG7f3PTtcGMm+i8RlQsnfLQ3JRHESfHwwW8GzYmAWRtI
         O8FEX8mXZ4MXus/mMDasPfynWTsbqCnmjK+wUN9j7wqWaXsGo0i2dIeM+8gLfYTXsk5/
         mBr2RKFMufmXuotYk08nhSQi4WzzHAu7Ou1XQI/iOCSHEwlJeB2smSsjRZOb26F7bA0t
         Jt8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1797439689; x=1798044489; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2l/Ta+DkXF1Mkz0K79qdfVOpQGP8k6BEJj/YNqteGqU=;
        b=bY099J2UG3fWi1UWqzvTiEAVXA2QvZlXMrN/bObCwn6D0XLhIyE/v3r3drRC9o1ovD
         c2INeobBruiMVkobVelbnm2n4SDnFNQlZM4d5k88EAwQGUeUjGDngskvx/mm4sqDx0d7
         lM87rziTvIVm70PoTImlzTfmSYziyGIWUjo6ftXUU9c8wzjNNdHgf2U4N0teVHcixBka
         XKarBk/gzJ6A47jWqV4QefUMxenUYS1vxUuzBdytmASX5qmXsgivOwYnslG6q0jem6ii
         03isJqoLXJyAgCaKXu8OE65NBkwEZHRO6erZxsjTxBCQn+xKm3NGYgTfULUb/xxslonv
         HODg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439689; x=1798044489;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2l/Ta+DkXF1Mkz0K79qdfVOpQGP8k6BEJj/YNqteGqU=;
        b=zeUqOLgTkcIJBf76PQE13YkE8xsbR9nA+qAtJoXNBZ2HfZzmDNGu/s8GlpOK6EnwZ2
         Yc+NJMflz8l1PgdSDsZdpHb05U4ZahtNb/Ytx1bqzF1xVqGA4TvwUQU4ZsB7sycsWBZC
         KiOaRV3jOULbF3BwrZscgGvtSMy8Zu0ajgVBMiyoXEoyMCsE7YVrsdgvyp9xwxY+ZUmO
         mWzNNQmaER06Tet4dG3kCb23UWxYe5bvEfTK9UDV6mKzDGbIDJpZT2QSikWypEAqsJQ7
         oc/SmoyjB35N95jUfdLuU6e0UYyleQTlzUxe6GR/DHQHmowYB2Q+vfjo0bNHhvw+wTw9
         KvSA==
X-Forwarded-Encrypted: i=1; AL+hErHHhlYbLTACM/zEzm/5XX0dl7IHRdVqKdaaBIksB9dPFj52NNjmO/EyHkI7VkH4GL2sQm3AQys=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEbY/3hLKJA7HfSekxs2oZ258joki8x8/vD9PudjuKZwqDl4Jj
	o6KULaa+j8smeUvqtxwEWE1eOUkrbrxFMXI/Sfnt3ySJotgGVsbYSUyJXN1uYbs9T4/xBaIMngl
	nI1dmlkZCMlcbTbeUFH3t8bCTBy60logWLTjDlojDbA==
X-Gm-Gg: AZFdTZcSFYAEZqfMtMAd1ExtJM1jI/woaEjPs/kc53oN4Vu5zdva2xsB9i2G5ctf8jh
	EwdeFYleWZX0PTVyt3Z4QIHJLfVS6QtRYYECTMi8WG+Hp+OzX50NPW65OROz0iOmVLVQCBrYhNV
	j7pAVLz6t9ZCMwOflDZ9QJoSOydRaTbxt+LyU0uqwCHA5wbo9zZDQKvoZbIUDVgc1ng3feJ//jo
	117gU7AM1Pd8TaHgb7jqjt8/qjiGdkGWFcH3j1oT03eFi4RnGfj0mNrrZhL8Iy3Nqsu+NV+EOq0
	KcZn5LM3K92XtTGNMduITZz3KCJHevCrg8Vuv1xe/3lihn/SjXqt1VebbNpGFdbacvcTH0IiprF
	f1p8f8Ft1m8jlQA4YVedIzDb8cDL+UMbz5j+CmxvGkJje+wT0Bvcy0TMIaS5VGyTwdjRj/qyB3X
	AJMFzEpqwoRcY41/QI
X-Received: by 2002:a17:907:7b85:b0:c53:8d44:8acf with SMTP id
 a640c23a62f3a-c5675029b0dmr237664566b.27.1797439689467; Wed, 16 Dec 2026
 08:48:09 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215134256.1953484-1-rmustafin@cloudlinux.com> <179743181323.3136.10687788406212516070@kernel.org>
In-Reply-To: <179743181323.3136.10687788406212516070@kernel.org>
From: Rustam Mustafin <rmustafin@cloudlinux.com>
Date: Wed, 16 Dec 2026 23:47:57 +0700
X-Gm-Features: Aa3M54r_1I96tCiSjF3dDVOfHY6BRrDQVGVrPYTt46yNP89ZgJpZ3IkEhV8v0Tw
Message-ID: <CAG6=z5u4YS+yYdPZKgHA49iCtQ7sertAM7HgqBzFEcu9c9Pcew@mail.gmail.com>
Subject: Re: [PATCH ipsec v4 1/2] xfrm: use the frame's own socket in the too
 big checks
To: netdev-bot+sashiko@kernel.org
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, shuah@kernel.org, 
	netdev@vger.kernel.org, ipsec@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 at 9:36 PM <netdev-bot+sashiko@kernel.org> wrote:
> > -     if (toobig && xfrm6_local_dontfrag(sk)) {
> > +     if (toobig && sk == skb_to_full_sk(skb) && xfrm6_local_dontfrag(sk)) {
> >               xfrm6_local_rxpmtu(skb, mtu);
> >               kfree_skb(skb);
> >               return -EMSGSIZE;
>
> [Severity: Medium]
> The v4 notes say that keying DONTFRAG on skb_to_full_sk(skb) alone could
> report the tunnel endpoint address to the sender. Doesn't
> xfrm6_tunnel_check_size(), on the same output path, still use that rule?
> [ ... ]
> If a segment is larger than the bundle's dst_mtu, the sender gets
> IPV6_PATHMTU with the vxlan outer daddr (the tunnel endpoint) and the
> outer xfrm MTU. Is this the same leak the patch says it closes?

This is pre-existing, and this patch does not change
xfrm6_tunnel_check_size(). A UDP_SEGMENT sender through vxlan gets the
same IPV6_PATHMTU with and without this patch. The commit message is
about the xfrm6_local_rxpmtu() call in __xfrm6_output(). The GSO case
needs a separate look.

> > -     } else if (!skb->ignore_df && toobig && sk) {
> > +     } else if (!skb->ignore_df && toobig && sk && skb_to_full_sk(skb)) {
> >               xfrm_local_error(skb, mtu);
> >               kfree_skb(skb);
> >               return -EMSGSIZE;
>
> [Severity: High]
> Can the same oops still happen through IPTFS? The subject says this
> fixes "the too big checks", but only __xfrm6_output() changes.
> [ ... ]
> The v4 notes say this was raised in two earlier reviews. Would it be
> simpler to add a NULL check for skb->sk in xfrm_local_error() itself, or
> to add the same skb_to_full_sk(skb) check in iptfs_is_too_big()?

IP-TFS has its own output path. A separate patch adds the
skb_to_full_sk(skb) check to iptfs_is_too_big():
https://lore.kernel.org/all/20261127142550.66326-1-rmustafin@cloudlinux.com/

A NULL check in xfrm_local_error() would stop the oops, but a forwarded
frame would be dropped without an ICMP error.

> [Severity: Medium]
> The commit message says that before the patch "a local sender could get
> the tunnel endpoint address". When sk (the tunnel socket) differs from
> the frame's owner, the frame now reaches this xfrm_local_error() branch
> instead of the rxpmtu one. Can it leak the same address here?
> [ ... ]
> The v4 notes list this case as unchanged, but the commit log reads as if
> the leak is closed. Could the log say that this patch only closes the
> rxpmtu side of it?

The sentence is in the paragraph about xfrm6_local_rxpmtu() and covers
only that call. The outer address in xfrm6_local_error() is pre-existing
and listed in the notes: a UDP sender with MSG_MORE through vxlan gets
it with and without this patch.

Br,
Rustam
