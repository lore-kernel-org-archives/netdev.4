Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797462496;
	b=2B0Ot+kj8ZgiQ9KU8HNGp86sEcDZ8URjmZVnRmAJS+U0rxMzUyXWMlwfTsLHVwU+7BdI
	 B12PvbswgYH4LqPOGyzPs6eU7qPgrfoS1ChGqgF4O526xHNREeWpnlbRyPABoDBsOCvBi
	 uXZhs3wT+yiePdUh2hVNGxQPziZf1E+OHkBD08rJqf4Mnb5l1AleVLmOmn7G1uSFtTL7G
	 oih7BTatYzAjAEyTV+qQlq4g7s7XV7DaO58p/GYA41AnjEHZrh5rVasfcnpqqTEMo+q1O
	 E/GcAUrc58vcLxt3Z3UV/LPciQuW5THW3Aje9n8sCHt/cwxbC0UvxwDJd84dz+XareA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=8JbgJF8B48BvzteuXi8KkwfIyaY6ynzIdLgQStI9pU8=;
	b=DivLgUsXVT4J32uORRSIozNIoGZUcqdB2Tn7mKlc0OHoUbO5AcHPZA7gfw7ppO5wleGD
	 eTKnHhbGycPgEBnM/z2cWDkFYHM553tD1ZsV9XIrG5BL3MPrjlC1d/YHfr/EFHdBb5rtd
	 Sotodp1CtjFiXnToHVgZp+vNNOkQHnWwHs8hZ2EEzsfFNEns3LdTFVWcjZLsgO3RS+nFO
	 NuE23cp7ybUbWN7vR/IgM1+maxmVfjtjUh+9Z2uWdq8OTO9Ox3BIK/HnFIh7/hu2NzaGU
	 CO8PvalC8WX9dhDtFUctYdXQ3eJPrDE5z1X/4VyjuFMJ0yqRBorEQdrVqKQxPxbODFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Tm2U4yGa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 585FC606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 23:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 585FC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Tm2U4yGa
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so56164b3a.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:08:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797462495; cv=none;
        d=google.com; s=arc-20260327;
        b=Z/2J5E1VJzButm8GEU3Ph9jqfjmEiihLuxohQP59beIJGmMXThSGSlppYeqeK2bbQl
         E8Gm37+g6QfCxCDooVX2c2tAunauad9MzvK8M97Z1BrxefwrbYG3l3NVoRFKf8J/hcX+
         oVUIFHoLnZ+z/KLrSasuyKXYm6v80OYIW2CppN8lP0Dd5aWQRGk0Ymvfsh48NcM6gqCO
         sE3JBi4qYW1kj/lHCe90ROMcOhXE6zrD1Ji42V32wIoHiq71t74rl6kYbypjTb4dM05f
         7hs6iU4KWRQYki0DaMfbMa2Gphhq2GItK6lyFALfGuh5t1EZO41BAucvSCb0PHf1IgaA
         UkXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8JbgJF8B48BvzteuXi8KkwfIyaY6ynzIdLgQStI9pU8=;
        fh=sjCyc/IMHn9iwc48uUHtp+KD7zkPJguZjgstGbrG6BQ=;
        b=SybLWxlhB29Nae4dFeaPtnVlrGvlALXIQ6CrtdRp4TFfBCNIfuulx8yHlQykujZhY9
         Dafy6+VKAIx4g6NBf/H0g6eXKlOq3IoOLVVqhC0b4N8lwv0GBodkCpFBukB/iUJGgTy5
         I36n2Exx5bAjxUQNuNWv0aNu6+R+v4vTkBbl7EmQ9gguA2fCpn2m/yUStrSQmH/gYuj6
         vmDL1fv0F/5YKO9Chcrhitls2kOFAw68LQMggG2EDayaFwXR7loCTQH0yOqj1AC7QYoa
         LOhFEPT5ycGXIsCv5juOV9S5eRisDAKf9q/hstISOWbs3HRxOT3EBLBbBFXHP9rRQIcf
         lNZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797462495; x=1798067295; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8JbgJF8B48BvzteuXi8KkwfIyaY6ynzIdLgQStI9pU8=;
        b=Tm2U4yGaSXul6SvoNsiE6hKaL0Xh0B0nz1LqIWUjR9dh2ReiTBJGLCE6pVt/upEA7m
         gSD2eb1vFn5h6QnC68UHBtNqIDu51bAEiWK/r/gSiybYxT46T/64ezMFD6MpFcJY+lkw
         mTBNtiXiZBC6c3NiJ0ewm5rN/SdEJuXqBAkRU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462495; x=1798067295;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8JbgJF8B48BvzteuXi8KkwfIyaY6ynzIdLgQStI9pU8=;
        b=NwFPUsM2k8m6a7G9nwgEUD1V7izy9qsPzykGagzs92+l1AzR4iew18aF+tSCWTMsl5
         PIHBapkrcEf58O07e8da5oG2PHVOgXILyk7byhDeSj97fivhIVze9hhDCxx3cpVwWOzE
         kNC6KG5Z/MQtZPlhbGhumu6SBM57rex5Pm4IgvJTiy+xU8LAuFx2uWNg3svxa2i9Uv9l
         f/SCFp1w+Z4noDY384udfm8Y1QyrgagD9Dk43jE9lKcjbBUDuc9mSx3KDvxDoldCbqAI
         UFYlr4EvHjiGrldGnp7I0LO6Kzz7neFoAzsROfsEsCoyqn+TAQjdRVtSTYJoKSUt6fiQ
         L2Ww==
