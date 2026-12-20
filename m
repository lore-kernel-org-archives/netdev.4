Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.136
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797776421;
	b=d6iykCaUdoN0Nm8rhd2G3T0xAG/efhTDgT8zKHlHM1b/snrqJ9GfTEblMic6dbgaLdKq
	 RW1/721VhE70wgmBz0HeMwrc9TDinTVIyqz0IyZqQRKx4wlrx/m3wK/rFTOoASkNvQMCh
	 eloAUZCJpr06Q/Xc1US4mLc6QhCFWVWtjlpXaOyF2HD5vwYBUAe3+gzKlpKhCjOvtaaai
	 qsJXrDpcChDpFgDdvNZm3IByYEBgHs6CSfwB4GNXKfHA7zvCG1SgK8V1uql+XKwQPGf+5
	 yZr0s+nzYLXuBgYZjkgtWVpj3Bis0vElB9DqKbo4bNN+kbCJGhHKbWj0hrmr76K4GKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7PlmEGmPwj34XERYO1lYZD2qyxvU2S/af3FqZJ/CqJM=;
	b=HLP3+QgyRpcL5M6SBDVy5uai/YpJVFKdAH83kQMfGMVTMNP9kaCHzipL12dvycVTP4EJ
	 AbFUisGOlik4Zx799C/bq2fR1Ba0OWyyF29chNdd2Z7Xei0nvpe5N5bPND7mI7/zO1or8
	 jss38fxKRyfaqj+9Nx+lEPX0UVlGVsLACw1SleNU4Ay5sM/mV6QKkVph3fsxruweQgxnB
	 pVDoDLnYP/T2KYBiQfD+c6gIIRqz0tIuyOxjqBsLr4Qaq0e/Iy/xe6n+ta2aE1edXTovX
	 d5TB9aosU436I08eZU1aOn0CHpPuuzeFkqtjRF6dZx25z4DH6bfRfzbTBoGVJRsvzng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3GQzQxw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.136
