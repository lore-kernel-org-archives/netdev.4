Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797531189;
	b=0/bzKJPWrNk1QlTJuCsSafNhy2fn9lbxVb8waUYPtRkPFsHX/XoHp2TuYoRI1sCTlJHt
	 /dMPJ9cp64VqoMOG9FyhI5DSYzbcsCx3Lw2WJRgnzsaPOyiBhCJGZG6jCer0wYNvEdzci
	 nn9ifWasWRiguilYWWDOcrGH4Gwf2PKWtEViVcnHq+bwr72IqbfTcXE3I48vKR+lqlqZq
	 TC0sSyT8nDr1RNpj2Jyit/hphWIcOppTttfLUHjT2O+XP1fVSzHvbtbTj9lZhfL76YgpZ
	 27ukH3FE9ffDf8WDtb54CDMqd1/5TcUn1qjYD660mQFlrqlEnFRmY81yOy1hOkXBbfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Zrn3uw8tTlbTGjtnFZx97Bl+FqK9EBBcyABk2u8jGow=;
	b=XvyUptWH19h02wBdeTRc2p7kiCY47Vokm5I/5Ct6ovtAhuTKyEiIBXEzX259vvO2sh5w
	 TMYYbkktmDMtMnrHGhAkXGUtkdq+cCoKiqZBKLA8VrM3vM/yHUQJGkCRXkjCLyiTxJzvH
	 aMdVFDsW+OFb0PtaQJZhSZc1UqWiXIesEVYOrBubLykpOWc8GUZMNL7yD7QyTeNaA+0Jj
	 6yPLHxohJ+8xGya5OYsGzioDeYke1gB3v+BocTeJAQ8Siet+yIAuoV1bcAZ/Bzg4PxVOF
	 4df2M0Cgfk/piHk1zNdte5nRQzsSZUl1i8HWa8EeuyIx8OtwXywLKwp3AqxK8z4wHcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=OrbAGTt8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2AAE606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2AAE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=OrbAGTt8
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so502660b3a.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:13:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797531188; cv=none;
        d=google.com; s=arc-20260327;
        b=nQt4PpRgvu5AcC3x48NlvxwgjF6NXBEzetT7BmSP23RTuk5sjwZdiJNQHRugCC53A7
         KmcQTqEX08HxpPRL++32MyO6KFmulAVMd+o9xs0GNZj86FM9rUHKYz7nISXCz+sE4wtf
         HKHvieIb1EaA5q6qi0WWFalyB5PS8qaR+KOZRV/IHWVUCjap68WsvSJylUpXkYK1gav3
         ostG5imIHGsHd+d5Vck1l+G9w8iWo5CpbZ4z2hfJK2EMgy8oMhDgtyE/hfcjetwEg3WL
         vcu/85mLWf0k1qn9mOaHJao3qVY5C/Htxv2mnvn5pB5w/xYgV73I63aqjX1af/TQ1+td
         acMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Zrn3uw8tTlbTGjtnFZx97Bl+FqK9EBBcyABk2u8jGow=;
        fh=V7gaur64X7rDWZlLziLeNW7GqIqB6uq9z2mHaz/ImFE=;
        b=bLAgmTkE+IAYjagaSoxIRpjJmeQl9SAb0mcECVsyOZ8APcwT9xk6TKJbhYhujWTIB1
         fCySsas/W7pmqxkB1+TRJm6tCrDCWWLGbDB5qyUI0w11koVvyxyxdnGX+TkG4NoCzXR+
         swjo9DYsxjJ8I2rDwSfmRCfiW3gRWJI3gPovZIarXf3xoZdPXVsRzZZk02fVjLCanMrL
         AILitUosYQbAvni19fojHjXyXhwlzdL2VjI5TN3zxxWOT7bTmQTckGnDdEqStmNLUspd
         u5cDuIoZ4nRWt4oPFUr7Q5EMkUaYaE/ZNVFamzcTAdQ7QZA7RHfbxzlAM0FFxTO31eyE
         hRag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797531188; x=1798135988; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zrn3uw8tTlbTGjtnFZx97Bl+FqK9EBBcyABk2u8jGow=;
        b=OrbAGTt8FrE3JaHCVE85f/iDhPZLPY73GDmlLDy5FFFyPzjZivn1AVchrZ4dhB2Jsc
         XVgZVNTUdVAWhfuAx+fIFuDQZRCtaDqgAQKfLt4XsDo5jOAhaMZe/1zM17tbLj2wVcpm
         yzNEVtRMQYhcutjd7jDuyBpFXahVt5VqihtPQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531188; x=1798135988;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zrn3uw8tTlbTGjtnFZx97Bl+FqK9EBBcyABk2u8jGow=;
        b=WblRz3gFVXT19+B8D5UWcQKVpWATtnnQ5fKmfZa5GXNgcVbytdJmIbPFKo+8YixKne
         NuijF1jlmHNyr2u8ItjZw6oYyG6n/FvSUQwBwfMQsfdTYdjc3tFEuFffFbEbH0Cdw7Zj
         9jEd07TIrTY+ImiwGOJWZokNOhmyUXN1BHURJcfZnkJbg8T5GQ91gjplJ7mCOveliFVA
         XcVdeDwgihaM48kK96i/FxXLnsq7QQtrvi8NbjX/mCdGRm0X55hXTrE+/hXsslfNk/Iw
         ug6m8+IWI1eHBuxhF9KzciSmco7ELS8muA4EG0POjClKlpOCcJqQcm6EI+EU2Ht2+/zW
         dL9w==