X-Gm-Message-State: AB4q+uEAXoIc5rfgwcmmZq8xihro1VKbfXkm92dp97TjNeBkrYAkBjSO
	MZQTUzIQsGwB0lNE04msM2+Jg1hIaFc8zZtc7XCgmAF9Fgd2YCt21sz/Lar/OWrRcpjUF5rULeX
	AcJBSw0STioPAaJQh4Mob99YvrJSV+1jpNhej+sTR
X-Gm-Gg: AZFdTZdcSMn1MLIvCHUSwTSZ6GqCK/0ugHtv4qkWtwmyy2FQUncGl8DFVmOve+5bZyH
	EoN8mKbF9XcbjJw6vuYOzrjlMcFav8sa99Og1gGlhBfXkM7njt1iOyVHaxWdL1gO8ixu8dgOKiR
	UafFeA6NpLHiHKe5wuzDvNpUW+itkyNihNi1YUyVa/0joTLYd9dohtJO1XLDeYPZVAOfgLJR0u9
	UFPmMNq2dpDWaTPc8vxBfZR3LIyEUih3MsYA+K6OOhWpfO9VnM4MPpBW8PFSXquYMZmpYjntzdx
	eyrzc9Wqj8gqOYVgVO8dASQHoJ8/DprD5aPHl+tuuKSZQA1qAAW09dpEZrm1lmG2XG65pdwLFLj
	CH0p/NMwqVKkmEB3Gja3nIFWMl3/PLB0+JN4pZk/10mXVYIMwID/DWzSVPiGm/OIIT1r0MJl3tq
	wjV+geZQwSo2/deoXwPGZ6mqQuJqwzaGB102NT+3bdrTZ0S9gzQZpyS+XRfqwJMTw0LPooBd5lp
	cHcDXlaamZD6K0b1WCTX6E1Pm9rB3Rg2xt2tIGVZz0v822fKA==
X-Received: by 2002:a05:6a00:6ca5:b0:8e0:d02a:bba6 with SMTP id
 d2e1a72fcca58-8f08cb1bf2amr3230729b3a.41.1797462495504; Wed, 16 Dec 2026
 15:08:15 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <QDISC-R0QC.v3.r0.20261214121019-1@mojatatu.com> <179746008358.3136.6539067553102843364@kernel.org>
