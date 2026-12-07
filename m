Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674270;
	b=PyUSVAPO8VcPo1eTHwDaVcDIHQEFA4+7OkBrxmfNP2dEoYESSTEeKhNPhSlef6RZJoRG
	 lTjf/iQ3oqqxIGhFakZVE6QAbHhJ0E5g3Gb8fvOqvZp63pawPi60TjeqFdz32nBIcBcNC
	 tYlFvNIx9rYaU8WIevg+0/SZ4nPLMn/Il01UduNSVC6ErJe9wLU1r9wogHDBO5AJu4oqM
	 j7RMMpJbsq2YXI0hkq/BxoBLXXRZwvbvns66EiOijM1DYT3rRj5kaFveFa8fdvadj8vXJ
	 HImhSzJu3MP5xBaSil0LmBYq50B2x+OIXFue2WoOcuv6sxcKRkMiZwNN1Iqp5v1p6TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=w52G6/weaDNE5idOXW8NT1LxbUyqqngBKk3LwrxsAuw=;
	b=LlY59DtF7u7toWQJ2YUliT5YtKxhtQxGhaq7vaytdISRMK92So+Cve02Kur+L+surSpL
	 XRXMjTylg/TAJuYJ/RgMJHVaVKOhfajUMK2yvRGpozRG2VLSQi58QgKezjt6WwcacVMQw
	 ixtI8jZxIoyAiLWwaJj6s5IXp8Z5EsqWPTO7ZzfPffbYSZMCSjSplS4Wp3SoG6Ji0v/P5
	 JqKwDsYdemZZfCQoyCxfwjyxPR6as/I9WlrfJt/12si97pW1cKCRPvG8twIJOp5x5tSeA
	 K4kMD7Zu37PPstxF27gE1KBY+A1iZSz5TVKMwXPr31+Zl/7yCdfP+WQ5K4QiCnLG5Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=emPKkzEh;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B53606A684
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 20:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B53606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=emPKkzEh
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f03920c477so33239675ad.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 12:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796674269; x=1797279069; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w52G6/weaDNE5idOXW8NT1LxbUyqqngBKk3LwrxsAuw=;
        b=emPKkzEhbp6fkm2a6aWTBj2eLKEql4R10hst+8gXnFBXm7maY9SiNdAioZ0jEMtgGL
         z3vOHsLk7pUAZ/atx90k0re+ppa7KsI01KdiPwXDvJWwGjvo5aHTj9AZyw6Qd4PSGBNv
         UPs1KIwgGvTbcRXAa6YRI5t5GLxrV/ddeYFgINxv2aN1iMfZ7v7j/jOiRq+riHLppHFj
         /kzpRJjkYTaDpoZclg5MHb7fmuEouUaP4NSM9zQv5ktKbTjzGoBRYeeZJ0zP0L9gCIoh
         TkXJHqzo74thd6+SxNVCPHp550Wu/0ZYIPS51SjSneJAErEdjyGoads2GkcTH16ph3Vg
         +znQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674269; x=1797279069;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=w52G6/weaDNE5idOXW8NT1LxbUyqqngBKk3LwrxsAuw=;
        b=DoocqkpZkPpM49nrUzgdBEsdz+gJOXySFFyDNq7dBfsM/yFgn7YBDxLWa6OROVsf26
         yoZupezsOfGdaKEwnTITMHUo3cOWf99lU4OR/Jbc6yB4KWgM+Kl9+MNLIDUVFpMeBM6Q
         IBcgxwsBfEd85jRqrN0OOEhHXYT79JmyqTw5axefbY866/UU5jxYTozmowVHu+ZFpiOv
         SCab44XGXe9k1dRw0w+RVN965y1cJnmS+PxU3VhTjKBtHluuH8XvFWLs3XOMed0XuDUf
         Adc4wp2TCi3cJtYoN18UVwEeQda1J0E1bHZ+j7/FB3bJjntYJdW7PAB9QGh9VBwhJ26/
         efUA==
X-Forwarded-Encrypted: i=1; AL+hErFUNqUyGI+xg1dVU6AhRY0LCK4xdqhRqMT0uT1zMVkihjYXcPnG4PouvcW4s8kJ/Y5HtVpq6Ag=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvvVsH3qQPjYfkB8yzPnBz7YjIrQx5QDQWMo8GAwAuj7J+PCk2
	xKz9c+ed9UkAo/1jG9QybJjiAhyKAq14mNG89PpcCM6vcAF5b2FV/dgUcC2Bx8F7ELk=
X-Gm-Gg: AZFdTZfoICkV1LJqIo5TDBPeTJn7aKmsHg9Kp+tetwuESGoyMmPrbE29PVwo3tYaspD
	adFUBmRtHhQCUyEUImwO6sNJ6GKwhvcP/rXme3+uKpg9l2NVAvmOvpkaYlSM9jTL/QpT4wChELA
	LN0E22TS0YFRxnr5nWk0ZHEqMrYXQgu+LFUTSimarVsB3g6IGuahbbnzkgyrM8wljWxugls1wnn
	X9smDBPQO/jpzgvLXfdHZ2XsM79KcZP3Iqh5WUDXHP8K0QFxOQkdpY+OcDj2eZl/cpVSHb11dQ9
	UbsjwTpzX2jpELOYeWoo0gm77FaSETdLYPRUejTlGMc889C3sOcnJwPe1dJTZx2sWOklSoGJvLE
	1lxDi12VdIF9Q2RZ6mOmGeN0WyeP52EEXz48y5b232NXDq2YqchPy1pP6i16t7ukNx9YCEiP/bc
	ffnk1Ka+sPePAlhtUWGQhDrHWHMe1mfK4J0WxEYv6PeN9t7kQDvdZJSW6kYUl6tJK2pC/LT1C/F
	CAOOR9nRiWGeHEGwbEkat+vDg/hj9PTXoADU1tSHnFalZMd3ONkQFV7t1qw4OtyktrrXujtb/q/
	WgLcprcJkrbPogqz4Z2ZZvAffODYUWS3i8KI3aPDJA==
