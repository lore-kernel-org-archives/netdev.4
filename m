Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796036894;
	b=HWb4+sY/0eqWkJ+7daMMCdiOMv01KJVHCyneWx9lXwiLwGy1PJ2+kgA4c36cPobwLADK
	 yqZCG0wBjqr7DvExMOn2cxtsDkxfHeGwqdzG5PeJEcoOwyLYN33bSdTqfCh51ZgIRN7W6
	 M9hEbHLt7OpScZEbbl5+dzwHVN1wyYJSE1zIiU47T7QWv0YYW7HMIjpv3f5xPWAHoVkEa
	 j+gGs5DjaoF1uBEr1obteKtBw84yuTNdFGpmoqX9w1IzW/1lUWplovs6Gf+iDZq2QBku6
	 Z3UV4ETaNdqMloHuzeBSAgmoqLAATx242lPxZFW5tKeG6fpeW9rP93bxOkUAjKupz5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6AFLj5aSkTlAYI2ZcHGvHm/wW/ds0qVnAyuKvTzC2vs=;
	b=ZsBy+WBLxipuWuFn6KRenXptGSf/N2ibkLfnUrtVs/s3sKP218VHfGnhWCHKjey0ZV/n
	 AU6WFX/nHTsgbGooPMSvWW/HyOWEE/uZnQNcZjiksOHCUJntlssl+AQjhBmzPSK520Stb
	 H2FCN8VOaZ9dh8pN7TGUsXob3Kjqu18U40WPO+zVgDEsSMmH2U0MXJct27cGWJuszLyS8
	 S3PA/ODSQ7Tmcl3N6EjmL2drEJIKr2NAZTUIREU0WxgqMBjDiRaPocjPdr8hb65+T9Fu3
	 6dO8H5ZkmHWarBw1di8xl+0zkGCHYdbLawSjQnxigecK6q+xf7IF63xO7NOmr96Hhtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bra+Fp1c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77719606A320
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77719606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bra+Fp1c
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso19156099a12.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:08:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796036893; cv=none;
        d=google.com; s=arc-20260327;
        b=WDuMJkogCUk/2crQNIs60g2OZvLexHUduGgAd7O2teLinS3nNZV2M5so2bx4m/BK8f
         4ph/TZvPaq1mSFIBFLOg2lIWN/d7C4h2Hr0ncKUbNWUrMP1Oc3ZgUrF7OFcg4c5DP7h3
         mGxmmdKjmvIeuTD3BIBTAuGAsRBRHnLSU4KMjgg0l/qkAOT6+N9+DpkbRKELnfzAkQ+g
         3mZc4kMaWCiQPrdjzJe6l2nbvTIaYREQyhSdYcU/GN4y/vqLaSATOPkSj4XwnAY9TGZp
         X+rV2vKajNbw5TFtPjjbniA24d+DffDO0bMW7+evJPfD3lqshgyPEIWfdWuSCOOk/6cl
         Bhjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6AFLj5aSkTlAYI2ZcHGvHm/wW/ds0qVnAyuKvTzC2vs=;
        fh=cpzgbGXXP+RfmfuOzLbQnmL40SiRSpb3reqq1J+J0oE=;
        b=EoUtuYbbTF+LLxrYXvpNF4cMo70/VNt64CUFaRE7JZB1Bboyr/A+EFzPCnkBaoygEP
         ZnuC29IsEfLHLClINcjZjetqdmYHSOGf3AzLQD5zAK9qjPkLXPzKaFBCMNnK/ObEPsNM
         S8jG3CnIYE2+FK8S1F0x6BgudN7006gb2Z3y6M5JBOHkaszmypKjm45eF53B7LwqTd5D
         y1QE8ChHTWXwJy1fqc64mmuwrmsV4uTTHTjg5NR9MKaG882ZV+gJv2hFD7h1V9GxJwtQ
         36tM1U9EWkJK0aip1r/J7GhibVFkm2wNB5Av3PcpqzgwiSlN5GckRi4P3oxvIFXsXXhE
         zjIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036893; x=1796641693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6AFLj5aSkTlAYI2ZcHGvHm/wW/ds0qVnAyuKvTzC2vs=;
        b=Bra+Fp1cL5fwAK4xpzx/U3C4cnJKez8kS0RJw0ZLy/TY22YWp8grZ9hafJOVLJBE1F
         Vv+4NF3YWAPO51BhzKPANoK/YbOQszghSm8n0HU828ze2jIExWyzp2WinGdxx1Loh3pb
         ukiPsJSBPmMJl/lFudJ9wWt0hH0j/dko6suq4aB4fDbK0kERNro/Z7AySRCoki9DJp/K
         weNDoNwZV645P+IS3vwvqG/Er9cFpMj6Rrvs2wXfL32/YANJlX+zV4NNxC3MHNQpVVvL
         ZlhrHGYkq6AW3/hMVo2hsiFL33kzE9wn5GMTv2tF1c2LdYMndy9t40TVryub1el5Rwsw
         cJRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036893; x=1796641693;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6AFLj5aSkTlAYI2ZcHGvHm/wW/ds0qVnAyuKvTzC2vs=;
        b=knwn8TmzOLHzSMGFK5dN16zkKsREz60TH6C1A7qqkjx0Ib0OC2aq+6cfdt94j9XKBV
         8YFOJJk+qBESYlMQVCsL3Q/hUfovvPAUc7mIXpUvNIqzgZSXLPQv0mYI3//vBO2cQ+V7
         62LOfMmSPghij7ipQICRRVeH4AlYE7DeNI9t0Z8g6DQ/aYSQdjiXOxeDtCOBvlYI+lHf
         FtEcSldZAcylVD1m827GtfU1D4IixAXCTjmuDJtFzk1SajcQsCfZUWDIVuU60H0RgvL1
         V+2bn7icjM6NNauPw0MN/5rswxLL0QQHi1NDRYHWxO+tQz+zNfXnMThdxwQpJSkz0ncg
         yZ3w==
