Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796752084;
	b=AA/bSUTXvBue/LnNWF4QLHv2goRkScWzpgqJMBLIL+QuPcaqWCviQHKKzgQuSNPU50Mp
	 Xt/aRrioogqVlX5BcxQuwgwc6tg20i76tL1a8TRreg0OwnM7uwR8e84E3As3Onrstrvnp
	 ei/5tPv8LUtOpQz0W0Al8Mb6/r0omRNeHcpM1X6UPRjWkWMdxvoqRuVyLqp9M3ccNISHG
	 ngF9ShCQ6Vu8uHmFNlzH//r+JITnqnr+EwNE4O/rPM1TFalarXf1aVvGJ2XZbtY9YPOxE
	 hVIwOkkl5D+npWyLbU3W5oHYTxDwC/c7KOde1JW3+4nompIwiztyuNeg7yClhLEbZGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Iyb1yCCXoNWzwopeqUCtWDmRJNo6vpZErakVCqwx62I=;
	b=zeLRR0Fi95yQQOHIuK2QbbGmCUg9Rl6UpK3HHaIRDQ+D4QZMo3FB3kedGM8IwZVMlX6o
	 Yox5/04+BTn3tLosr+XYxDMR/6/CWAIl25+EwMiEihrD1gwVW+nn/hSzBCuuLrbQQpBZj
	 BExGdz+OahvPGCSQcADVxmUJPH9UuiPkClnCOlEaVO8YosYybwUMVaZKygqammMHf5o4o
	 LZB17xgh07bbLUTQMmjt3JlQ4ZN+WvTAfrVVdOR/VLhjr/l65UDdRdWYO7P6F3iPDs/5q
	 cx04WHThvPfsbH7rmb5EzLxB/UF6biDVsQLf/EIUGl5599UcZQckOzgCiC+92WUeBWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1Xadt4+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A48F606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 17:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A48F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1Xadt4+
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-4a77761ff8aso44310fac.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 09:48:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796752083; cv=none;
        d=google.com; s=arc-20260327;
        b=rSMpH5iZYkowmwpy0vJeAimmsanV6W5JuPZeflFz6nGuxyU9LaC0qH9z8KCWIs1hWK
         pWbKFTKkMjkcjElIfS6R3+77ehmxV7BJcSYJIUn6+EdIOPUOOp7QWRT0gXUUBGPup4Sj
         QFzLxYr3vROgK6wMN9aEjS/0GytXzLaDR3FJ5IjVK/Bo/qkejN3RH7ClskaEctdFiA/H
         sIZ5wOMhLEpbyRXnvr6rzF3+YmmwlH3mQejBIviWv4LEFUlKnv09jm7vkSOjbHvSVbtn
         6C9RazADTungC46jACLQS2RfcIz7TKGHmoTeNdvCYaJnIWREP4lDii4zxcGA6/B4XSzs
         5PKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Iyb1yCCXoNWzwopeqUCtWDmRJNo6vpZErakVCqwx62I=;
        fh=z2WsCuVnkEUa9u/XlIbs84i4LekVV3Sjli27VUIe33s=;
        b=U59Kv7DYBlDbCl/+BYSOJl68SOfpsuQBNl2BFSjzu4n9iy5uoYFcow070TIJ5sOsTt
         NwrPACbJTEKp+Kw0zj/LYq3mRKDedNQf++uKLf5ax53frKqzAnHtrQ9403GhosNS8cPQ
         BZyjuk4mfZay3J4WJWIagahJHwEVBHJonrEBo5XHSgPGypY2HedNQ7AUuxQzxlXoAJiJ
         rEldfA3OTSuSeeVc4l6Q4Nr8PpDZY6163Je5RoNxaP+5YOz7AYDgtaVUT5Fo1tXaMkQw
         6zg8ioYWgKZ7pDjG/TN8NSfrnhhqSEk8dIlKrynIGZsWgANQAePZnXANXvysKFzL2SrW
         VwWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752083; x=1797356883; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iyb1yCCXoNWzwopeqUCtWDmRJNo6vpZErakVCqwx62I=;
        b=X1Xadt4+j+e9WX0uMDJL+CQup3Cidnj3w94V4prI5Rk5ZSMliSQdOSbkrxMfAIZrXs
         +i5NLHUGyeA9uUbd+lCNTuPm0IpNVUrVD4Mu24jZ310EoC95eT2WhibFYjsoFCqX1XC5
         c4OATjUegNy00BN9CD4mnQbbJ0tu6uwaAS4Ar9lNgMIpHZCJvm8Xtnk7zAXn2q6DT2VC
         B//fT1qb5+7Vkzy8voErEZeJ6lYVRY98bpZRA8LIvGgy1ie3nwwJVf5Pyv2XxhXz7O9q
         WWUPlagn9eQwJcUPhnJcIUZpSsL++c5q8mqEcg44UuyHxSHA4NCqHQb4XOdYRyODmRki
         0HHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752083; x=1797356883;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Iyb1yCCXoNWzwopeqUCtWDmRJNo6vpZErakVCqwx62I=;
        b=zMMYbO4W3p75bpiH0DB3E9yE4y9BWQHTghalW1gEC5x/UVd8fQmuE/u+rcAQDqUfbf
         fjC97KY6907UQuUvdIHmIWLmgA2rdMiFQ5yef8iIAV4MotIXw2FVCCq1D0udb3hpMiRh
         Ra5DoY2SmcMpT6+Nw/VbeMbTuzRNKZGm4pXrlF3Lz+o5M9c6dRHFuXXrx/Y2oVwkka2L
         nAhQpMZ3VwEZOXFngysbF2BxUwDlz89hOcJf1VA3mcaRzD8eszrnmkZYqhCwi2pfQiB0
         GlFgKtMyQ5ZuEilOIuGlyIPVO2fA5gLIEmuCKa7iO2RZvfMtvs87QfALYgRA4YEkNn5O
         xYMw==
