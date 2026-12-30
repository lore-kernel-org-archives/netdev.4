Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636803;
	b=bp5D4To4Muh0rkbjaCXOpURfJ3YFz22WWrb3ZZT9aZePg6b4ZBM0dHaVu+xWZG1tWqgu
	 2HH/DzpnsG5LHrEMfbwkA47d44cSE+Y4R41bLDmjVIw7lqpn7/9qwjkV7NUQkV4bfei5x
	 2AkC212M6TgC1D5tK5PpmXCnWjvt7TAwJLHAbwbbJIqUzoXjBjLZOEvF4bUYttqKSSBkW
	 2aNZseF8VVrx5FUJ8nKpKsTFx4LsLqXZSCEK8+hn4Wb2xYmeKJewBiavK080ZzTaoZYNM
	 8SyqrrwXLJkMLL8z5k4g2CswkanOXbu+ddS2NaQTzrGGBUN/w4U76FnqO0p3MQ0ZsGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=4jjsJvvzzNUugk1xsm3Jn0MvXglbpMPWaxlcBqm/ps0=;
	b=nMn1ywySbTVHEzR8GqMaG6FjIVqM7uFohtI1EB8NWjFvkPUhrbi4s2y+BxOHevi+6sCJ
	 PAxMwdikYKb4W4w1k+FRAIq43BD4q6gjO02h+puPptmgYlC6oDc5ywnUP6YjSf3gYdLVu
	 51rCw77XzRvIHKcrv2LoRXPwHx/w0fDA+nuLjBwfbN7utFf/VAS37KhvGFExBg1udcvOg
	 vT9c3gPsKQc4y+q8tkn9fzZ9K+ybpuyiFwPmceldpX1+XuoA88RI4LuIz+FV4l6uBx5En
	 tX8OjLjE4eOTNDESaeNKJoKFmXy9jWGR5aPcDB0xyVJixdMk35I3YDkKjl8P9udn7fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PgdjDHLf;
	arc=none smtp.remote-ip=209.85.160.200
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E39606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4E39606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PgdjDHLf
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5604a2e01a6so78988261cf.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 05:20:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798636801; x=1799241601; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4jjsJvvzzNUugk1xsm3Jn0MvXglbpMPWaxlcBqm/ps0=;
        b=PgdjDHLfwSGmERb3tJzUAXgVFloU2VNcOu3sjSiZ1U1S76ppYc3rqg8vbRCAHrTesP
         AfAxuRyDiYSrV8z8rppbe9smT6ZBKA5iLbip5en+sKsoVd59rFmjpYE1b75Rle7DB/oE
         UA9dOUFZ99el3OITAOJ7Gny2/2V3GUmmkaQlcY0h74kT6/A3awA+9HcpAYJC/xkClV5v
         +nM5u2DwBA8sdp91IbkLPvg5ubulQmrEm52b5pGYQV5iAlUOsOA1UjYHIbwX/7eo4zt0
         4qxIueDUdcX7MfQh93asm3gUSNek4EE+2MpNVN+vSwQT1MJgM8mWbVk7E4PbxA7TC851
         x4mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636801; x=1799241601;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4jjsJvvzzNUugk1xsm3Jn0MvXglbpMPWaxlcBqm/ps0=;
        b=lHO3Xpg2q5eRzPZyTL2T+LMG04VxKJh+JaYLye7ObUnTR7mUkocXqWU5hxXS5WwoFg
         M+OVi8D/T9jubggPngHqPRHQ8mDBSTtRy/Qu9sFemugp95dfbHbYQjVkTxVeZycLG0p+
         msoFaC+cqexwhCT2KGcsD+GEMUsCYqCSHnenTRu2lDOKYIjcHppe2H3o2silBzfPitjb
         H7RbaW/y9AF1yNfM26RkDmbFKEiZrfhmtej8LSdHJe3WY7rBwlOusHvweRfaoe/I4eM6
         sdwRhdIlcDXlKidu4SX4qXSzxVkgP0SXtDh5G7sEwNjVcQVr6PeXCv+7wKKl8YKfxL5K
         qNYQ==
X-Forwarded-Encrypted: i=1; AL+hErHH/Bc/8RmxU+p+99n6ZOQc8LKUjJZBIbQ9Ob8KI6FFZEzxoqdAjj6kRH81TWo35Bx3OqmTPkk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRfz8hvirwZ18IdgAqCTZC3BWTapQ07iPcHyEo7kuUElpYzI27
	oSyJ3tZ634ncakHn/BDMky+fwrZMeVBJNamXFw49KkwpDlYU5qs2W/aa1y7ZYWTG+3PVfT7depf
	FgOFbzcJ3ow==
X-Received: from qtbr28-n1.prod.google.com ([2002:a05:622a:e45c:10b0:536:53da:101d])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5e4a:0:b0:560:2bdb:191
 with SMTP id d75a77b69052e-5608f4a07e1mr430278451cf.67.1798636801306; Wed, 30
 Dec 2026 05:20:01 -0800 (PST)
Date: Wed, 30 Dec 2026 08:20:00 -0500
In-Reply-To: <20261230124838.GA1367402@shredder>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261213142444.4623-1-fmancera@suse.de> <20261216113212.GA1917794@shredder>
 <willemb.332bb7b19078e@google.com> <20261219063938.29ef2848@kernel.org> <20261230124838.GA1367402@shredder>
Message-ID: <willemb.28a05f9a61505@google.com>
Subject: Re: [PATCH net-next v5 00/16] Allow compiling an IPv6-only kernel
 network stack
From: Willem de Bruijn <willemb@google.com>
To: Ido Schimmel <idosch@nvidia.com>, Jakub Kicinski <kuba@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>, Fernando Fernandez Mancera <fmancera@suse.de>, netdev@vger.kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Ido Schimmel wrote:
> On Sat, Dec 19, 2026 at 06:39:38AM -0800, Jakub Kicinski wrote:
> > Are you both objecting in principle or due to the high CVE count right
> > now?
>=20
> The timing is certainly bad, but I'm objecting to making a change of
> this size without proper motivation. The reduction in size is not
> significant and Fernando agreed that the number of CVEs does not justify
> the change.
>=20
> We are left with some hyperscalers that "liked the idea" and others that
> "raised interest". Yet, after more than 5 months, the patches that
> change the core code do not have a single review tag.
>=20
> > The fact that we support IPV6=3Dn but IPV4 is always there feels
> > a little backwards in 2026.
>=20
> IPv4 is still in widespread use in 2026. If we were to write a kernel
> from scratch we would probably make it optional, but that's not the
> case.
>=20
> > Maybe we can set a timeline for revisiting the refactoring? Certainly
> > doing this sort of reshuffle in the LTS release would be slightly
> > helpful (so v7.9?)
>=20
> Well, as you know, this would only help 7.9.y. Older LTS kernels (used
> by many) would still be affected.
>=20
> I don't mind revisiting this, but it should depend on users explaining
> on the list why blocking IPv4 at runtime is not enough for them, and not
> on a specific release.

I don't object in principle, and see the elegance in allowing IPv6-only.

Just don't find that convincing enough a reason to justify the cost of
all the code churn. Which has real cost in complicating backports.

If code is not moved into separate _ipv4.c files, but only guarded by
ifdefs (say), that reduce that concern.

According to my LLM that is plausible and would reduce the patch from
"~13,200 changed lines to ~800=E2=80=931,000 lines".
