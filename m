Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796752092;
	b=KPAz1C8GI6/IJLe9yB3UIaq3Q7DCMNFYKomb8B3gu/ZUYHlzNlCTshuvQy4bXyTMgoyJ
	 uKQGDOR3aMYeB/WZuJRoVctk9YjKXL63S7SH0MUXjzDY9cpb1gY/+YuhxI/Dno12vQ757
	 YsnbxUflluArhefAdU/iVi/plrmzkI4jLP2KpEQpAR94MQrT0dRQUvk3VY5cHn18/u5dn
	 Loy959iHc+QjZx+efR3Em4uMvS/zuBELsTmW68OEPoxACnPXiC35TNtPY6G+rUZNyCWZw
	 kauPziEjZ9FWVDw3WVLJz0Txwc9K81wZqvd1WGk3Ch2VX0fgOtm94W860A5ZqdxPnMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=77gH+ADMc1Hx8H1KeVdlT7qjmBNSDpzADzY808FJY+s=;
	b=dfZNvRjVy5i8RtO3U+oAfoO6G6yoVNodDaxw3uNI5UW1a/u4nGasC3mRYJyNsretr2KW
	 OMB5SiQ2bk2a17FVO7k7JnLelCtjTeJYrkhReItd6CXK3Tana0tOOZVr+eqnPbowdVaxs
	 Q1swp7DzjoFiVR4LSw+amo4Ry3+q97HvA7IBlj81NEywA66BhJnSAytTVzFYxplaqhiKI
	 IduRX/KEJiuXikk03FGwoPI0LqGDsyYxX9ESeEhCc9vSoe3CFYOtQvS3CJj3ScM1yyzEW
	 Iet2M9fOL/VtG/lWfDwt3rAkoM0PkODs5RgTBmrx9F9e/0ig+hfzw0HUSYkxdYWFsfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Irun/9K7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BEC5606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 17:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BEC5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Irun/9K7
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-702dedeb70dso2524833eaf.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 09:48:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796752091; cv=none;
        d=google.com; s=arc-20260327;
        b=gKcgAc3xOUkAl9Rv1TlPqkIVI6DaJUDECy/V5FqAClr4xyCnPTCrUDyX2E8nj7APgA
         0T2N4/ulS913FoRq/ukSrBpRqC6g6FyUIDPJ5IV6FewaJ3W4dLf7a+vzQAPCDu/hzcTL
         MdcAlPYyROp/ixhgKA+2G8+XuJJ45cb15mNeG27m5SFDx5Qv+xOvAqnnAcLKiR7AnLnQ
         7gtiORorLPrck7rfJ9wv4MM9AQmlV3XxvGfKBLTnwuelqDPTFDi+ZvwJud/57pAuJevS
         Ns6zqFdzm0mLkOQrSSHdj1s5T/hqa9jWTlz5Xb31g4YKYYn1m5EwEU3ndn66r0yNT7L9
         udVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=77gH+ADMc1Hx8H1KeVdlT7qjmBNSDpzADzY808FJY+s=;
        fh=z2WsCuVnkEUa9u/XlIbs84i4LekVV3Sjli27VUIe33s=;
        b=MIUt67bh5hB9gqP8aIJbdQYufRw7Mc2Lm5n+YKWOWXcwAC4lkXQRkOHHmxDn2eVJfo
         jRBDwadvxNwG/rKdQ46t7hz0ZWwGyUnuB/C7I4W3irJcDy58bid+GBAM7SBdBlZ+ete7
         JKuMM5iT4hFc9YocQ9NWn+x3duAF7JRxu54jSq1V1Y5yqPa7O8r0jOBX6uKnmjQJMpJ+
         rdqEIh3zcDkyDkjkEFwiRiWuwiuIxx7kUnnPorotRZsgRO5PdZfRuazeibVLVagdxu8s
         HiE855g1ud2M75afVsubzqLa6Gta1SScn2iDeVxFuXpDauYxbWAQsR5WvQ8m3/uvDVeR
         U2rQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752091; x=1797356891; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=77gH+ADMc1Hx8H1KeVdlT7qjmBNSDpzADzY808FJY+s=;
        b=Irun/9K7EYBe+fDAXcm2qiu1S+Dw5YPqrEneC6J6ngB/B1AKbY6F899aM+SiZup9eR
         Lx38raYtjc6sCwSDwvzknjdx0UN4p6cSfZeEg28pC6POg8kx3Oj52d+bINSS/9NJD5u1
         RGFKIUtHahjTklXp8zXSCNhTff61a3EkiqyE/a6PkAJpHodnvmNd2fSwc3lvjqhNicpN
         yx+2JACUGIxGIYsl486X1zjKxr4J6i9H2PUdCiAL2ky1lNDAXvNikL9/p4GcQRbwM1KS
         htkBzOAdfH7m1io9KHUlz9LPqz4fklXULB5ao73R7+7EV5uq3+XIXH2qug9+L4X3Tpxo
         wMbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752091; x=1797356891;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=77gH+ADMc1Hx8H1KeVdlT7qjmBNSDpzADzY808FJY+s=;
        b=bgrctNElB3LSgGwuGXlNB73hKRUUbzxCis+JBLubbTpxLiOXsiEfsrlMfd+K01Aeya
         UA96uLCqJqP0LKfj/QGqBaHcdvxsJRBqMTYBbpWATDYqj4VZ9RF8oGAi5aqz57pmtYPu
         pqzgneyTvZ8MJNc4MkU0o/4LCOFzRrP0Vbkd2fY8KuKIY2zWhAUNZyjbxChrJKrbcm0o
         6MMH/icQxqf3NTZWgIug/tq2CGVqPFPJ25CgdcwDjAs9Cg8bzG3CAdJlPrU59Zrm1N7a
         fVvc8UOV1u3Ivyr59bINya3T/UqMaLRmiBQGc2Vk3dKIh5EfDqlBmHtM6mn6L5Dh1Gu7
         Ajxw==