X-Forwarded-Encrypted: i=1; AL+hErE/qBfjzEXEa8BbbCSmoGRIUQMvoZTTK6qEyyZgJcn3qHOe06pEEJ8KNHJ3poYTRsivFMM06DY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRUmoT/rUjq+qcBRUBpdzJWB5+dt0Z/lva9akCyF6Z/Em15iHZ
	rERMKgvTbEmRzwvDauW2XjyfdqCcf81VHzuC/qLhV1xjVRguMO72T3CXZAv/hcQGRXau8+g6/gy
	kZ72hw8fcx+ed0M/wLNtxRWNmcjLm2h89zVuPo4c8
X-Gm-Gg: AZFdTZcbf2CmLQLDh1EHHE6/QvViWXprdKx0rpeI3NSN+4D+NJm0AHaZwWEVmI2JKp3
	/lp5RqnX7LpEvhBUDNYsJM+fQ58iBoy2fzw6xutduQ2J/tK0oIPhIHUYfcELkMeQNPi1AXHlfZv
	q5ROyNHX3KIr96rI9AG/skmGCULPmpnwCMSvONxv8Y9uHn6Qrg40LCwJZzmyu1d6ygn3E6rMW0Q
	ClynvJ25567dJRoSmvrvOz8Q4ZSGKMD4vDzKCzsNbIGMGWMNDR12SQHlv67ezBazfqUUxwTIzSq
	RxLcH7KenXWjSIhnlhWICQGff10RDhkkkZf2jYDtWvvl/oRdz6/DPSwvZ05c1YBpmhKSnhLAIMX
	ZP4VXYD03+VqTa08XkpvKFLf/NqOCfwzbL8oHxXpfNaRuQ8oxPIyeErd2Tfh+5yLda1tNc9n3bN
	KKDwNSP5gt/Tm0tW8Pz0jLS14jirMS1FAB1XXNnocI29QI9GKNX3AzEyN7QXnFInJQzV/EQJKaq
	sBy3jjh3J98hbk5LLbK7Orec+la2Q==
X-Received: by 2002:a05:6a00:9083:b0:8e0:2018:1480 with SMTP id
 d2e1a72fcca58-8f210cf4400mr2102113b3a.42.1797531188282; Thu, 17 Dec 2026
 10:13:08 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217085804.800738-1-edumazet@kernel.org> <CAM0EoMk+5R63rxfHR+pni+mtt5QW-qQGYVhvioB7HGmWHwW7MA@mail.gmail.com>
 <CAL4WiirAYYQESeZPXS2FdrqU34X7yDS_kaFySLMF3umayuN2iA@mail.gmail.com>
In-Reply-To: <CAL4WiirAYYQESeZPXS2FdrqU34X7yDS_kaFySLMF3umayuN2iA@mail.gmail.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Thu, 17 Dec 2026 13:12:56 -0500
X-Gm-Features: Aa3M54p9F4unmW-CuCilbOqPZpGerZ40UI-75m6K7H9QnOYnVE7jyNlJVoMlyEA
Message-ID: <CAM0EoMmGjpzM+apGz_7orPBAym6Wsw_duXawLFA25LPNot_LHg@mail.gmail.com>
Subject: Re: [PATCH net] net/sched: pie: clear qdelay and prob in pie_reset()
 and fq_pie_reset()
To: Eric Dumazet <edumazet@kernel.org>
Cc: "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org, Aaron Conole <aconole@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 10:56=E2=80=AFAM Eric Dumazet <edumazet@kernel.org>=
 wrote:
