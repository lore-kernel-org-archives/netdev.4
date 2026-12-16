Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797436032;
	b=kZ7/WuLNCPpMjQNLe4XCuvArb0SUMsnMyD57wnhcTr+PMn7ypkMJ/p/talzhahzd2Ylm
	 lP7peZdq4mXHr6wdUCntPwDwWeKOwnj50za31aEeWIaMfhhAwKAEnFuDNvVcQ4pWxVFNT
	 Bso07EeMuq0YEMcI+mViFNlRZlCrZhXPmOVWcZe3icYPeFVNEeA6ty23zK5AOPACxNzZY
	 RFGSiGQ9F3COEnB3V7Ky4pklmOxBEWrQ4SpXfoXlOkQC+Zh9IK+Q8V+tzZKIBgbwa7EHh
	 4YLqenxcQFeVUuwiQ3/bK1vqWss3Ty+o4utd0OfWuRlmTFhbpzHic4MKf4QRyYQ9uUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gYmvM5LZDcTUA7stLc6D7FRRwoNsYNwIl2HnOF5X1Jc=;
	b=Vy+rPmNCN4X2dNQrBYLuS4e/WYeDOLyiwDHUcfR8wrw8TYy56NXSLev9Elk661C6YTzP
	 XK5TRENpbJv40eBh78nO23ogBsdN+T/ozQ1x2sqnyTJlZvp1bWFx7Q57mYUCdrO95iC9r
	 nrZkIkkj7MS4hJALD6S4MmbNHvHXvSJrcbDuYb1VCTLOSmzVYSrgUdyw4xnM6D42dBiXp
	 u8EVum6AbB+53T1o2XChsyiRGbBEKnXlydvGIf5TpxdqVDeZrfzvUro1CWkyHDntrcSu5
	 u76kRMujbVfyhdLGcTxZsq7/XXpp72yg/FJL1WBvPkkz7sTjrXoK+DQ9wpI8TMZNmtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N+ZN1ZE4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9393606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9393606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N+ZN1ZE4
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55ceef2408so310709066b.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 07:47:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797436030; cv=none;
        d=google.com; s=arc-20260327;
        b=Vn57jsrwwXgk+ImrVraXVEv0ER3HLMomcMDae6/+MWr16AwW+tjJyEhmb+6a8i2mSI
         kfwQvz1o19xwyV/HJFXU27DtfUK+LL9OTwelNeSwDFbl3Fgk4sUNMYnjN9CsInSDU3P2
         Jd8NRmfoMMCUxO/pOw5PyftQ85eSyzfP3a9AifMF/bLIEGfQxHB4WGf3e/+qctifIU0d
         5pLckeKE5CQX/lZpTVhhDxeCegCt9YmegDqunlPl26y5oi6XYZpNbJ4n7FLDB1KJ5tQg
         7II22a8sVPwPzF96J8T414EgkGNLOuUKbJuEzsS9j79Z0OOFmQFcnlJAhbDN1CTa/qRM
         xrBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gYmvM5LZDcTUA7stLc6D7FRRwoNsYNwIl2HnOF5X1Jc=;
        fh=ISoAxdcudJE42Sqp1vlwYXqVDxTeNKW8EgYUbFi7pWU=;
        b=U6XFIDs6xWxON6cooujjkqhGOl5YVMgvYlQ0kKwn9QhqEbxeOWkCt6YOnAc9nhM2dn
         Y/1irM5d3CDQB8Ozn5QtoGag+tBDLMsMKwylbopzsHgYKnwN1JwccIwkoys0+Cj/u23n
         vnfKWQRKCR8XGud4fIEXdv5g+++uiVwInQ7OtaxSbVRcvuq+IPfxCO2o8aoKbRE4+SG7
         EXbXnOEI5I94mS6CSWLksTBW29yA8/oxEJsaULq4YTIRSk84AuW0TddtFSPNVu5VFUFJ
         p0MFAXupZZcXy69thbu2KkOnaC/Cx/TeqrV9blazdPQreNKclHWgoRfbVNl2aUi+IVt5
         yHpA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436030; x=1798040830; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gYmvM5LZDcTUA7stLc6D7FRRwoNsYNwIl2HnOF5X1Jc=;
        b=N+ZN1ZE4accrHo/HKYDnakz1eZKqPHwCWcrcdHoiKbjXd9lEwLUAPuxM2y3pW887fo
         DcSTTpV5rDYzTAjuHrJqSi7IbAmDfVlcQsE2gDWJYsmgeYNs350NPrfMVwT8YGxZBi9l
         aHImNaeISxNVMfwZGd1z4uSHaTpxkODjTTHnycvmjhoYtAfsFSp5He6KB1pO9WibuAg7
         JtbybyFp+Zxj9aCsGmJ69P59/TVmx6SyM2i6BOZ9WdOjKS68zF+9d8DB76IzlflcfQ4d
         Gyszb7NIS0vnm0TO7/V06nP3MNrLR3Vmp5gTLfbkI9VpRqwfT0W0RT+hwy6dIaA2WX4i
         789Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436030; x=1798040830;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gYmvM5LZDcTUA7stLc6D7FRRwoNsYNwIl2HnOF5X1Jc=;
        b=KeAXlfBzECO/9YbQPMDXXrF60mH9sgbDQZ27PwUlJwtZLWHCOi/fJrVT4w1rF2KyLZ
         xECS15cyVf8kAsrEDr9/6DMjCof0wsCrnVlYlzw9dNaQELXDgeWBcVu2aeC+Bhd0XrHb
         vVM/i3s4YFm8PWRcsI2gSfQ+0fbNKlbqx6iGnIb/HKSRp6SCMbE0H9uNL/wP6Ps3uNt+
         wY9Hm7KqLt7bd1/O8DHVZQNtsec3L5sXqSX0OpdcE0ZUp/Nd5JriumUFSN7XAR29lQVx
         PjPMo1QSHrOayxe30qcKpXG8iYiVjzTTkXcE0KGyfUP9r4TELlFxi5+H355naou+DBcn
         kKiw==
