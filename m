Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896532;
	b=ylzMPlpzp3ZAL1v8ifw8Vkb24JUX2s175MF5oHIz24BQmwZ1ovVJnhQjHGVgIxBHTVef
	 uwWOqXDGi7VoJdklZpxHHFmyg7hBsYe/RCizRDz+Yn/qDrivc9Tlz7fey4Qzj4Mso6G3Q
	 zF2DCoViCnT6/6gtOQ7vqpYCzQJ2IzAYlB5HwrqZzMskvVDYBcWndMoEhZCefgBIC6Hqp
	 LYnwlDyc3k4PycW9qeSzqCMT2gqZGDxEEb4a1eeWUE07sJ1Mm+ERoVHxm8Yb18VyXmftW
	 z7MdY4b4oaYDPKk8jnrRyMljw8bXOcHvQ/TbhWpjFFr/sTNCf2meWixm1kk5q+W8A7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896532;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1uRo+CFHPKCuweHsZuXc7gQL4AyyFqal0ljLQI5/8z4=;
	b=IUcF7YIdGuVTUjLdQGS7LSS0c4UQJiFKJWlrAlm9Taxl7JNas+3wRsD2oTkb129/PvAE
	 Iq/df4SPhStP93+2DLwg+ZUSOLEk6s1mCavQww5lYZQLktWlGPy2TBgcRGAQ4HU3alMV7
	 /lnqKe4nXKRfG+mZb1NXMkTJAjmRXhcCatuxx/3qlvPRMnVQXxJkmVhR55kWZorx0WVYU
	 oHF/l9e2rcayCvJ3G6i7LqxNAMWil+ZIaEXxNzw1xVYmEBzdpyAwYJub1cRu46WEvmoki
	 +9vpX1c+V2kyuGfIigglk/dUsm6kp0q1CtH4pmdzKmtKwEkZVu7SId5LsMV47Cw59vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFseWTS6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 501F4606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFseWTS6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A697B1F0092B;
	Thu, 10 Dec 2026 09:55:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796896532;
	bh=1uRo+CFHPKCuweHsZuXc7gQL4AyyFqal0ljLQI5/8z4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=lFseWTS6xpxAgStGaDDEX2oGBkXcBOxkGpjGmMeXf/sXfAktriItXkvSZE/eGbiih
	 h6t2KJgGyTPBPlDtcAIwy4CTj1EC0kr2N4Asy5r54yjqks/Mx1scBmNcKH2fCFWqPi
	 KGyLzI5FtYdCsQpxTW/ndwP0lVlt/2d6X1I9RZqnTiEeO5hOurgknzyL8EE414m8ko
	 us9kPKwMsViPeBO/lqU3K3uAJSf+dDEGlS0ba1NFPAACOQhxX7FO64r+g1uCTscutg
	 mtkvCf1ybLA1Hg3eI8aqv1PdUcXxohJjihoc52ypj62YtZul6XrJxLiU8rJzt8/W4X
	 y70Aa7T8/Myqw==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Joe Damato <joe@dama.to>, netdev@vger.kernel.org, Michael Chan
 <michael.chan@broadcom.com>, Pavan Chebbi <pavan.chebbi@broadcom.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>
Cc: Joe Damato <joe@dama.to>
Subject: Re: [PATCH v2] bnxt_en: Re-arm the NQ after a netpoll poll
In-Reply-To: <20261210014021.3601002-1-joe@dama.to>
References: <20261210014021.3601002-1-joe@dama.to>
Date: Thu, 10 Dec 2026 10:55:29 +0100
Message-ID: <874iclwjce.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Joe Damato <joe@dama.to> writes:

> Since commit bde171e8b8ed ("bnxt_en: Acknowledge the NQ before
> completing NAPI"), a poll that consumes NQ entries writes the NQ
> doorbell without the arm bit, which disables the NQ interrupt.
> napi_complete_done() returns false under netpoll, so the NQ is not
> re-armed and nothing schedules the NAPI again, which can leave the NQ
> interrupt disabled.
>
> When the budget is 0 and the poll consumed NQ entries, write the NQ
> doorbell with the arm bit. A poll that consumes nothing still writes no
> doorbell, so netpoll does not arm an NQ that is meant to stay disarmed,
> for example during busy polling.
>
> I was unable to reproduce this on a BCM57504 (FW 238.1.138.6). This
> issue was discovered by Sashiko while reviewing a patch similar to the
> one under fixes. Inspection of the code, the Sashiko report, and a
> comment from Broadcom suggest that this is indeed a bug.
>
> With this patch applied, iperf3 and a netpoll stress test (netconsole
> under load) run on the same device without TX timeouts or stalled rings.
>
> Fixes: bde171e8b8ed ("bnxt_en: Acknowledge the NQ before completing NAPI")
> Reported-by: Sashiko <netdev-bot+sashiko@kernel.org>
> Closes: https://lore.kernel.org/netdev/179650142046.3148.1613811789907618=
4982@kernel.org/
> Link: https://lore.kernel.org/netdev/CACKFLi=3DkCau+yvw9aSoEwyCYbbDG9bgCK=
SWRnJPSEAujg-ZxHA@mail.gmail.com/
> Signed-off-by: Joe Damato <joe@dama.to>
> ---
>
> Notes:
>     v2:
>       - Only arm the NQ when the budget 0 poll consumed NQ entries, inste=
ad
>         of on every budget 0 poll (Sashiko, Michael)
>       - Drop the Reviewed-by tags from Bj=C3=B6rn and Michael, since the =
change
>         is different from v1
>=20=20=20=20=20
>     v1: https://lore.kernel.org/netdev/20261207223627.1713589-1-joe@dama.=
to/
>
>  drivers/net/ethernet/broadcom/bnxt/bnxt.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethe=
rnet/broadcom/bnxt/bnxt.c
> index a69c8eb94063..57ab8f1a688f 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -3425,7 +3425,10 @@ static int bnxt_poll_p5(struct napi_struct *napi, =
int budget)
>  			 */
>  			if (raw_cons !=3D cpr->cp_raw_cons) {
>  				cpr->cp_raw_cons =3D raw_cons;
> -				BNXT_DB_NQ_P5(&cpr->cp_db, raw_cons);
> +				if (budget)
> +					BNXT_DB_NQ_P5(&cpr->cp_db, raw_cons);
> +				else
> +					BNXT_DB_NQ_ARM_P5(&cpr->cp_db, raw_cons);

Thanks for the swift turnaround, Joe!

Reviewed-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
