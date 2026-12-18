Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632707;
	b=4iGCxmmGDX6TzjToF5r4w0N2ZE915x0mJDoRrhvggl8i9PUWaUo3Ch/71OAUb+OLdGRd
	 r1WVKA9J1zQMNxbbiiwwnD4Eg1zKW9c5jQPytql7c7yKs9XSOfzJwXfQjLcrp9BnnxyfD
	 2QpWsi6OET87Tg3Vpx9yKLZGgfzBG9zHUohu0EL2jWpdetHMLYEr6Ss3jNgadH1s7aT/L
	 2E3zGgC7cD0803Pcv9QCnWgD3c+SVfhcNW8nPC5xSJ+6Nr0C8wHrceb5SilkMZsQ5OP4r
	 WBTjCjdBAigEr7GYOciI2tAlNNGgYBmc3v6VFHaiiGkvzkYAGJIQjDN11MktZSwGvrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mZJ9CXgm5fOmltusOWxJHG3700xsK0EJZADJZt0tC0U=;
	b=KhpzOk7Y7E4Qr8CXRpqFMLj/kyU2u0thQdhQeH7ypMBOwZNuCsWXXmPEwmGqXFmnnkSi
	 YajWAGtTbZJvIGY2R6JeH+p7tTpXSX/g1WMGO5LRKxQFjZGiwZBUo9DIbO+PkZBo0vcwv
	 XTSXBLHi0sYCYJz6nCEqcTseeatkFn1xqBHylNeN2CrCAnfQh+F+9/2bMbe4wq+m4CW7+
	 gTbAFfE7+F7KGEvE/WBjigBLLyZdOGiJsV9jyehBSmOJDCY7yZLsAK7ikPWNLoMGWu1G9
	 DQhWKxc3aJgVwKvIBFToHVNLHV7RdwYvb7LZZjbVJVDbK74umNNzai+H2I/J2boxZiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HMoVRsrX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7766606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 22:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7766606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HMoVRsrX
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-580417d2c44so1452050b6e.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 14:25:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632706; cv=none;
        d=google.com; s=arc-20260327;
        b=PipfawYGniWA5xkdScnl1w/IYXjo6MF43D56jcp257g67/vCC/EhEYRpjnilZ+wi1P
         b98MTP8qrk7JKyM9SoTOHiV7xa+Tf1DXIZG3gByIfFru4RokC2nqg5U/Ml8H5Q9teuGZ
         MOAmMma74f59+zCZ+vZCPwtvwa8vx+NoCOWZiS9XJqSCa5wwbV6XnL7uP/QrYy2UoYv5
         aFVS4P410RE7FvsIm5FBhadHNtXnV3aNqRQzn7x/gIW25x+mDTEX81QUIKGmV19z3CK4
         AdOgEMWJqnQWFrNX8CpZOYlPk+YeZTC7fG7NfybGLHvk/ZuzryzurspjSHW9OiNRt7w1
         7ErQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mZJ9CXgm5fOmltusOWxJHG3700xsK0EJZADJZt0tC0U=;
        fh=pt0qW8Ub5f8sJHbzgvJm/mSN/RIEGS4fO3BiqbMx1p0=;
        b=M0XXLtzVuE+OOeHJSBTgax3SodtRPVlZ7XWSW6/301UZt0wD4wT741tG4hM58SZ0k3
         5fvkRkXqhAP+95cOSU7MHTc3Kc0uC+AkLmr6Qkfr0ODwdzsd0688DmB/BXGQMtL282Dz
         ZEpQGniOjoZ2iAvxBTY0mTT3F5i+864iFtaeKPMVeFBdFWlzqikbIORHC39pDyhMaT9D
         C6tNeBqHc0JPb72cvdiXYHgqagXBSiQprhsjstZk0TUHCzeOIgovu9S48iCiLqYRQsLM
         UhL56o5WZVA+rd4A4t5WtP4amBzHrhj+XAyoqm/nqcVHaiQEoIcqsRraCFwCgcuU4SUx
         ek+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632706; x=1798237506; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mZJ9CXgm5fOmltusOWxJHG3700xsK0EJZADJZt0tC0U=;
        b=HMoVRsrXspZUKZtCc1M+DHxXYJ4fobVEIUfzICf3+iMm1/4h4x7RwjjpnREATjc2wB
         DtVLBc7d4yiYJgzHqAotQYkBpBGIuiR/SeFtmhU4WUgMWYUTQaJYFQxs+DbPDhQ3IOba
         CJkpeiTvC83RwUwugH0ZD0mJlf1rmrfebP1EX8IwT1bDCP8yHWtXUADITzVyXngdY5J7
         bYIkhXKMzUY5fYDYYrIIyer0rP3tq2rC5N/klSK99V3Gl4wSTwG0L0/wRD3NUSOTUtd7
         q0ZH1ZBuYAnuySv+1nPd62NMUftNclR3pgJ6Y3K3ccBnYs12qfl48sM+wjRHTn/qpYIR
         tfog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632706; x=1798237506;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mZJ9CXgm5fOmltusOWxJHG3700xsK0EJZADJZt0tC0U=;
        b=vE2MbYJM6O6CkI3ssBplKeQ3RqdZ3aP2pdqUkHAnfOqmkBITdEBTlV/7Q6cp2lkJWv
         ONblOSFmhgOo0KBTVk0tQBRG9Hsgar0gNHz9OP2FEqsTxfLdxnTShw83OXPmgdK7YI9Z
         GPnBEzIRxFEpZqB6SpaIMFPiVc+DxLRt1AOH64U4f7J1ZNZ3paQ0yadLalhgEbJ3sn/j
         oTU5cAOSr9CiEeXVToJMmj+U0zmd5Kj2+uPcaZOzQOQJDnKet9uYbwHOeJfmUUJG6IX4
         M3f12/qlqfVLPcqtnhzneJynKy9diXrDxCV/8F/neUX6vb/0hNQvOdGY/aCQspBCxsW5
         hpIA==