X-Forwarded-Encrypted: i=1; AL+hErFq3aNeGCQLw2ydpHG2lXc9du8nBaormckcD2dwxSBxSagjbNpLcSBAlsnZHLzpdNhHIWewb4k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+07YfRlWmcb8dmUUo8ZiHpjH6TLhnkzo0YDhR0ACRjfLQOAZ70
	/srp5T2AtT5UbgBF4xEBVLQ3AVyudhNo2ighGoVGFjSLgVQ0WrhEuffe9Wfqi9+1fBjJFGpMnOv
	/BjDx6y9P1dBTwd63JsbbooYgm7j4Ls4=
X-Gm-Gg: AZFdTZcdjjOuR1uDAw8BzGb5Zev5HO4tB28LouC0mgMhvjxsNI3qWJ6TtX3Ow8BSS+t
	Yr48z1E6V/eQRTssZ3oi0Iy32iEH40Fc16iBr9jPfh0DktcVuXwPAWhYBVEukNRsy0lz9wD0gSY
	oEbDb0M3pRrzE23ryEWqm/VKmorvNOw4Bm9b8+qeIJQWCbjeEB45B7lDA2OkMCGRsOB1M3PGUgv
	zJRSq1Y2k6X9KfgeAShVdZYKxc5r561aBKu1Pw14wIFA+ImvBKILdO0twx/hMcH941DXVLgZ3Xu
	FWMMcqXNnezsZGXT0D1ydKm8l7cW6R/lJznd4OyElg7FbWfgaTQJt7b6pCuZOsbYZtKKnSERYPI
	gm820+WIFfvLz1Ts+Y6uSUZbuCRf9+ksGDf4Efk6nXF4x9Hdk///KfptwYTL4/HD5oKFNZFFUZE
	gXcbwoUaGd2ayX0l0=
X-Received: by 2002:a05:6402:c4cf:10b0:6bb:3e87:10ab with SMTP id
 4fb4d7f45d1cf-6bb3e8714e9mr8311219a12.4.1796036892520; Mon, 30 Nov 2026
 03:08:12 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130082634.2750846-1-rw@kernel.org> <20261130082634.2750846-11-rw@kernel.org>
In-Reply-To: <20261130082634.2750846-11-rw@kernel.org>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 12:08:00 +0100
X-Gm-Features: Aa3M54rZto2gnoqRGysrmWI8XauZtSGfQlI8C92AqnOwB7EmAzCtN_2SbvxOpZU
Message-ID: <CAOQ4uxjOuypACMNOtaq0BxHxdDexq3ANrG1teSP9qZHTTCZdBw@mail.gmail.com>
Subject: Re: [PATCH 10/10] MAINTAINERS: Add entry for MUSE
To: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>
Cc: linux-mtd@lists.infradead.org, fuse-devel@lists.linux.dev, 
	netdev@vger.kernel.org, horms@kernel.org, pabeni@redhat.com, kuba@kernel.org, 
	edumazet@google.com, davem@davemloft.net, miklos@szeredi.hu, vigneshr@ti.com, 
	miquel.raynal@bootlin.com, david.oberhollenzer@sigma-star.at, 
	upstream+linux@sigma-star.at, Richard Weinberger <richard@nod.at>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 9:27=E2=80=AFAM Richard Weinberger (sigma star gmbh=
)
<rw@kernel.org> wrote:
>
> From: Richard Weinberger <richard@nod.at>
>
> MUSE is an MTD driver which sits on top of the FUSE transport. Make
> sure that both linux-mtd@ and linux-fsdevel@ are CC'ed on patches such
> that MTD and FUSE related aspects of changes can be reviewed.
>
> Signed-off-by: Richard Weinberger <richard@nod.at>
> ---
>  MAINTAINERS | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 6626e026deea..1bb8c7e90f99 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -19186,6 +19186,13 @@ L:     linux-usb@vger.kernel.org
>  S:     Maintained
>  F:     drivers/usb/musb/
>
> +MUSE: MTD IN USERSPACE DRIVER
> +M:     Richard Weinberger <richard@nod.at>
> +L:     linux-mtd@lists.infradead.org
> +L:     linux-fsdevel@vger.kernel.org
> +S:     Maintained
> +F:     drivers/mtd/muse.c
> +

Please consider following the sub-sub-system entry pattern

FUSE FILESYSTEM [MUSE]

Thanks,
Amir.
