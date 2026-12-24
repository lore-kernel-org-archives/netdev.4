Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798135873;
	b=UagTWR5vpLDf3/ieMkBIwEQ3cfmumCEko3CiVT/ZoGK5l37ww97N+bpKmTLwHq0j1uJm
	 +XpwhJFqTTYyPud8ieLq8xcMi+rpU3A3N5mdUn6iR7BiDQwyvuSXXZBCMog6SJKf1VKHZ
	 1aTpZhEC/alop1s4yMBau9qLHYLmFCFL306AkoeCbe6O+3IIWXNa/zGx8vMEqr+oDP/k4
	 SRhcz/7t5X8b2+v/beq+/oSdQQtpEQkpIERF3GJL64e1RIe9hznp2dynj6DQchJfIQh7y
	 Kl4lMlc0IfVVW484pwTpzawtSb4hISc/3xgVHgjVfznn+QOid12V5XYNU2dDAHaJi0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e59a9hQKdEfV8+sn+PQPxfzkfNVYc65ZAsiWHRmuMgk=;
	b=znpboCPMKXdDhmB/4JTcSYUVx9fY+WnKLzeJC1JPMVa463PfrunfgfnwQPtvighMrgOQ
	 ReHQduGuRXRyxIszkJ2f6iAgpLxeHI8drKCYO1YvwQw2J+svwDcUSoYSPxJL1b86OlAA2
	 yOPdFXYQwUORBCZwGDBKcslpqa6oVoXxsM2NcXBi6J8EqqtnVysTYViz6AgRaYIFArH4i
	 72G0uV37r0QK2qqbkRO4rsWoCIJaZ/lipsAQvt05XvmZP3h4cV475cs34yR7vLnvuzbQi
	 7vvegDpzMzi5JDDs5EYhMFI/eSY5ANrvsJ4xg8PNBdCLHuKSFCHMmqKAfSsr3G4pzvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iL7nv848;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE547606A320
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 18:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE547606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iL7nv848
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b8f37c79b2so30959857b3.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 10:11:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798135872; cv=none;
        d=google.com; s=arc-20260327;
        b=qwjkq7kxuR5GlexH6fZpffbIO1EZs5SzZBW2WLKtvbFzbT0M1n2uqCpe7hDiMb+WOq
         rd954/H9L2voTw19n4N6Pu5dTDjbcsVMCk18Ja2jp4OYNHtD2KOrTuSsv6a+SaavLBQD
         AIh/F2MZGQbv7K1FcDpyBgLsUrYn3ylwTdoyESYh2F/11Cwraex18OibbiaH5YaqJD4s
         WyIj/D+GlPBG5sb+zwHkp6NEliINUlHoQsTIdEEI9FvH4fBdf86Hr25OiYqhYNjlFheC
         zu4Zg5Y4WeuwDcnnqce69sPiUo+pcc9wLdWeflBboUCOHGsGZfTogkT+0xMx4GZAzBzo
         c45A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e59a9hQKdEfV8+sn+PQPxfzkfNVYc65ZAsiWHRmuMgk=;
        fh=WH6wvjL1IaUXTNlr7I+ocnugVip7hQaBKqb1kZ2xERo=;
        b=fSn5gW3xI++l1lHKHoGmgcW23KJZA0KaedHRng216T24+ArtS4tw2Mf2AGQQUki+/X
         O3SrLbe5TznnF2qP1QeoYc0h6PmAG/lsgFyMqZM4XJWti2z05Ulj+IiQ4NP9a7qMeN6s
         nxHNlD/KnUpTtJoH8duI7Yi4dTXA+Wqulu1v4BHngo8OtmcmcLlw6jfsNF+YTwzf5o+T
         Pu7Hhtc488/umt9X6Hyu0Uigu178QlA9+ifCu4pM1SktfLvLWbdTCF2BVjOfjAohF6lm
         +DJntbdmuqng+ILgVAqFtfa35JbL4oRk6qf3vDsbt+8Mg+LjLCI449guQBYC6BxihVli
         gCtA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798135872; x=1798740672; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e59a9hQKdEfV8+sn+PQPxfzkfNVYc65ZAsiWHRmuMgk=;
        b=iL7nv848tueVXtia8tjMAJmSYGP4hgAN/HwTVUa95Q663L4Ber/ph6fecsneuxiM3Z
         OtXWEEUOMTFcOwMkpU7sN350in98CuQQb0nv66TgKbKfTTneTPac1bCIzIc1Tz5uIOAh
         m3Qys/vaBXBIc6UQUVbNBMStbQ0eV+FexANd2/bl6B/bjecin8nkH5gYLyPxvFtNe8bA
         rY4gosiqxXDaUIMqu/aYu2QzEAZuVYd6mkI3lrGIP1qK3AHZqHhWmJJ7DEk6gTpr3whK
         PQYwo2HYjL5grb/9zd71/qNRw7f9YvSl9vzGM+okuN+wOC+zhWNO9evzIFS1aTEWSohU
         nA8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798135872; x=1798740672;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e59a9hQKdEfV8+sn+PQPxfzkfNVYc65ZAsiWHRmuMgk=;
        b=rmQUKlo/mC/0kxjjUCTg4ikWroI5A294AKHgrssOrvxRRp5ZIyrOsofzOhrzFmuHVn
         jlWe4sLa5MmA33Pmo8D7fhxoupK230Ymk9hirSas8CErGcLJIKoVpv1TM+loBAT7z1lA
         cR3xFbxDkFwIiyu0k+wd4c1GtPAEJ2pEQjwUVZAhEpJqLS2dy5ScWlRXRfTBlKbHvGhu
         q0LYEARGRCKwnOWflr8tGz/4IPfb6iXY6vwwX10v298Q1GFsKc5VK5pKQsVLDHafhFTK
         SMJ47xAGKkXP7P6KCrpteDQU6Egv9Jb1Q3fl1cSvuizL3cCBzGTwnVN7V3Q/jZzVwh5k
         LB7w==
