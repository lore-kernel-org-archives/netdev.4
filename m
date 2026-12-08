Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796752198;
	b=Rxnw6icHl2TC5cTYp7UeonsElj4BVbTxdvOph0fMtW4ynVSgL5s7/DRm+YSpSpZf1LtU
	 PCJHeP5u6Tmxcdcwvz4lQZzCbByvEiiB1/w3RKUaL/m61Xsx45nZIg3xnmb58/0lPlgBn
	 s+uYQGzuLwE355uEsTTc32ukDK03pl8OAx3IZXwllFafjsXZ9y8Usr5R7wMr29ux123Pt
	 uYKOdKnJwqnQES9lvBOfcdShfBXfBiMloPROedhso4NHZ9XDl/D7P2doEl6kNyo2HpyDk
	 E1KeJZBmceul2XBQMK8lGpR0H0QM2p6ojLK5ME75lkVdOuBIV3/RJ0oUfOfCH0UkFgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=sv5kKevj5Jn0ASasX4mpCA1GDy0JpnX+mbDw97UY5aE=;
	b=qH19AcQiUBRTjYdrXFgLZ/KL5sSAThXhG93eFvp5eUE1065poMTjSKy5knfPHwcgRqJ2
	 CRfmzluM1pMNd/kUl8d8tnkTlRJ80PVD/7itFbPpS3YlVdQ1WyCPaTx2YWnsdmouiX7Bw
	 r8g4xK6XXpG6jl9iAC+tzRhOvQw7r7q4tskWg3e6WaVxO/xtkCZHrtOzD/763JIhXx4Ts
	 Yu4KYfYXcXyNra498m7KnumIZbYAlauHlTUzM8GQF98gnnivnFvjD/rgB2I7G32kzs8T5
	 SzTXUOjhO3pU2cWj2tzBG6HGoo09WEraD8IlGE5bCa0winee3D1jRTIKAuc6rNnf6cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHFUjxXb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E62E606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 17:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E62E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHFUjxXb
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-862a5b64755so59340a34.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 09:49:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796752197; cv=none;
        d=google.com; s=arc-20260327;
        b=VlB/ny8dK17ljsNsqgmd8hjwBUkbPuzJhGLPhDEGfs2II8C3yzOd5LuEh7Dz/R/Rz/
         EhsPZTRqBUR92NDqlOo9N3kEN4k6CgiCM0NYKzCm5XN4nkK2hDa3ccCXUHD0d/xMnebr
         /N9PKuGht7N0hQ3GCc24UUAKLRlXZrmMTSd7v9JMWYu9kGD/7goiH2eQt3/WXrMf4rvi
         zwx4mLMQvETzg2QDW8YVAnwCbT+CnTR4PzULsIU2Zv6s4dkj61p3rB8ncx+feie4Fl21
         Uunogp2OmKjkHkFRiiTAQLPJZoG08ngy3LsOjVmTtvQQgifPypi7JDSr9vYzv0O7PwEM
         nJBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sv5kKevj5Jn0ASasX4mpCA1GDy0JpnX+mbDw97UY5aE=;
        fh=z2WsCuVnkEUa9u/XlIbs84i4LekVV3Sjli27VUIe33s=;
        b=jRTsZPjwkmpgU22Wo2oA3bXTHV45i1Zk4oU88eFtcs8hG8NGXuTXSxijRiRakG9H5+
         FJSZ8PxQyy3ub66GXnY2oYhLYiEKo8BUDBzv82crr4jhGnmDtdByoMhOylPgAMd+iK5r
         BGVB5KLx+6i37Jn24T97GEIUZKbh6JQVDTGnGm+pxxBHqhg+VW8zzYKej5tBVsZmvpk9
         acyahG88v8y5L6UDQ15uZgvoD4ksEch4L0+R1RuZPpr/sLsFc76CiTTMy+G2GDmXYzIF
         cjbkZLbYOCxSh2S3NacKlbYCxAB8s/z+pTr9ktbmbDqbAzlKlkjNLXOUOFMecvURqRMJ
         JgZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752197; x=1797356997; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sv5kKevj5Jn0ASasX4mpCA1GDy0JpnX+mbDw97UY5aE=;
        b=uHFUjxXbbMqQK2oG2dVFuUwr13zXtLZT7KNWCbH339dpXDpSknrqO3SxcsdtLhL54c
         RJsNkvJGl3k5pgkTJRg4D6BYFjCSYQWx51atOB4xPbkytiXJgFo7BCmp4nMJGBXSh3DK
         gUuFxXPJoFmtKSGJqh4MwbG9foihKGrbnpWsGDQNkWN7rMT4xpdgxa1D0JeARDpoJD+N
         zlkCdc/lJQjx6Zz0zpIYkyUnGePGcZ8hdxJbf6MiAT2KvQ6vQXUZlEt6H8u1ufwFXytR
         vqrQx8pqzGTgDiKcGe5EXsP4hmLEu06qpspLtImKLaa4GdFOuDmJupuPCCX/W19vkwch
         7EQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752197; x=1797356997;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sv5kKevj5Jn0ASasX4mpCA1GDy0JpnX+mbDw97UY5aE=;
        b=1e/m0nNA+AWYKCgbXlOGJ0/PQIEoCS4yHsS70ciquixiz3vePZ44Vg5EqryMjpJP6o
         Y+EdtbgxggMb38pSS9vjIt0Do2gaXGIvK7qH4SD5g2gtUzVrFJSHsSWZitetvkxU3flk
         QURKU8suweappbCgkmgZvX+EdbbO0oeiL2tbZn+Wr10QlK/KsLNre59b+/IoV59PUR99
         cmOFPgmYT/9xF4St6xl+063LdM8sqNxHW2Ou2lQqG8JD5ET9dlHabb20EDFIAKNT58dX
         CBrj5SDU4CVahDQ9I0iu8xKeNGAKPzdqTFvD4R+X/7fVa9XhsbVgnZlBq7ln5Jpa//zk
         VWaw==
