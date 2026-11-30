Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795998325;
	b=4jOy9RrLPDBUQzHvm0KsPkb6Lea/wYeGZGayihk4wMOazNYFJWt8puiah9/S5fLDG2kZ
	 tQt1Gc6akwxkEXH26uE5QIqVtOrE+pO1BOS3xUSDxjwlyvcFN1kcTc40piMiJQezle0WI
	 /xiHr1OXiWZq6zVmzlcvXQN7sAuBG8dk5GDeXfr3WHcFyY9+DN8uDNhkXR8vi/VERcbxt
	 I1N7PZFIhdz1slSUmU/XL2Cc9KNLa6DYgeF7D8347MUh9Kk9qKPkI8N7trRHwMWJxnFXU
	 9Ntp6flQvH465VZgeCojDpmxVBz3LHLKxjhC7msTdzm5HZLZhXkFRliJtDpSn4K9x9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rfHylqJ1Xcidkgq6wn8N4Kq6piMIYNOBBdBk1nFeoWY=;
	b=1/vy0c4wsGrxaX4aDP4cKfp3Wtf6qXrnlGC3ocgU4X3ln7JhprNpBzv0WpNZAptDxw6u
	 OG21twXSi16jM8FIaxnu79jLydHQFewL6zr8zN4ZbbOmJR/sI2N7cZxqNbzbdVmSspTvW
	 GQf4cTe5dBR1bWOSQ5QPaB8tqGujOmAd16LtRRMV4dyHpiyoULjzS1Ain2MlarN5G57YC
	 TXKb9cf4AbxMX71E7g68ZdcakJrzsIOuAFYDJy8zpQYEd98Bpm0GhSyHNW3AUBL7Hs/+6
	 xzryuhTnbZpF0xOfGd0/kCAgQNdNeDa1cYYOOpTsanKm8bMjjV+5Okpa8fHDdmt58fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=personaltelco.net;
	spf=pass smtp.mailfrom=personaltelco.net;
	dkim=pass header.d=personaltelco-net.20260707.gappssmtp.com header.i=@personaltelco-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Uk8KQILq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1018B606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 00:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1018B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=personaltelco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=personaltelco.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=personaltelco-net.20260707.gappssmtp.com header.i=@personaltelco-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Uk8KQILq
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55d03bfd477so112268251cf.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 16:25:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795998324; cv=none;
        d=google.com; s=arc-20260327;
        b=qEzSxIt4saG/ON+RowIpYcTMNk+rpOl4vJq+BOsC8WjdEeRG7zRdgt5aS4R+ZMKccE
         kojHDMnLU6J+T0FG9myFsuc6YesR1lS4ry46uuXo6L10W3gOHh8mxsrzKuHN+ieBjgF1
         6dCxGIfYpO2n+yLEKvgRTPfrz1sYqRpwSTkZ43koXNr+hY67vw+hBtuyYaDkA8Bbevjn
         +EELwFKCLaYlkohltu5WPX2eFoDy+P1FnmjVOhVWp9V8gKZMvsmIE1Qw80dSUDJni+/s
         Jz9ypgEijaiwG7wXJl4nGhc03c0TdVcSKEjRu/JB/fL8v3aYUAZy8TuhACKUODPWb9bD
         6+Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rfHylqJ1Xcidkgq6wn8N4Kq6piMIYNOBBdBk1nFeoWY=;
        fh=QrQ/C4GjpnTfA/3+kU1RWZP3sO/fXSkAN9ALOGqND6A=;
        b=s/gMu7LVYH2QBvPJ5tgSgdb/D639JqoBUucpEC3gMmp69xnLbxWm51CnTZxCk38Sln
         t3F2CPJInN6SwIpRlyE87vk1kFEQFERjGrzHgYI/QmlGqy30EJLFXkRU55O18WfmF3pW
         1wBL5j/k9/DnD240T17V1kjlCcAuvBb3TvvkYGkw/GVig7g0StAPV9J2F2IWdXA6pmoY
         W6F5hJ6sS1LQanc0nkdOa0bfZMhLnb33jQmEm96yDehQ++DI9iWyZZmWg95bRB3d1/My
         C2rigvMM3DOUctUy1p/3ITpa732yJsonhvCVSwlbg6oi9hMYG8TzZN7raWzMaCYsAViV
         YyyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=personaltelco-net.20260707.gappssmtp.com; s=20260707; t=1795998324; x=1796603124; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rfHylqJ1Xcidkgq6wn8N4Kq6piMIYNOBBdBk1nFeoWY=;
        b=Uk8KQILq8rubrMGS/WWL9Cc6uQd/oZQSO8CNgS6eyamyfISWuhPmaZGp/nZLJC/867
         2OeILNppy/4C5Sa70vBEsMFZSRhFFdfRPP+ndFP8CgYVIU7uc/DUFno7nUAhMwrgU8+e
         j9ku4o2Jfs0zzFVHE8nlL/qmQE10W4dcxRORBgDZstHkmppFMAZgdgp3yeeb9N+bWeR5
         6G2sTGwluSKyTsv7SgZ54kARHngYDSAc3YhyemWKSDfM7Oo019dA6y2Ochm8cTXfafj1
         ZAXOyhhwL3Txf8RhdhInLgiIrMNLJ1NTMcRCGGaXuEhHbQ0WJLsqTRxPJyfLXr6PXS4M
         cbpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795998324; x=1796603124;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rfHylqJ1Xcidkgq6wn8N4Kq6piMIYNOBBdBk1nFeoWY=;
        b=nNm/b683F3zoQCQ40DSZaLZZIqPw5MK+OOnudn9oPvZh3f4glVfEqDVmVXQ8nozvcD
         zXlLa882ivkbLTyscW9isirFEyH3G6xZ8FZJFfUsuOaLposSzHe7QIgiJOn59uILN8Xb
         cmb3bkcQ0w4Xw1nRWLvglLjtsjD1a0Y93l+gLMJsp7W+GoiIOVvIHOBsE6M6wdmWMcSY
         rii3zMSlIfpiylg7KuXiJL7x01V3eLcDui1TqxitmtgIqN3dh1hng80WnPBCGR1997IM
         TB3WmlOxsMBugk5y1f/6DZfKSYIa0PdEFRj7lDTjn8Ooee3r9UUVCFmod2u8jIfRV4H8
         o+kw==
