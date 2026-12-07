Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669809;
	b=Ijb91DqDYDXyNc/ka8vUmL1fw0337XeZ6+K3bV6Jg0dW0q6RiEjmreTLujpcIViLybQE
	 S8zloM/ms+1opB4rRcrAede0fw211ifRBcvJQtImzdiYS52HhXu0jhclyLsN3SNT1Xlg5
	 7IXap5fRPMoqISQuUztyJwHkT8N0UCrk8D6lPrDOO97GnMFuo49U7vObdv+MpjwODmyUC
	 NmjEx81XUwQ/UScr6k7cTvLHBT9EN5UBqXDyJONg3szXMpAvZimlUmx0hPwVD6DfrDpIN
	 Ln/Wk+LnM3FOFAEba498NIfMkTQwXLkkGhk39Z7HnEeU+OX7E4hZjLnQPANz1spdz/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=CzckcePqywaLCS+lYeeIdfvzqmi1UN0l73MwurL3g/0=;
	b=zfanL88isplbfUUdzY4ktK93s5JqiY0ie0X506mLglW4xu3Zio6L5TMpo0WYbxxExuNH
	 NpJaHxOSqil0yVFgp2Q+6fA2lbIItwlvZDSx3bzNKSQrm1cDwY9BdlPpF9AmTUFpqAeAs
	 2kfd9J+1rQYdMqXjiL58AUNf/nupGj9v3G415Md5y7pWf/BqkO9JX0qSL7Q7J/O4bbOWK
	 HdHG72c2JDtoLfXwPWhQpsP6gm19NkcVsOuazYWywfmnLmKPuNtj6zGsRd6e6Oq57APsU
	 TAIz9bXmNG3eTH4w2SjprfD1YSeX+aMVhaF1rNQIhj1egGdF5vUuXjd69B7HUQhfp7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="NgXKWw/t";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E243606A33C
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 18:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E243606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NgXKWw/t
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f03f3631b2so23268955ad.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 10:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796669808; x=1797274608; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CzckcePqywaLCS+lYeeIdfvzqmi1UN0l73MwurL3g/0=;
        b=NgXKWw/tgAoKqdlkzOLJ3+RniIOTQV2XjB5WMZsYd1M2hfEIPfsOYWMwRNLSv2E76k
         tvL7aIz9Cc/Masr5ds8aizBa7ZKW80NbgRAejlc7QKze4eJ3dlIgHBVC7LFNcVwrbdWR
         nZkWZziMVORUYOy1TQamazV4aeoX7fxyDqJ+wGDaJMqP3eRuvUvNun6OAmlB0PNPCB+A
         o4u/pn6kjzrsuiHYSHlmd/K6CALLhoN8/kWaBVNKNFQA2HtnWo7g54WWbDt3414qFrDb
         kwoO09XC98X+Ps1Ql8IunHYWGybJDEhMgMUYWwxDb2aghSxeegpsTqyWHe1ekWRECL0x
         7yfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669808; x=1797274608;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CzckcePqywaLCS+lYeeIdfvzqmi1UN0l73MwurL3g/0=;
        b=AJDx4dYG3zFg8YOwdz5zDIxB4mfAHpHvHdKzpKVLitSsYuvLWvROvtvJpKRkvXra3L
         keESOSQ1ohAdzKib7+etwPMAHkZI8G7yVKEaq2Tfr5H3+OCj34TITsQDI3Sz43JPG0qr
         LeKjmOR1W2BX3ZWMwtV/CngCwDL5gPrSCTOXRWXnWGkRiQsLXPbcFjtCuxl5HS4nfJQi
         3Ehcuz9pd3Od1CjKTv6pNQ+ARb7QR25b3qF+6u5JeRPhu4mYdJx1flkesRDKCsgBWdNm
         9TYPc876OLXu50Gj7P9B4zi7ZqsOsQLIUEekYKIsEPsphLbAuPmX27c9kk+e75FhO1WW
         Wpiw==
X-Forwarded-Encrypted: i=1; AL+hErGsJUGL/hpENdARfinC6flNzTmYdI9KenG7PVjn2jhwjmq3h17RATdbU1L20dED5HoFLt1L4U8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7CYtVWDe33m6tgOz9rcJPKO15GM6HszMYlqm/s54PFTYpSmxL
	FGbBJn9AtymSYJK7nYYtp/aMWWgeS6LYRsZCeXCDEXFXMiO2BEYHlMVuIscfHfT0N7o=