X-Gm-Message-State: APuU4Z8uNLAfPY8xiOaLqwOQSXBFvEkYB+SDdkMXgFQkJTeOrE2TtbVn
	qUfqlwq7sl1RUDNT85B+cxp4GCy9SCyMDVWgKUQLfcvESLYC0CrpRVLQdeclfuC3z48sbpY1CS8
	/wUBBmAHG3t8KugvjGgrAJyisO4M4d2I=
X-Gm-Gg: AZFdTZdMLzQCf63I9+GdQGDZOfmAVJdGVWWsvOAY83ArU0BubCQcyMWkMv9pTuZHkwd
	LKuPGBbRcoIldXQSDl8LKW6iwMlY+dcdE2qzKdmN8o9Wj4hCXmQJXNB4aVELQuIZaSte+d+T91u
	qnRrR2Uh/VofwySQr7IFDCuZG5kAMoqHZA9syDl+hw+rLL/djpn6R4GTMwypCsyo70BXHuPqP02
	VGrD+UQtGaRdFxoKrTsTJyf1GvycyDiq41cE8BYPxI2FxKVnQdIEAcULRxCNzDr8365O/Vy1/3J
	JtF4W4go5Qai2k8zge1nDnikZRh94R+DeczmheqmOP6CkatAvapcWZrWuORNhcOm1EyQ2fNt+cN
	49uzpmqTBToBrN7L1ltdm3FBLop+D7s/GyxqTS/xRIyq/Jrjjk73yasuN48X60tVauYG4qLE5T4
	20jzvGdYPv/DBGiDjoQ2QKSy0QUu1z1hZ5orclwNYiOhUgCJWxM2oBVBiofedBjzE=
X-Received: by 2002:a05:6820:c2c9:10b0:71a:fcbf:248f with SMTP id
 006d021491bc7-71c29c19d9amr170613eaf.65.1796752091382; Tue, 08 Dec 2026
 09:48:11 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com> <20261208-mt7620-pdma-net-20261208-v1-2-870182e54926@gmail.com>
In-Reply-To: <20261208-mt7620-pdma-net-20261208-v1-2-870182e54926@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 8 Dec 2026 09:47:34 -0800
X-Gm-Features: Aa3M54oU1QYwHMvNjqOSDi4ECmiPAMHK0IofnIleGGTLHJMC6asZIk4xFUixMIM
Message-ID: <CABOQOSW78WRzWsqFuwVrr51tuoozhN-iFRJz2JSi+2_f=MuibA@mail.gmail.com>
Subject: Re: [PATCH net 2/2] net: ethernet: mtk_eth_soc: do not unmap
 completed PDMA TX buffers twice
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
> From: Gleb Pesin <dormancygrace@gmail.com>
>
> On PDMA, mtk_tx_unmap() decides what to unmap from the lengths stored
> in the tx_buf, but only clears the flags and the data pointer when it
> is done. A buffer that has been completed by mtk_poll_tx_pdma() keeps
> its stale address and length until the slot is reused.
>
> mtk_tx_clean() walks the whole ring when the interface is closed or
> the hardware is reset, and unmaps every such buffer a second time.
>
> Clear the lengths once the buffers have been unmapped.
>
> The lengths only exist with CONFIG_NEED_DMA_MAP_STATE, so this is
> limited to configurations that keep DMA unmap state. Found by code
> inspection; not reproduced on hardware.
>
> Fixes: 296c9120752b ("net: ethernet: mediatek: Add MT7628/88 SoC support")
> Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> ---
>  drivers/net/ethernet/mediatek/mtk_eth_soc.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index afc92e39c5fa..1d60af957d1e 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> @@ -1432,6 +1432,7 @@ static void mtk_tx_unmap(struct mtk_eth *eth, struct mtk_tx_buf *tx_buf,
>                                                dma_unmap_addr(tx_buf, dma_addr0),
>                                                dma_unmap_len(tx_buf, dma_len0),
>                                                DMA_TO_DEVICE);
> +                       dma_unmap_len_set(tx_buf, dma_len0, 0);
>                 }
>
>                 if (dma_unmap_len(tx_buf, dma_len1)) {
> @@ -1439,6 +1440,7 @@ static void mtk_tx_unmap(struct mtk_eth *eth, struct mtk_tx_buf *tx_buf,
>                                        dma_unmap_addr(tx_buf, dma_addr1),
>                                        dma_unmap_len(tx_buf, dma_len1),
>                                        DMA_TO_DEVICE);
> +                       dma_unmap_len_set(tx_buf, dma_len1, 0);
>                 }
>         }
>
Reviewed-by: Ho Jie Feng <hjf3108@gmail.com>
> --
> 2.53.0
>
>
