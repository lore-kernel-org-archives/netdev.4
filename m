Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901823;
	b=s/SXt7RNDu6am8mVDlXY47BPW5rLd3xtCOGp5TRXqpiMlgkwPC6D7JiGm0BXUc9bUlS9
	 FdQs9fmSmZa8sp7TKGSDhQbP+M0DBYEdqxtThWKZT0eI/v86em5i+aULVcN0fIOohV9LD
	 D0B1xL/EWs9n0mpcItkAX5ZAenzukpBErq/sAH9K0gdMLcctujOSWZl517ZkV/te0nlRI
	 axuvGM9VXW/W+77zE5V8Z2k2CVtAtONBg/lJpfcIXtdm4NSJBetjnF8qoVc8s/i7Na7YF
	 CGjPVt2xqQ33HBfH+XY1V4/XHiCYijBT1Nx+UJM6v60/k9EWNAC3R48ax42KJbquh7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=wjx2NhL31uLxuKRI5KG6ksFkbrBiTCgLh3yc324aHFI=;
	b=lRmY3asRtYmGaeFiz74I2BzXJrBselzyrnsVJr0FnroHX1hrmzQ+4fBk3ckh1o9Y3mmm
	 7Fk1hSemQi76XcpnY5sJufrTIvWQ5CovWSWkAW4IIGCTr6Vit2fRViXyDgqm4RC36Rm7z
	 FOuky9ONq2Qwnhl9ISJFcee3ixGkPu7xwH4TkmYQHZTAgvSBij9P4r/K1KKiGcVl4DolN
	 TBgzW+bQISJhAusy7ehqkwNIY2v2pehBUPFkq1iy+BUFxoW1c3Z3NvMZg7kjE0PUtoUuz
	 Bl9dS3Ga/s4PrdLSmWC4dcPX3M3lbe2xVPe8vb/D1dDpKtP01A1DFlHBVP+UA6rAGhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=cEtdgCIe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A73A2606A695
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A73A2606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=cEtdgCIe
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5273da69b9so315315966b.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:23:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796901821; cv=none;
        d=google.com; s=arc-20260327;
        b=GT/EziUvxyu21Ny9ASDms4MhZkuw41rvExaH1tLKbZKLKZNCRvDt0VvYNW7u4b9G7M
         jOtW7Yr+vhen8Kp2OC9uQ2gw8vN4EfMZmcfkDXPchdacKPiNdO+zEosZdjbudFaQbNTp
         f1V16OeBhPIKRAivPnBmlyXywPEomw/ICUgi8WNjcWoz2xRO1BxrxfldtVR9Mfv1lICH
         sWdQ+j3wX20TNo2CS+BTEHiBf2uXWVzLziRX/DpOw8QBc17nMS564RD+iVGmC1DnYvbs
         M0FzYkbWs5k2QSZWNnSNPf21qn29NPg08OrCHa6uGG0Dd1OZ8mQir0bmUrFgsomSM/5F
         3Ufg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wjx2NhL31uLxuKRI5KG6ksFkbrBiTCgLh3yc324aHFI=;
        fh=ScHHr0emHTdQ4Asle49G5jBDjNM/OowBFjFg0YIYoWs=;
        b=knbyxQ6r/mjNZcc2s5S+ZYVdllt0rN1WvrXGVL+w9lIJwcx4ssbnwrbNin0s/23rf/
         Ys6dC0X36Od7jnHYxYVrQP1/G0aWHcqS7aCxHsn+jjZ5OK6fjl2gg9YvrhDKweiaHqn7
         I9Fuefszi1H2DzEqwT0x09slvO+c7Nn/S1ZCxr2ANhIKiqBER//FiH0W8inGe2SiL5AI
         Y1BuNpmv8MyUIinH8xHA7/kTSAkR3/jlGfuq5Ilg8klLd3H0kt4nzEjlitZR2e0kTkxt
         bDH9EhQu9mufvshlaKsbsDgKeEtW5FlH0CKJuA/kGeMKDBOoYgUTD4hFPakfcu1zR4fI
         dpMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796901821; x=1797506621; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wjx2NhL31uLxuKRI5KG6ksFkbrBiTCgLh3yc324aHFI=;
        b=cEtdgCIesEF6iW6eertBOtIC0sT0qi/gpU166ivS/hucRJXNPEY3/MtLVgBVEWc7z/
         uG+S0zLhRvL0J+h1GajLnX7s+WApFGWUsVANdg/4cILIM4fFUFYDR0z+WUZ93Kxy6Beo
         4r/eP2eIs/9900R7N4Dw87/+TanfgVgQY6K3yMP6WfQyTfqHzTirzvUrHVdI0k3ltWOn
         RIyaWNamtYmhIktp1JG+UbTMwQK8UXOBM6iOdIBP9WySgnkdEvLNCEK0b5ZqnSsZBdJr
         cnPzs4I9+7YW6MTonucjJb//hHloXaxG0st85Za4mt4ZzFJ6/hkYQjqc7De7Ev90EfJZ
         Wq9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901821; x=1797506621;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wjx2NhL31uLxuKRI5KG6ksFkbrBiTCgLh3yc324aHFI=;
        b=uqNrpEFBpc7BbqX9iWhMSGuDHai3cKTtLnn7DKIlSVSAFf0GGNLl++3EbPUQXyLL/0
         YwXCJ5CyY+AwHppR+F+4wah/VACsX3nBv6cF6e5pn0nIhLCruhxDZB70OJsUim+1HhNp
         YCX+s73csPLj1Dx91Golxrx9Sc0Ljm3pTLt2f5LsajDUOB27WlnJByLjB3Kg76CiSIMS
         ajEboPNuX52wxT/XEOQmRhRXCe2hQHAI9lXjyWzymlmB1lI1OZReRLn8Zg36oZgbUXCD
         hY2SUq5yanbMsCSegFmY5H8yQNp2GtuR+5b92tMqRHpO2CvphFeuqgvqLCTGMugRfFbC
         9zQw==