X-Gm-Message-State: APuU4Z8zRuAaVt3/THUbYWpvgftJ/MVjV1aLMg/PgyqB88ZECq9ppDIk
	NifYIZbvw0gwwTGzEawLcnH5QWS8GrPuvWD7xS6a94Hgb1mEvVrsU6z0G8ogG8o6697NNExLsoL
	sS0jLrgQ7VtaqC7TeK9SddxJTeDJJBww=
X-Gm-Gg: AZFdTZfIeQ/S2KpxULVqPlUM01jBNQ/W5veNWGEv1seDzfHpa0itxfAW/sj0Hz7j+gl
	BzsEmZ3JCHqHfBesMS6hT0lwrdVCIjdVrzSgmojKJKWUFu50M3iiamxB20xbI5H2aawlPVxLIDk
	9ejyuHmgqcj6jvPpKAl1MT/RLC24V1X6S0L4ZYywSnxFBRq0MT9poVaw9+P816CC5DzXiEm5mCq
	cyBmIodcy8zTHQ67WKhvxReEJ10C+/UFd5lZr41jbtpkXG+1k13FqsJvkasau146xMGjG3KNiqG
	EBbKce8Lco5hXGGPqyNKn5el9NN+ZoWG0QoMEOVhdEFHmRUzdHBN4wLtOq3PG0zTVpU/cs8kwiI
	8BHXQG7YYMFCSmDPjDUZtzZiH0f78/++2PW9V7fLKCcZg7sAg1j/YPSFtMGC21nnKWHYLkPSPFD
	TJNgAHCVkw3EkgkGzrq1fVnekXkcJ8REGRtngLPqz+NIu3hnluagMNF8pUd30HkdU=
X-Received: by 2002:a05:6830:4491:b0:844:4959:e840 with SMTP id
 46e09a7af769-8643c43d5e3mr33381a34.21.1796752196738; Tue, 08 Dec 2026
 09:49:56 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com>
In-Reply-To: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 8 Dec 2026 09:49:20 -0800
X-Gm-Features: Aa3M54q8QQ19Cwa4OpScCCnnIO3ucniArC6-wUKb_gEQbSyNt9cV7Un1Q2_LyPQ
Message-ID: <CABOQOSUJSJHMUfSDo1nKGVfmY-x+d0bE1DdcOHMxFbgXAZOtKA@mail.gmail.com>
Subject: Re: [PATCH net 0/2] net: ethernet: mtk_eth_soc: fix PDMA transmit DMA bookkeeping
To: dormancygrace@gmail.com
Cc: netdev@vger.kernel.org, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Stefan Roese <sr@denx.de>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 8 Dec 2026 at 09:46, Gleb Pesin via B4 Relay
<devnull+dormancygrace.gmail.com@kernel.org> wrote:
>
> PDMA packs two buffers in one TX descriptor. Keep the skb until its
> last descriptor completes, match each DMA mapping with its unmap call,
> and clear the saved lengths so ring teardown skips completed mappings.
> The first patch also corrects the shared mapping-error unwind, which is
> used by QDMA as well.
>
> These issues were identified by code inspection while developing the
> MT7620 port. With these two patches applied to net at 06fe740f7bec,
> mtk_eth_soc.o builds with W=1 and KCFLAGS=-Werror on little-endian MIPS
> and arm64. The standalone pair has not been run on hardware. Earlier
> WE826 tests covered a larger MT7620 integration tree, including active
> teardown with DMA API debugging. No MT7628 or QDMA hardware reproduction
> or DMA mapping failure injection is claimed here.
>
> Codex assisted with analysis, preparation and validation.
>
> ---
> Gleb Pesin (2):
>       net: ethernet: mtk_eth_soc: fix PDMA TX buffer ownership
>       net: ethernet: mtk_eth_soc: do not unmap completed PDMA TX buffers twice

You might want to send this in too:
https://github.com/dormancygrace/net-next/commit/c865cc487e7008aabd7a6616be5515b7541a657d

I can drop this from my patch series in v2.

>  drivers/net/ethernet/mediatek/mtk_eth_soc.c | 32 ++++++++++++++++++++++-------
>  1 file changed, 25 insertions(+), 7 deletions(-)
> ---
> base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
> change-id: 20261208-mt7620-pdma-net-20261208-71a1a9b539b7
>
> Best regards,
> --
> Gleb Pesin <dormancygrace@gmail.com>
>
>
