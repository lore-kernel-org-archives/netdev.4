Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797121038;
	b=zXLkUW6Q/59daReggS8CWy/R1MJDvMFTApKZhnd55ToZgjqD1BNd4jy2ltEzNZz2KWbP
	 taDrwVTQ/fxSR8eHKVaZ0R2SunzKouMJcSwTWx1/yxhi5B4s1paBKLy6+BRtgyCicMWYg
	 k3IOnILv+SG27F6y+BAetwuOa/OjIIS9ncFmvexoIF8sHXj4GuYrTWlMKfkiYb/885Dfm
	 bYzP3oi/28iD/SWguxOl65ybsIGX+MMf7OwrpnUsHZgB4H790Ff7e8tORbOpUTWEHK2Fb
	 ui2CA09kxgdRoXly8lwAop8G6ef3Rw2qHeB1ORDQZA8kKZVvv6IkTK3wEahq6Wrxp0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:From:In-Reply-To:References:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=q+zc2cScQnh712rYj017auM3Gziol9BVQD1rBvclfZI=;
	b=wt1C+nBTeZ6uIsaMh7QYMeDSqbUs9/UJpQVyo8zffnrOPum67R4MT7nT5N6KJPkrpeZH
	 md4JzqGcQRjpcITfwMCdjm4azAZOkbaCjFcdGPcfAIlYJK3nQkKAE1z5uo8l7shI4fsnQ
	 CPUrAi+B0tqDTv8/VQzzDUUYsQt37WVMswIJriMB4rvpEa4TSeheIWsxRzSYPnN2n2O2O
	 UqLbg7UOWN8oVv4dSu/cnEjPS/IWL2AmFcT+tBUGJnbQ6WqxF+sqANkuENgA2gDP9ulAq
	 7cw0NmheAGld9EY32GdiGfRHXqdZmQo+aSmQzU45mqGOcvV8GL0i17U/FPPg6jssDXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KB5Ngyq5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E44606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 00:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30E44606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KB5Ngyq5
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b6fc6923f7so21602507b3.3
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 16:17:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797121037; cv=none;
        d=google.com; s=arc-20260327;
        b=rZ8FVy8RI2yqTGUg4etmnmH+MoY5wmiyhdwUKhvEhV/DwLYoFJLs9f67NYdCsVWH7m
         NZ7ncLX/KtzkxgPOdwSVS1fxDSpT8IhxOqqrKTCm/ajIKlFQEXICQ6CAoVpI1PFJPJoM
         bEt9yMnXl/1njytHvLKRpB6a/7q3qr2GpD+uM+zmvrri4tQwj5vf2ZyKicJ9B29D4ZLF
         C//4C7RDQNpkv//6uVWZ/V9XbAOwgOSsf2y71WfoE0ZRsKP3QCTxDPsQ8+OTw+iqB7u+
         aFFhR1j8x2Kc7q5Lzd3jktlK2du3xFUARaUHW8/l5luuOk/vEwoHce9qULYe768WRiDl
         mxNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=q+zc2cScQnh712rYj017auM3Gziol9BVQD1rBvclfZI=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=HbTW6bN3LdUxiqXN/z14o+I8bO+oreknapeYyWiIjrYRqzxt2LVx9Q1OrFhb8XgvBF
         fyQjSXb/IpgQy5Ngk9A329mP4GLYkU7C/gSXAl70TjB9Hg+ws9NwotMXqBf8+eGWw3uf
         VcwqCAVZSV7AhN6DxYNb/6ccs3dQU3YaXU58RDCOw1InH4R0Pu0sO3WHDolvLJUHS2gY
         QMi36csZEYKJnlOnxja4ha/KcLH1DI7lpzleJfGtV8zYR0Yj0+aoOLSKNqr6UO5qvnI5
         2AJEAD/1jFeEr3Xcqj4ydJvdxSXWNqgcZbkUatb71BLY7cmWGqaYlBYoY3H7kBo1T0lO
         /xqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797121037; x=1797725837; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q+zc2cScQnh712rYj017auM3Gziol9BVQD1rBvclfZI=;
        b=KB5Ngyq5nkXBIJuT2ZFIDcToT/2GQRDqbuSzNibyITqH3Qt3HZ6HHdXJpUQXizIUMX
         XUn8KER9ag9Ych5S64SJ7Qiq71KngH9WCMBBsjJaU+g5ucoq5bPTCcx4kC6aNp3pEPHX
         6o32fERT9J0FT8FS4tJPret0vfzxjTpCOQB1mslXFLGjk54zEGDCqIZivIf+GH1yhXUn
         w02jP4KV0fQ8WnWS6PoXfwKRWDt2R+Y9IbMXM3zQTT1n6A/Qs8jTVKJ3UOW5/YyW7iZC
         dAdCg2ZhyMbNeypHSGsnwIV/TYHmn7zjmB6pNUlkTT9D5ybTkMN42O4Sw5To1QSBV+tG
         94pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797121037; x=1797725837;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q+zc2cScQnh712rYj017auM3Gziol9BVQD1rBvclfZI=;
        b=H9uLLHJnfcw3gbpbpAJS8DV4iW03OeLqOGlioTCqqsC0fDhrEtgj+kH/CT+U2zpyY1
         2AiBf1C2OVuT+80gZqgwTEwFq62EE3joHZK5lkd5h3lMIkD1cEaFufr7LEbVw4zZRbo4
         6VOBmK5riEkc7qS1SBws0zD5MZ7WBrmwourkSPrlVXxOrYJHOSYirVNalUHspR+7+WCL
         X1lp6qMqfzlOKE/VPAbf049rTwKCS2NK2LxKNC9uCbMlYP11xIuGVMNKHeS78BjXelGo
         aAWwDE6xSWQ4ckXM0xVTB4FrG7UHv2fqJYmMZT6MXocSHg+ZT4lDdjj2LbgM3nLY/aIl
         s7vQ==
