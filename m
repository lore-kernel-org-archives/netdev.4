Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668216;
	b=OyCdnY2AXp13s4raH4CGI+tJjS0SoalFilDAcV5JC5esBfPEhYJ+VPHTQ5hxSY5//lEQ
	 SKw3Ns6hylvlf11ps2R5tfUMHXcGXJQgS4uJHiHlpnhvpHQqRtL2MaQP9qNlhr4UemJH6
	 4MPJrfNmHQ7AZo37BGPdpG5iEH2vRglQx+ZCieP0ExxvyemHtWJhMYwaK7n71PLqGV6XG
	 wKAEnVl+8P83DOd+nsn0XN3zEPobUp9dN6mqmP5Gsf0yJ2LTR3Z4puRL+Hjx0zRDO8FHd
	 72ztiqGh2YYiIEKg1J6O0eKRSFeX6OcAslOMYsecVtyfncVql1iEiXqkjs0ndCU70JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=WMDlMA8dTEVMqN181hJjC+cHCvc5vGPZYm07wZFNjPE=;
	b=0Dn619vsgiK8N6GZJ2Pvz2/0mUYCukehbL9MCfmvWjwjBOqv/chR580499Dad9/A3OBn
	 bDcA7m0h9SWXXWu62RktKU1B9NO2oc1a7Nfqn5HWYcTtDA39uXys4yqawW7kHexTszM1H
	 y+A4NtGhzEPzZJpb4e2Jdgw1EbrrpK6YA6TVra/ZjQy+zMH3hwS+tdyOSNBiC4ww9GuF3
	 TgyTvAe+PJWnu2TXFsxsWxticknR2cf8Wm4/u6n1vj5J+/Pxvrd/5CNlypbDkLu2Z9FBd
	 kPzun2WvgCSDOC8hlBKQ0BZ30mBatyB/ZVb9VElappm3rdx/62lA7crvjw6cJ3xRO7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dKCfjxkT;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEBEB606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 18:30:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEBEB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dKCfjxkT
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso637232b3a.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 10:30:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796668215; x=1797273015; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMDlMA8dTEVMqN181hJjC+cHCvc5vGPZYm07wZFNjPE=;
        b=dKCfjxkTwQJbEfk6XqVDsOUxj/ufy5yT6H7zENEJhW5hrV/IwTJIl7q4WGfrc/CE4z
         jFUlTRmR4hDuSDh/I92KygnSiszLeKzj/4KxqbQjOf1dXhQztZJzCm8hFXj9X7nr7GxN
         kZJGxU8iV1r6Ib2KEQbvpQmyVizjJjcGsJv5zmPPwqRoLyAlXo6+P875ASbLl7OnWPGs
         2Ua9iwZZVd3E2C6qZoLXbTEuJqE5st8Z7ey0+d0tp44kHyXbJU/pDmSrtmF5hU3FKJAs
         0zbvqOBVC2fKjpRLKrmJMkD8Fs4uVXJbVKLDNnBxVFUp6sZGwLuz8Qt2TSsTv7MrYTE1
         Kffg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668215; x=1797273015;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WMDlMA8dTEVMqN181hJjC+cHCvc5vGPZYm07wZFNjPE=;
        b=r/uSYaTKnmc061cZi3hcZQo0CENYzVPYnI/oCdd5lCETogNaglRkOGFOYIIS1iDfW/
         ALCX01Zuc1ZVaCtDlWpQv97g7Zo2s7eEO6BsdT0rdE+bHxuJ5mcrb5u8/bbME0KEBnqJ
         ZSXvWtcWAKnnbqpU+B9m6nyQPeP0+h7Gb6eQWVgaVv8GRbDaAxyr5OY/aixHCDEgSaOq
         rdXAdhhb4uucjdfEDybErSlaMX09APwOePPfK5hh/S3LEh0ebC3cP6PG6LlsbIGPMBLt
         GWlcDWwoe3VdzCGF7TqHBQO62FnDcAYa2ohiZ6q1tZrnIHexNpvJwyjIS4H2PP2eV+yc
         xWTQ==
X-Gm-Message-State: AB4q+uGyDKCiJQAuVsYota7TC8VTW6ckgcHKqEQ9GjVVCR6qkH4O74Bc
	DJ46wijr7MZ7432x0M8+EeYyeG6szXekBbZ/eTwjwtpMwQvIz2rjFNI6PjkpkvuRQTU=
X-Gm-Gg: AZFdTZc4lFbYr3pjlAIe+FPeM15ybsufwm46wgfFn6X18sf9kaVeP4yJ+rqu1g3u733
	ginVJJ6c1aK/SMwbLadFkior7+fEszhUYBxL7IuCe+xBBTmeyEDTIG4SZduvdm0hrASGFQDBmrf
	M8c9+08M/5lYi5ADWNZm0DmWt6JLoN8b1z4Lhg5wyPfRZh2v77SP79UlZ/jWXzyGdYTJdFMnj8m
	u2IvfIlRND43S61mgrzw4bcglRkW4z5T++TSvVmvvFUmrK4TDRQnquMeIjjT65giCwk77x03WsT
	qk3zfbMppp1tDJzy8Zg8a0g24+P/UCul2Gv9yyyu1frKAqJsYem4gZ5pkE+enCRuAjAif1WIrr4
	vjkDrt0Tzk4A0I7lp3nBa1/CDTdN+nQ4DN71zvT6/nkZZm5NdIGqqYW+Rxl0Fd9yHvuFvuV0LfE
	7SfxKHPfAkul4jsDTgPFR5wjAqUGQTZb0+et2HBzbdmORKaJSmqaHvWD8SntXaywtgDHkzwrQES
	BJ68vvZAhVo8FQ9vgQSpkN1CFJjNIlGAaZ5m8bftPudZeAqlI2JwzztEWVer+DgOVu7c49KPuWe
	k3GRTKiq3x4wCXKnys3eVxS9+4w5kSfknUOjUPlw8ObQp0Yfj1yI9g8Up1c/iZzF
