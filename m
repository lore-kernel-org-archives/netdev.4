Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798583219;
	b=ASlhqpr/3TSHWnZaO0TkdfAFumAARmd1pnlXtYaRcSqyKGvwuGp2L2Dc6zQdDtAh2QgD
	 6wJjXKhy0gsjzBAhqEMrAC1W9WTlOjt59ycdRqvTA8WvGCIfGxEDMS/rRhX+IIPD/pU0O
	 HIIYpue7MdaN2B9H5oXuFWoyC9NmncaaUqO3om5V41GzbgLvxe2qkArY3ew/PqbFRnza/
	 wWTx8D9nLW3PB3wSCSrQSzOFUy3tQwvRWTFFnRQrozYB6pvPYVtO1iaf24susxFApi5ws
	 jcKElfxX29PqTjVgNqTdqtO+xhw6tcKqQTMEpdb8Kz4CIVUhTzxS6Ub97uSGYChU7Kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=czMjO35YLAuqiOSnUZLbryvAv5UDhH0HFoCehuuCzBo=;
	b=s+NGxlhLPHPhpr4qXiOOFkQZPAg58arnznnKAFXU4CU5qMBI5CjXCydPoUW7dd8Gh2Xv
	 lYAssNaNkah4WTheeyMwLdhgFs3N1iX/rPU2HfNC+XJmOI1+SJbXQU0+tR4Sm34m0OOwr
	 UFa7vKrKJaF4qRxVhWN04h7E34Dvqzw0VYSozL36RIILP5Y6LK40g/8dGxZyS+0mvE3M9
	 ZHx6H+y6xoHLhYUc028bybQIRbIjtj8by1W3Z+VVqrt4OPCPqCfHsUj+I2CUbPe9cG3jq
	 T8k/icKsA9ibcI9frhw7ewShPxpPTuuZQTIHgfsa1Bt40t8CWepX4zuWrKEKAFOapOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rn6LGqCT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A265606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 22:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A265606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rn6LGqCT
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so8109503a12.3
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 14:26:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798583218; cv=none;
        d=google.com; s=arc-20260327;
        b=FRdBju2egERC4tX2NU+p9yxCaaL4O7VBPUBQlFRM53rD9C+gv0ZwCQrMZparmO7wMr
         AROTXlHxD1yOHEbtGuydxYeZXMHZgwT4HNqWlZQnnLEvpVuKsOuzDN7JPE787dbwDPn2
         s+pkZEJS0f7pQqORU7mu1obyHyVCML8y3DFj6SByBWb23B0WnGVtPyGwS15WGsgeHl+r
         1OO6KI5fIqTGEhWkt7v/v7M06yJROddPPsXpKNmrWcniqCVX0KT11g0ZsaX8EymGO1gT
         VL8kASo7Mu0MU+KGok7xsvP2EYgy4d6hL4C5JqdnqyxbA6EnrpuEbOYOcsIZ3zaC7/Oc
         Ifqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=czMjO35YLAuqiOSnUZLbryvAv5UDhH0HFoCehuuCzBo=;
        fh=qZU+H0NtR51ARNHxQP3pAA9Ce0WZ0e57tSpprpgFOSA=;
        b=RAhwjRB4BeeF6s7lq9qDbDHswAvMmXLsxz88WYzgb9Ys9yQLACoxG6ngpSy+ULQmmo
         9PAwD5dFqNvbMy2OrW2m0B8HM1UQRETndNySn00ebjWH9vkPjfMlW3DLe2AI7CQ0iBLL
         pxpljQJ52AAvrWTDOtSOAk+t2oOpnPPUkxnv2yBQmGP7TGVJfInfL6575fVTnXE3sXIa
         pE8IZU2mjT0qZ/7KuPGrRdQDj4mUb+aFXHNiEbuVZagZuGJxpbYmzbwKkKBddjst91Ii
         Dv0peT1d/eo4Sjc1mlrfLmeMciS3v/G6HK/nnYlOGggZWjs7K+BrHVHL1d0mcKcIe0xG
         aQWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583218; x=1799188018; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=czMjO35YLAuqiOSnUZLbryvAv5UDhH0HFoCehuuCzBo=;
        b=Rn6LGqCTkBWPUD+MZQv7vCnX8B1aH9Za4irkZDRj5nCnvWWdKG8+rd8vPHSG9+DjvH
         G0t9LG9R1A/V9Z7nUTDKdTwD9jb6WHQMQ/aQcRLAQTO5nfiM7lzHp081TE+HYIohCkxt
         kHp0Y8sHPTfWGYiGXVVdOckfXcVXoZbjIS5DaUz6ZpV6VDqolvMX+5Z0rPtIArsHCAed
         60cnJ/R73CGutCElUmOg8TET5c3G/HCcHK6/v1xO5OPmHFNHDd+rWdwajRIDh0ollG9q
         JBMqv7W0ZowvpbUpLgX/qOlYVMA9LPsdgsGztVZXRsCXFnq8GcKb14tqkcQcooOayLYg
         jyYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583218; x=1799188018;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=czMjO35YLAuqiOSnUZLbryvAv5UDhH0HFoCehuuCzBo=;
        b=hQNkqqWxn3keyjaWVwEn791jPQ+jPYdDJMji4VE8PPCTsH97RmBF0t2qbm6nDCD/Pa
         EmLgRFbCvsi4g54XUH2rJjQBOBOJ5r6igJwLUPrTezZvOHwSO2dUMSAMNtx92ZtvuAh7
         +X5qXVoO9VpevyGb5I2vjbKeuTS9RS8enJlG4vBrevIkqsnwOwBpae+CP4j5Iv5UuJuP
         zd7neCwMOuW9Qzzbw6i9j+SDGqAd1qtEM3HfhYv2qpq7DAXkp3WMak1xoESrCR36li41
         sFyHRcGtxhELARdLG/9Q0WtDXziXc6j0cvMBcsvMbPFJ77yKubX42RBQ4ZkpGdOzgpYY
         c+ow==
