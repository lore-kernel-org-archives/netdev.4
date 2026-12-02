Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182900;
	b=a5gOMQbhVaPJ6oPgWrinM67s1cdcN9mPeZXMCcK9CGepT3bT7dgoKDE+g2L1EWCID7Cf
	 ApWwuH4HDASgxyr+Bzkjs02m7Xajf08CBafJTA+j/2v/6/V+B6YxsoIlRNHLxB5H/8wQx
	 ayGn0Q4/1lCHTKRYTtsZRLFgm6PE88sC8nTRUSNwoSpq+4fKixyh/IVhjM3dPqHOVSM+i
	 vn+SckqLT/EmQvGZINN2AtmSN9Cj93SusAdDGcPpLSmokoPX4XEFAvuq8XHYKopIDjCuN
	 Z0pwy5Zj7KJRqMqGLBLmYyFRSjOGQfcYttImfzj+RsYt1/Rjcy/+HldJVU9QRlTBheA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Content-Type;
	bh=W32jnHM6dXGATw02B5gfmBv9Jykb/rV6cRbQ+Fpk4xw=;
	b=SM+PzzdxhJKK7HvUsgWQ+hftwNJXYXEOglE8Q7aCxilsFNNY2apfYtldWcjB7bgakS7U
	 uzvwE85MwhAsK0oBjLMlv5xdZ5/fltVvJuGOdmT1VvRk8bhvvuhjYZCVkdhvRWjibUHsB
	 a5M+WO7CucEGHcJvlXeYFdDQIl6YA0xeb/y8bx9EoRwOlkxED325u7f4GEtze3264kr6H
	 uyl9pIyYq7xkqGThY7Wkuu8BEmZk8G4DkMaXXLWL+QTH6eZW8Swh+cUi61cNLczRjjDkk
	 l2805wIsHHuwOnjO1+nacnFEXLDeENTEgQVAvOpCxwsO0QiCv/NmtCBeeC7/vbU4D2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hGozrJ8o;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A27F606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 03:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A27F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hGozrJ8o
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9212335e257so133695926d6.3
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 19:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796182899; x=1796787699; darn=vger.kernel.org;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W32jnHM6dXGATw02B5gfmBv9Jykb/rV6cRbQ+Fpk4xw=;
        b=hGozrJ8ob+c0cAY7D3oXnJQoW17pgG69l0bbzs6xzO6aLbTu7rwSa23ZNUW90RyrJH
         Bh9eKy9lyfgtS0gIhnQf1FuA/wGbyxIOXXKA6U77KpeTyuEfAEkSLvI5dJ+dUhwm8vtk
         w4F385zoocWexL8vjnlLLdL3SRdmPTRh6uTW5VCNL7xEGwMvWwICPRtltSufl48dIn4r
         D+D4x5Dth+ZIZj3r5huRdos7LVqAPCa6Bw2THP7LOrkySGi+K0+Ws/imUy1qtUhA7zrB
         +FMfijwckKklAfa8d/UJ158HQ4Qh1Hxb8r1MdXCbPw3Gu9FKGof0UvBLeM/lO0Yaw/Go
         noXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182899; x=1796787699;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W32jnHM6dXGATw02B5gfmBv9Jykb/rV6cRbQ+Fpk4xw=;
        b=m1Yrn2Ct5w8dJlllF7nhc/3WZWBgGj2CS2hmjuPj7UDkDAKc8KGbSzqLuMwYjW6rmI
         Cex/g/zu15tV8YX5R/9eY2CFblF+PRTSVITPUtayuG+H4WdF20u2g7n0tUHo6YesUTWT
         6Jnu1U3UnqXKM4ICTlRDNFFDs5DehMYAXx7dfnhawGEMB/masx/QwWxP15ek8NT41l6/
         YmWAQxwh/AZfQ+ZC2lfIUdoJH1nFwGXJooqD06ipm0rg5lCCiIOo1sZs59BPyM+C5jtY
         NDJzmL6u3l3CPvZd/QcTtiR2m3lizXJf9OMnJYKJt0VsxsTOwaO8ZBafb4MZ1Uq7DaJH
         NxQw==
X-Forwarded-Encrypted: i=1; AL+hErHYV5U4CIt+U5ciMwsfLZ7DE94StcWHzQoYfdpDKoGflK5ZSyw8kaFJkjnJWzzhFDXuLxxpgzQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z87ot7y/RWDtif+9QO41l6mPcOiaDd8p05NkWcDz8Pyndop10BK
	3s1UicHUHkmiZTq+pnX+sUinRYcHFEBD2DKTvFL9tnZ/GuCqiDnRVqwqI9uxJIccSiqZY+AwZic
	5xe19EGcNsw==
X-Received: from qkd14.prod.google.com ([2002:a05:620a:a00e:b0:93f:6448:7e42])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:1a28:b0:949:8639:ee6f
 with SMTP id af79cd13be357-949bab25ee0mr7355574585a.46.1796182898867; Tue, 01
 Dec 2026 19:41:38 -0800 (PST)
Date: Tue, 01 Dec 2026 22:41:38 -0500
In-Reply-To: <awdGuVcwtVwUc7ge@devuan>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <c9d923eca5851e04589758da9043a3d507cc9bd4.1795630753.git.alx@kernel.org>
 <awcrIkjb2jvl3gY/@devvm20253.cco0.facebook.com> <awdGuVcwtVwUc7ge@devuan>
Message-ID: <willemb.13d92b4dded88@google.com>
Subject: Re: [PATCH] net: Add missing const
From: willemb@google.com
To: Alejandro Colomar <alx@kernel.org>, Joe Damato <joe@dama.to>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, Simon Horman <horms@kernel.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Alejandro Colomar wrote:
> Hi Joe,

> > Date: 2026-11-25 10:38:26-0800
> > From: Joe Damato <joe@dama.to>
> >
> > On Wed, Nov 25, 2026 at 07:19:51PM +0100, Alejandro Colomar wrote:
> > > These pointers are derived from other const pointers.
> > >
> > > Signed-off-by: Alejandro Colomar <alx@kernel.org>
> > > ---
> > >
> > > Hi,
> > >
> > > This was found when changing some <linux/string.h> APIs to preserve  
> the
> > > const qualifier in the return type.
> > >
> > >
> > > Have a lovely night!
> > > Alex
> > >
> > >  net/smc/smc_pnet.c | 4 ++--
> > >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > patch seems right but i think the subject line and commit message could  
> be
> > improved tbh

> I kept it simple, because it's an obvious improvement, and adding more
> text felt like bloating it too much, but if you propose any improvement,
> I could incorporate it into the patch.

oh, and the target-tree: [PATCH net-next v2]
