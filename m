Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796942739;
	b=dRc1s5b23tQVfEv/y1F0zauMMA+45eFww/8eTOxxtLTkyoSlzzdFWLgfc7TNZNLWtzZ1
	 YdpqcwpUDv8NZJuLDgR23b7kdKnj4LThNSmpB9hEpWWRbPIL+xRv8B2qju0lhBb+QeBWR
	 zCGJ9XicVc+fkHb4QTG9cUeaSXnpcbUa0btvrvBh58Qa+bBE1HoamxJ1gpKNihjNVKKBG
	 nAwlbk2DkpeSPSXAwR95c3EpUB+CIS5ejG0HTU/AO7Gl8yKDvUdW0nLnwtLolb+EBTNlz
	 WHPhzPRmxcDi91O85B1pW6QBW/M+WVdPWHam1Q2xAG+kCXn3dXWsIloev2qfBviEhuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=FUwaM3WwZP54Myy5cFyWvDD+C7x8o+Sw3zKMay09roE=;
	b=bCVvL48zoR3qSQLdjiwsiNG1h9aaTwCBqohtk8Ux8uVMsg8lQgGNtrI2IBuwetc8T3hP
	 aA/brhCU12NP/EQWpe7kxlJx3SIV4LtaBrrYPN5SFl+9V1Y790JvxFyIlx89irl8xbR4m
	 ZRY8SfR4ZWkQCxdYuxJdYcR7XDXXEZU14rL1R8Lbj/b7YGs+KF323+106uI/KE2aO33lP
	 CuexOFpnuYKgmqlNwELLtBQBr+KI3LSFGK3mN1BmdlsREZDU1ScWO8zeGS5nTPa4aUe02
	 JvYs4AHKlo8Fckm6IHVqrGyqN8j0FISDF0eW9Cq5rJ40ZurZUxXXu/ktEyuXbZfJuHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aHrr0EvF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E670E606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 22:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E670E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aHrr0EvF
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c559930c761so52822766b.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:45:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796942737; cv=none;
        d=google.com; s=arc-20260327;
        b=IXl7s6fe5tcljvBLNn0xXi8A6UFaUTnBPzuouOcV1/VC6eTz7b8sqWiGYFnW5JBHrh
         K2pJiL9+bUozzAegv8k5xdRFlk6ttKbo/fnywDun0xlQmYEmA5gZ4U/qp4vP6PqM58Ov
         yH848f1P/SvvvI68TlDxc/UD9JJIjEYiSLBac1lKXODymfMyFrYzl/ZsRwXSr5mELOM1
         UJJdtyJAYAw5upSfBAsXH3/4VR/+qvQOLkBdHiXVOiJiIDwrU0LvU2v5ETuR0X38yAb1
         p1al2JS5Xg+58yauMRA4Qz6trHTVM5ngTpRyWEsyUKaJ3uRdTD5pc24JxOkTrf5IB4LO
         sB3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FUwaM3WwZP54Myy5cFyWvDD+C7x8o+Sw3zKMay09roE=;
        fh=Qmot85ZGsfkuDLcvDH2+Mo865ZQ+MtnnXYK/NTCM1jM=;
        b=CN9g+Ug7dG0x6JwI4gtxSyAtnBPiLczCAssLDRvh75aKP9P6/fnZg4sEY+0tIi9xvi
         xZrmfJPLJr4NoLl1zuW+MNa2PimKle5f4trtDC5qDhFd0sDnQiy/l0wly+XNv8IlsYVM
         X8lWPEU4IOBkWTnHqI0ndAgiCrNK5AlErZEtg1MGdjmgYHacz+UJlhfZir5jtNZJsOqm
         zrcuiRHZoc4At4IOivgRsmeHvR6gLEFH3dNzvynJ/VtwTunYzXb887oS2C2EehUWRxN4
         SHPZuo0jdGj4NPmuFBKcn5R658dCa/tKIq1dQT7Dl47vmGmX62WW1v6G5/nFqY2ldkcE
         YkgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796942737; x=1797547537; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FUwaM3WwZP54Myy5cFyWvDD+C7x8o+Sw3zKMay09roE=;
        b=aHrr0EvFvvk+K8NeYRoBGWGcO+xNiPNrUmYXghzvYIvq1vt1pVZSGRoc66ePJnhZC4
         8d4Sbkq12THuCEZvlAazM2XQ6IEHEPCAMhCbB1z3FtFxoLYiYx6i/pRdYBXl6oUeTsPa
         LVtdRdgWRYMWr270+5y49N4t6AUtD9XNCRg4vA3QO991JAlrmewEXJg6iViqBjGH0BwD
         44MJUQho0nTjcVGFdLtAxY3mIp6bfGH3OjUCr6tqwFi98m1wM/AblZAttlBwPwhqRqre
         rr6QwVBHsZRUdtF1pdEhU87t+rXFRPEij+tF1U66Wx60rOZJJGrVCMrjVvVi/M3Ovd6Z
         Uxrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942737; x=1797547537;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FUwaM3WwZP54Myy5cFyWvDD+C7x8o+Sw3zKMay09roE=;
        b=RViKApt2XPbNRL0AAe6R4mJNMIHfsGFf+y3BfhI4Q5YNtY5s96RmZPnD/+q+lj2m64
         0SuGB10JpDsPqGpYsB4pUATdUHa17A7iMf/Wt5h0IAeAvGlmrdPpP6myi9bscxSabKb5
         +P7FXdzjGyYupQlyohIchnAaSN+9B7WHDqCBGpXk7y2VcgdgHPgjT4rkXau4qcosHlrb
         +pEhP5DKF/wpJNg0C0Uf14fixgHYYkPY0Km5UhgSnLzFBPvYJ225DH50U247E4iF37Qb
         QXbo57A6EEuZr/FM6c18U14GmH9BCo03h0r2XW0kNBmM4f1xH7h6ri5Vr//CCT8+vk3X
         1lvA==