Received: from mail-wm2-f8.google.com (mail-wm2-f8.google.com [74.125.225.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E1E606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 14:20:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6E1E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3GQzQxw
Received: by mail-wm2-f8.google.com with SMTP id 5b1f17b1804b1-4bbaf2d4996so12506505e9.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 06:20:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797776419; cv=none;
        d=google.com; s=arc-20260327;
        b=CBgEaVR1H46qpMwb3+3YWROhiwqq8H4oofTEn1gcuA1VWME9BIe5vXJPfU0Dt1VZzA
         Kt3AlmKgWaIRNdMO5tXcGAJBuPgCAMgonZTOsxokKTelxrFWdBfPkKh6071HWXq86KzB
         1Akk4LpTsfcUO0Z2ItzdaohzK5ETF4jhALGFSmqjRAyBk562o63fc3SV8Zbvg47COf1R
         OXRgJBkBObf9/Enh/QEBd9hCH8cgXybirSxpxb7hofZETEhh+5vp1gKCjAJGKJ2bOPhV
         XIemPBy0rdxzoqrMVebSJzQIfOmFUPYOX4Mae8rrkkupvy9AiY3dgjZYB4wz82nD2rbv
         xA/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7PlmEGmPwj34XERYO1lYZD2qyxvU2S/af3FqZJ/CqJM=;
        fh=16HTfSGF43xm0gnRzhj2+fuJDsQzE8wMiFx9aEbKtcQ=;
        b=gsElGgya9wBIKRzhVKYtsep0fm/pSY+AqHMA5j/U0a/7nvVdUpNPKLctRysSFKAs/6
         slYBdEyl/RcjHiTATMMawGSblUGR4YlNwQK8ZUjZ+z5CPuyh0QdOv4u1D++ITpKTMDuG
         apKI45lNEXJAOx5KY0ywaBcdACurrRmt/9PNzXIPGPI/RA5cb0CmptO4NTat4eRksFKd
         A/wc/KNet1jmZikC48ob18+xwcCUSid+CH27OcO3DOMtYAhBGs3yq14nhlXKfcLTcqB1
         H+zKW5au7ivbrXp+dHqppKlGow/GMyWjIb2nx/Mj6JVpDg3PgqZBojH97NFO399DQdL+
         XDBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797776419; x=1798381219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7PlmEGmPwj34XERYO1lYZD2qyxvU2S/af3FqZJ/CqJM=;
        b=y3GQzQxwXr2IV2LSW5epw+Geaq59cEm9re+BB6glnZA+uS5fiar61Tt5gShFRUZnDD
         0tKrksG7EQoOUPx7Fki6ehNKzj3vrjUqhSy38ak6dxWIGx2QjLIJzQaFLYXErLr/Zvdn
         rt75Sg8QYsWgfc59cQQRetV0GWl95FvtmxVdu4H+VPz1JTboAZDQoeLmt6GY2qqYrabN
         mlAvLmfVLgHQlP05o4q3X5uoXIyIoif3BslikpTYUOdOy8WH6oI/i04lMIg+2wmGVrmh
         OLN/QKt3YjPvaGdYfKnJEICZpdzOWrE5PMd4oBX9TDV155DBNiSJL+LuSsYbmSDul9QX
         olWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797776419; x=1798381219;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7PlmEGmPwj34XERYO1lYZD2qyxvU2S/af3FqZJ/CqJM=;
        b=awdhQINVAory/Y+Z0c6JsIbGH3QnEyKe6AFiQm/2eCoZ/BcCgvZLsTJl7Wvg4fXJ7U
         fSZ+k/AzAho3nGUpINWSDmCA90Jsk7HWRSGsY+SvQmtksCXlljWHWdWRIjQmroccSUmO
         LUtnI9d0jZXCAeC9lwTb3g/1i/cyR96AkHrKev2B4J/FbMibqgVzjBp1hmOHC2LVE2wT
         CqaJfTyl+5iFYOkc00g9ENg8xSmVA1tuyDuSk5xMK1g/uukk/pyjKQLH1oXUlCGJuHgE
         XF76KkJw/dwOpXXJczPGLVw6RvtXwb9gKiii+eBpp8yJnaLuilMXf61fznxeApWKcfbZ
         LviA==
X-Forwarded-Encrypted: i=1; AL+hErHUcbAe1l+teChO1UuVQDSb5tEjdtZMwSkoqvF+0wGGewCETBmC0cXRODuOe4O1rAwV/QsIuSc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHppaBSjjWVLLLsLT6yCFLpBajMGCAWBd3+iLZk6O4bcDcFwmG8
	pfVWFaZuhuJy844UV0eZ1k2MqewoidbLzsvXat5F01wm+JtNm+e8fpCABOR+gr/JkQSK017GTsN
	JTyXJz3rvShHeH+hutrTZ6jdEb0AufI0=
X-Gm-Gg: AZFdTZd0UbGdg83BRROFdZF5lHqyJuOQIgPPoZjn9/0TWnhaUy4KpqZtlfTuYBsNDvr
	XdUwAuqE7ISOjhho8fOStZTrwdhwICCS+a0o8lR1dxP04+UKUjJBgONHX/2ya2I4tNoJuGM7K7q
	KD/9N3oznrADuTtdZN3W0gcIPvQCSafITjj0ucxrcTUYbB0Ghk794hn+dS5hL20osczv472J5Y3
	7+mEVFMNuT+3Ie0yRW0jNKElB7kR1dPIgOeD4JYQUXsZ5k+Aa/+iwfV6rcAROZpsZ5qF5TeQGqv
	7cOL+ittXI9g69LQbwMvVtSkNlBDqiqyfCOPRQlIGb3fn5zkISMptjA6pVj6dyiwQbHIc1nsTjq
	RIsf/KXbuw7phoocaZjoH+DT+1n/8kEhF+etkHRTO7YHIwwpJbAOmlBxFg3px18mZFkHmWnUlKh
	7I3Zp2x3L8pmzt4TY=
X-Received: by 2002:a05:6000:41dd:b0:4ed:8a48:62e2 with SMTP id
 ffacd0b85a97d-4eef68d05demr6969564f8f.16.1797776419027; Sun, 20 Dec 2026
 06:20:19 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-ar9331-mdio-ctrl-v1-1-e0de10fdace7@gmail.com> <6fed4799-6257-4b40-9db4-e2405f86e3c5@lunn.ch>
In-Reply-To: <6fed4799-6257-4b40-9db4-e2405f86e3c5@lunn.ch>
From: Matt Place <matt.d.place@gmail.com>
Date: Sun, 20 Dec 2026 09:20:06 -0500
X-Gm-Features: Aa3M54qTSibADZCp6S2lU4MKAyU-JiUnGyFVLMfv_j7Kir2iKiQDKXfK_T5Bq_0
Message-ID: <CADZxGNtAQHrGtZHuY9RNerm-swR1_yKOM06Tj3+0Md4cSY_yMw@mail.gmail.com>
Subject: Re: [PATCH net] net: dsa: qca: ar9331: write MDIO_CTRL lower half first
To: Andrew Lunn <andrew@lunn.ch>
Cc: Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, Oleksij Rempel <o.rempel@pengutronix.de>, 
	Florian Fainelli <f.fainelli@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 5:40=E2=80=AFAM Andrew Lunn <andrew@lunn.ch> wrote:
> What about these other _BUSY symbols. Does the same problem exist for
> them using BIT(31)?

Hi Andrew,

I do not believe so, I don't have any qca8k hardware to test on
myself, but looking at the code it appears the qca8k driver writes the
halves in the other order.

Looking at qca8k-8xxx.c, qca8k_mii_write32() writes the lower 16 bits
before the upper 16. So QCA8K_ATU_FUNC_BUSY, QCA8K_VTU_FUNC1_BUSY, etc
will not experience the issue observed on ar9331.

In ar9331.c, MDIO_CTRL appears to be the only register with a busy bit
that the driver writes.
