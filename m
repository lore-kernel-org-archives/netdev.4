Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796882258;
	b=k5uvmzVWydK2hpXY1mt9iDV/PjGVcrzQoXPwSkjZaE1VLrlqlu+jk8IuyAuXyCfV+l8s
	 XWHgMPLaNBaYxtkA06CmzdRpJ1qUR0T8nSUszb5xLtbz48SPpx7uhkflJlP1nATdIsfQU
	 Ky4qTVsLXw+EgnxFsfHRsT+by51CEi15mSzRNsOuvUxvvpRyDolmJE+SS81gf5ZeZwzBi
	 W5AldSzuLzqV2FYvlhrefaXYk+oLeumqXFvaumoMwfu0c3aKtmtyuN51BZH/rPcA/+nnS
	 egxEO9IFu8ySOWR4q9qWqd0/FgrWSuov2+P6RUIrG7hQg7sN86e+bW0uVdQsBK6fkMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gwE0Wo/XNV1TkE9HWIrPASGXwa6CjEZcUkcJwuY658Q=;
	b=4ZhHxSbwOoW035lZx0X+3kP2YFRW0xFVt8CLQDq77cXmBGa3P9jMowLyd5W7eVf5lV0O
	 LBMBOQwjAEaG99clYy0SLaY0wLpwev5hD2VO7JtevKtkW28MA/OU3rw0yO0daovs2NGdI
	 IFBLNHSofFFNnuEo07kcpb+ICnVCRJlolEcvoRBIZvttNtL5fGXfv70tAmjpk6GiPWVHj
	 St/dsxIbnzBT/tgfF9AozRTm/a5gmXBObnzC9JUYKxQ9SGgxhltUWbz8WRfFdVke+fjnl
	 MQA/jIRL5BPJXEr4OMooYVHfTrCekoexdeUJB3dZHaaH67MKhAuqoFH3RSIKw3SYNXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sN/s4eSt";
	arc=fail smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CC2606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 05:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71CC2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sN/s4eSt
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-483c607ccb4so128895fac.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 21:57:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796882257; cv=none;
        d=google.com; s=arc-20260327;
        b=WG2GzNIEzn0Qv4VylYNjlSy7O0xszs0L8DuwX7ayQNE0r0uAsWmyXvZDF+DwGqGDUe
         kL2Okjv9E0j6JTDDu9PinCjt2Vm3ZWagfBwGN2X73GXG/4qIdNXTKLvgnhjbCvgKBjqx
         wP6EBacXN4LvnQfuNDDQ7buPg20AaZb2Zm91UkWkfXv1nZc6hovvVGIvP6ZoReugutR+
         cbutEu7vdvofJJtsSf34tRtX+Ur08pJhkch1qGUMWFyRUIaAFBnvwBHzXTvYlucWv4ib
         xSjDGvxWWWLBg2/ww/KnDpIfPZ2mkdyMFFBZZZQSjY4LzBNGQ6klg7d50cIEecA7ZSAj
         jg2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gwE0Wo/XNV1TkE9HWIrPASGXwa6CjEZcUkcJwuY658Q=;
        fh=QSXT2/a3q6eRjqMj2H0jnDBOzFbTfKwJieJNoOmmawE=;
        b=e9QennckNxHsou5q5WCOkXpKAYdJ6y8bOcIeedKomDNcqU53WV+B7qcLLUW+wGbqQH
         FIANd3Zjj7HUQH/qEgIHJ8xZZbiLiWTD7qhxJIYjKP/Hrq3/JxVYfe9Z9hgTpRvpzLzK
         OAVCej7xw+3uEbqdfWQGNsmeH7xuAWm603vaD6xyuhTOzbypvB7qRJ18T9YoCmLVrJhb
         hcTb3Zs7nimzf8FGHjHSNLkYeLHKBH3LbXSxZfkaOKgKbga/vAg0wtsPO8ZkAC0khGaR
         l7QZaIGwjmeCEpQp/gKngRfuXz2uQ5JmlD8+He5l8BWs04p87jK8Qmaa9/S4859oDqUg
         V8OQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882257; x=1797487057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gwE0Wo/XNV1TkE9HWIrPASGXwa6CjEZcUkcJwuY658Q=;
        b=sN/s4eSt6E0VJ4CG8eyriFdSckxGNuY4TZ3QjYeSIXlA0N5Gu5waF2Z3dfF38Io8U6
         jhDHgTiCYfk9IvT7HUJ4sjRZtk/Wy1Dz9cf4zPrh9zQSR1ISBur+RaYGrL/rTA0o8RGC
         LYAz0TjU3q3yYaYElGPsyb3lRmUgzNsncthzfugsd6x8mrbdbqruEcfXoA8oA9sCHxMu
         HFhMYP+OQRirOZ9dE7sqTeMPgOUZNH4vrH9JkV5dl1FMnbRYnECDosyoHCIB9Mg7g83p
         6oIrXVWyjbDJTSc8NK8YpwAJK8rWr5K9N6Z5xpVtxDzhGgAwT8PyVgwZ7xtN6zrDkNGX
         uCSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882257; x=1797487057;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gwE0Wo/XNV1TkE9HWIrPASGXwa6CjEZcUkcJwuY658Q=;
        b=qbQZwHosHL2s9lqH4tkhgO4BcRjtUjmBf3pcDKEU+yvLqYkzibuewf1pwEhx/na/Yp
         ib9anVulwdD3yZCx6kbmnai+7DOq+e9mYnbuqT6v57zDQwqJfNG6wq5bl/bvOTDAnrhr
         5y2Pi+wlcYIDDONuTBpTwUAlWySNtecnrkuOttoRIt81Q968Xp8FR6jczYYG47Q58UkC
         cWl7m1lfuV+u9kP0gF+W+Rb7YuZH6Mdo1lpl5d76789c97SXykSYofslINn7B+TovWIL
         aEyTyANpgigpcys76W5ZZbh6BtbmFHTipR3A+OUkDKDlAUvVSLiMygKDn6f2efnl6d6M
         /IvA==
