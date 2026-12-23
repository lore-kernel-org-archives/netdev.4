Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798027748;
	b=zvHZOGgWeEsHObr6soOFaWg7g986Na25kLWZU2OWuyf81dwd5S0zWGWUpIyBV1+WkyTu
	 JKFSRA4x/q+HlIKXEV6tNbj98kb5pKry65Ak1iPPECd+nR+ZUQ7k2M9qESKd1OD964cop
	 eMiuk9+YjEIfDrXJze6B3orgNeKEuUQNQZI//xnewK+CJx0RJoYdL8TqArNYl9C/GUxw3
	 pekndZCzFdFvfIxh31DGsgvVrVBeYxiVBUF5frq6xzafoWTjWjyLr0SJ6mdgpeh/tyNun
	 naVRREzbUpoYxhYKjp+xQuwKXZ++2iio1SBapFWv4ibKu2mcoi4j7x6X8T5IOjETx7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=MUR945eKD0EIna0rQqa4Qs6kATYyct21iTCAmNDvU3k=;
	b=kNagD6mLW/m8TMuktDEV7PXWQ/v5IcVY/9ppQjf1XQ7SaR5IdHTy9EUAa6K6562Is101
	 l8omJrd1gu2hHffqzZ+AGZXOsH0sZD2GLLvDDb5Vx0TLZ5cNautrtqC5j9SykWPywnWdk
	 k4dqVtNEs3MpmCrkMl+QSdRCs6w/gQQCDDDiMajV5kIuWi4sYJEMDHLomTiCz/4mQa+Ka
	 gTUqNcm7WPbgjNtC17SDQ87L1v0GBirvpXHeJzK6It6+Coj5oFrMvBp3jxSeEWebPLewU
	 MYpIAtTn/0cpNd7hYFstBDzjYOR9ryfWAbu2JA7K7d73Po8mV9YiS7mLrqzysI0IkWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EvKzwvhL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D35FD606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 12:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D35FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EvKzwvhL
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce150734d53so879293a12.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 04:09:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798027747; cv=none;
        d=google.com; s=arc-20260327;
        b=LLqwn5sUTEikDRPq9pxmGcA6+XyC+2JW3P1i4+MiHymKCr4XY0PSepQIgKG+8AkVf/
         kVVmHuUuEJbLWIHNHyfyYMebGuk7feXxDzFZDGRMowOG7+7ylVWhLLiDrsgbYK9gFlCQ
         O1EYysA0LNkvrahoL4DrDfETPnmHkY/07hRcyfqBj+EEa+rZOZCug1G+mVs7u9ZPjfKT
         Gasi0gZpHkic6tTi4faUTCAiAVyaSOlFbkphY/BvdTh9SbxgvAib2rI4YmLkF3nBR8uJ
         FLnu3wZ9dDBOIbVh5zAcV6D+yZGVmeOVpi0LjcnxICl+2fa8farlvqJEIkaLSd/BUDXp
         8+jQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=MUR945eKD0EIna0rQqa4Qs6kATYyct21iTCAmNDvU3k=;
        fh=sLQDS/wuPZttjk1qGpWXoR+E4dn6rqQ0P2gEKk2oLdU=;
        b=UHt93o9iQfkbeYs/swxDTXOT3pw7HBAihPLd2br4CFBSTps+OQHVG2MgYIv1XAJ0uV
         6oYckeDX0MweSnIz5QHU0q9zT3XLumPLNc2ZIeYgn2gxBnkAIhvfLTlytQcC9MpjKEFZ
         /7q+fuk0mxij8z/wp1yYYeExEcxheUkEBAOVCSVTF4MHQo3i5XM0ziPfNPb+6veYTYfR
         c2lNw2PhT7Gce1TptSqBr/el/MPrPUc1YIzNVPlKOcu8uOmtEWPE+qt7oqoHrdYBuGhp
         s59tunIXDgVOKKIOxZXH5VEPDjdm0sYjtIyEvWDNvkl2CRWXHyaNSgALd6OLlme5d7D3
         pOYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798027747; x=1798632547; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MUR945eKD0EIna0rQqa4Qs6kATYyct21iTCAmNDvU3k=;
        b=EvKzwvhLfdjHwe1apU376CQ+ezsUoLJ4me+LazlvShRubhVbkvbEUaVgZwX4F85Bdy
         DKA1Fgha+7PPlV42UiuQIUqTaIAwqeeDxSfaPQbgHmqvFTSLVaxbg+fwZy8F3137iwHp
         ufm6QMkdVE7g80zWzHJ5hlTLK1e8q1+O4WmUycJS5ROV87tB6alGycE5ab3pw2PdE5ca
         k7/emSDtu7i8hOYoZQ3MxYDopVMtuT0Z+bDU0vv0fUfdWTNwFiJmy6zEmmJEvFwdTeiu
         keT90EWfW+b/GjIyGJnxpI3DLo4mdcPtxKbJSosSf3a/nS0hdecKi0UQzneV1cd0H5xr
         cSog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027747; x=1798632547;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MUR945eKD0EIna0rQqa4Qs6kATYyct21iTCAmNDvU3k=;
        b=e5rjoATEVmq6hOvs6IKDlbmwpuWT058BH8OqczMNHD2jyPYPiwpa1TSIFG4E3L+adM
         eUjMlcU9Y0GllGpgbz+a75+xVMbwPWvfI1IP2Ajt7a+CclYc35gEB3f0nixDn6DjAVmt
         Kb13/vDtn+muoFxLhkt3aF4VMZhI3kQ07QVLJ4Q9rdHtkpWBfdkG4xmq+WW7OLLPOUsC
         rn/1cljn1PndY9oO/N/Ko99V2XCLaby89WsWR+j9IGGB0IxBdNmt/6MyFSmnPLJfBMYR
         kaeFwrYBLLKRjEhdNuhDuIWs+reTFkXIVK42Tq/EaJF1N+whLxkfimA8H+nvz5tIWDjI
         yeGg==
