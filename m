Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796941735;
	b=P9r1m4QmdYsa2V80N8ZCnIQ5IXqYwgUVtQYUyd6Wq345DJwOZVKWsnvM3rz4ejNrmEpu
	 u2MSlctpLdBo9yLFd8foar69yHqiFrwfRn9W607Bwrtj4pLzvJZY7w8xvYgDaRiFuR9Bu
	 wGVHY3m2YWZ142osFClr/O+ddjd61AwldwE5Ey/QMrzUNsdc8etSlzWJIJt3NLwf8nPTe
	 bldNyhBniEtrYo5d0FZyXuY4i0xzlz6m+XQGq2Wo9ezePCKX3HUFyMrPrUGy+hJFnEgWd
	 Qj/tkzjOwVnFZejWmCfKJuLoNWThjC4CxKIvDO/MV/0Z6zvzt3wKSN7tRmcrs7q5B3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qt3uDDbHNG+FaXJ8EpMt5OC3as06X8e24jD9/LhnDIE=;
	b=y7sFCcEprEfhbbCBRBRTYaFqGJv2KFajJnJ8gj85GW7Yh6eYkyqq23nxJCb49p80sYTx
	 qhgDeTAK3+gVFjR5Tg+veJKYol28Lghm9RX2K0lgXJXCCE92pSMEyPc0o1noKjvHBXhml
	 4rrhNrlLg8idYM8ubA0YKMYaTD44ZHSLI5lb89G4BzH5WXSD/bmcy6LaA5cOCqBBQlhkI
	 /VNBIEyTk0edJxTiIFxDcNTNmjZzCL5W+KmKwnrqiNBlH3RXS1YKJr2A9vrZP2zoL7R0X
	 fXR577kDQ37ufJquVh98QN2lbQsM875n762NpSRyPMuUAriHKAIWdfXLh7IFEH06POQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9a8EXUA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87763606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 22:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87763606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9a8EXUA
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5578d07096so11791766b.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:28:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796941734; cv=none;
        d=google.com; s=arc-20260327;
        b=bhc55DUzYaGtKowicCAUkn3LnTkCSkKnQEIhYMOAOXH0sULJ6YrVBAiC6ouyqZMK0Q
         qy2pWENl91pLBzvYOl8Uurfky+Mt/v7plYHnVUJH8p8l1Rv0HgYzMaE7ZvnKbhC7ZDdb
         HE9yMISRQugHyBa/4v6uC/EkEtyBpRy/tliSbFO7CY3NMjovvTvSSATmfIxTMveNxCcZ
         iu1eky5rqpeEWpiqrvZM0XA+dH+EY6faOLQQggqKiAbU35IqKZNtAqepeN5/+rFUMJNI
         JXGQh4qd78fE0J1xbbciSqOAWsUbQiSK26TXLixXg2UN72/gP9Vt6GirzIgWZ2qR/aOP
         Z/CQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qt3uDDbHNG+FaXJ8EpMt5OC3as06X8e24jD9/LhnDIE=;
        fh=3fJpA+Pk8Q+t1Ch0a2ZXl7bM6pm3HXO+2q/n6pWOu5s=;
        b=TuTUJ0bFKpNiXvJykihWCPews+KwhmWp49KEc00qNovk+LTO/7KJq7+EKzxFqrCO6+
         ZvJ6Ay5/7XTYXU4HGvZztnw/0eyHOJl8Wt1xB7LTk5EltI1Fwr3wd9mEJAy/C1DrGfEF
         HJr+InySWXrQnqS5P3VO9+gQ0J5Ak2/HfuqZ/M/LS+yAIfQZp96AtZATbR7PSY27WbeJ
         kH530/62EuW4nnrwanFX+PpegcM6rKYAlfI0m2pSrDOGfrCgzdoGcRFCnhMWNHlooDgY
         zyXPY3DqNNvryjEiPr07O6qKFNUELejiFpVIRu5DmaGvm2UcmcRmT4tPyxWpjDBB050t
         2R+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796941734; x=1797546534; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qt3uDDbHNG+FaXJ8EpMt5OC3as06X8e24jD9/LhnDIE=;
        b=i9a8EXUA1draTUV5stET6f7fg3o6SXFVf+/FFJI+SrbCvjGSmmSMDfdKnpzKxsEyj6
         alg20vpUXdPDKYUS+kDLIJR6eDsHQ8RJeQo0Zo9Tgq1IQYRk42lYT5zW6/iDYPUdASyx
         Nw6H8VTcLRC4kdsco2/uaF8AuuCwusGofn+MINj/SpMuGk4eFkPydCvvHp7XFYoObgbL
         TuHPDSgbiSJQHcLaoMZlwEfCoFEYX2jjwS1P4YOvwp0V3M3NCsgZ5parCEG5Vvh1KvvA
         D3G/7Js23nd5+nyas7Xf8nGaTXmuJvNPj3TdrVr0Vb7l2c7wHeKeL9GOVXCqvS9H9Lwl
         75Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796941734; x=1797546534;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qt3uDDbHNG+FaXJ8EpMt5OC3as06X8e24jD9/LhnDIE=;
        b=LiEHBlyICnWp17bplpgmO9C5ysHj80Svakw4CdeLtTxYob/nnsvT0l8ylEm/y5rbG6
         zl6tD0PAE9RssqmeErxadOn/Ec5pn+iOK6sMcUMFkb1lWtdTUHy/XE2eQTuoeoTGD3y2
         rV8eYxo7vRmwHT8Sx82TIZJIudh4Qh5ax9PVz53FaPaz6RmSb92zbrwmlH1JjjggcOhe
         BCCugVFUgHb0kVAZJHRzVs6vzQ4NrbZxaz3UF0hRuq4gPzAt4Ocx2v9DtGRaDCybKL4W
         9/YItUAbSuSwfOHU3I2cCIktBclSQrsBHMgUl5M3H3/hD8IasC8mnKdDHFkVg6tc8Qzh
         9KEQ==
