Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.214.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797622632;
	b=RKjFa5CIkvFgUBDwf0/iZnnGMTQIaRE93Y2D9hrpusJD+pHHqy8ZnjEtufoal31xyCDj
	 As0qKXeXhGJqAYpGkADhe8M/XesnC1iMYG5rcA9tG/jGh380bYePnz8oa5Z2oOCEVRco4
	 l37nfHL0cdmsicBppX7115fYnNQRIE/+aPETGAJFQJLb+kToIWDNYllluATL/DX3tagcj
	 j+gqQm3yGgYssDWpxdLoR4FP1+FbnuCp1jKzIPB1jyGnrVsh5bTlqtMdHn1VLiM1EmJGi
	 vMPx1nMrLmuZx0bO0AqviCSKT6jgBTE0LpL4kFXjPfdKWCFmHH7nMrtAFCbz/edmltA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cTKu1KdDhGnbYebbXVc7TeJuv2SoU2tvcWkJajUMKFY=;
	b=gD3HVrNguztc9WMGM6qJbac6PH1IdYELwIaaLubuFuvQMT3R6QsvjjbdxLThK1PNyey7
	 EBD85zpWTreijpGmoqIQ/dkl4FAa5vA8FpFm5ksd5pvmiArpzHF5N2FBMGdBdhMwxdvLK
	 8drky9Urr9ewgKDEWpCn5KlqvqRzaRyLFPrUOR4YpRh2AJeJa1dB1pYpQ4AH6tvPFC5/4
	 HgEp4kZ+VKJ/srAtg83toVHuhIOCs5qqpP4yiM6ZOlb4gHke+hcw6JeGr0Wv2EzSIx7dK
	 ZFmtjRfKhFJtwvKmZ0VmaDO+JnfYlympN/e/kjjsE63J+d+cMrwVfqtMGj7EOOZRuoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=Vb1HqdzB;
	arc=fail smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46107606A332
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 19:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46107606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=Vb1HqdzB
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f5298ef30cso20641505ad.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:37:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797622632; cv=none;
        d=google.com; s=arc-20260327;
        b=kCxt33kyAibihRUvKOrF/vr56hvK/nLeiBP9V1ojc6zDh900ZjAkOssh/RrMsclj6Z
         nrQ68fxnHIPCy2NNAJlHJ4BIMYCjSIJ7Xvd9yUy6wAWfb4Z42BGDwNdzfOHMHwPtJcIZ
         8awY1XKe7FAUitDbFhBKtQiTKuHTno5ziUcsoOzY30ulRxlQPONygBBX5zD1WTUVLLY5
         DPFmECU0beGq9ZyhF+RQEsN6Qib7UT1CBeWL45GpW12VkQhjvn/J9yXCgTZlVgRC5/Ab
         vkwekQHSvf5n0gZ1oNWVGvCwl1gYmSTJEaxnD9e2okmWvrd5wJTfILmds8+Tqn77v9Zx
         t6kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cTKu1KdDhGnbYebbXVc7TeJuv2SoU2tvcWkJajUMKFY=;
        fh=OUJiWaRU9zuiz9s2W9LPpCaXjxq3sUcqeWQWfQq+qHI=;
        b=rDfvLmzwuOnGUzS38ZkIw6ZYLvgZr/lBmVbC9RLv0Y8pCKXvZ9e1Htgorz14MeIUDb
         yMXh2PZsHAqqj1kd7SvU3cenfDCSDHPdhg2BRfTvHhk87QEMfEmje7bHKJZZeRp1WRDe
         +fTO4TKWYKABSL36sQvNd1Q5JE7Eg6tZ4F19yRsOMZVzNLjQSOCerGcP+oR2wB2Zqz/X
         ka5vexGrC8CZ7Akbfu27a3dBBp4BEPLdaxOzRRDxxesW+fM4DIPC2/TOBumgIJuyMWVA
         BV3tV5RdwEbI2pTcZsSLr9O93gLZ1Ny4PWUW83Grf9vu6c1h69X6RyvQDV/dn+HYpxI6
         QUkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797622632; x=1798227432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cTKu1KdDhGnbYebbXVc7TeJuv2SoU2tvcWkJajUMKFY=;
        b=Vb1HqdzBj/vDc1hL5G/sBy0Mw1mF/T5Chbcy6PKizBh7DaikavFzJxyvbNbyxMeoRI
         txhxWYDViIU8lAJpjf5jS9ValZoGv8GfOaCeO4A+H2kfxP+fZIfHbadstbf0N3UaEQhZ
         Q6wPIEiHbzYD2iWStLGab8KquqgEx8o3DiLQ37tNEu/crGv+H4UP40MW9TAd7Lm9vGDm
         vS8QKKR5alkeKThgKcAbjpVool/1grecB4Vnu5S/EtHbOo/Tzjf7ql7YoVmMnFtauXNn
         TzsLTShgJIzcWkLz76gUkwT1KG4Z8EImUWmTXDSMoZ4RluchPsbTW4jpfiXQAbo65xx7
         l5Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622632; x=1798227432;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cTKu1KdDhGnbYebbXVc7TeJuv2SoU2tvcWkJajUMKFY=;
        b=AfU+kQMfQUWGV54iTBUlBD1w+ViKU+LzdOtIgQXkP/58ygjBHE008Pb54oTNvbk56x
         GAUovdv4Nxvwpn+m6E9xjDsQdkvHCII/634ylj+s2XBIGzxctNYKEp8ojfNS1R6m+cf2
         0EFZHuCNuExpuUKG75E1mpAVl1YimI83pcZV2KuIxxIYaA9sLZdH2wS5aB2fheJbEVIV
         NvH5fMj+pRdSXl9fXuGggKQ83oNcDezF6RIFLbTWLTXkv5BtkkvIv0e/Am7+v4N6W/jN
         OMglCFMTZchR5F/+ODldfTVK+arv4lml7RkZ9qTwCvVMJF6rE04to9vp2qjgOVw7DQMv
         OCZw==