>
> Le jeu. 17 d=C3=A9c. 2026 =C3=A0 10:56, Jamal Hadi Salim <jhs@mojatatu.co=
m> a =C3=A9crit :
> >
> > On Thu, Dec 17, 2026 at 3:58=E2=80=AFAM Eric Dumazet <edumazet@kernel.o=
rg> wrote:
> > >
> > > pie_vars_init() does not clear vars->qdelay, vars->qdelay_old,
> > > vars->prob and vars->backlog_old.
> > >
> > > With the default dq_rate_estimator=3D0, vars->qdelay is only refreshe=
d
> > > from pie_process_dequeue(), which is not called for packets purged by
> > > a qdisc reset.
> > >
> > > If the queue was congested at reset time, pie_calculate_probability()
> > > keeps using the stale delay, and increases vars->prob at every tupdat=
e
> > > for as long as the qdisc is idle. When traffic is back, packets are
> > > dropped until vars->prob decays, which can take several seconds.
> > >
> > > Add pie_vars_reset() and use it from pie_reset() and fq_pie_reset().
> > >
> > > pie_vars_init() is not changed, because pie_calculate_probability()
> > > also calls it for active queues, where vars->qdelay is valid.
> > >
> > > Note that vars->prob can also exceed MAX_PROB, because the overflow
> > > check in pie_calculate_probability() only triggers on a u64 wrap sinc=
e
> > > commit 105e808c1da2 ("pie: remove pie_vars->accu_prob_overflows").
> > > This will be fixed in a separate patch.
> > >
> > > Discovered by an AI code review agent (Sashiko).
> > >
> > > Reproduced on an unmodified kernel, with pie or fq_pie under a 10mbit
> > > tbf on a dummy device: build a backlog, set the link down for 20
> > > seconds, then up, and send 3.6 Mbit of traffic in 12 packet bursts.
> > > About 20% (pie) or 14% (fq_pie) of the packets were dropped for
> > > 5 seconds. There are no drops with this patch. tc-testing pie and
> > > fq_pie tests pass.
> > >
> > > Fixes: cec2975f2b70 ("net: sched: pie: enable timestamp based delay c=
alculation")
> > > Fixes: ec97ecf1ebe4 ("net: sched: add Flow Queue PIE packet scheduler=
")
> > > Link: https://lore.kernel.org/netdev/willemb.4900d4289b26@google.com/
> > > Cc: Jamal Hadi Salim <jhs@mojatatu.com>
> > > Signed-off-by: Eric Dumazet <edumazet@kernel.org>
> >
> > Reviewed-by: Jamal Hadi Salim <jhs@mojatatu.com>
> > I don't see an issue in the code although i am sure Sashiko will find
> > more than one way to nitpick the commit log and claim the sky is
> > falling.
> >
> > Regarding the Fixes tag, since this is essentially a message to
> > backporters, I'm still confused about the value of putting more than
> > one Fixes tag...
> > This patch is generated against today's tree which has both tags....
> > And looking at the diffs in betwee the two changes, a tree that has
> > only cec2975f2b70:
> >      - does not even have include/net/pie.h in that form - PIE was
> > still self-contained in sch_pie.c;
> >      - may not have the later field names/layout (backlog_old etc.)
> > used by the patch;
> >      - has no net/sched/sch_fq_pie.c, so that hunk cannot apply at all.
> > Therefore the exact combined diff cannot be applied to a kernel that
> > only has the older
> > Otoh, ec97ecf1ebe4 added net/sched/sch_fq_pie.c etc and already had
> > cec2975f2b70 - i can see no problem applying this (potentially with
> > hunk offsets etc).
> >
> > So the question is: What is the point of adding the Fixes for cec2975f2=
b70?
>
> Because this is the commit that added the bug in sch_pie.
>
> Before cec2975f2b70, pie_reset() was clearing avg_dq_rate, so qdelay
> was 0 at the next calculate_probability(), and prob was decaying.
>
> After it, the default mode uses vars->qdelay, which is not cleared by
> pie_reset().
>
> ec97ecf1ebe4 then added fq_pie, which had the same issue from day one.
>
> Documentation/process/submitting-patches.rst says the Fixes: tag is used
> to determine where an issue originated. I do not think it implies that
> the patch can be applied as is on top of the blamed commit, backports
> often need some adjustments.
>

Like i said i am always confused by this and i always keep coming back
to the priority is to help backportes.
+Cc Aaron who corrected me last time (but honestly dont remember where
he was leaning to;->).

cheers,
jamal
> You are right that this makes no difference for backporters:
> cec2975f2b70 is in v5.5 and ec97ecf1ebe4 in v5.6, all maintained stable
> trees have both.
>
> If only one tag should be kept, I would keep cec2975f2b70, because
> keeping only ec97ecf1ebe4 would suggest that sch_pie was fine before
> fq_pie was added.
>
> I do not mind if the second tag is removed when the patch is applied.
