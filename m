Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522984;
	b=JHiCaXnhkkDeu/N4qc+TEKdIklWP9KRC1SJKZYAXVKrTFpFrIihYb9CiRY1rfz0lAbld
	 pKQEm//BvUdD7j0lN1vfw6vRzUnPUiWgW14e6mnkgeFzuzV40BntP4iv1/FZ+VcDxdSpu
	 emf9lbvDuSy5XdZ2qYbrS+IEBoEvTFV5iCcNcorhKRhh4E2QgOyrN07FpZR5RmnSwOK6l
	 ozLVaPjWzU2q4XvZciyDbitGX0NHTa+244Bjveit225wlHxPfXfie25ACs3tc5d4DnRdA
	 1OjPNpmPhJCMvu9uA6sfytJ7YMhIl8JLnzvBFnoCcAlcy/18CRAgs3sTnNHD57f5Lyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522984;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aDkQspyCBfVYkDVCG/NCwuavhWbJUzvlNqb1rPPtoOc=;
	b=Dab2gIAsFrikckiUn1ClfmfTXjORS5X9Inga7fZysF+z0k+TgagTpHuL5Amd5yeOEQnq
	 Ha/aDGagpw8tVFaQ+voOs5TzGZUvVUTykq41t/ab0gB7We/eNwNJI7mmueU4RHTQd2lGH
	 MlkebN5y4REvhChD+cRxCKQO4haUL0YHSXgFklmculiXD8vj6b8oSjN9djpamB81JRb0A
	 FyHby7HxOyUKiPseV62z9TnLvZfzOYWqTO3FbsVm4sN03Bqgwm+Kl7oOjHRhCJZi4F5R3
	 GLn7fGcR1ymCknOR9LNup8azFeCavdvNYeYVDuwEh/nIid25h21xrnTBu2KvjWkjkZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmK2De06;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73D2606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmK2De06
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EBC61F000DE
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:56:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522984;
	bh=aDkQspyCBfVYkDVCG/NCwuavhWbJUzvlNqb1rPPtoOc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PmK2De06146FXJQ6MH2H8CPHRw7JoOpxLCSIPDboTg7aba/RBxdZS7q6EAfTnHHiX
	 6ZoGxMH7Mt4BtWvy9SCs3DhVKcbzBcHhtXYWQEWkGQeGGt2a9KHMxjKGiVcqW7yFNj
	 a28T9yOk73jWkNvOVCMnD1PpWl/RBqiw5QavNHhwlXBba5IUz0ty8ejZDObQHj/XU0
	 LQrkLc6N8YvS6bfZcQwW0AFOegwNwl6BlaQT0I0cH7CyRpkx+7dEydwY/FJWrc37b8
	 mfWab00HDNUnHJwtr8gyczd3r/+RLxF40aQ2jc3Uz8Zp36rf88naVWo4fiJ+ywjg6w
	 LxJ9KlyfHpXyQ==
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71dfdc6c0a2so600950eaf.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 07:56:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHyLKU9lKeJTyxuLmjY0pbe/Pg78kCFEJIF0TiutLo/T0Jd0wkXEHR/5YtdTmiJw2pDCUObyr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9tKvYGf6VgtObNWsnDBDw/KWmvGWhVztZ4Cg+YwydsCf/Jiz3
	7tXy3TbcNrt3CfmfbTgRlvwnrut7qZLuhuv1NQyAnYBkLjaU99YC+/c1Jh4PxP200FhCvMY6+ng
	VTNvUYccFDPT62T+khK4piEm3ResvDbc=
X-Received: by 2002:a05:6820:178f:b0:71b:44d:4fc6 with SMTP id
 006d021491bc7-725d55312f2mr1504725eaf.14.1797522983613; Thu, 17 Dec 2026
 07:56:23 -0800 (PST)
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
In-Reply-To: <CAM0EoMk+5R63rxfHR+pni+mtt5QW-qQGYVhvioB7HGmWHwW7MA@mail.gmail.com>
From: Eric Dumazet <edumazet@kernel.org>
Date: Thu, 17 Dec 2026 16:56:12 +0100
X-Gmail-Original-Message-ID: <CAL4WiirAYYQESeZPXS2FdrqU34X7yDS_kaFySLMF3umayuN2iA@mail.gmail.com>
X-Gm-Features: Aa3M54rrKXs_6JskA53XHElJUhTjXfEm_e9gX0MUdV9-UIQ04IsfI9mpwafgQ38
Message-ID: <CAL4WiirAYYQESeZPXS2FdrqU34X7yDS_kaFySLMF3umayuN2iA@mail.gmail.com>
Subject: Re: [PATCH net] net/sched: pie: clear qdelay and prob in pie_reset()
 and fq_pie_reset()
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 17 d=C3=A9c. 2026 =C3=A0 10:56, Jamal Hadi Salim <jhs@mojatatu.com>=
 a =C3=A9crit :