X-Received: by 2002:a17:902:ce07:b0:2f0:5bc6:6bc8 with SMTP id d9443c01a7336-2f1ba16f8b1mr109517295ad.25.1796674269574;
        Mon, 07 Dec 2026 12:11:09 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:5a::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d69aa6b1sm15355945ad.24.2026.12.07.12.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:11:09 -0800 (PST)
Date: Mon, 7 Dec 2026 12:11:08 -0800
From: Joe Damato <joe@dama.to>
To: Michael Chan <michael.chan@broadcom.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org,
	pavan.chebbi@broadcom.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, bjorn@kernel.org
Subject: Re: [PATCH net] bnxt_en: Fix NIC lockup caused by stale NQ consumer
 index
Message-ID: <axcS3PIG2NJuo/8H@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Michael Chan <michael.chan@broadcom.com>,
	netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org,
	pavan.chebbi@broadcom.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, bjorn@kernel.org
References: <20261204200334.2294555-1-joe@dama.to>
 <179650142046.3148.16138117899076184982@kernel.org>
 <axb7NUUCq8cjf/BG@devvm20253.cco0.facebook.com>
 <CACKFLi=kCau+yvw9aSoEwyCYbbDG9bgCKSWRnJPSEAujg-ZxHA@mail.gmail.com>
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
In-Reply-To: <CACKFLi=kCau+yvw9aSoEwyCYbbDG9bgCKSWRnJPSEAujg-ZxHA@mail.gmail.com>

On Mon, Dec 07, 2026 at 11:45:43AM -0800, Michael Chan wrote:
> On Mon, Dec 7, 2026 at 10:30 AM Joe Damato <joe@dama.to> wrote:
> >
> > On Sat, Dec 05, 2026 at 08:10:20PM +0000, netdev-bot+sashiko@kernel.org wrote:
> > > [Severity: High]
> > > Does this new branch also run from netpoll? If so, can it leave the NQ
> > > disarmed with nothing left to re-arm it?
> > >
> > > poll_one_napi() in net/core/netpoll.c sets NAPI_STATE_NPSVC and calls
> > > napi->poll(napi, 0) for every NAPI on dev->napi_list. That includes
> > > idle ones whose NQ is armed in hardware. It never sets
> > > NAPI_STATE_SCHED, and it does not schedule the NAPI afterwards.
> > >
> > > With budget == 0, bnxt_poll_p5() never takes the budget exhaustion
> > > break, and __bnxt_poll_work() does not set has_more_work. Suppose an NQE
> > > is already visible, for example a TX completion for netconsole output
> > > that landed before the MSI-X fired. Then raw_cons advances, nq_moved
> > > is true, the loop falls into the !NQ_CMP_VALID() path, and it calls
> > > napi_complete_done(). That returns false right away because
> > > NAPIF_STATE_NPSVC is set, with no reschedule and no timer.
> > >
> > > The new else branch then writes BNXT_DB_NQ_P5(), i.e. DBR_TYPE_NQ.
> > > bnxt_disable_int() and bnxt_queue_stop() use the same doorbell, through
> > > bnxt_db_nq(), to mask the NQ on P5 chips.
> > >
> > > When poll_one_napi() clears NPSVC and returns, the NAPI is not
> > > scheduled, no deferral timer is pending, and the NQ is no longer
> > > armed. RX, TX completions and, on ring 0, HWRM async events on that NQ
> > > would then stall until the TX watchdog resets the device.
> > >
> > > Before this patch nothing was written on this path, so an armed NQ
> > > stayed armed. The comment above the write also assumes the NAPI stays
> > > scheduled, which is not true for netpoll.
> > >
> > > The legacy bnxt_poll() handles this case explicitly: it re-arms with
> > > BNXT_DB_CQ_ARM() when budget is 0. Should bnxt_poll_p5() do something
> > > similar? For example, it could issue BNXT_DB_NQ_ARM_P5() when budget is
> > > 0. Or it could avoid calling napi_complete_done() for budget == 0
> > > altogether, as Documentation/networking/napi.rst asks.
> >
> > I think the above might apply for Björn's patch which was just applied [1],
> > but I could be wrong (added Björn to the CC list just incase).
> >
> > Maybe Broadcom can help: does a P5 DBR_TYPE_NQ write cancel an interrupt
> > that's pending but not yet sent?
> 
> Yes, I think Sashiko is right.  BNXT_DB_NQ_P5() will disable the NQ
> interrupt.  So netpoll can leave interrupts disabled forever.

Thanks for checking.

Maybe something like this might work? If you think so, too, I'll send a patch
to net as a fixes for Björn's patch.

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 9f8ceca047f7..9f16d71caad1 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -3427,7 +3427,10 @@ static int bnxt_poll_p5(struct napi_struct *napi, int budget)
 				cpr->cp_raw_cons = raw_cons;
 				BNXT_DB_NQ_P5(&cpr->cp_db, raw_cons);
 			}
-			if (napi_complete_done(napi, work_done))
+			if (!budget || napi_complete_done(napi, work_done))
 				BNXT_DB_NQ_ARM_P5(&cpr->cp_db,
 						  cpr->cp_raw_cons);
 			goto poll_done;