In-Reply-To: <179746008358.3136.6539067553102843364@kernel.org>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Wed, 16 Dec 2026 18:08:01 -0500
X-Gm-Features: Aa3M54p17jdcQJaXBNAOHMvRh6z_tksjWkLT0JqT1uGq0xQqFiLZQFjH-_d5r3A
Message-ID: <CAM0EoM=990_6jf=C7_w-TUxoz1LU4gb1nMtAgjL9Cu3BXyrRdQ@mail.gmail.com>
Subject: Re: [PATCH net v3] net/sched: sch_frag: keep the fragment state off
 the per-CPU lock
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	rostedt@goodmis.org, linux-rt-devel@lists.linux.dev, stable@vger.kernel.org, 
	victor@mojatatu.com, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:28=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The patch's Fixes: tag is too narrow for one of the three bugs
>   its own commit message lists.

I disagree. The older tree (pre-20d677d389e7) carry per-CPU slot, but
not the lock regression (RT deadlock, recursive-lockdep  lock splat,
bh_lock/root_lock inversion do not exist there).
So i dont see how two Fixes tag help backporting at all.. to backport
to the older tree would require a much different patch.


cheers,
jamal


> --
>
> net/sched: sch_frag: keep the fragment state off the per-CPU lock
>
> This patch drops the per-CPU sch_frag_data scratch and its nested-BH
> local_lock. The fragment state now lives in an on-stack sch_frag_state
> that embeds the fake dst, and sch_frag_xmit() gets it back from
> skb_dst() with container_of(). Re-entry through dev_queue_xmit() then no
> longer recurses on the lock or overwrites shared state.
>
> Link: https://lore.kernel.org/netdev/20260827092345.2301937-1-fouriezhang=
@tencent.com/
> Link: https://lore.kernel.org/netdev/179724002276.3136.131362760413530522=
47@kernel.org/
>
> > - on non-RT the nested call overwrites the shared state, so the outer
> >   fragment loop resumes with the inner call's dst, cb and L2 header.
>
> [ ... ]
>
> > The fake dst has always been per call; only the bookkeeping attached to=
 it
> > was per CPU.  The scratch and the re-entry path came with the fragment
> > support, so they predate the anchor; the nested-BH locking change turns=
 the
> > re-entry into the recursive-lock report and the RT deadlock, and is whe=
re
> > the root_lock inversion enters.
>
> [ ... ]
>
> > Fixes: 20d677d389e7 ("net/sched: Use nested-BH locking for sch_frag_dat=
a_storage")
>
> [ ... ]
>
> > Cc: stable@vger.kernel.org
>
> [Severity: Medium]
> Should there be a second Fixes: tag for the non-RT overwrite listed as
> the third issue above?
>
> The per-CPU struct sch_frag_data and the this_cpu_ptr(&sch_frag_data_stor=
age)
> scratch in sch_frag_prepare_frag() and sch_frag_xmit() come from
> c129412f74e9 ("net/sched: sch_frag: add generic packet fragment
> support."). So does the data->xmit() re-entry path.
>
> 20d677d389e7 only added the local_lock_t bh_lock, the
> local_lock_nested_bh() calls in sch_fragment() and the
> lockdep_assert_held() in sch_frag_xmit(). Its message also says it does
> not change behaviour for !PREEMPT_RT.
>
> The commit message here already says the scratch and the re-entry path
> predate the anchor. Because stable selection works from Fixes:, trees
> that have sch_frag but not 20d677d389e7 (for example 5.15, 6.1, 6.6 and
> 6.12) may not be flagged.
>
> Those trees would keep the case where a nested call through
> tcf_mirred_forward()->sch_frag_xmit_hook()->sch_fragment() overwrites the
> outer loop's saved dst, cb, l2_data and xmit.
>
> Could this add:
>
> Fixes: c129412f74e9 ("net/sched: sch_frag: add generic packet fragment su=
pport.")
>
> or else explain why the older trees do not need the non-RT part of the
> fix?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/QDISC-R0QC.v3.r0.20261214121019-1%40mojatatu.com