X-Gm-Message-State: AB4q+uHO2NyjAbnW99tU5MH+FVDITa7MmWdCB2bnU++LPrRjBWv59Mfv
	2yFT9K6rR3wErfgesoFTntRiGXITKRyyre1UPEB/EYJPjjZnCFB+Yk5OPfqfylxztp5uQ3ZIKG7
	coShY+g//mw1TWdys5HMIfLbx1+Gj48k=
X-Gm-Gg: AZFdTZewYOduCHiqatdX7G1Hycp9OS+KK7OnIEdmzO3hxp1WYB9+rQh2lbo/WdkjIUe
	Qk+3jvSKAfLNLIukU22Zf3yJl/XVfeEvfRtWI5kXi7CeoeI7nJu3LMQ4IUBF+aVkGwZ6XlivVLZ
	zdbo6KT/yPaSnabVAZjw0j4Wm5Utxh3Og6txGOBWwrPGgdi7HKPyqUiVNbxkd2maWP+WdtFrYOF
	vgpNLgylBBt2MUMKWlg9hR3MYB4TdvnXu8Htp2bqV8pioDf4pgR6bc6FAOXs4PnjZNweCtv2ZR5
	eQ6/izicI6c8RDC79VNlMMTmnOpl1zS0NQEb1aAQYfePmmaE8N/TxRWL81wnGaKCSMnXJrW00Kz
	XkhmuGyNUq5+WwDKjz3RTKMf3AjTtF/S0ieOjy0fnyoc3ewkpUxl2aMyC2kJTlL9sVVls8Htx5O
	2KNkJXhajimVp9FFUnIqhlY48=
X-Received: by 2002:a17:907:3e0f:b0:c55:47e4:6873 with SMTP id
 a640c23a62f3a-c55d2ba88edmr22394266b.13.1796941733631; Thu, 10 Dec 2026
 14:28:53 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204185640.2332668-1-linmag7@gmail.com> <20261204185640.2332668-2-linmag7@gmail.com>
 <3dc7cdea-5cf8-44a9-80ab-f3b27d5f0568@redhat.com>
In-Reply-To: <3dc7cdea-5cf8-44a9-80ab-f3b27d5f0568@redhat.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Thu, 10 Dec 2026 23:28:42 +0100
X-Gm-Features: Aa3M54oEa6y_HNvVJNWzV65sfb-QJogEzMVetGiFrcdraapqxNBk0BLwjLhVyPk
Message-ID: <CA+=Fv5RpMngdH=viExFGEOWt+DAOYjaO5NUYog9w8RKWrEeuWg@mail.gmail.com>
Subject: Re: [PATCH net 1/6] tg3: defer reset work when RTNL is busy
To: Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, pavan.chebbi@broadcom.com, 
	michael.chan@broadcom.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, 
	Prashant Sreedharan <prashant@broadcom.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paolo,

