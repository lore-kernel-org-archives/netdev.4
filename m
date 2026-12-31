Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798735400;
	b=N8k7Hx+z6fbhz2NzPnDaip2jGsu10d6PWxWmU9Bshs6wBF/hXf+4xc5Y+CG2kmBdsE2h
	 +kA+7RMiXZv5dnekno5Vk84QX1ljcjSefskyb5gV8rXm1E0u0jUMF7T83xw0zdTz/ghJN
	 sw/zVStei6Fmxn2ODe0teqVSwTENaWObPH+2Rmh6XINH7KXsIi5lUrlKI97F2Jq+cE/rs
	 iZ/nn6Jrf488V6iKwDnWSYK23ka3OLlW1Fw4eeTOfwDgj77Ck/VMdsNKaoQOmlMOjsLZ/
	 4v6RD/qD8826mzxr+zDBLiY1XIFRpsuo8OWomxb53foC1nEL9q0dJ7s9LavZTYrWeRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=agiuShlFKNsIvt5ndBCPhN066W3hmFMQL6x8q30uolA=;
	b=28bm/Bz3PL6inBhe+xy6YnmeO3CA28+So2skJig4wTQ52glb3jy1rNnoLvPlOSr3qOpN
	 HLf75G9NIwi1Ipmmy2ARiKImuDTqqUh/W0PEnUW23cJ7GYxSRt16fPDlV9vpYtCs+JiNc
	 7dudfM56YUuiM/FoIBpAHxRdZbOHlZXHGcTkYR2WFX6fkZKBZnOU3XT55b17Ey9gArRyg
	 KwgNsHGY4/ydCUNea0Hw6yVjOTClF0Svez40XpMvaSB3k9mS3kPg05OxqRvc7ts/MkFg4
	 uEu2uiIGrxf3wDBhm5NHYBM6YDgwRi2bk/GvuFZuFZc0CDEps8MUOS2x+uqS7vhjKBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Upuqippj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 802E5606A684
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 16:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 802E5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Upuqippj
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so2816158f8f.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 08:43:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798735399; cv=none;
        d=google.com; s=arc-20260327;
        b=ZWgVEibfSaXMKZ8pK7+5kB2BGLpDEh2ZqHJ9RYZJBWEx0voglX+IBhuaCGB01ZXE7/
         HoGt3J6LVV+ArhCHcsglg4CaJJlvg35NwblN4L/d9UtsmcYFPCeM+ZUhboQxsw/rsUst
         N7tZNhWVrNgnkxpPUgqMrKKf+PFSiysgPTivjQaO9AHp6cRgTMhWeFQkcMptHgXQy9ln
         jp402vEKlutPrsnFVa3VoUE0GY7bum7XNcuqTTQ9wk5fU8A1GX2+RizrKGNu2TIM7li+
         nlNt6rEaw8s+IqWD4GRYrIUzpaNDI2UmCCb/gVfZ9VEvIhc3/mFkZOkrjt3vtlKSwK5o
         KOKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=agiuShlFKNsIvt5ndBCPhN066W3hmFMQL6x8q30uolA=;
        fh=BmNqEqt45RuJrVuBm/AYPFJGAoOAOKqybfZmQS6tU7s=;
        b=NsUzBeGbJkLqBx72Ut8kmb1YZG8Rfd07HmUb4b1dOgFdyV4fM4xd/fbvRwyzfR6NSj
         fbCglYrF+xH1+0qTbnbUlYeFHo3tx1u5CEHyRaeFTr3UHDw/Pyfw9Mt8NBA5+EmHExAw
         BrmBtKZiOB0/v3cMnMLVMbTKUzYY8oeUP6tZKzwu5Ltr8MbZK4JG+0tzCdlgmtI9u39X
         EWhdDeFNIEvyAPjx+yDJREfD4BMHBG2tFsyvoyl2wpuQzwiwiI1j3wOf4FDjZ+yPYntM
         FqBwfFnR97Qxd9s1sa0FnMX0ibGPXcl2NwjsPPsLrv0cC9Kq9wT5Va29mcN/UlopxEv4
         IIdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798735399; x=1799340199; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=agiuShlFKNsIvt5ndBCPhN066W3hmFMQL6x8q30uolA=;
        b=UpuqippjF308pYl1Uuzo+gAR0yENjyMpn6eE3CebInqkxYRX6xNP2OVuCKtQYrEYtF
         pV2/6hO450jfI8Y9RCyDNtYgv7Yw7gQSt4mY2RiZNCwlA1IDyq1vJatwJzNbtDTNUdt8
         fBP6r3YDbOCi5vJiFWS4CjR8cxIiGw7wgdyRl83ZkZqOJVG//JBXCkEBXegWruJ/zXBb
         Oi19otN/ID99m8qMTcs1XDjnkbWuZn2GjZUYB5MFtvwGFxSeQKjCaerqF1JcGS2Z0bR9
         UZlvjpivsgnXh+ZB9VJoCjdMaRyc61WPRoN5wN1yDe3iOvcgvsQfzwDJ5fZ+rxX9z1od
         mSSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798735399; x=1799340199;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=agiuShlFKNsIvt5ndBCPhN066W3hmFMQL6x8q30uolA=;
        b=yVgdpqamop4vWOiLV6dDwVmSHMe2sRYU3FbdVp1YAr4eP7eR8C22ss0GuMrm4WiWBZ
         90tt1FKjV+tfMmeSHsZUelYvG80Cai3+FG4ahLAL7egD3N5RKVN0GCm+QKetMRTjIISH
         45w2Zs72N5MeXJXlHSrCswNotoKS3ZLbFLORqXk/jsB2wxcRyapzQU/TNUjjwSyz6CaD
         WL4MffQIjvwm6SeSRcnas1kRlZtERnLxO/wLtWlzvoXRb0mF7Lv4og8ARCq7WzpzsEvL
         tfTCFeSjmoRRmYBwc9jVQa5KqCQYyh1OGdzucsRokWNglBvPkFnUjQTOqtqeIJ3SLwaK
         xI+Q==
