Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724502;
	b=le7DlSy14HvB4wI+a5SOchz7GhbKC8qDGU9aiQcGWOnzXbrYG6gxZR3x4OB0YWoDrkXY
	 lEJFqHiKm17znB9WheOF8N9tiZ1s0tgiQoQ0CkTBa/ZkuOxUBKpBshkcx810pNJJZ4494
	 p0YeWIuacZ8Uno8/QYNFW+6XgMxAsR4hy7h8GvtWy7EqdSOZDnSywTDTW0Wl/H/eiKgae
	 upBOvMeA8DV/EhrM6DANIa2khWxHwpIPIjollxf9re2k7U7fNrpr7W+4tKfxnRwEafwSq
	 /sfTNhAyUBr+TakQ1awZFNllLVYoRqeHT0SvxKOcKePbiL1XairM8Ch66ankZpjc1hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724502;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=AZgBAZDxUDn0mdSfPlYarWR5yUtvs6x03pMRMqNZYW8=;
	b=LgGZDi+yyjsZVXraI0Kuam/bTkuYHyRCy/9dcbK2ZzuUIkIFqIYFSuzi+nMOhsVIdI9Q
	 kODplITVSjtEcBAXPf8BGicFckLSfOKTqADOFUlE8Sg2vXO3OvM9sJQ85aSIatKgMegkA
	 Wc8rpxkOUBjMQ+jh9sz92C3EpT51HkfE7e6hX/BWyr6+eeeIM4b9T3tPJVBMuL0DFKB86
	 l95o1gBbtbMYL85p484BLYCNZMd5bUiDHh7rH4X+AG8o+ehEsVO+SqHF7e9B767aPKOs/
	 YVE+FV9tDmWRlCJdn0zrJ29eBes3na5IU7PrNxWj1mi4zi+FecptH9hF9h3TciTZktg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="PPlVaw/m";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C60A606A335
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 10:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C60A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=PPlVaw/m
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id CD660C08C92;
	Tue,  8 Dec 2026 10:08:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 23BE260259;
	Tue,  8 Dec 2026 10:08:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 09F1F11EA0BDD;
	Tue, 08 Dec 2026 11:08:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796724499; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=AZgBAZDxUDn0mdSfPlYarWR5yUtvs6x03pMRMqNZYW8=;
	b=PPlVaw/mlXozEinb5USRfVIO1b1fdCUniyvD7+6gRpyaeAD8zimswzxolzktDq2d9lOH6i
	a407cKKOr+sbWfMhYEjZJOGaggn9lsvafeYJhiUlYEjj5nCPtjWD9QjJAF/S1l/zwcFRCY
	h7REC9YQIp/+HOEhZxL3T2uIGmS/r0G5QqPKe06dXevdeohVr9I/4bHUsEwC/IoYC5W9+C
	ne9ix/lcGgsBM/XnzVjxtrDNLkEE5lXf1gsBZlpP/fTA77ngOalnyTD3g4YQ5LnVplA7WJ
	ipltkKpaJkYMaMIx5DTQ5GceR+YfzFvUiqxE6WdYVpZb1ylUHzLxwis7nE8+Kg==
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 11:08:16 +0100
Message-Id: <DNF9OEO3JZFT.2XAXAWLHF2SR1@bootlin.com>
Cc: "Conor Dooley" <conor.dooley@microchip.com>, <netdev@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
To: "Harry Bit" <idleassetsd@gmail.com>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH net] net: macb: subtract TX ring DMA base when computing
 TBQP index
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261207155916.60538-1-idleassetsd@gmail.com>
In-Reply-To: <20261207155916.60538-1-idleassetsd@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

Hello Harry,

On Mon Dec 7, 2026 at 4:59 PM CET, Harry Bit wrote:
> In macb_tx_restart(), the hardware TBQP register holds the lower 32 bits
> of the current TX descriptor's DMA address, not a byte offset from the
> start of the ring. Dividing the raw TBQP register value directly by the
> descriptor size shifts the derived slot index whenever
> (lower_32_bits(txq->ring_dma) / desc_size) % tx_ring_size is non-zero --
> for instance with 24-byte descriptors (64-bit DMA + PTP), where 512 * 24
> =3D 12288 is not a power of two (at a low-32-bit ring base of 0x4000,
> hardware slot 0 yields (0x4000 / 24) & 511 =3D 170), or on multi-queue
> rings with per-queue descriptor-prefetch padding.
>
> This constant offset breaks the head comparison in both directions: when
> the shifted index happens to match head_idx while hardware is still
> lagging, macb_tx_restart() can skip setting NCR.TSTART and leave queued
> TX descriptors idle; conversely, when hardware has already caught up
> with unreaped completions, the shifted index can cause a redundant
> TSTART and spurious TXUBR interrupt.
>
> Subtract lower_32_bits(txq->ring_dma) from the TBQP register value
> before dividing by the descriptor size so tbqp reflects the actual
> ring-relative descriptor index.

Is this commit message LLM generated? It is super hard to read and gives
too much info.

The only way I could check your patch was sensible was by reading the
code, then using example values to figure out that the computed offset
was indeed incorrect.

Please work on that! It doesn't get better the longer it gets, quite the
contrary. Thanks.

> Found by code inspection while bringing up Phytium PE2204 GEM (64-bit
> DMA + PTP, 24-byte descriptors). Compile-tested on arm64.

This paragraph is brief, clear, useful. It however doesn't mention if
you faced the bug on Phytium hardware or not. After all,
macb_tx_restart() isn't called in the normal path.

> Fixes: 5ad7f18cd82c ("net: macb: Restart tx only if queue pointer is lagg=
ing")
> Signed-off-by: Harry Bit <idleassetsd@gmail.com>
> ---
>  drivers/net/ethernet/cadence/macb_main.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ether=
net/cadence/macb_main.c
> index 5ad0e32e2b..3b3af01e00 100644
> --- a/drivers/net/ethernet/cadence/macb_main.c
> +++ b/drivers/net/ethernet/cadence/macb_main.c
> @@ -2058,7 +2058,8 @@ static void macb_tx_restart(struct macb_queue *queu=
e)
>  	if (txq->head =3D=3D txq->tail)
>  		goto out_unlock;
> =20
> -	tbqp =3D queue_readl(queue, TBQP) / macb_dma_desc_get_size(ctx->info);
> +	tbqp =3D (queue_readl(queue, TBQP) - lower_32_bits(txq->ring_dma)) /
> +	       macb_dma_desc_get_size(ctx->info);
>  	tbqp =3D macb_adj_dma_desc_idx(ctx, macb_tx_ring_wrap(ctx, tbqp));
>  	head_idx =3D macb_adj_dma_desc_idx(ctx, macb_tx_ring_wrap(ctx, txq->hea=
d));

Actually, re-reading macb_tx_restart(), I wonder if we couldn't simplify
it greatly! The whole computation you are fixing could be avoided by
setting TSTART in all cases.

I'll send a patch and CC you.

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

