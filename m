Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636285;
	b=zBm49Ps1X78CAYMraXcsiJiyvNefwXb2M0ufY7KfjWggCUj76/n2E3Iyvk+4wO1cJTEx
	 /gVaGKYCAV3yPufwEbrho0KfGcYez3pi6Swyyc4u5tZCAySrq3NYA086rZCAWGdJn8d0M
	 XuFwPQeHJ9wMxXRCas+cBa34PwjWnr42YH3Cd80kxqaIvSSJwj4KAaiL+azCqywTm2gl6
	 PJRxsvFMRxrcBz+mCHRIu4h7fTVX/PQ9Q8gaJwDuzZqtMHjenlv62edsM2cH2iNGnQhlh
	 n8FPF6ozOhYID4vVxjOMInzBuaVr2vCpD1+zrW94QPrUI/DfpvxhtxuuUqThq2Nkawg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=TjTrC0JCP9p9dHjreXzYferOQwHXG8OvOsLbe7wJ8YI=;
	b=WM5+lPZ34W0Bp5zRoKj/BwxmbvD6a10PXpK918OpsMxseDOShO/w8VVqfQ26dI+u9/yu
	 oAXm8gqemFximKkTdQtaPV58t+VVZhdXiKLWtzJKcmO4ZCys9mSeBGwQ5Ow/H/WKlmi/q
	 xdxwpfIRTbo1R1zk4Chll87QpaglMtexQUyKioVVHrayG/szFzazaL576nqvvPRuMd0Cu
	 UHhoyqn4sqzZu0ZPobdceONuSBpEvxg1hMfQDlIr8Mw53q4vQLxHDRtqAuwm1ieeOK5/v
	 QJB9HP2wjH47nX3CShPcust6M/u/K+Vt9fPTWuYHFyod+OJjlXh9Y+z/8pXANZ9UpPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="bdX1v//K";
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA2E606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA2E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bdX1v//K
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94cf0da7f56so594890185a.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:24:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797636284; x=1798241084; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TjTrC0JCP9p9dHjreXzYferOQwHXG8OvOsLbe7wJ8YI=;
        b=bdX1v//KFfAFOp3XQSwIinlv62b13S0YxwbUZwlRe7iQZe3YxhMmh2maKqdVj4b8er
         0bLitGsCQguWYwtHMDgSSnjB9VFaOfY31WgVnaenQRptGd4JSgPV2NGmubu3jpxDLIaU
         34VJCkxtEA0FUnqqfngixs1CL+fUxY5PlS4IOv3UFvVUGInI2aOUYve8QCRVNB+ROtE9
         rjgW4bhZjzvl7Y/tyoZSYlheZEAsAR8GXdd/NMIkA0Bj1kgAgp6me6n2/0FC88Jn2Btb
         4oUAmQ3jXMpUBXaeT4GsCaR2R1u+X9uX7QZ8FuJEUct/FEU0RBZwyp2wM3h4gaYj4sXU
         u2eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797636284; x=1798241084;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TjTrC0JCP9p9dHjreXzYferOQwHXG8OvOsLbe7wJ8YI=;
        b=SE1pp4InzSIu36L10xTKx9J80r+oPMhfAZ8Cpqsl34tsYg1xTd0tuBAvKJeND6837/
         /8b03xccDbzaODFRLIOxVEgnRz88rnkSoexV4qwcpzKlnpGJH8LAZ4lVWajZx7IDR4lw
         EoCy5rbSlRma9GlOGEOV3PK30UOHXJboWKhZD49SSJ9q6B0tItkg8INIpq7QH3PK54z9
         pkkwXPaWaZjrhrLZlXG4MZZZDH/ZeseUTOX0vRr6Qd3vh59F6ahkErRB7zdeU8o0msEG
         T2G3iLxZN1J9RPgiv9Bx07BEYugOkRwcMneCDqplFoyfcu5l2apDSYVaR406YMHsS49D
         VK9A==
X-Forwarded-Encrypted: i=1; AL+hErESYpIPcJEsyB3ikBbQXXAknvDDoZnSMkKYNGNRAQpEOg/qUnszSoLHBpOXHifwYLlS9GzBjNo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHV3dq/u5OfiarwDp1u0xGblQ2w6RhT28yYngxT04Y4mVdK/xju
	4pH2ZDDgqskvUxvIu1nq9EGLGLpgmmCu6jyKfKp4WutxE4APAWWc0VoXWrNyxTow+BPPTKF28JB
	pgtPEAQ9JSw==
X-Received: from qkha5.prod.google.com ([2002:a05:620a:665:b0:94d:fe13:dba4])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:3912:b0:94c:9851:65c
 with SMTP id af79cd13be357-951dd4bd99dmr19730385a.20.1797636283723; Fri, 18
 Dec 2026 15:24:43 -0800 (PST)
Date: Fri, 18 Dec 2026 18:24:42 -0500
In-Reply-To: <20261216231319.4917-1-parri.andrea@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215155004.2824-1-parri.andrea@gmail.com> <20261216231319.4917-1-parri.andrea@gmail.com>
Message-ID: <willemb.33c6d0ce9cd0b@google.com>
Subject: Re: [PATCH net v2] tcp_metrics: replace reclaimed entries under RCU
From: Willem de Bruijn <willemb@google.com>
To: Andrea Parri <parri.andrea@gmail.com>, netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, Simon Horman <horms@kernel.org>, 
	Jakub Sitnicki <jakub@cloudflare.com>
Content-Type: text/plain; charset="utf-8"

Andrea Parri wrote:
> Replying to the Sashiko review of this patch at
> https://sashiko.dev/#/patchset/20261215155004.2824-1-parri.andrea%40gmail.com
> 
> > Should tcpm_new() avoid holding the global tcp_metrics_lock across
> > kzalloc_obj(), tcpm_suck_dst(), and kfree_rcu()?
> 
> This is the question asked on v1, and v2 doesn't change that part of the
> patch.  My reply there:
> https://lore.kernel.org/netdev/20261210124947.3448-1-parri.andrea@gmail.com/
> 
> Thanks,
> Andrea

Unfortunately the series does not apply cleanly.

Please rebase and resend.

pw-bot: cr
