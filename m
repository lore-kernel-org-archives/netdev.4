Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796666203;
	b=dmu1EYfd3yFOk6CXExL1TtQONVCJPvsEMDHMpJwBOQLKVOH0L5UCmTRrIrYeY4IKot+M
	 xVUGy7+VHiMJ9YHXgJbTJvIuexmAJ7ssKXhzu8w6vpTYJJT9PcW9i2z57P2cjBmVsjFyZ
	 As4UgaUrLvZLmIqKk/ShItO3camIF91CDTukti0XHKQk4g9znH2cE8rMXdOkG3lRAgs0B
	 gT8jCn3vjGLEsvbK/Y7L8FhJ9kWnnDdUVCiMS2C0OQqyDOD0D+nQ/TBYGjNkqr3koKe/m
	 +A5nHPy1y0cUU6nbsybi1/cz9E+eba/ahisiiYnjKBK+olrpG8zsnb2FzXAGRAM5gtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=GCCadG3xzE0b/5ql7EbE2jz0K19ZGvrZmlMOrrse+ro=;
	b=K/VqWPL51xbsim7DsavwVnclXv8ZJIc+hNedXDKpBjHsbm6aLtj+9QtiEgDdR2KjrWwU
	 g8VmQXJhDuURgztkuq47eIoMoZ2eisynuSH0uTShj93bCU3lY7dV9apCny+E44VorstOZ
	 meUPbXnyxU1UP77iGKofbpvWKba8LPEa341obVKVr9NmpiMDX4BlCbaEQ1j/poFJ8eI2x
	 mJeBSZNykmy+3zwlbxMwvQ39ShrsDuUswDGSUT3uLD04UQghZteFGSG1V9YkYEEB4cT30
	 mQHFi4Ka1kVXQ+jZfkhtzI/ywj2z26P0yzRTs/5tIW1Zr5ZTOB5BoIteB+hzvYSpbig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KsyjrAeN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB9F7606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 17:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB9F7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KsyjrAeN
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7d2d18f1bf5so2109487137.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 09:56:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796666202; cv=none;
        d=google.com; s=arc-20260327;
        b=YjPSM2H/dcxVvUJGap3GKrc5yelVfOLkOxJfsyNIGQGq+Od5uru5xjMewfDI/68lkJ
         C9v6mqh+AJRjjJjmjW1iuwpK449x7v7C9gJ0wGXgiTtNw3fIVvmuPDSNK/Lyj+q/aKsY
         qcHH63oD1uk+u7pVih8hei5Y89J73e2A1oSNuYtMKrpaMsyrJRvGYCKooXpUBUrZbrk9
         VInygIOf4OBpTUxhhtNg/J8Cop6tN4aUbg4NfrdC9pnM/LMly/ZC001aehkDFayJ3YGP
         bF5gX7slpTEgwDWzXuNgR6dkNDxYVGRrSVHdXVaECZLKfGpwCOojjjWFNJ6RGCc023gb
         Va+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GCCadG3xzE0b/5ql7EbE2jz0K19ZGvrZmlMOrrse+ro=;
        fh=Ib0htetFnw/n4vwfQVAi5ToZghUNkkWAwlTR/3mCACk=;
        b=DpTHJRS282ypeBBfY+dehFlVH9s9u/dJT/zpZMwEtwx8n8bZ7uTafnno2M2T5O/cbD
         PWlSenNXcJNiFMANvZ4KfVwanI4KShcUwqA3aPiiXc66NAg6OJ18FHfYH+ItReJe41J2
         lSGAk4NlIc1noBzAA6+OsYBENa+BhXXEhgsfOzlAsDD4T7Aja7VQYhEx3CWkHLoAOSLH
         mzBMY/s4YK2CdnF5gr9yuBJxEIF5zWeaC+MbrmY/6Hov+ZtancyLIf6yh1pj85DyGyRF
         TP8Kyzq3bsXqrtWLtatpkxsthSx9foFUP1sYzp5wwrvKqdGWfysWUbt+FR+Gsect6ZOB
         jVmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796666202; x=1797271002; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GCCadG3xzE0b/5ql7EbE2jz0K19ZGvrZmlMOrrse+ro=;
        b=KsyjrAeNDmBdWP6dW+oTFVD01yV88QPnCZrUecRlpfqSqoAoDkwULKB4IJgya8c+0F
         yd+s72CzD50Lkm7TzgKESJpJFKwvmq/Ahjs9NM3iD++N9Wugb4bbcRn+0eAKzKx0zjz2
         ot7aCKmclPW3RkMW16hwqN8q509c7Td6ULOQsyhCktwQVUgK7JHctDV96aoDwYEjmj+6
         cDI/voYyDJLB4qPfj6wF8hi1IG5q43wQrL04QzfjYbCiXoiGn5GJDNp++c+TF43mmEqv
         tJz6VM7cXwFRWngOTxg1nn7s1IkumqgAuhEinLArt/FSqzIaTBEWGC4+w8jtVMXsbNVb
         YF+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666202; x=1797271002;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GCCadG3xzE0b/5ql7EbE2jz0K19ZGvrZmlMOrrse+ro=;
        b=pngP6OpZSavt4awBjVOhKwjrjubdiplvNOCfo6zYYyUsTAFpsI0o5CebyQxdXCXiZM
         G2sFlvinTJwgWOLyOz/MPycFdRJ0T+QsLdPoahE4P21g2jVpi92hm26nRKxWaJiVI8p8
         /kPPSbvrJCWCOGS3cYmNC7VEYzX6joOLjik8Fz2tdiDHW82i+F2Y/vZI4BkaEL1xeMWp
         DUYkSezRBZofQOltjWbVp8vDfiuRQy1pYIBQJAxVFNpMc5/e0GMbZarAegJ8wIlhatWk
         PRBPz7vI649kadPYcxv2RQmoL5Y3R07geaoniEzfVzN8U+8vFHC633BxbXmp+hie8E4e
         la/w==