X-Gm-Message-State: AB4q+uFNQEOelTnwWUcAmosml1/eyEYua6Zk+7iQWdnItMckpM92v9R5
	QxpiWVmHLbJPbnSfCHkpZGGIeGlP/CiSflU31v72LxAolCghcvRKknvQ76qfudkqe2xJdTVw2jU
	YxhulZvSgYwF2X9ZzqOrV36Pxi1OTX4w=
X-Gm-Gg: AZFdTZfOHf48MVkyIdFC8YhV1FdlfO3xqXslFXVZHQMPz+n+e5SauUCmrTEBBfcfjIL
	5rLvW/02ROGh73jgsv18giLRmwy+GO4JjdjpvfQDRqsbTZed8gJsQ/MbCGlX6A1nXmK+hilV+yq
	M1DHJfWzPSDTEUfKdSYc0mxUnBMzVcvgix7bupcdHwvdfk+qijqSmiRbkFgt3lNyxKn73eIJVtq
	JKq2duAB9uWnHIO18dXTK/5JcH/eMo1rYQSUQXLPi3Asp7zWJxQh57HUCq8h89gMh3/F2dopkRy
	0CWvqBuYGd3tFd3pxb1gDsIeudGtxdBcuFowhm9601o/bRZKhGVnYeKpAB45Io0i5lB2k5zR6Mp
	BPV1DqZcjPZ3xQF7pn6q+Sj0NzxE7oLx44ofow/ypqgfCL6hL6n9WB4DroSb5xcwlynAPfTfpq7
	XI35CjABRYzSFpvz+LqUqz6G303C/Sv7GRlvQrfr8/QT+3nvs7S9K/VIgnuQRwm7k=
X-Received: by 2002:a05:6870:9d0b:b0:475:e066:7714 with SMTP id
 586e51a60fabf-4e3d680b49bmr12367818fac.27.1796752082852; Tue, 08 Dec 2026
 09:48:02 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com> <20261208-mt7620-pdma-net-20261208-v1-1-870182e54926@gmail.com>