X-Forwarded-Encrypted: i=1; AL+hErGyALACr3KOGlFvBRzw824HQmDO2sF7/cKKetiS7tQIEtXfBtj2Cyd3Heh9bQWZ8HAN+uLi0rQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMdfZy8fdA1lAZFmCpfy0DLIjJ+k2Yt/MclKY8DnOdwQi8Nz33
	L34Uu6xbIn6EpReJLhOUzu4v9kOOitRXHuAITsvtZWGK0X1huZRhJL/Dj76/Iu9Gr/En9MtlRwe
	QOltTwhgOA288ZZfemA5xGYJW4dMj0mE=
X-Gm-Gg: AZFdTZcCN/6sfbP0dFaQVgvbxTORzshkzXwBnfZNN7gscwMLTVMeepYHFOJI3dycEsa
	ZPV9soqZwMUldtDUl/4vljRkAUon8IVyUvy3DELDqGX+eWCFtqoyCEd6mxXalFz9KQsLYZtcW0t
	o2SDuXOpAq9tGM9Mx7O23cGWQk18bUyOkVn0bZxF+5MEW7o5rhoEcmV/pkrXP7WYnMMkGHaGWc/
	15w5yPX4tSuaVawinj+q5gUMCDOd7rRDzDI+0yvIT5MYfAyCQErSUcVzl+Ns8myd2XUyC0S/JPO
	z3BRH8EF2xGHAyEs4FMmV8YTjXpNlnlK4Tv0k00L/dzvc+qz6KsHJHw0wPQ1s2uAp4b7MpDP59X
	oTb/7psJ686ym+VxIYARdi63KvvkgY0IYaiQ03yYtmF2ob9lcuhJPPhMddOOMfxXspGmb52a75Q
	D5+aXo/Sj3uV9NXAE=