X-Gm-Message-State: AB4q+uHleWQxBOAcgdc4qU4ViM9w2jp4kpiS6gUf0SZgEsWHIy15lKQR
	6imD59tmUePpnh/37uP3NhTvEvMu9qNF1gn0qXcsxx6VBP4Z2Xfz+dxDboj+2PRmHdiwnkRTdxM
	6rNfZYn/YFOKVUrjbNA6lkw7zzYZZPPmcu26I
X-Gm-Gg: AZFdTZccpRkm7c0NGoAEz7yKP2cgooGagFaqNETKXGSsktl7cSf1FXddHpZCb0SvyWi
	vKQjYOk2T7ieQ0zSG2u62JCMm3eYTsmkTi10HSrUZ6oygGNZ97oxkFvcb4IVjENq1kAgODlFSFk
	8HlJkFqGxIbBAKBvfw3sVAPZegJgbTXkP08zMJDIb/QXEJyAJ+W2VpODBH5rbHMcn7phouPCBTY
	O6GCShxVvH5VofrvKufKF0RrKcVfET92UWtMpJDZRBOSVgCmO8+x6hHZb4h24WumiUyrFny0hkd
	opTVkNW5lSqEZkdw0eH4q3UCO0K03l+a5yqzea6pa8b+3cqRNvPy5PQQoGtVCGB3jqfsHPBrzCe
	uNFZE2Oa18so8MSmEPA7SWUXqfxV/tzD7h6ohK4RtkZ6eDOliRowHOSANjc3xV+egYhz2TJn7Ng
	wleb2xgHAWNkqFhWXOptaX4MwGgGTsmY7/z26jpgk=
X-Received: by 2002:a17:90b:3c49:b0:3bb:f5c6:24e1 with SMTP id
 98e67ed59e1d1-3bbf5c6251fmr588467a91.8.1798027747133; Wed, 23 Dec 2026
 04:09:07 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223085511.72263-1-soovwv@gmail.com> <77985c5d-e6af-45c0-bf49-b485b2dfe90f@linux.dev>
In-Reply-To: <77985c5d-e6af-45c0-bf49-b485b2dfe90f@linux.dev>
From: soovwv <soovwv@gmail.com>
Date: Wed, 23 Dec 2026 21:08:56 +0900
X-Gm-Features: Aa3M54rVypeU50nCt28ZHT6Xg0SnmF5WuWtD0My1XKSEP46ZEbVZ4jA1bcviBN0
Message-ID: <CAHt6fQP_=JfxgY6Q7teuLkPkmBCLfaF_6Rq4yXTqSsyrUMpqPw@mail.gmail.com>
Subject: Re: [PATCH net] pptp: make the call id table per network namespace
To: Qingfang Deng <qingfang.deng@linux.dev>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-ppp@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Qingfang,

Thank you for the review and the suggestion.

> Instead of allocating a full 64K pppox_sock array, why not use a smaller
> hash table, like PPPoE does?

I agree the full array should go. I tried your suggestion with a
256-bucket hash table per namespace, and it also fixes the bug. One
difference from PPPoE is that PPTP also has to pick a free call id when
bind() is given 0, and in my tests that got much slower as the table
filled up.

I also tried a per-namespace xarray. Its speed stayed close to the
unpatched driver, and the change was smaller than with the hash table.
What do you think about using an xarray for v2? If you prefer the hash
table, I am happy to go with that.

> Please use your real name for your patch's author name and signed off:

I will do that in v2.

Best regards,
GeunSoo Son