X-Forwarded-Encrypted: i=1; AL+hErGup/6sUBjt2ltZAnHbPgGXMqaDUHtjBmwdQnbEyF09BwB+EGXSUZiMvzh52i1pXhdw95imaTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBZr5/MG/EmDu8wU1Im8PsievJ5Ym5/3/reCx23zeAi0bWFyre
	iEJvApLAKO+zS7aoIH5L8QCtMKy9MEvFFr3Ymm0/WpGEeYGtPcMSf1e1xeESIF6u5rAobQBS0ET
	3/CrtQtRsYhiIciw3ImQo7PYPggnM12ruVrQwSkd0
X-Gm-Gg: AZFdTZcdIHPoO1x7TtZyU8BmsJ6COfycERWItvOVpSyJNn3xDg1casq75QcmNat62g+
	d5gL21mBB4bn6Ao+U+4huzXLemcAvmwRsBgabtl0Rdj3T3OnN6keb21E2fQ2N6B7U8+s/WdfWLq
	XeXoFTCdhiB0GL1witdUBpCluEhlIw1aGfHULbwo2tDmvFpJjHAC+VLpIj5Ob09tDGxDxC3JgKl
	sHuNXCTo7jH4VAMxkAU/1OlUcxVR3ekb8M5M/NfDKa2b+PlANuLWWHj6qyEwhDa8mSr+pwnrDIi
	4SaorWI/HGJmO/9iagEtmntz5WNRdsBsiX/jWihQpdPRm2HmRpjqWkWLjPaYR9FwaVSRyZDaeDk
	133SBXNv7wpIw++TaJmHJXmStJfasTQvuufrRu4ItYStDvZt3OAaop1atUpp2jgFxCWrZhOmyY+
	UmKjjGN8K6aFxR
X-Received: by 2002:a17:903:3245:b0:2ef:cf8a:622f with SMTP id
 d9443c01a7336-2f548b6ea15mr61250205ad.17.1797622631697; Fri, 18 Dec 2026
 11:37:11 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218071613.496639-1-xmei5@asu.edu> <9652d2cd-43b9-418d-b443-092c9796fccd@lunn.ch>
In-Reply-To: <9652d2cd-43b9-418d-b443-092c9796fccd@lunn.ch>
From: Xiang Mei <xmei5@asu.edu>
Date: Fri, 18 Dec 2026 12:36:59 -0700
X-Gm-Features: Aa3M54p8LvGvwefeFlNf-ThNmuyBz8q06VMrXokvwySvXFn24K7qLK5EHClMuAw
Message-ID: <CAPpSM+SdY5BQTN+08PDN_6_YgpCo5KcnAeU9eVD477asa4tZNg@mail.gmail.com>
Subject: Re: [PATCH net] net: usb: lan78xx: reject RX frames shorter than an
 ethernet header
To: Andrew Lunn <andrew@lunn.ch>
Cc: Thangaraj Samynathan <Thangaraj.S@microchip.com>, UNGLinuxDriver@microchip.com, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, co+aeef9ea503bbb0ee@bugs.sh, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 5:44=E2=80=AFAM Andrew Lunn <andrew@lunn.ch> wrote:
>
> > Fixes: 55d7de9de6c3 ("Microchip's LAN7800 family USB 2/3 to 10/100/1000=
 Ethernet device driver")
>
> How did you decide on this commit?
>
>         Andrew

Thanks so much for your review.

Sorry for the wrong fixes tag.  I blamed the touched line, got
7f247f5a2c18, discarded it as only a partial check, and fell back to the
initial commit.

At 55d7de9de6c3 the frame is skb_clone'd into the URB buffer, so the
over-read hits device bytes so no uninitialised slab.  The leak needs the
fresh allocation from ec4c7e12396b.

v2 was sent at:

https://lore.kernel.org/netdev/20261218193514.1371508-1-xmei5@asu.edu/T/#u

with only the fix tag change.

Thanks again,
Xiang