X-Received: by 2002:a17:90b:2742:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b5e0539de3mr10239307a91.5.1796668215024;
        Mon, 07 Dec 2026 10:30:15 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:4b::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bbd4009sm460476a91.0.2026.12.07.10.30.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:30:14 -0800 (PST)
Date: Mon, 7 Dec 2026 10:30:13 -0800
From: Joe Damato <joe@dama.to>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, michael.chan@broadcom.com,
	pavan.chebbi@broadcom.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com
Subject: Re: [PATCH net] bnxt_en: Fix NIC lockup caused by stale NQ consumer
 index
Message-ID: <axb7NUUCq8cjf/BG@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>, netdev-bot+sashiko@kernel.org,
	netdev@vger.kernel.org, michael.chan@broadcom.com,
	pavan.chebbi@broadcom.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com
References: <20261204200334.2294555-1-joe@dama.to>
 <179650142046.3148.16138117899076184982@kernel.org>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179650142046.3148.16138117899076184982@kernel.org>

On Sat, Dec 05, 2026 at 08:10:20PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] bnxt_en: netpoll in bnxt_poll_p5() can disarm P5 NQ interrupts
> - [Medium] In bnxt_poll_p5() (drivers/net/ethernet/broadcom/bnxt/bnxt.c,
>   line 3433), the new `else if (nq_moved)` branch rings the NQ doorbell,…
> - [Low] The new comment in bnxt_poll_p5()
>   (drivers/net/ethernet/broadcom/bnxt/bnxt.c, lines 3429-3432) says…
> 
> --
> 
> bnxt_en: Fix NIC lockup caused by stale NQ consumer index
> 
> When napi_complete_done() returns false, for example with hard IRQ
> deferral or busy polling, bnxt_poll_p5() now writes the NQ consumer
> index without arming the NQ. The write is skipped if the index has not
> moved. This addresses a NIC lockup on BCM57504 with some firmware
> versions when the NQ consumer index goes stale.
> 
> > diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> > index 85ce4b2e297ec..f5cc273b97a5a 100644
> > --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> > +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> 
> [ ... ]
> 
> > @@ -3419,10 +3420,18 @@ static int bnxt_poll_p5(struct napi_struct *napi, int budget)
> >  
> >  			__bnxt_poll_cqs_done(bp, bnapi, DBR_TYPE_CQ_ARMALL,
> >  					     budget);
> > +			nq_moved = raw_cons != cpr->cp_raw_cons;
> >  			cpr->cp_raw_cons = raw_cons;
> > -			if (napi_complete_done(napi, work_done))
> > +			if (napi_complete_done(napi, work_done)) {
> >  				BNXT_DB_NQ_ARM_P5(&cpr->cp_db,
> >  						  cpr->cp_raw_cons);
> > +			} else if (nq_moved) {
> > +				/* NAPI stays scheduled (IRQ deferral or busy
> > +				 * poll) and the NQ is not re-armed, but the
> > +				 * HW must still learn how far it was consumed.
> > +				 */
> 
> [Severity: High]
> Does this new branch also run from netpoll? If so, can it leave the NQ
> disarmed with nothing left to re-arm it?
> 
> poll_one_napi() in net/core/netpoll.c sets NAPI_STATE_NPSVC and calls
> napi->poll(napi, 0) for every NAPI on dev->napi_list. That includes
> idle ones whose NQ is armed in hardware. It never sets
> NAPI_STATE_SCHED, and it does not schedule the NAPI afterwards.
> 
> With budget == 0, bnxt_poll_p5() never takes the budget exhaustion
> break, and __bnxt_poll_work() does not set has_more_work. Suppose an NQE
> is already visible, for example a TX completion for netconsole output
> that landed before the MSI-X fired. Then raw_cons advances, nq_moved
> is true, the loop falls into the !NQ_CMP_VALID() path, and it calls
> napi_complete_done(). That returns false right away because
> NAPIF_STATE_NPSVC is set, with no reschedule and no timer.
> 
> The new else branch then writes BNXT_DB_NQ_P5(), i.e. DBR_TYPE_NQ.
> bnxt_disable_int() and bnxt_queue_stop() use the same doorbell, through
> bnxt_db_nq(), to mask the NQ on P5 chips.
> 
> When poll_one_napi() clears NPSVC and returns, the NAPI is not
> scheduled, no deferral timer is pending, and the NQ is no longer
> armed. RX, TX completions and, on ring 0, HWRM async events on that NQ
> would then stall until the TX watchdog resets the device.
> 
> Before this patch nothing was written on this path, so an armed NQ
> stayed armed. The comment above the write also assumes the NAPI stays
> scheduled, which is not true for netpoll.
> 
> The legacy bnxt_poll() handles this case explicitly: it re-arms with
> BNXT_DB_CQ_ARM() when budget is 0. Should bnxt_poll_p5() do something
> similar? For example, it could issue BNXT_DB_NQ_ARM_P5() when budget is
> 0. Or it could avoid calling napi_complete_done() for budget == 0
> altogether, as Documentation/networking/napi.rst asks.

I think the above might apply for Björn's patch which was just applied [1],
but I could be wrong (added Björn to the CC list just incase).

Maybe Broadcom can help: does a P5 DBR_TYPE_NQ write cancel an interrupt
that's pending but not yet sent?

It seems like this could introduce an issue with netpoll? I'll try to test
later today if I have some time.

[1]: https://lore.kernel.org/all/20261203112343.3524699-1-bjorn@kernel.org/