X-Forwarded-Encrypted: i=1; AL+hErG64zLllZhgACPu5TPPrEFtrXnd9v9LXy2NBTwPNXGLyb5gV6jEwZ+1XBCBPnuqMviFBKxMZuM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSI6RpqZnkgR1P8kIfpva5s21edM+zLLT8DCrcPuzhc9zGcSm2
	b8xsNsBGEMONOnSEIbaIPPIOmHm/3m5aeXr73Gq1G4rKBhtg8gcOCKCjw9GrolICitsjauvNpFX
	OgfcG+3jzvMLBABHb3ORNK47YY6F+rq4=
X-Gm-Gg: AZFdTZeDPGH41QoAT6pvl3b4jYxsw7g5kWS2nm3PMboc4aKcyi5YmYU31qTbxig4gTP
	7bc1VwqoRWxhzw9bs8aXX/tLSYFchxvUhLihex90uiYPnArCPskUbiZcFhbWP10My1MoYURtnFN
	RvGxp1jp6+St5Aq/kepVz5K5EzqTvi7RFKTarVth25pZXekmKnFOAtRI5BoIkS9WMkrBUNin4KK
	P2ZBs9AbNrFVbgri/p+f6MTr/RVRrynix6Jxkc0nJgGFFyB1q25pVSCT+hLEf8To01cxSHDEcHA
	J3TzWTnc7yWvgHta5GQ4cYPEp0M2GhEwGk//zd9Fbn3Ii7s0JWv6ddOK7qRVYOL7XFD0qg3tBMR
	neqAp2FFJ4LqbqU2VqHvAUNVGSmG05yq7uX2SN4vXByo7Y/7J2+8N2dn5k4pJ55Fv0G/8TmTBoW
	IItGuUKgFAzHHA
X-Received: by 2002:a05:6000:2881:b0:4ef:b417:8a8f with SMTP id
 ffacd0b85a97d-4f00dbfa333mr40893606f8f.56.1798735398777; Thu, 31 Dec 2026
 08:43:18 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231153734.410780-1-shirzady.1934@gmail.com> <fdb63dbb-05e3-487a-bc67-eff6766707bb@blackwall.org>
In-Reply-To: <fdb63dbb-05e3-487a-bc67-eff6766707bb@blackwall.org>
From: Nima Shirzady <shirzady.1934@gmail.com>
Date: Thu, 31 Dec 2026 20:13:07 +0330
X-Gm-Features: Aa3M54o8R6EIlrLeB34dERPbfkr6jvu1C0aZr1aRCCGwFcXPzHMQ8YGogfemDcY
Message-ID: <CAPHwvGOKPrLfURF1jOge4Y=r8unWVCfnzmZcKjfDLF1whTN3sw@mail.gmail.com>
Subject: Re: [PATCH net] net: bridge: orphan a prefetched socket before forwarding
To: Nikolay Aleksandrov <razor@blackwall.org>
Cc: Ido Schimmel <idosch@nvidia.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, bridge@lists.linux.dev, 
	netdev@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 31, 2026 at 7:34 PM Nikolay Aleksandrov <razor@blackwall.org> wrote:
> No, this is *NOT* a bridge bug! Sprinkling these orphans in various
> drivers is absolutely the wrong thing to do. BPF sk code has no place
> in the bridge whatsoever, this must be fixed at the root of the
> problem, go and fix it in bpf_sk_assign. You can check my bpf sk
> reference patchset, it can be augmented to fix this too.

Ok, the root fix belongs in bpf_sk_assign, not in the bridge. I'll drop
this patch, and I won't send the OvS/macvlan/nft ones either.
I'll read your sk reference series. Do you want me to try extending it
to cover this case, or are you handling the root fix there?
I have a KASAN reproducer for the bridge case. I can test your series
against it.