X-Forwarded-Encrypted: i=1; AL+hErF9XknmEePE46DESgDNuihkNnv61Hx4l+KMw+ymaGSc2nqIsGDOb4YgfsyFu8xKAZwAomD8nMI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/dUDBkO5ioehnFkPwz9Xiu2SlV/aC/doWB/W4uvj38Cjpp0GA
	fLq2h6PgmIQNR6nM4aZSqMoN5S9Bpcz0Ly7nkRQHHqXuCoQ8fSIwl3YWceQa5jIb0RdMTIWYCOR
	YOPFvf85wkN3Fry5ZJW1nk6hCPG3iDDSxkLRw1Ekngw==
X-Gm-Gg: AZFdTZfVfTDSmbBJn4AOAteXJ/i5ZZzxdqj4ujzEMJJX1mkjkUgsWJacHUTrD8N9B8S
	HrDNS4LmHogHdt0nPqC2JpaqVdkT/d4oq0hVw91Jl4k8tr5VUFgvlZIhe7CJ23rJ1xZ3RrGTjXg
	YG9bBRSg8YXaKxnDz02VeyX48G7h/tRejPyTL2aFyIvNVVAF/xSJVmySnEmGC54WHEAotLrdvZU
	HiI/LftiDPwv8ccsJhUXS3PJT8reZ95Wkc9wnp/jwnJIOe19VXYaIJsWvaHxTB8Wt84NGUAHThN
	btKUJH2fLLPxLikHrskKBPIxmslXipYd4vk6KtY2w0NGqCZ+dLNFKg5wgqZcdubN30uqIEDiMe3
	xXjWaix6igo9HAJ4LpEfldHg+CGLtFLBYnTA=
X-Received: by 2002:a17:907:2d87:b0:c55:83d9:9817 with SMTP id
 a640c23a62f3a-c55965d5910mr387066166b.9.1796901821062; Thu, 10 Dec 2026
 03:23:41 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207141707.927138-1-rmustafin@cloudlinux.com> <179689067351.3148.33244166449591959@kernel.org>
In-Reply-To: <179689067351.3148.33244166449591959@kernel.org>
From: Rustam Mustafin <rmustafin@cloudlinux.com>
Date: Thu, 10 Dec 2026 18:23:30 +0700
X-Gm-Features: Aa3M54p7-HH3h_6ltbylAQBnO7YOeBJwojTUnhTSDlU6qVDPOb8iNVLDMNbyc1c
Message-ID: <CAG6=z5tduTROp8JKLMB6PGEtz1Kazq-9B2opPj9AEutiajtQ9A@mail.gmail.com>
Subject: Re: [PATCH ipsec v3] xfrm: use the frame's own socket in the too big checks
To: netdev-bot+sashiko@kernel.org
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, netdev@vger.kernel.org, 
	ipsec@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 10, 2026 at 3:17 PM <netdev-bot+sashiko@kernel.org> wrote:
> > - if (toobig && xfrm6_local_dontfrag(sk)) {
> > + if (toobig && xfrm6_local_dontfrag(skb_to_full_sk(skb))) {
> > xfrm6_local_rxpmtu(skb, mtu);
>
> Can this hand the outer tunnel endpoint address to the socket that sent
> the inner frame?

This is pre-existing. Before commit 1620c88887b1 ("xfrm: Fix the usage
of skb->sk") this condition used skb->sk, and this patch restores that.
The outer address comes from xfrm6_local_rxpmtu(), which this patch
does not change.

> [ ... ]
> Another option is to take the DONTFRAG/rxpmtu path only when
> sk == skb_to_full_sk(skb), or at least only when both are in the same
> netns.

Steffen, taking this path only when sk == skb_to_full_sk(skb) would
avoid the outer address. The ip6_tunnel case from the v1 review would
then get EMSGSIZE with the inner address, instead of the path MTU
report with the outer one. Should this go into this patch or into a
separate one?

> > - } else if (!skb->ignore_df && toobig && sk) {
> > + } else if (!skb->ignore_df && toobig && skb_to_full_sk(skb)) {
> > xfrm_local_error(skb, mtu);
>
> Is the fix complete? The IP-TFS too big check seems to have the same
> mismatch between the sk argument and skb->sk.
> [ ... ]
> Could iptfs_is_too_big() be gated on skb_to_full_sk(skb) in the same
> way? Alternatively, xfrm_local_error() could use skb_to_full_sk(skb)
> and return on NULL, which would stop the oops at both sites.

IP-TFS has its own output path, which this patch does not reach. It is
fixed in a separate patch with its own Fixes tag and Cc stable:
https://lore.kernel.org/all/20261127142550.66326-1-rmustafin@cloudlinux.com/

An early return in xfrm_local_error() stops the oops, but the frame is
dropped without any error. Gating the caller on skb_to_full_sk(skb)
lets a forwarded frame get the ICMP error instead.

Br,
Rustam