X-Gm-Message-State: AB4q+uE7woRq6DGKsYUbvpKEJitlD6atDvkLTfVvyCA3iUQGcV7wRIEt
	gY0ab6geG05Jxk1z2vJfuTcE5BaybDNyAcDUOEqq+M53z3IKyAF7hqiGcjw4AYgBqlMCXMYQG0e
	6sg9WRtzTvntqFAuNKC2Fmb6SEC1eBDg=
X-Gm-Gg: AZFdTZeI+tJZTu6WNqvyXyB/uYuAVci4lWgHFKgE1E529PZLQPCHH2DmtDJJ5Zhgvmu
	4wAFQbL34G8MB4qJzHHn2q3rNCgsMwzGIhWtOyXOFVfdeNmCjU5eiLoPa0A8b+LbTvDL4qTkQFx
	TEMmvPtNEfLtfGSk9um6cjUJewn9hjN0dOjROwHN4d7m9JdpXCYMsuC+vcCLvCS2nqRMtbLSKXb
	wT7r1AKgNu6yHD892SGx69eDTmk5FCt9einLeVBVDg2lBb1bzDayy7G0pWy24F09kPcKdQaAsxD
	tsoO+Jf1TdL4e1ZZzt8CERF+Y1yzjktktay+3YL1aVUz6113ljltxvp2yf0046nvlHoIU26Uz9k
	MWg6Bqmy5YluCAuOEYi6evklizivVVut2EZF1Y5NtnuzQf2jCbVj91pDQ28TyWXYuLhQG3KMPTH
	HTwbdoEzBdLVF2iEtfwQ1/d7DGbXRNAhL0U4xpIRJnb8ykVnVAuSKkmstO0xK6QezVFE5BtvWvM
	pcnIvL5tOAa3nydPCJadzP0MCBgvoY=
X-Received: by 2002:a05:6102:6b0a:b0:7db:1890:ba70 with SMTP id
 ada2fe7eead31-7db1890c0c6mr4337750137.9.1796666201788; Mon, 07 Dec 2026
 09:56:41 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-submit-acx00-ephy-tx-trim-v1-v2-1-d2c799a52f2b@gmail.com>
 <CAFhCxo258TdNj_AfUWg2MivaHMw480FnkD7tHGCiUFGFWm+xaA@mail.gmail.com>
In-Reply-To: <CAFhCxo258TdNj_AfUWg2MivaHMw480FnkD7tHGCiUFGFWm+xaA@mail.gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 7 Dec 2026 10:56:29 -0700
X-Gm-Features: Aa3M54rCesr4rHWaU9f8aqQCgV0Tw3T-qDgoJ_kxBNPTq6jUaVGqv5x7HhPRk0k
Message-ID: <CADvTj4rrRTpAN1-G=RcgTp+VbMKAg4A=ZVvpv7vHY5iJgJLU9g@mail.gmail.com>
Subject: Re: [PATCH net v2] net: phy: xpowers: prevent TX trim wraparound on
 AC200 and AC300
To: =?UTF-8?B?0JLRltC60YLQvtGA?= <vaksick@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 3:34=E2=80=AFAM =D0=92=D1=96=D0=BA=D1=82=D0=BE=D1=80=
 <vaksick@gmail.com> wrote:
>
> Hi James,
>
> Tested v2 on two Orange Pi Zero 2W boards (H618 + AC300) on top of
> net-next 76c4fde24 (7.4.0-rc5), link partner ASIX AX88179 at
> 100 Mbit/s, 3000 pings of 1400 bytes every 10 ms.
>
> Mainline has no H616 PWM driver or EMAC1 DT yet, so for the test I
> added, in a separate local commit, the vendor pwm-sunxi-enhance driver
> (PWM5 in bypass mode providing the 24 MHz AC300 clock), a board DT with
> EMAC1 (RMII), the AC300 package node and the SID cell. Your patch is
> applied unchanged.

FYI I have a series adding mainline H616 PWM support here if you'd
like to test that out as well:
https://lore.kernel.org/all/20261104-h616-pwm-v8-v12-0-8ed39b0dba69@gmail.c=
om/T/

>
> Board with SID 0x2c =3D 0x0505 (code 5):
>   - your patch programs 0x06 =3D 0x5800 (+5); link up, 0 % loss,
>     0 link flaps, 0 RX errors
>   - writing the old value 0x8800 (-8) at runtime: 10 link flaps in
>     20 s; back to 0x5800: 0 flaps in 20 s
>
> Board with SID 0x2c =3D 0x0503 (code 3):
>   - 0x06 =3D 0x3800 (+3); link up, 0 % loss, 0 flaps, 0 RX errors
>
> No "TX trim" warning on either board.
>
> Tested-by: Viktor Lazarev <vaksick@gmail.com>
>
> Thanks,
> Viktor Lazarev <vaksick@gmail.com>
