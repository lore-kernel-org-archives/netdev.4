Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797531721;
	b=rQQhZ1xYitScFIgRS/nCfOJtoSVrb3q6caJeOQnVh9SehAx1KECK+eyI4sSRbkWIlX2o
	 T0JrTWHpfrfcyZksPXN0lBEKb3Mcj7eXLp6OjBNR23P4MYMkIryRDPMcKd0AAc/MRos5q
	 fgVuVktFbNEHdPxkaA4NAGqDZaSkiipG+BrqaPJIet+Kk3tE6xwTwJk0DPSBnzQkX9X1i
	 w7gH3s77GAQzKiXPsDpSV4SFemSiBLl65wCps3G/WXc6TaZUBn3xydPK+Dil5IsgKWAbJ
	 YGYonyeJHrJkBwcCFyBrcg9bWDGReiffyaI62OGP8JeqZR7yybvZeVWmEcyKxrIlaJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9nDHmDVeycN4VRBG5+x4rx2F7b4h8sBNmOeDG0u17/k=;
	b=xrPeukQnCJMVNWixJsq4JB/eqDGuyX48B9Rjh2dpd9SaaHOtBDnYhjogTlHOcF64vP0a
	 9P5u6Ekhv1QyK9sqD3hu5UiVEe5f/eZ5Ov+8bvPF+EzudVRMjWozl6cXn5onPLOhF3sES
	 n/3DCbgqKWaYAzN7WuDFXMp88xQbxzAfSF6SZZzx6/J3fK8Q5BK5f6XeRCU0JoMUGcKCy
	 rQGOA2CfskYpbJTR8tyaYW4AWt7YBobNNC0U2Ne+gHXCOfhwp98VsWBpoGf2kXMx4Bjmc
	 rGvEoZ6nirb/JkaieJ0M8f5I+39CRS2GxJz6GVF9RmYXc6G9Nrf/S0+LiXcDgmQCiXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=cpiZ9miN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F8E606A689
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33F8E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=cpiZ9miN
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce3cb325425so468701a12.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:22:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797531720; cv=none;
        d=google.com; s=arc-20260327;
        b=f371Dlip/0PBXo1jkvQYIT5B3afqfIdmV/QLuwxwy0fmEeXAL8L0hEocDqS+APO/2J
         04yeApWaekz0/27IukDsK+t/ESYAKzVapofBvnD8+f+LUjG07LPrxyu0stceBo+L1Yp5
         RdstTmC6gsDgWWq0y1cu5ZvEuIOzKKQOkCLSowSkbQbYTqr+/1mtVsbwnO0N8nQjxLQm
         y+SHM7OdIJSVytC96zQjVJfBMuQ/Svk6aSnmVacDXePW42WxpgzzayW0Ftqa1mYKfs1Q
         FQPpgu5ijuQVDBNCF3dHBcUCbAGmxoEJkzPcKTholiGddgJ2tBJYe3XPNVWGYOzFG8w1
         V0IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9nDHmDVeycN4VRBG5+x4rx2F7b4h8sBNmOeDG0u17/k=;
        fh=JtL1nt2B1ICnhJxdYabdtJvoJuinhShsJBdeI2xbEgE=;
        b=XPz6u6lJh6SIHcmDU54l7OWVgxtUbpDunNvSmXSbGpWOqV2jx5f5fCvh0w3WC3crVL
         0H+7RAyzCFAflG95Jo6MJGcgvd0Ghz0W2F1E1LdjEHjE4dBL1QmaIb0tqBEE18Qg7d8W
         Dy7Rft2RTOt8QNyXImWEtxOZPEdo/FrtVg8r/8i48S9tGyfDSwBQ/RhK22by060w6jvJ
         TeyvmVPYozmucpWyHYWLrHJruyW+uJR5fVKzi75w6U4YJwQa4rUYR2q/ZRhOHq9zUgAr
         KwNykdIWT1W8lM5tLeH43G226OUDdLZjFeHOuVNF7J+H0qltHQ5WeFqHYCUq4XoAIwWe
         eZ5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797531720; x=1798136520; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9nDHmDVeycN4VRBG5+x4rx2F7b4h8sBNmOeDG0u17/k=;
        b=cpiZ9miNbR9YEoY/FzaeQvsRltVfzdAGMrws7iw1HLvVntF6pseQ3me2evA/twhIn8
         ZoGETv8dukSapQl7KZsBSCq2eLCLJ6KPHVVpRt3wUbCexUIZ3DEgfOa0EaSeZSF8fjDH
         FGgQCrMLP72cvjGuXcZgwOwGfYskaSw8aQwHg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531720; x=1798136520;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9nDHmDVeycN4VRBG5+x4rx2F7b4h8sBNmOeDG0u17/k=;
        b=TthM8NFyeqzVw/nz4Y1m/FWfy+IuWHkj0qCcQMZj57utPUYsw6p6FFc79xZKSwJwHz
         sCT1XY19gvKB48k8cjmID638MvU1WtpjttVPYRhWKy3QUWXCGKoTYAy9YxU6d0P3ZCh8
         nWDRwKVpx34jSNTTfxfv42Piy3MwjvaUkTc3IY8zJahacfFg7RYqJ0PEPrUQMlS5JCop
         uPD/rm4Iwi89sADPXNmkIzVuOGhdgXdqKdSQHopZBd7ivmA2UQWMR55BtxfUvG+/o23Q
         FN8E54Hdm8Lle/BJ71A5iKfKNKwc1okir6Q5hA6bpD/NfsAD9DEfI8GTczZ/vebKVach
         61KA==