X-Gm-Message-State: AB4q+uG2LqnwL5VLs3oi1AX6Aw3NGJzfdKWNT+1bjXrPVLNSKgXoaPXR
	au7UI5KEzfbctfy1FUDY1DFK5JC6fBtOj1kiwnysaNGC81Mwp4whqkWAwDnaMoK6WjHaeZ35sQg
	OG5cvU6OIhddCQ+yB99JRVg6AQUJMglc=
X-Gm-Gg: AZFdTZeGUNkXHHJRhsHKwGwHEGub9JoSchgQdXtcoXrqgzpnIovfA5Zu1Mny4SUujgw
	JKg7XMMCl2Vy+FDhp41Y+tB6biY8JEcKvoCDGgG3xov1uKyXVGR0r/8foFh+9/NZXpKMvbtOOOJ
	7g/jPusw/PzNx30mc63BM321LqpJUe49Dwfh4164FV2EHaY/p7jagv+Pt3h/o2NRQTH11z2wWC6
	OrlyH3xyTHaOVEm4wm2yPv+1AOszWOjDUc/LCHs/z0sFDI7wyZwpydOqn0KtcIEYsPKojPkvs0M
	TDSnmAUiveLCYHW7dz+s96jNBkaNnqJ3/T1vHiKMffAhwTsc228C/mqpbu9RUBMiDxnZSzPYeBY
	JrvA7xVCNpCBw+HBBHD/sI8IvKQqGi7piOeUviaxYHTg87XXNDLahePILKeX2Q0Gf7s5+bVK0Z2
	cA3FO4Jq0mfhqYR8T6POWPJ2IyFvXgpLev0Xbh1xcf1FXMF68gKdusf4wWF7MZOtHRz0oCNKTfE
	beQABjprwKMnKyYy2GxfQbMHHs8T+7zo+rWpUOK1Pjdta65RCAtqS/2usqEzAM=
X-Received: by 2002:a05:690c:7001:b0:8b7:1e3d:ae7e with SMTP id
 00721157ae682-8b77277c948mr11121877b3.67.1797121037301; Sat, 12 Dec 2026
 16:17:17 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 16:17:16 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 19:16:33 -0500
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Sat, 12 Dec 2026 19:16:32 -0500
From: dormancygrace@gmail.com
In-Reply-To: <sashiko-outbox-266086@kernel.org>
References: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
 <20261211-mt7620-ethernet-rfc-20261208-v4-2-9c7c415f278f@gmail.com> <sashiko-outbox-266086@kernel.org>
Date: Sat, 12 Dec 2026 16:17:16 -0800
X-Gm-Features: Aa3M54rQ7JzNTme3gV1jmxW7INwfoYVajfP1rtV7D_lKf3YYraHNoh0EzI9bS4A
Message-ID: <CAKb52UT72svuAKvpVZYeGXcpm6o+3DxA+xsirOAcGBy47jauWg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 2/5] net: ethernet: mtk_eth_soc: let
 unregister_netdev() stop MACs on removal
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Can sequential unregister_netdev() calls in mtk_unreg_dev() deadlock removal
> on multi-MAC SoCs when more than one MAC is up?

The ordering is wrong. The first ndo_uninit can mask the shared
interrupts while a second MAC still holds the DMA reference. In v5
I queue all registered MACs under RTNL and unregister them together,
including on partial probe failure. The last close can then release
the rings before any ndo_uninit runs.

> Does calling mtk_wed_exit() after mtk_free_dev(eth) introduce a use-after-free
> regression on eth->netdev[]?

Yes. I moved WED teardown ahead of freeing the MACs. An attach can
also drop its RCU read lock before looking up the hardware, so I
serialize the lookup and removal with hw_lock in a separate patch.
WED is published only after the MACs have registered. This addresses
the lookup race. The lifetime of already attached WLAN clients is
a separate issue.

I tested unbind and rebind with the conduit up and down on MT7620A.
It has one MAC and no WED, so I could not reproduce the multi-MAC
hang or the WED race on hardware.

Thanks,
Gleb