X-Forwarded-Encrypted: i=1; AL+hErGumWkO89dfPTjl6OXeuza0/eeG0IGUgRbX+VPpXqsGXIZ5GHQj8hfzCGrQydPWJlPRkAXvBTA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkvTcOO7oqWzUJ8zg6gNcPPts5ohJQg9vKvFtu9hMqwp/yl4ju
	9A27xtwgIlOR5eBSJpQ309DT974VYriA8t8i/QZeg4FOC8mPUbyq7HrBoRzRF3kBSDoskv13GfI
	5P+7hMsdfNEaLxr100Qaoq+mFI25Vs2M=
X-Gm-Gg: AZFdTZe8k4f+cvG/97IvyLZS3EGfyEyOVJ8t3su04ODjIgniS3X1A9p+OUJfyonAgp3
	irdTMCR0HDNZV92iUQwgH3bNOV7XmLhO0oigJlKfuxeYFG/PQs49LnGmfhFoHWIXXtEJrnJf4Ff
	bjT/R5tmOV4a1Z5ySb3WFl7pVsj4pUlcakOAvExHfnp7qFX8eflQyr9XyNmvglTnjsnTEQ5G/3A
	SbQP2yvs+rZYSLbShLeIKDJk2puD4q4rA4nZXiClS0mMN0Ojf4OVRnTFwzb1JbbHMSQ/VI6AsPu
	J7yepr3ML1rXzqGjT+FPtwI7DPpRFK/vx+dUiwEcp8lRhzXep1UXhCMwQTX0vK5QtjnKxCV3IKI
	M4LP25OG/oFZ/V3iJFtoVyT7FI/tQ+sbcqn9unHDNnyFl3oLcn+MqnwvYLwg=
X-Received: by 2002:a17:907:1c88:b0:c56:61d6:f8ab with SMTP id
 a640c23a62f3a-c5675177770mr213551266b.43.1797436030091; Wed, 16 Dec 2026
 07:47:10 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120211711.75786-1-juanagusnicco@gmail.com> <20261216074418.4c0054b3@kernel.org>
In-Reply-To: <20261216074418.4c0054b3@kernel.org>
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Date: Wed, 16 Dec 2026 10:46:58 -0500
X-Gm-Features: Aa3M54psID6p1f0n5-i356VVmqldOT6lz5Ryhp5zDoaWnQFIsBF1SxPCrOnca3s
Message-ID: <CACQ4AchRjwxwZ-iKZy5Con-JZmJOJM-TEQohkofMdcaRo9kt5w@mail.gmail.com>
Subject: Re: [PATCH net v3] tcp_metrics: hash the destination address with SipHash
To: Jakub Kicinski <kuba@kernel.org>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, "David S. Miller" <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:44=E2=80=AFAM Jakub Kicinski <kuba@kernel.org> w=
rote:
>
> On Fri, 20 Nov 2026 16:17:11 -0500 Juan Agustin Niccolini wrote:
> > Subject: [PATCH net v3] tcp_metrics: hash the destination address with =
SipHash
>
> AFAICT this patch got lost due to various maintainers being AFK.
> Please repost to get it back into the review queue (unless there's
> a reason it's no longer relevant).

I already reposted it:
https://lore.kernel.org/all/20261210075201.78370-1-juanagusnicco@gmail.com/
I think the bot missed it because I changed the subject.