On Thu, Dec 10, 2026 at 1:44=E2=80=AFPM Paolo Abeni <pabeni@redhat.com> wro=
te:
>
> On 12/4/26 19:54, Magnus Lindholm wrote:
> > Close and suspend cancel reset work under RTNL. If the worker waits for
> > RTNL, the caller cannot finish canceling it. Use delayed work and retry
> > one jiffy later when rtnl_trylock() fails.
> >
> > A driver audit with Codex identified the lock cycle. The reproducer
> > queued the worker under RTNL and canceled it before releasing RTNL. On =
a
> > BCM5718 the worker deferred and cancellation finished in ten trials. In
> > a separate trial, releasing RTNL let the worker reset the port. The
> > deadlock in the original code was inferred from the locking order.
> >
> > With all six patches on a BCM5718, ring_reconfig.py passed channels and
> > skipped reconfig_tx_stall (no combined channels). Changing ring sizes
> > resets the PHY on this 5717-class ASIC. The ringparam traffic check
> > timed out at 1 RX / 31 TX with a nominal five-second startup window.
> > Peer reachability took 8.7 seconds at that depth in a separate run. TCP
> > then passed in both directions.
> >
> > Fixes: db84bf43ef23 ("tg3: tg3_reset_task() needs to use rtnl_lock to s=
ynchronize")
> > Cc: Prashant Sreedharan <prashant@broadcom.com>
> > Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
> > ---
> >   drivers/net/ethernet/broadcom/tg3.c | 16 ++++++++++------
> >   drivers/net/ethernet/broadcom/tg3.h |  2 +-
> >   2 files changed, 11 insertions(+), 7 deletions(-)
> >
> > diff --git a/drivers/net/ethernet/broadcom/tg3.c b/drivers/net/ethernet=
/broadcom/tg3.c
> > index 95827df4cf6a..86ef8e438988 100644
> > --- a/drivers/net/ethernet/broadcom/tg3.c
> > +++ b/drivers/net/ethernet/broadcom/tg3.c
> > @@ -7238,13 +7238,13 @@ static int tg3_poll_work(struct tg3_napi *tnapi=
, int work_done, int budget)
> >   static inline void tg3_reset_task_schedule(struct tg3 *tp)
> >   {
> >       if (!test_and_set_bit(TG3_FLAG_RESET_TASK_PENDING, tp->tg3_flags)=
)
> > -             schedule_work(&tp->reset_task);
> > +             schedule_delayed_work(&tp->reset_task, 0);
> >   }
> >
> >   static inline void tg3_reset_task_cancel(struct tg3 *tp)
> >   {
> >       if (test_and_clear_bit(TG3_FLAG_RESET_TASK_PENDING, tp->tg3_flags=
))
> > -             cancel_work_sync(&tp->reset_task);
> > +             cancel_delayed_work_sync(&tp->reset_task);
> >       tg3_flag_clear(tp, TX_RECOVERY_PENDING);
> >   }
> >
> > @@ -11262,10 +11262,14 @@ static int tg3_restart_hw(struct tg3 *tp, boo=
l reset_phy)
> >
> >   static void tg3_reset_task(struct work_struct *work)
> >   {
> > -     struct tg3 *tp =3D container_of(work, struct tg3, reset_task);
> > +     struct tg3 *tp =3D container_of(work, struct tg3, reset_task.work=
);
> >       int err;
> >
> > -     rtnl_lock();
> > +     /* Close and suspend can cancel this work while holding RTNL. */
> > +     if (!rtnl_trylock()) {
> > +             schedule_delayed_work(&tp->reset_task, 1);
>
> Trylock on rtnl should be avoid.
>

Thanks, I reworked the reset worker and device control paths to use
netdev_lock() and dropped the rtnl_trylock() retry. The worker takes
RTNL only if a failed reset requires it to close the interface.

On the M3000's BCM5718, the worker completed a watchdog reset in
370 ms while another task held RTNL. Close and unbind also passed
with the reset either pending or already running.

Thanks,
Magnus

> I *think* that moving all the device control path under netdev_lock(),
> comprising the reset_task(), would allow for safe cancel in tg3_stop()
> by releasing and re-acquiring the netdev_lock around the cancel operation=
.
>
> /P