X-Forwarded-Encrypted: i=1; AL+hErF6fGcC+mFusdI3p+4bljyM9lCy5DMlHdHFnMrIEVNFAW4uEJ/d2xPXYHonVc0x3MsaO/MAy0M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8oVG6eXCmZZLk+WjZIADdoKUVLjf7kgOdroM6nQ7dGzxFrRryZ
	xKw8ndBlfna1GSyZII7ggkjKQnynbCIUtMicKJOPZJ9yftZVUOCWxrT5TQirwTgr9fusxConmjc
	8MuiAXfi4A/YP2I4feB1J4gvU8x84hkaFlxy3Og4P
X-Gm-Gg: AZFdTZc+ayNS0JCypbZHdCZmEYXdC0J914Ayodxk0B6xffs77ZcGFkTgjbv1nbCrf/E
	j3HqjZWGtL/yLlRguAO09y64o6bPAp7ezLKLs+Ex9/NGjQwNfeO3ih4c/myq4npmcCeSkr626XB
	7UgMSRaNEk/oizrcDP2f9Ced+Y/mgkqOL6PWBIswRico7vzpyfSWiKzcCSWMa0V/SJi6Ea8AgP/
	tkvjqSH4RYHrHdSajPg4E/AJMH3DP+ldHN12jaUYZtGUwW5OtDUIwTX1L5reqai/jWFpardTEFM
	5z3F6nlXWpfJkATEt1xtQHrG8NDytLuCsmHOlV8SIKWyBgaTx+PYT2oKh1/bCeasumPk9+edTQc
	CCpYJ+qoywxva3mYSyJW1dvM4eG9ri00UJikYPch7fW8jQMFgT3vy2f/5aeXPsBdyIvLOoKawGR
	REpx7+UHL72WbXUyd2YBEj2urTRyzDwFPZ4gG3dhX8FDhxklG9+ILx1g+VMvLlBGIwMRt9lAr5G
	9hHL+gjOk5fFkrAcvrJAXDYBjXOeVMRnEWBPMvaFbLg77qzRg5THSLN
X-Received: by 2002:a05:620a:a982:10b0:949:bb71:ad83 with SMTP id
 af79cd13be357-949bb71b313mr4186462285a.30.1795998323928; Sun, 29 Nov 2026
 16:25:23 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129234635.3357243-1-jonas@jonasjelonek.de> <179599613698.3305.304132668682797940@kernel.org>
In-Reply-To: <179599613698.3305.304132668682797940@kernel.org>
From: Russell Senior <russell@personaltelco.net>
Date: Sun, 29 Nov 2026 16:25:11 -0800
X-Gm-Features: Aa3M54o6fl8ysWercmRumwhp2ZDYR7PJAZklSv36HXVYcWF_tMReFy_z61_GrTc
Message-ID: <CAHP3WfPZaC4dsLFaE6_Tq=GwZLhbsBNd4T_eSuLg+Ysq0HKFEQ@mail.gmail.com>
Subject: Re: [PATCH net] net: pse-pd: realtek-pse-mcu: ensure MCU does dynamic
 power management
To: netdev-bot+sinfo@kernel.org
Cc: Jonas Jelonek <jonas@jonasjelonek.de>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	Kory Maincent <kory.maincent@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 3:48=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

It was discovered during development by a human.

>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

As I recall, the symptoms were that poe didn't work, which led to an
investigation of what the vendor firmware did. This was the thing that
fixed it.

--=20
Russell Senior
russell@personaltelco.net


>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