X-Gm-Message-State: AB4q+uH7dN86CHrI36KiNkpaHRVoSzPGHQ/vf40NgSfLVbkeGIYz4JNI
	GOqWXXoqcbbujXHCePBkmRfua1l1FBNsPjLdicIOrHSOgKSoz5m58bP/FKMFdu4JW5DY149wp0t
	hwJhZMyS0BQl6SzsjpcJnkN/+gfyKg0w=
X-Gm-Gg: AZFdTZeTa4NJ5UxuYIrmS1n/ZMWv2LwuE/0ZW3cXaXv4pGiTY2CHmuyZYFg0eSGs1L/
	fUIhMK2//thjX9x8qTk1hEcPIcTQTf70H3imHC+7Ce0/72QMf6V7jbD4r0utnX/VG79gmLcawfX
	awucGjuORSG7jl7YvBH5fTS4BdP1L1DEVWPUuh/H7P8s1BVhMuKyUvMxmcz6wdr6c2hqS7gY//w
	glxbiGgx6pipZ+BujOXju5DAI42qwLn4E50gprl+z2elCOScu5nk0mLR5aZSLxfwxHf3Upv7NQi
	avRPBK9fS68N8Rgxvjo4Aup0WO+l+SBQyZAT6Ad+/dEjtEYOONwJoZHqYyCdRr3xn+k8cr7G0dw
	h0VnhTGkLvbhf8+38YfGu8vb8e0GhjJAFm6yXBhtdlc5HbsbiiWMFsGaR2xpCY0I2aqHSGrB4c4
	tF+7sJOm+DrSdjQPr0i58Vy89PXMhlK3Ob
X-Received: by 2002:a05:6808:1b8b:b0:4f4:3790:65fd with SMTP id
 5614622812f47-58541f98efemr111690b6e.29.1797632705744; Fri, 18 Dec 2026
 14:25:05 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218201612.93817-1-mmyangfl@gmail.com> <DNO7FWK7BPRS.2HJY8MELSCQNQ@9elements.com>
In-Reply-To: <DNO7FWK7BPRS.2HJY8MELSCQNQ@9elements.com>
From: David Yang <mmyangfl@gmail.com>
Date: Sat, 19 Dec 2026 06:24:28 +0800
X-Gm-Features: Aa3M54oYJ-fbeB_fFRrKIeAScdAWsHFs2bKbPuhx-ZbNGd-my1R3uq3I72JUshs
Message-ID: <CAAXyoMMy=C6ho=XVuXx627mFQ1zHsWMw0Ybj=u0kNfXUgjO7eA@mail.gmail.com>
Subject: Re: [PATCH net] net: hix5hd2_gmac: linearize TX SKB if the fragments
 exceed the max
To: Michal Gorlas <michal.gorlas@9elements.com>
Cc: netdev@vger.kernel.org, Jian Shen <shenjian15@huawei.com>, 
	Jijie Shao <shaojijie@huawei.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jason Xing <kerneljasonxing@gmail.com>, Nikolay Aleksandrov <razor@blackwall.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 6:17=E2=80=AFAM Michal Gorlas
<michal.gorlas@9elements.com> wrote:
>
> > +#if (MAX_SKB_FRAGS > SG_MAX_SKB_FRAGS)
>
> This could be also plain if w.o. preprocessor, MAX_SKB_FRAGS is always
> defined, SG_MAX_SKB_FRAGS is defined in this file. So something like:
>
> if (MAX_SKB_FRAGS > SG_MAX_SKB_FRAGS && skb_shinfo(skb)->nr_frags >
>                                         SG_MAX_SKB_FRAGS)
>         if (skb_linearize(skb))
>                 goto drop;

There are 3 precedents (bnx2x_cmn.c bnxt.c qede_fp.c) that use
preprocessor, compared to only one occurrence of plain type.