X-Forwarded-Encrypted: i=1; AL+hErHXJjLyCnDPTm5bNn7WumjzZDAc4amZrDBBpr6oSrZo0J45S6vA7BNKtNX9cnEre548XtztGtU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9L9c0haCjPk34/1noZVqdg0mR7JaUc3segNWuCIz3AyPxA/FlG
	JvjiP2DPL7zZGA9k+y7AuevA5v7ny4vP9UH6VjWajHQIkMUZuZXUZ6I+pHzEOrnhdAgAfn/hlIy
	SOLDXzNhDjMyvo9NKgjdbUq6tKtKcB3M=
X-Gm-Gg: AZFdTZcPxycBz79qiNoWHyVyDQh8IuGEnfa8t+gna971o1w0MR6SgkWgPgGYQeim7jq
	/wEpJkt9NshXK9DOAOxX5hUq3aLQurLsb4GRZsSsFKrZvxE6+P3JmaLjR8gyP7GWd94nF8ngUyO
	aquOT9kqmBreb+4Nv8Lo7pyEWZN2ooZgGRwb5G7lvdbD/Spofz4t+oCCb1+UoDC9xg18dC5syEb
	PwQDaTUhIK0ETMBRttcTgVZqivJ4bM38rRPSwREV0CLtDy7RFHOaO1+jGJGfL0kw310+EvYdlMR
	xjKlKIaWpNxvDMlU1HR6dSfk1acL1pDrW6u9d3L5sGDB/GsKUjB+wlhoAZlrPgiznRTDAAfbx/W
	azG4c1dJf43ftkGCEoEUUQff5ZqVHpnQMTGHaEhocBbW6e8vYzF7rZvzCraZWNhF9bEyKj/aND1
	lYdZvl0w3uNxVukmYah51uB8Emnk4QQYyKDztyuAfh7Z2Ins1rfa1F0E99
X-Received: by 2002:a05:6808:4f14:b0:56c:c450:7a6f with SMTP id
 5614622812f47-57f93d5f96cmr5056097b6e.21.1796882257398; Wed, 09 Dec 2026
 21:57:37 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-exp-phy-rs-maybelocked-v5-1-d4aca7b67e1f@gmail.com>
 <179683164663.3148.12229908057690348687@kernel.org> <20261210.143843.900962606479825664.tomo@flapping.org>
In-Reply-To: <20261210.143843.900962606479825664.tomo@flapping.org>
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Thu, 10 Dec 2026 14:57:25 +0900
X-Gm-Features: Aa3M54phQDxeTXXESicaxEWUJzOIAgrDs2JFJZApBbheWQN73LWwjglJnljOuhI
Message-ID: <CAGAB667-Ww9JD-YBS9-e6Bdcoj6C81p_DjssVLgYQVJN=vN4OQ@mail.gmail.com>
Subject: Re: [PATCH net-next v5 1/2] rust: net: phy: take &self in methods
 that do not need phy_device->lock
To: FUJITA Tomonori <tomo@flapping.org>
Cc: netdev-bot+sashiko@kernel.org, fujita.tomonori@gmail.com, 
	tmgross@umich.edu, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, ojeda@kernel.org, 
	boqun@kernel.org, gary@garyguo.net, bjorn3_gh@protonmail.com, 
	lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, 
	dakr@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, 
	acourbot@nvidia.com, work@onurozkan.dev, andrew@lunn.ch, hkallweit1@gmail.com, 
	linux@armlinux.org.uk, netdev@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:38=E2=80=AFPM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> > [Severity: High]
> > Is the MDIO bus lock really enough here for C45 registers?
>
> [...]
>
> > Could C45 access stay on &mut self, for example by keeping only the
> > C22 path available from a &Device? Or is there something that keeps
> > phydev->drv stable during match_phy_device() that I am missing?
>
> Right, I missed that C45 access uses phydev->drv. Let's change read()
> and write() back to &mut self. No in-tree Rust driver implements
> match_phy_device(), so nothing breaks.

Thanks. I'll fix it in v6.

The [medium] issue is already dicussed in v4 [1]. I'll skip it.
I'll also fix [low] comment issue and leave inlining out.

pw-bot: cr

Best regards,
SeungJong

[1] https://lore.kernel.org/all/CAGAB667-6_gX7_q13GvgmAZQGHNTqxxJ5_nWFLrpvA=
42ZfAzBg@mail.gmail.com/
