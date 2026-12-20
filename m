Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727438;
	b=2sgek4huSfpuQ8Uuj/UD4rrXvijczqIQHp4Urk55mod/SRMr+yt5SM9KXuuqPZ7yWE/Y
	 Cy746RSURNZRZpGsP0sGSmYnAHCoAAhnrPEi6AtCIYvyTbP5UxHygEYMdsO2cCB/tMj+4
	 s3Da33gLAWw1nqVGsUD8F4YhjHdSTEbXSOCtvAEjKum8SUWrffCaAysdRIKSKBg/2h/FO
	 6wvJB4dZt89GNc/KTV25h9qqpsxivGLzxOveHvJdG3lBNmRobH6V8SBd9VEHNwYlsGNMv
	 mZNRe7JfdwoRLKfaK/i33b4wd7QEgcEXfQ4DuoXFdKUONnM+ILEZadE2POmW9kYQ7kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727438;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9sAlDTFeqQ+azMCSx66mn/4QOXDNbS8SmGnzM/nY7Tg=;
	b=Kfd9jo8l/TbBRLoy2qWFheSmv151a5/luHwu9a8iMovJgOgwe90wWpwSXFC+6yCMu5Pz
	 KAId6/TJM7UwmXtPJtIce4EtTtt9NClR3hYmD+mr6kzROwOw7FHkeL/ryknNn83Ey+Z7u
	 QfLQALmL39HQt8XlsduAj5U9RPKymCHtEN5/26quf+osta7lYOnekcBSGYFI2f1f73MtU
	 5rRPMTPjueVSVgWMMk2cKdSc1JTlk192bGnV0L2I6fSz/iuyB3Bw60aU9KZP5pYJ0CbbT
	 3jeH5EueR9P12TwvaRoVwBFFwlHATMjq9csJPM3wzX8vvZ5XtM6HRmP86iAoSJL38Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVmNr+oq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F048606A681
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVmNr+oq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C48AE1F000DA;
	Sun, 20 Dec 2026 00:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727438;
	bh=9sAlDTFeqQ+azMCSx66mn/4QOXDNbS8SmGnzM/nY7Tg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aVmNr+oqx+S5tvMYv1BLwMMPOIX97fxnMKZlxbcjPDnmE2BGhQdpyvQr9ysSqW6XX
	 0hDpnSA4KMj9+L/jjC/icj7sUq2KpQ80pa+TPuvSyH/Gx4/1WAXA0T6s3a3l3ij2UR
	 4Qs6XHYOFYuasCNOB7zldJlQ4eOMPnwRh/ZwzfJzTAolZ5E2saQg/Qpey51YXJxOpD
	 eukUELSJx3yhrH27V+8ORP/lGGet1o+58keIJy0pZEInhI8UhaIeFVfECPzHQHMjyq
	 +rbrnm9TPd+fDo1rx1GZQs+Utbj2wJl+GCuedsvKFuVoSOEm/ma+70zu4Q7Nt6kldX
	 RAfZhtVYKFQpw==
Subject: Re: [PATCH net-next v12 12/14] net: ethernet: cortina: Account RX
 buffer size in truesize
From: netdev-bot+sashiko@kernel.org
To: linusw@kernel.org
Cc: ulli.kroll@googlemail.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 mirq-linux@rere.qmqm.pl, mhun512@gmail.com, edumazet@kernel.org,
 netdev@vger.kernel.org
Date: Sun, 20 Dec 2026 00:43:57 +0000
Message-ID: <179772743735.3147.8417498709363918249@kernel.org>
In-Reply-To: <20261217-gemini-ethernet-fixes-3-v12-12-5734fa072481@kernel.org>
References: <20261217-gemini-ethernet-fixes-3-v12-12-5734fa072481@kernel.org>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit "net: ethernet: cortina: Account RX buffer size in
  truesize" fixes a real accounting bug but has no Fixes: tag, so stable…

--

net: ethernet: cortina: Account RX buffer size in truesize

This commit changes gmac_rx() so that each attached page fragment adds
the full posted free queue buffer size to skb->truesize. Before, it added
only the received payload length. The skb head is already accounted
separately.

> diff --git a/drivers/net/ethernet/cortina/gemini.c b/drivers/net/ethernet/cortina/gemini.c
> index 984f412a2985b..f3e61c901142b 100644
> --- a/drivers/net/ethernet/cortina/gemini.c
> +++ b/drivers/net/ethernet/cortina/gemini.c
> @@ -1920,7 +1920,7 @@ static unsigned int gmac_rx(struct net_device *netdev, unsigned int budget,
>  		skb_fill_page_desc(skb, frag_nr, page, page_offs, frag_len);
>  		skb->len += frag_len;
>  		skb->data_len += frag_len;
> -		skb->truesize += frag_len;
> +		skb->truesize += freeq_frag_len;

[Severity: Low]
Should this patch carry a Fixes: tag?

The commit message describes the old behaviour as a bug: short packets
"understate their memory use to GRO and socket accounting".

The line being replaced in gmac_rx() has been there unchanged since the
driver was added:

  skb->truesize += frag_len;

That makes the likely tag:

  Fixes: 4d5ae32f5e1e ("net: ethernet: Add a driver for Gemini gigabit ethernet")

Each attached fragment pins a whole 2048 byte free queue buffer
(1 << DEFAULT_RX_BUF_ORDER). With the old code a 60 byte frame was
charged only 60 bytes of fragment truesize. Every stable kernel that
ships this driver has the same under-accounting.

One note for backporting: the freeq_frag_len local was added earlier in
this series by "net: ethernet: cortina: Validate RX fragment lengths".
On older kernels the equivalent change would need to use this instead:

  1 << geth->freeq_frag_order

>  		frag_nr++;
>  
>  		if (!(word3.bits32 & EOF_BIT))

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-gemini-ethernet-fixes-3-v12-0-5734fa072481%40kernel.org