X-Forwarded-Encrypted: i=1; AL+hErGzrekpeZdxP0Pv78saXWuNlQNZe9iima99lT5PO3F2FXWLTMOgGkvGGu6sshO4IuMXbWkuXHI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPrAUqEJoP398pwn6ht1Nos9gQ8TAtCSTVGJ+Q2AP2YLUbIWWH
	0D2RNN6WjRDbeFrsSE54Z+10wKb4j1SBL7z1ri7JjlJjUb4fTctRekC/s1NWuWrSLJ6K/4xDIey
	LdJYtP4mQiIU4WTHoo8FB4RnQPS2NGq9q9OxgN9+I
X-Gm-Gg: AZFdTZf4N/OFoPjeeTa+ApzdRlXUFLNGdjmKoMShr/4qFpuX68an0aZ4Sk2ciTqH+mJ
	Px9DTk1+Sqmu5Hm8tXCT3eoj/Hdr/C6gELnL3fcqqIc1cBtAegNgsdafIfm0VF4WsM385KObqPi
	21f/Q4zaH5OPduQC7KLgmb8WQlAq2kJalmMUHqleGCFyd/seONP+NnY05HZtOONqDNmGuS1fuWB
	4NnbxMQXpCTzu+tJV7k0sbfLNMBB8LQXg1GI+QjHIPNqLx7uKUJMufHdtBnuVfiKw5vMabuafO2
	Haf2HFUMqYu0o0q8YaBAUPXA/IscGHwaYW4ewWtSdeWUw9VULs60ALVOVwhPT0+9hd8TkmMiY6L
	HdQLvluIbtARNikcodS1+CE0NwedQRfwFvAbnkC5VWPVn6f+3NSMGx6LyBGzES0ROIkC6D0Vwdq
	h4o75N1x5XjODVjJ6aUezoSPTx4fM3YbguwVYDU3CFE0YaXKlZsXD0KA9EgyBmYk1KQBaYBl25x
	oIfNdmUwYNzci/oFe4jnnj3Yqfl
X-Received: by 2002:a17:90b:264d:b0:3b9:47e9:97a2 with SMTP id
 98e67ed59e1d1-3b9701ebe6emr2183347a91.58.1797531720342; Thu, 17 Dec 2026
 10:22:00 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <QDISC-TIAE.v4.r0.20261214094809-2@mojatatu.com> <179752327079.3147.9886526406752794573@kernel.org>
In-Reply-To: <179752327079.3147.9886526406752794573@kernel.org>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Thu, 17 Dec 2026 13:21:48 -0500
X-Gm-Features: Aa3M54r0sghtcqTEGZiILAPEq-4fvFnruh4aiD49akfZ6gJdQ8cyb6w5-J4JHMQ
Message-ID: <CAM0EoMk440Hf08Wg-f5aSE7CgMBuwjbHOf-03_6FuxQPf+HfGg@mail.gmail.com>
Subject: Re: [PATCH net-next v4 2/6] net/sched: fq_codel: skip empty rounds in
 the deficit refill loop
To: netdev-bot+sashiko@kernel.org
Cc: victor@mojatatu.com, netdev@vger.kernel.org, jiri@resnulli.us, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, willemb@google.com, 
	pabeni@redhat.com, horms@kernel.org, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 11:10=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 1 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The bulk skip in __fq_codel_dequeue() (net/sched/sch_fq_codel.c)