X-Received: by 2002:a05:6402:3991:b0:6bb:6ef:49e with SMTP id
 4fb4d7f45d1cf-6d2ffda3506mr10927821a12.39.1798583217671; Tue, 29 Dec 2026
 14:26:57 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
 <e84831c7-96a4-4410-956b-27012342bd7f@yahoo.com> <CAJq09z6Bw23C7TckoUTo6LJ8BYzEu6Rr9YHMLnL=HPHY+MSr3Q@mail.gmail.com>
 <8420d72b-d98b-4233-ad6b-43a974f9eb7a@yahoo.com>
In-Reply-To: <8420d72b-d98b-4233-ad6b-43a974f9eb7a@yahoo.com>
From: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Date: Tue, 29 Dec 2026 19:26:42 -0300
X-Gm-Features: Aa3M54pk92sgy-1emVz6SkTMdE6K7S9SaKYb6ocf9caXadrAkFr1Wy-KhUmYkjg
Message-ID: <CAJq09z6TnqK1m5og1ep+sq5ePbDAGiMa_nJN+Y6iM5FGBu8iKQ@mail.gmail.com>
Subject: Re: [PATCH net-next v25 02/15] net: dsa: realtek: rtl8365mb: add chip
 family infrastructure
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, 
	davem@davemloft.net, edumazet@google.com, pabeni@redhat.com, 
	linux@armlinux.org.uk, maxime.chevallier@bootlin.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, alvin.sipraga@analog.com, gusfmora@gmail.com, 
	kuncy7@gmail.com, fabianotassotti@gmail.com, gabonpivovich@gmail.com, 
	contact@c127.dev, o.rempel@pengutronix.de
Content-Type: text/plain; charset="UTF-8"

> > I still don't think rtl8365mb_is_d() is the right abstraction.
> > rtl8365mb_get_family_info() and rtl8365mb_get_family() are fine,
> > whereas every rtl8365mb_is_d() call risks becoming churn/deprecation bait
> > as soon as a family E device shows up.
> >
> > I'd also double-check every family conditional to make sure we aren't
> > forcing a shared helper where a per-family function (or op) would be
> > cleaner. Some of the places mentioned in the commit message changelog
> > already point
> > in that direction.
> >
> > Where a small per-family difference is needed, I prefer switch over
> > boolean helpers so grouping families stays obvious:
> >
>
> Right now only two families (C and D) are supported in the driver, so a
> simple boolean check keeps the diff smaller and easier to follow across the
> already tested patches. Converting those call sites to switch
> (rtl8365mb_get_family(priv)) is completely mechanical and can be easily
> done whenever a third family is actually introduced. Unless you consider
> this a blocker for landing the series, I would prefer to keep
> rtl8365mb_is_d() for now to avoid unnecessary churn at v25.

It is not much churn since only patches 7, 10, and 12 use it, and as
you noted, the change is purely mechanical. I'll rebase my RTL8367R
port once this series is merged.

I really don't like assuming !family_D == family_C. I'd really like
this changed before merging. And normally you introduce a helper like
this only when it is actually needed, rather than adding it
prematurely.

> > Also, I've lost count of how many times I started reviewing this series and
> > had to stop because a new version arrived. Large, fast-moving revisions
> > make it hard to keep track of open feedback and force restarting from
> > scratch. Splitting this into smaller series (or standalone patches where
> > possible) would go a long way toward landing things with less churn.
> >
> I understand how frustrating the rapid respins have been, and I appreciate
> your patience. However, since this series is already at v25, thoroughly
> tested on real hardware, and very close to being ready, I would prefer to
> keep it as a single 15-patch series and see it through to completion rather
> than splitting it up and starting the review cycle over again. Functional
> support for the new chip family only becomes usable once the final patch
> enables it, so keeping the series together makes testing and history
> cleaner.
> I will not send v26 until after January 4th, so v25 will remain stable
> while you review the remaining patches. If you have any further comments on
> the rest of the series before then, I will incorporate them into v26.

I'm trying to help get this series merged. The larger the series, the
harder it is to review, and the higher the chance of needing more
respins. Both slow down the review process. Even Sashiko might miss
things on a series this large and be less consistent, flagging
different problems in the same code across runs.

Best regards,

Luiz