In-Reply-To: <20261208-mt7620-pdma-net-20261208-v1-1-870182e54926@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 8 Dec 2026 09:47:25 -0800
X-Gm-Features: Aa3M54rR7XHlzgcRzekkVoepJYEjIH42XY-_rqeRugcGNjNiE84KrzRBEUH_3AI
Message-ID: <CABOQOSWABs1RykARmxByBGkdZHnq-YwS+N8YEyCKLZ7VNxBaXA@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: ethernet: mtk_eth_soc: fix PDMA TX buffer ownership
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
> PDMA packs two DMA buffers into each descriptor and completes
> descriptors one at a time. mtk_tx_map() stores the skb in the tx_buf of
> the first descriptor, so mtk_poll_tx_pdma() frees a multi-descriptor skb
> as soon as its first descriptor completes, while later descriptors still
> point at its fragments.
>
> Keep the skb on the last descriptor of the frame instead. QDMA keeps
> its current placement.
>
> The same function has three related problems on the PDMA path:
>
> - The descriptor slot is chosen from the fragment index, so a fragment
>   that is split because it exceeds the maximum buffer length reuses a
>   slot that is already populated. Alternate on the number of mapped
>   segments instead.
>
> - The error unwind stops at the descriptor that was about to be used.
>   When that descriptor is the ring tail it has not been mapped, and
>   when the failing segment shares the previous descriptor, that
>   descriptor is skipped. Track the last descriptor that was actually
>   mapped and unwind through it.
>
> - The linear head is mapped with dma_map_single() but unmapped with
>   dma_unmap_page(). Use the matching call; fragments keep the page API.
>
> These were found by code inspection while preparing MT7620 support,
> which uses the same PDMA path with scatter-gather. They have not been
> reproduced on MT7628/MT7688 hardware.
>
> Fixes: 296c9120752b ("net: ethernet: mediatek: Add MT7628/88 SoC support")
> Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> ---
>  drivers/net/ethernet/mediatek/mtk_eth_soc.c | 30 ++++++++++++++++++++++-------
>  1 file changed, 23 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index 6c8b039fad41..afc92e39c5fa 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> @@ -1422,10 +1422,16 @@ static void mtk_tx_unmap(struct mtk_eth *eth, struct mtk_tx_buf *tx_buf,
>                 }
>         } else {
>                 if (dma_unmap_len(tx_buf, dma_len0)) {
> -                       dma_unmap_page(eth->dma_dev,
> -                                      dma_unmap_addr(tx_buf, dma_addr0),
> -                                      dma_unmap_len(tx_buf, dma_len0),
> -                                      DMA_TO_DEVICE);
> +                       if (tx_buf->flags & MTK_TX_FLAGS_SINGLE0)
> +                               dma_unmap_single(eth->dma_dev,
> +                                                dma_unmap_addr(tx_buf, dma_addr0),
> +                                                dma_unmap_len(tx_buf, dma_len0),
> +                                                DMA_TO_DEVICE);
> +                       else
> +                               dma_unmap_page(eth->dma_dev,
> +                                              dma_unmap_addr(tx_buf, dma_addr0),
> +                                              dma_unmap_len(tx_buf, dma_len0),
> +                                              DMA_TO_DEVICE);
>                 }
>
>                 if (dma_unmap_len(tx_buf, dma_len1)) {
> @@ -1597,7 +1603,7 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
>         struct mtk_mac *mac = netdev_priv(dev);
>         struct mtk_eth *eth = mac->hw;
>         const struct mtk_soc_data *soc = eth->soc;
> -       struct mtk_tx_dma *itxd, *txd;
> +       struct mtk_tx_dma *itxd, *txd, *last_mapped;
>         struct mtk_tx_dma *itxd_pdma, *txd_pdma;
>         struct mtk_tx_buf *itx_buf, *tx_buf;
>         int i, n_desc = 1;
> @@ -1626,6 +1632,7 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
>                      k++);
>
>         /* TX SG offload */
> +       last_mapped = itxd;
>         txd = itxd;
>         txd_pdma = qdma_to_pdma(ring, txd);
>
> @@ -1638,7 +1645,7 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
>                         bool new_desc = true;
>
>                         if (MTK_HAS_CAPS(soc->caps, MTK_QDMA) ||
> -                           (i & 0x1)) {
> +                           !(k & 0x1)) {
>                                 txd = mtk_qdma_phys_to_virt(ring, txd->txd2);
>                                 txd_pdma = qdma_to_pdma(ring, txd);
>                                 if (txd == ring->last_free)
> @@ -1673,12 +1680,19 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
>
>                         setup_tx_buf(eth, tx_buf, txd_pdma, txd_info.addr,
>                                      txd_info.size, k++);
> +                       last_mapped = txd;
>
>                         frag_size -= txd_info.size;
>                         offset += txd_info.size;
>                 }
>         }
>
> +       /* PDMA completes descriptors individually. Keep the skb until all
> +        * of its mapped fragments have been consumed.
> +        */
> +       if (!MTK_HAS_CAPS(soc->caps, MTK_QDMA))
> +               itx_buf = mtk_desc_to_tx_buf(ring, txd, soc->tx.desc_size);
> +
>         /* store skb to cleanup */
>         itx_buf->type = MTK_TYPE_SKB;
>         itx_buf->data = skb;
> @@ -1725,9 +1739,11 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
>                 if (!MTK_HAS_CAPS(soc->caps, MTK_QDMA))
>                         itxd_pdma->txd2 = TX_DMA_DESP2_DEF;
>
> +               if (itxd == last_mapped)
> +                       break;
>                 itxd = mtk_qdma_phys_to_virt(ring, itxd->txd2);
>                 itxd_pdma = qdma_to_pdma(ring, itxd);
> -       } while (itxd != txd);
> +       } while (true);
>
>         return -ENOMEM;
>  }
Reviewed-by: Ho Jie Feng <hjf3108@gmail.com>
> --
> 2.53.0
>
>