>   only bounds the work until the first flow can be served.

trudat.

pw-bot:cr

cheers,
jamal

> - [Medium] net/sched: futile O(N) scans in __fq_codel_dequeue() on mixed-
>   deficit traffic
> - [Low] The commit is a bug fix for a DoS reachable from an unprivileged
>   user namespace.
>
> --
>
> net/sched: fq_codel: skip empty rounds in the deficit refill loop
>
> This patch adds fq_codel_skip_rounds(). Once __fq_codel_dequeue() has don=
e
> FQ_CODEL_SKIP_ROUNDS_THRESH one-quantum refills, it adds all the owed
> quantum rounds to every flow on old_flows in a single pass. The goal is t=
o
> avoid the long spin under the qdisc lock that happens when a size table
> inflates packet lengths far beyond the quantum, and later scans are limit=
ed
> by a refill counter local to the dequeue call.
>
> Link: https://lore.kernel.org/netdev/179182028153.434549.4854377793269282=
267@kernel.org/
> Link: https://lore.kernel.org/netdev/3ab59725-e34c-4243-bc72-d93f837bcad1=
@redhat.com/
> Link: https://lore.kernel.org/netdev/CAL4Wiir0Gev+Uh6+S9oMkKnb6Keq=3D84PZ=
Wj81zTEySbv0zqOvQ@mail.gmail.com/
>
> > Reported-by: Sashiko (nipa) <sashiko-bot@kernel.org>
> > Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260819143=
213.57401-1-jhs@mojatatu.com
>
> [Severity: Low]
>
> Should this have a Fixes: tag?
>
> The one-quantum refill loop in __fq_codel_dequeue() goes back to the
> original fq_codel commit 4b549a2ef4be ("fq_codel: Fair Queue Codel AQM").
> The commit this follows up, 8f735d64382d ("net/sched: bound qdisc_pkt_len
> to prevent qdisc soft lockup"), has "Fixes: 1da177e4c3f4".
>
> Without a Fixes: tag, stable trees that took 8f735d64382d might not pick
> up this follow-up. The sibling patches for fq, fq_pie, drr and sfq also
> seem to have no Fixes: tag.
>
> > diff --git a/net/sched/sch_fq_codel.c b/net/sched/sch_fq_codel.c
> > index e0fcda26ff621..81b27008febb3 100644
> > --- a/net/sched/sch_fq_codel.c
> > +++ b/net/sched/sch_fq_codel.c
> > @@ -281,12 +281,81 @@ static void drop_func(struct sk_buff *skb, void *=
ctx)
>
> [ ... ]
>
> > +static bool fq_codel_skip_rounds(const struct fq_codel_sched_data *q,
> > +                              unsigned int *scanned)
> > +{
>
> [ ... ]
>
> > +     /* All flows have the same quantum: the non-empty flow with the
> > +      * highest deficit is the first one to get credit.
> > +      */
> > +     if (max_deficit !=3D INT_MIN)
> > +             add =3D DIV_ROUND_UP(1U - (u32)max_deficit, quantum) * qu=
antum;
>
> [ ... ]
>
> > @@ -298,6 +367,16 @@ static struct sk_buff *__fq_codel_dequeue(struct Q=
disc *sch)
> >       flow =3D list_first_entry(head, struct fq_codel_flow, flowchain);
> >
> >       if (flow->deficit <=3D 0) {
> > +             if (unlikely(++refills >=3D next_skip) &&
> > +                 head =3D=3D &q->old_flows) {
> > +                     unsigned int scanned;
> > +                     bool skipped =3D fq_codel_skip_rounds(q, &scanned=
);
> > +
> > +                     /* Bound the cost of scans to the number of refil=
ls. */
> > +                     next_skip =3D refills + scanned;
> > +                     if (skipped)
> > +                             goto begin;
> > +             }
> >               WRITE_ONCE(flow->deficit, flow->deficit + q->quantum);
> >               list_move_tail(&flow->flowchain, &q->old_flows);
> >               goto begin;
>
> [Severity: Medium]
> Can this make __fq_codel_dequeue() scan old_flows twice on ordinary
> traffic, with no size table involved?
>
> refills counts every deficit <=3D 0 head flow. That includes a flow the
> one-quantum loop has just refilled to a positive deficit and moved to
> the tail of old_flows. Once a non-empty flow with deficit > 0 sits at
> the tail, this dequeue call already has a servable flow, so
> fq_codel_skip_rounds() cannot change anything.
>
> When refills reaches next_skip, fq_codel_skip_rounds() still walks
> all the remaining flows of old_flows. It stops at that tail flow and
> returns false. The one-quantum refill loop then walks the same flows a
> second time.
>
> Take the default fq_codel setup: flows 1024, quantum 1514, no stab.
> Add eight or more backlogged TSO flows sitting at a deficit around
> -64000 after a 64KB packet, plus one flow sending MTU sized packets.
> Each time the list rotates, this happens:
>
>   - the MTU flow at the head is refilled to > 0 and moved to the tail
>   - the eighth refill starts a scan over all the TSO flows that stops
>     at the MTU flow
>   - the refill loop then visits those TSO flows again before it
>     reaches the MTU flow
>
> That roughly doubles the flow visits and flow struct cache misses
> compared to the current loop. It runs under the qdisc root lock with
> BH disabled, in the normal dequeue_skb() path. It repeats for the ~42
> rounds the TSO flows need.
>
> next_skip =3D refills + scanned does not help here. Both refills and
> next_skip are locals that are reset on every call, so the backoff is
> lost when __fq_codel_dequeue() returns. The next dequeue pays for the
> same futile scan again.
>
> The counter also advances while head is new_flows, because ++refills
> is evaluated before the head =3D=3D &q->old_flows test. If seven or more
> exhausted new flows get refilled and moved to old_flows, the first
> deficit <=3D 0 flow seen on old_flows triggers a scan right away. That
> scan walks old_flows up to the flows just moved from new_flows, which
> often already have a positive deficit.
>
> Would it work to count only refills taken from old_flows, and to skip
> the scan for the rest of the call once a refill has left a non-empty
> flow with a positive deficit at the tail? Or is there another cheap
> way to know the scan cannot help before starting it?
>
> [Severity: High]
>
> Is the work in a single __fq_codel_dequeue() call still bounded once CoDe=
l
> starts dropping packets?
>
> fq_codel_skip_rounds() computes add from the non-empty flow with the
> highest deficit. Only that flow's round class becomes positive. Every flo=
w
> ahead of it in old_flows stays <=3D 0, so each one still goes through the
> one-quantum refill and list_move_tail() above. With
> next_skip =3D refills + scanned, the next skip is only allowed after abou=
t n
> more refills.
>
> If codel_dequeue() then drops the packets of the flow that got credit, it
> returns NULL. The existing !skb path in __fq_codel_dequeue() then jumps
> back to begin within the same call:
>
>         if (!skb) {
>                 /* force a pass through old_flows to prevent starvation *=
/
>                 if ((head =3D=3D &q->new_flows) && !list_empty(&q->old_fl=
ows))
>                         list_move_tail(&flow->flowchain, &q->old_flows);
>                 else
>                         list_del_init(&flow->flowchain);
>                 goto begin;
>         }
>
> The rotation gave the rotated flows one more quantum, so the next round
> class is now positive at the tail, and the cycle repeats:
>
>   fq_codel_skip_rounds() scan
>   about n one-quantum refills + list_move_tail()
>   codel_dequeue() drops the head class and returns NULL
>   list_del_init(), goto begin
>
> This can happen once per distinct round class, up to about
> QDISC_PKT_LEN_MAX / quantum =3D 4096 classes, all inside one ->dequeue().
>
> Here is one possible setup, reachable with unshare -Urn:
>
>   - a root tbf with a stab that maps packet sizes to distinct inflated
>     lengths
>   - a child fq_codel with flows 65536, quantum 256, and target and interv=
al
>     set to 0 (fq_codel_change() has no lower bound on TCA_FQ_CODEL_TARGET
>     or TCA_FQ_CODEL_INTERVAL)
>   - two non-ECT packets per flow
>
> The first packet of each flow is served from new_flows. That sets
> cvars.first_above_time and leaves the flow on old_flows with a deficit of
> 256 - len. On the flow's next visit, the second packet takes the drop
> branch in codel_dequeue().
>
> Would the total cost then stay around K * n list operations? That is
> about the same as the unpatched loop, or more once the scan passes are
> counted, and it runs under the qdisc root lock with BH disabled.
>
> Scaling from the 72.7 ms figure in the commit message, n =3D 65536 with
> about 4096 classes would take hundreds of milliseconds per call.
>
> The reproducer in the commit message sets target and interval to 100s so
> the AQM never drops, so it would not exercise this path.
>
> Would it work to compute the skip so the head flow itself gets credit, or
> to cap the refills, drops or detaches per dequeue call?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com