X-Gm-Gg: AZFdTZcetGwwWtdr06t9xKMkjYy37kJl14ESx8/QgBeSJbWrFVzW/JeVnqZZrI4Qnpm
	EvMT9bxEw3NtU6J2oSw1Zkdrvw6a2qWKdDddLjfGz8dOOm5NiT6fWEMSuY4ws6zE1kOCOAR6Bpg
	lxvXU4bN3JR9YRoBBiVFV+eJWoqi/JZxzMbldivdksrCRqKNqKY0HU7HNivCcBAhcrxLADjjmYc
	+Ww7UgIGjRD0jMzyeqTYk2Fs9R2tA9zOBXkHFriW+PErnNBzrLrQgSJRIz+DBwQii1GbJDxJskB
	SeESxLYHgKY3u6t3ScxY0WUqXsGi+B+wwgW6NynPd/jlW4oLnTTCTMGaN8V1lcRh7Bm+8+YKksa
	eRENFFEReyfQSgYFStkSw3IFrlW6eNK/xKLHsqaB0XR5CP41AidAQKGpcOD1TpsfXmWNMAGujlH
	oJPZ3+0V9kkuduBhrTpPjJ0z8TXpLv7FT/4s5zQq0VxQsJB2XB6+UTErpJHKTHrj0Kv2xGVvf/0
	qmSaFjRo60C1WorS60WAvd6mKZfdWVvYQvNTCvkdBXDe8EOIUQSqreY5Etkvnk8WVmn1ceOwHJW
	1WbYtl9Gv1XL9fC9OFMCJMBqU44XnxcgVfhBEyGOo4tynnNRl0RRwcX2d61gc7I=
X-Received: by 2002:a17:902:d2c1:b0:2f0:53cd:8789 with SMTP id d9443c01a7336-2f1ba0c8bd1mr107495555ad.21.1796669808447;
        Mon, 07 Dec 2026 10:56:48 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:49::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fa36fsm54397305ad.25.2026.12.07.10.56.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:56:47 -0800 (PST)
Date: Mon, 7 Dec 2026 10:56:47 -0800
From: Joe Damato <joe@dama.to>
To: =?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>
Cc: Michael Chan <michael.chan@broadcom.com>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] bnxt_en: Acknowledge the NQ before completing NAPI
Message-ID: <axcBb2OsjXP8GBym@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	=?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>,
	Michael Chan <michael.chan@broadcom.com>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
References: <20261203112343.3524699-1-bjorn@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203112343.3524699-1-bjorn@kernel.org>

On Thu, Dec 03, 2026 at 12:23:39PM +0100, Björn Töpel wrote:
> On P5 and newer chips, NAPI tells the device how far it read the NQ
> with a doorbell. Currently, a poll that finds the NQ empty does so
> only with the IRQ re-arm, after napi_complete_done() returns true. It
> returns false while busy polling or deferring IRQs, so a NAPI that
> completes without re-arming never frees the notifications it reads.
> Once the NQ is full, the device stops notifying of RX and TX
> completions. TX times out, the reset fails to free and allocate rings,
> and the device stays down.
> 
> Acknowledge what was read before completing NAPI, while the poll still
> owns it. In IRQ mode the re-arm follows with the same index.
> 
> Found from the console logs of a BCM57504 in real use. Normal traffic
> with deferred IRQs, e.g napi_defer_hard_irqs 100, gro_flush_timeout
> 200000, lost the device in 19 seconds at 0.1 Mpps of 1500B UDP to one
> queue. Also seen on the WIP AF_XDP series running preferred busy
> polling. Both pass with this patch.
> 
> Fixes: 0fcec9854ab4 ("bnxt_en: Add new NAPI poll function for 57500 chips.")
> Signed-off-by: Björn Töpel <bjorn@kernel.org>
> ---
>  drivers/net/ethernet/broadcom/bnxt/bnxt.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index 85ce4b2e297e..9f8ceca047f7 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -3419,7 +3419,14 @@ static int bnxt_poll_p5(struct napi_struct *napi, int budget)
>  
>  			__bnxt_poll_cqs_done(bp, bnapi, DBR_TYPE_CQ_ARMALL,
>  					     budget);
> -			cpr->cp_raw_cons = raw_cons;
> +			/* Busy polling and deferred IRQs keep the NQ disarmed.
> +			 * Free what was read while the NAPI is still ours, or
> +			 * the NQ fills up and the device stops notifying.
> +			 */
> +			if (raw_cons != cpr->cp_raw_cons) {
> +				cpr->cp_raw_cons = raw_cons;
> +				BNXT_DB_NQ_P5(&cpr->cp_db, raw_cons);
> +			}
>  			if (napi_complete_done(napi, work_done))
>  				BNXT_DB_NQ_ARM_P5(&cpr->cp_db,
>  						  cpr->cp_raw_cons);

Sorry, missed this patch which solves the same issue I am trying to solve. I
said I was going to CC you on the other thread, but I forgot to (sorry).

Incase you wanna check out Sashiko's output for my patch (esp the high report)
check [1]. Not sure if it applies to your patch, but I'm gonna try to test it
later today if I get time.

[1]: https://lore.kernel.org/netdev/20261204200334.2294555-1-joe@dama.to/