X-Gm-Message-State: APuU4Z857Y9+yOHcFm8KLjw/Ja7FA2M6NiVBS50Lig7SedxfiVwOb0f+
	lxDnPbkKEkD/UznuQDKMr03HXe4T0OMb5aOErkNeX31y4Ba6QB6/DFFs45kf20z+mpQM/5SzGpK
	08R1JDizhtYbn5GzzSYzfZVer1Uz8POk=
X-Gm-Gg: AZFdTZcm12U7tybhDSo+pYGKTI0uHzr8BP0YpizZDs+Y4iiJT73t1xxf7SGCZcOfQHd
	/yh3EzYLKydI0Z49xsV5rthpRYKPXhVQ9qsfFPocoDhdUX0YvzXc508TLiHpWP3FT1icTWdiR0n
	1IzO16r9SYo/wbItrF6X26zvWepFNUAxFd/6aiv2jsoGpyozqhf1bJD1WkNvuk8LtCXgPvv01uz
	01YDaqAGed/0znvdxR+Vj2GSYwJw4mF2jAd0nDvoaYHWuLXvBPrF8GIHTs1E6SklA1tqsui70nJ
	kuvAEkE/Kv5ryo/2hmhH82DkE4wLtZZ9ZgEXpFqm12fhZ+2QGXqp5fzInwn3uZJiSB6PoSDPbJu
	SNvTfSpXHByeoPSAcgsvHoYXf0IheEu8Bei0VVjri9f0zvfAVB5MIckzy+43gksDgLsA2zCJURh
	c2dsdKpz5qQwrnRy83brkt9Fnzl3LXOLfD79DKqpNyls/6
X-Received: by 2002:a17:907:968e:b0:c51:ab6:1c73 with SMTP id
 a640c23a62f3a-c55d1146d24mr39644866b.23.1796942736983; Thu, 10 Dec 2026
 14:45:36 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204185640.2332668-1-linmag7@gmail.com> <20261204185640.2332668-3-linmag7@gmail.com>
 <90b29929-496b-4dde-9a7a-434a882dbabc@redhat.com>
In-Reply-To: <90b29929-496b-4dde-9a7a-434a882dbabc@redhat.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Thu, 10 Dec 2026 23:45:26 +0100
X-Gm-Features: Aa3M54oAaH7_Lu7Lr7LwKWjt7vIVUywI6BSFK2GpOSs6oO1F4KStX5yXxpjCxds
Message-ID: <CA+=Fv5SODhi91zByijhope41fO0Sk2v6YXOvncAw0CAuXpseSg@mail.gmail.com>
Subject: Re: [PATCH net 2/6] tg3: gate reset work across device teardown
To: Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, pavan.chebbi@broadcom.com, 
	michael.chan@broadcom.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, Matt Carlson <mcarlson@broadcom.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paolo,