X-Forwarded-Encrypted: i=1; AL+hErEAYySYFT/MJmpYLOIvJlDET80AaZzPEcPeNQFlrmohXS6iDi1Q0SOVKY8SNCrQZto2K2bVw+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh5aVWF68nxU/bPNe8Qu4XkBdnhHLcUp5fOjVqaoansxw+kjiS
	pebopPXm2H/xJtYnlK9dyHrYMeypcbi8QK1c8bkznEY8YjhkivYOSaTpvJ9N+Y6rfQvb9ifbI1t
	yj59eM/1CmMtUK626E7IJA6moJJzAEGQ=
X-Gm-Gg: AZFdTZeFVS5/2EhzjNdWIgB5FptAV5334FYRbpGBLD/ZJrcTSUvBei4syV4fr/AvOjd
	g75C1jzEV/8AvBLjhCmao9vwMO1NYV3xoZ4rX7j5d3Ztx0g2funYys/Ik2ftAAo+JHxi7nljxu1
	03F9quwtkF1J+arqXBa40mIgSCOYvHkQCo11s63+QlK4Rr86FNmeSN857W0kqOdv/ypS3qwam33
	a3kiGkMN3RUVjzqNbpiD3cFwsCM4g6EV+RgJ8eANgltut747IV0SgjNL0Dg/SS2+sVx9h5uVgTN
	swkIdeN1eq1rXJ0ofzHxG2HresMdxITbI7fxSNgm0KipZgApHJepxRfhsN94PtthOuar/FEspEJ
	RBMcX7Mhh8/8XP6PMKkCITSywytEVvF1wStItF5UFeHtQjp22b2mgPvOC1URNom3Znxjzi7Igkx
	wptYyuv2gezPXfdLc=
X-Received: by 2002:a05:690c:3349:b0:8b9:cc9:eb1f with SMTP id
 00721157ae682-8b911a7829dmr37110537b3.28.1798135871788; Thu, 24 Dec 2026
 10:11:11 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223190050.2063989-2-bestswngs@gmail.com> <20261224053439.95347-1-mjambigi@linux.ibm.com>
In-Reply-To: <20261224053439.95347-1-mjambigi@linux.ibm.com>
From: Weiming Shi <bestswngs@gmail.com>
Date: Thu, 24 Dec 2026 10:10:35 -0800
X-Gm-Features: Aa3M54p22imoVNrOfbQUwTkMzv2Zev3m3ym1PmusVRAE_-onK00YXBYJ2lbnR9w
Message-ID: <CANgPUi3y2Y2wGyhdNnYu0rSTF7z1KL6t3T-jvLmgeVBotgV0YQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net/smc: reject CDC messages after connection teardown
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: "D. Wythe" <alibuda@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>, 
	Sidraya Jayagond <sidraya@linux.ibm.com>, Tony Lu <tonylu@linux.alibaba.com>, 
	Wen Gu <guwen@linux.alibaba.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, linux-rdma@vger.kernel.org, 
	linux-s390@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 9:34=E2=80=AFPM Mahanta Jambigi <mjambigi@linux.ibm=
.com> wrote:
>
> On Wed, Dec 23, 2026 at 11:00:51 -0800, Weiming Shi wrote:
> > diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> > index 32d6d03df321..499a2473b79b 100644
> > --- a/net/smc/smc_cdc.c
> > +++ b/net/smc/smc_cdc.c
> > @@ -428,7 +428,8 @@ static void smc_cdc_msg_recv(struct smc_sock *smc, =
struct smc_cdc_msg *cdc)
> >       sock_hold(&smc->sk);
> >       bh_lock_sock(&smc->sk);
> > -     smc_cdc_msg_recv_action(smc, cdc);
> > +     if (!smc->conn.freed)
> > +             smc_cdc_msg_recv_action(smc, cdc);
> >       bh_unlock_sock(&smc->sk);
> >       sock_put(&smc->sk); /* no free sk in softirq-context */
> >  }
>
> This closes the reported rmb_desc UAF, but the failover_validation path
> still bypasses the new guard. smc_cdc_rx_handler() calls
> smc_cdc_msg_validate() directly for those messages, and that function can
> queue abort_work without checking conn->freed.
>
> In the close path, smc_conn_free() holds lock_sock() and calls
> cancel_work_sync(&conn->abort_work). If smc_cdc_msg_validate() queues the
> work before the cancel, the work can be cancelled without running, leakin=
g
> the sock_hold() taken in smc_cdc_msg_validate(). If it is already running=
,
> smc_conn_abort_work() blocks on lock_sock() and cancel_work_sync() waits
> for it, which deadlocks.
>
> Can you cover this path too, or clarify that it is out of scope?

It's out of scope here, since checking conn->freed there still wouldn't
avoid the abort_work deadlock. I'll clarify the scope in v3.

>
> > Reported-by: Xiang Mei <xmei5@asu.edu>
>
> Please add a Closes: or Link: tag with the report URL here.

Sorry, there is no public URL.

Thanks,
Weiming Shi