>
> On Thu, Dec 17, 2026 at 3:58=E2=80=AFAM Eric Dumazet <edumazet@kernel.org=
> wrote:
> >
> > pie_vars_init() does not clear vars->qdelay, vars->qdelay_old,
> > vars->prob and vars->backlog_old.
> >
> > With the default dq_rate_estimator=3D0, vars->qdelay is only refreshed
> > from pie_process_dequeue(), which is not called for packets purged by
> > a qdisc reset.
> >
> > If the queue was congested at reset time, pie_calculate_probability()
> > keeps using the stale delay, and increases vars->prob at every tupdate
> > for as long as the qdisc is idle. When traffic is back, packets are
> > dropped until vars->prob decays, which can take several seconds.
> >
> > Add pie_vars_reset() and use it from pie_reset() and fq_pie_reset().
> >
> > pie_vars_init() is not changed, because pie_calculate_probability()
> > also calls it for active queues, where vars->qdelay is valid.
> >
> > Note that vars->prob can also exceed MAX_PROB, because the overflow
> > check in pie_calculate_probability() only triggers on a u64 wrap since
> > commit 105e808c1da2 ("pie: remove pie_vars->accu_prob_overflows").
> > This will be fixed in a separate patch.
> >
> > Discovered by an AI code review agent (Sashiko).
> >
> > Reproduced on an unmodified kernel, with pie or fq_pie under a 10mbit
> > tbf on a dummy device: build a backlog, set the link down for 20
> > seconds, then up, and send 3.6 Mbit of traffic in 12 packet bursts.
> > About 20% (pie) or 14% (fq_pie) of the packets were dropped for
> > 5 seconds. There are no drops with this patch. tc-testing pie and
> > fq_pie tests pass.
> >
> > Fixes: cec2975f2b70 ("net: sched: pie: enable timestamp based delay cal=
culation")
> > Fixes: ec97ecf1ebe4 ("net: sched: add Flow Queue PIE packet scheduler")
> > Link: https://lore.kernel.org/netdev/willemb.4900d4289b26@google.com/
> > Cc: Jamal Hadi Salim <jhs@mojatatu.com>
> > Signed-off-by: Eric Dumazet <edumazet@kernel.org>
>
> Reviewed-by: Jamal Hadi Salim <jhs@mojatatu.com>
> I don't see an issue in the code although i am sure Sashiko will find
> more than one way to nitpick the commit log and claim the sky is
> falling.
>
> Regarding the Fixes tag, since this is essentially a message to
> backporters, I'm still confused about the value of putting more than
> one Fixes tag...
> This patch is generated against today's tree which has both tags....
> And looking at the diffs in betwee the two changes, a tree that has
> only cec2975f2b70:
>      - does not even have include/net/pie.h in that form - PIE was
> still self-contained in sch_pie.c;
>      - may not have the later field names/layout (backlog_old etc.)
> used by the patch;
>      - has no net/sched/sch_fq_pie.c, so that hunk cannot apply at all.
> Therefore the exact combined diff cannot be applied to a kernel that
> only has the older
> Otoh, ec97ecf1ebe4 added net/sched/sch_fq_pie.c etc and already had
> cec2975f2b70 - i can see no problem applying this (potentially with
> hunk offsets etc).
>
> So the question is: What is the point of adding the Fixes for cec2975f2b7=
0?

Because this is the commit that added the bug in sch_pie.

Before cec2975f2b70, pie_reset() was clearing avg_dq_rate, so qdelay
was 0 at the next calculate_probability(), and prob was decaying.

After it, the default mode uses vars->qdelay, which is not cleared by
pie_reset().

ec97ecf1ebe4 then added fq_pie, which had the same issue from day one.

Documentation/process/submitting-patches.rst says the Fixes: tag is used
to determine where an issue originated. I do not think it implies that
the patch can be applied as is on top of the blamed commit, backports
often need some adjustments.

You are right that this makes no difference for backporters:
cec2975f2b70 is in v5.5 and ec97ecf1ebe4 in v5.6, all maintained stable
trees have both.

If only one tag should be kept, I would keep cec2975f2b70, because
keeping only ec97ecf1ebe4 would suggest that sch_pie was fine before
fq_pie was added.

I do not mind if the second tag is removed when the patch is applied.