On Thu, Dec 10, 2026 at 3:17=E2=80=AFPM Paolo Abeni <pabeni@redhat.com> wro=
te:
>
> On 12/4/26 19:54, Magnus Lindholm wrote:
> > Reset producers can queue work after teardown has canceled it. The
> > worker can then access suspended hardware or run after free_netdev().
> >
> > Close the scheduling gate before draining the work. Reopen it after a
> > successful start or resume, and disable it permanently on removal and
> > shutdown. A boolean accommodates repeated stops and failed starts. Skip
> > self-cancellation on reset failure.
> >
> > A driver audit with Codex found the race. A modified BCM5718 kernel
> > delayed watchdog work for three seconds. Close and PCI unbind each
> > canceled a pending reset. An earlier diagnostic injected -EIO during
> > reinitialization and exercised the worker's own close. The suspend and
> > post-free outcomes are inferred.
> >
> > With all six patches on a BCM5718, ring_reconfig.py passed channels and
> > skipped reconfig_tx_stall (no combined channels). Changing ring sizes
> > resets the PHY on this 5717-class ASIC. The ringparam traffic check
> > timed out at 1 RX / 31 TX with a nominal five-second startup window.
> > Peer reachability took 8.7 seconds at that depth in a separate run. TCP
> > then passed in both directions.
> >
> > Fixes: db2199737990 ("tg3: Schedule at most one tg3_reset_task run")
> > Cc: Matt Carlson <mcarlson@broadcom.com>
> > Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
> > ---
> >   drivers/net/ethernet/broadcom/tg3.c | 70 ++++++++++++++++++++++------=
-
> >   drivers/net/ethernet/broadcom/tg3.h |  3 ++
> >   2 files changed, 57 insertions(+), 16 deletions(-)
> >
> > diff --git a/drivers/net/ethernet/broadcom/tg3.c b/drivers/net/ethernet=
/broadcom/tg3.c
> > index 86ef8e438988..1cd7fc92aa96 100644
> > --- a/drivers/net/ethernet/broadcom/tg3.c
> > +++ b/drivers/net/ethernet/broadcom/tg3.c
> > @@ -7237,17 +7237,52 @@ static int tg3_poll_work(struct tg3_napi *tnapi=
, int work_done, int budget)
> >
> >   static inline void tg3_reset_task_schedule(struct tg3 *tp)
> >   {
> > -     if (!test_and_set_bit(TG3_FLAG_RESET_TASK_PENDING, tp->tg3_flags)=
)
> > +     guard(spinlock_irqsave)(&tp->reset_lock);
> > +     if (tp->reset_enabled &&
> > +         !test_and_set_bit(TG3_FLAG_RESET_TASK_PENDING, tp->tg3_flags)=
)
> >               schedule_delayed_work(&tp->reset_task, 0);
>
> This will add a contended spinlock acquisition on each tg3_poll(),
> that will cause visible performance regression.
>

I instrumented this on the M3000's BCM5718 using INTx. Four
bidirectional transfers produced 1,636 tg3_poll() calls and zero
acquisitions of the reset-scheduling lock. Each of eight watchdog
tests then recorded one acquisition when the reset was queued.

> >   }
> >
> > -static inline void tg3_reset_task_cancel(struct tg3 *tp)
> > +static void tg3_reset_task_retry(struct tg3 *tp)
> >   {
> > -     if (test_and_clear_bit(TG3_FLAG_RESET_TASK_PENDING, tp->tg3_flags=
))
> > +     guard(spinlock_irqsave)(&tp->reset_lock);
> > +     if (tp->reset_enabled)
> > +             schedule_delayed_work(&tp->reset_task, 1);
> > +}
> > +
> > +static void tg3_reset_task_cancel(struct tg3 *tp)
> > +{
> > +     ASSERT_RTNL();
> > +     scoped_guard(spinlock_irqsave, &tp->reset_lock)
> > +             tp->reset_enabled =3D false;
> > +
> > +     /* A failed reset closes the device from its own callback. */
> > +     if (current_work() =3D=3D &tp->reset_task.work)
> > +             cancel_delayed_work(&tp->reset_task);
> > +     else
> >               cancel_delayed_work_sync(&tp->reset_task);
> > +
> > +     guard(spinlock_irqsave)(&tp->reset_lock);
> > +     tg3_flag_clear(tp, RESET_TASK_PENDING);
> >       tg3_flag_clear(tp, TX_RECOVERY_PENDING);
>
> Guard() usage id discouraged in networking code:
>

Agreed. I've switched to explicit spin_lock_irqsave() and
spin_unlock_irqrestore() pairs. The lock keeps the gate check and
work submission together so teardown cannot disable scheduling
between them.

Thanks for taking the time to look at this patch series.

Magnus


Magnus

> https://elixir.bootlin.com/linux/v7.4-rc2/source/Documentation/process/ma=
intainer-netdev.rst#L463
>
> and the above mixed usage is is IMHO quite ugly
>
> /P
