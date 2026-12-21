Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797853114;
	b=ECQAfrrTcZUs7brlbfZgusAIvvDPiOdFbLIRwCCUYT7G2gp0tATaxPFm3Jzsoj5AjdUC
	 +MWUzu1e9cajXyCX4e95TTh2KLk1C1lZpqzksvw7zW0ZMWTxHJa/ELWyndrs1SlTJRuTI
	 y43MMFzF9XOY2AxyGjxTTBWpET1Ie2Rkpv64Dp3U9bDv9Y9vPy720N54w3xLTAEWEfvYh
	 ruJLwWatgHyQs3r0pzQwMaVHbUDlzcvlmSkpuhMcA0gftYucSbbnx2LdrgNvxAAsWfz7P
	 ynzhOm9p5HXjatuhLnAA4Ky080kRIdSQgkKT2d3lyIKrmlozMV6pktx7B2HlezAjZFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=wrPjvPXCTRTat9Gu0BDTE1JLA8ydtEOTHEPWeXwXwyo=;
	b=o68935YoodcUpWcuT4HVFL7hihYIF+bSDic0L67Np/XHtHJbDfCPW2ND7WCSTjKkc94p
	 jmnmL1GgVUki9oaZ9urkdfQQIi5rX/PdhLZXx89hx8oe4AZWysa97E7o5osUuRQujnP7S
	 7LyoEKCIbm0x/AU2IPNce4vUOwmzmRj08e6DYPOa5CnwMCb4guX8V8YWQxan34tllvZct
	 mKNGLRUMOvnKiEqZ3XurVvKrRwtYU8swtBPxGJAq9bZeXSpDGU6JH3kDSSqggN7/CrC6S
	 avH/3ZVlC06o0if0XFCZnN2yeMAubQkZqxK46rXy+wQH+/ThufMNVKD7wt8FI9z1boA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=B64oKIlh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A8B606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 11:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1A8B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=B64oKIlh
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so2714280b3a.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 03:38:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797853113; cv=none;
        d=google.com; s=arc-20260327;
        b=fhmmiZO0/aR8YQb7jDf6hLcX5UieOUWJN7K+++Dho1fFedfrjYHFDLqY2XD4dLn1dp
         NGvrIO/dNhsD6d5WhprDi+SehoE5xrhk2165ry0Jw20GVeQoujDy+taHKfh1ZSHRgSRi
         jqKF7mN1pviRAW4ov1vZbWQWmUZ5duUVXKBBpNyIsVkHMoZkt5Xp/h7eQaEtfXDXRjIC
         /sGtNNNRfF+mRvvBdCIqjjKMRFXjLxsrum4yrHpYX6NdC1XCvoB+szPj3/jVm87HMr8B
         41KIV+CvrLTfcIlHzqDLPgZ4jnh5slEo8CTSXR/+Ofjkpg95KkygwEBwszBmM8Do/M6i
         7fAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wrPjvPXCTRTat9Gu0BDTE1JLA8ydtEOTHEPWeXwXwyo=;
        fh=aTwNsCyryOpiMrxFUUDlYnK2oXF3T8INFAOFiobQQ+k=;
        b=aryhgvjweZnwLWfGQsXgcw+ZzZ75AF7oVsBGDNkCJmVEP6ncK36eacnkby9S83H0xj
         hYb7dLe6Mzu84dlowaWJnkZ9KL6qozawhiVzr2/8WJN/uW7yhpFLg+oNpQIhnoqHaYSO
         ExiScMGz+TuyJXiOEwA7FRwVaPNlK5ZWTxlsJ0bPHky6K63kcPX/5o2m+vnrEG46/vRx
         FSCtlN0DeOj3pc/KpyRF9bv3K/I3alTZ1WueAVHlxawowHcmYJDga0yK63tsKVe+P4ez
         DKIyn1Wxb/1potU/mzDwt/TE3+RZYokpIvWzbAjTKPIlnls0DBn9gQmfXE1Jp78aXBKk
         b4bA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797853113; x=1798457913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wrPjvPXCTRTat9Gu0BDTE1JLA8ydtEOTHEPWeXwXwyo=;
        b=B64oKIlhxWRNN33roNoEfyqXcqdAXtBTUzVIRatPQHuz8VQhNwRf4Nu5YEyZ2xgvXL
         aXT+KIOfoDPgym0kaKQOm0pPN9QAy+YAt1l2/tNy/MD5sZciTuHnhnPkOU8sOrPbhg+i
         yFXPAmtUJyHiNG8nj41olmBkkpB9tHpYUIYko=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797853113; x=1798457913;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wrPjvPXCTRTat9Gu0BDTE1JLA8ydtEOTHEPWeXwXwyo=;
        b=vPqNU4tjH9v20RRauUy7iMcpizfYPYlU7IAgz5dtcJO3r+7G7MxJgqPzFN/A0n7CS2
         89/kU3yGJFdAziCOBBGhCyjBSj1jiuB7wy6AOJbvWA2XkNq8qnrGZ3J8JT9Cgw/WAvgB
         2/9yZmOGLGcWvzMaFyWBGePzISJQZJr4LtcD+BXTVOJfwQ3Zqp5CaVQnlAa71wFq+u53
         U8IOdgeQiE4HA+BdBEZeZjWcqG2eCeFLeVXQ4d6MYXWo8to5X56FiE1C4N4O6dcEWTaS
         frlsFvYWivf/cxJyyvmXuz0J5AJWtZu2EwGqPWo2HSVLH0W+K96aRfAe806xXkPdmMgH
         ApmA==
X-Gm-Message-State: AB4q+uGuwFjGp9m/4CCVGrbZ+Dv0aQ8dIi3WNlCAqKOEcGh9pFGTSCHB
	WFYmatZB9ie2Br7M5cF0sbn4fDCFrm93F2wA+wrbBCUYFA+du5jcGxYxc1/PNnwp6oRXKu7ohBG
	rLZa5lYRDw4+bM4ya6iRfGB+MPD/ovcn3yjSKnGuT
X-Gm-Gg: AZFdTZdDwHmMIf7uq0T3oY3xtGTxZ1x+nh5e4joApJuUM04ZNIZ5XJzHk4VJsptsbEG
	WF7pEpmiRHr64EYLgrxYvUuG34wWi+fXI9+vg0pb+r0N/X/9UdTJ8KYsrE0FzuKEt1i0DIKlFia
	cW56yVXKkoRZx4mBIOj2KoIAUEp8FE93pARNOmqIeMtbYU6r20gPX6dLEy1m/vB/sYx3LcmSLH6
	5Kn8MYINfME/xHVer/TLswD3oPr96GCTgiu1ffj6Pz6OBh+g04wTiUTPJognD07ERMTltAmvbdB
	KQrB9baTsxJNnHOTxaVKeMBp53w8f0UZd0ENh+RENjg1ryzCLRR/i5Jz8JXDh5FCqgYSvhy3PSO
	dg4fGDPPO4vwtF4UjLsjA8Toke5fDN8l6Xco2nqNi/H3GFDC+fG/X8TnBGLnNITIk+3DBctxkyL
	b2z4ie7uivhLbmwNtS/WU9rHiQfeTixBDpSqLUeQGuXvmb8yQjtYbEVvh2Oonzg3LzVyAsZb7S1
	sbjqYLyba2cDdpxesm8YRSenFatmg==
X-Received: by 2002:a05:6a00:984:b0:8e0:4cad:492c with SMTP id
 d2e1a72fcca58-8f24613f7fdmr5838724b3a.53.1797853112860; Mon, 21 Dec 2026
 03:38:32 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <QDISC-BA27.v20.r0.20261220192157@mojatatu.com>
 <QDISC-BA27.v20.r0.20261220192157-2@mojatatu.com> <CANypexQ+ckDZQaQk4j+1968kzrh4FrJQRhYqPWdTUj3yBjW-jg@mail.gmail.com>
In-Reply-To: <CANypexQ+ckDZQaQk4j+1968kzrh4FrJQRhYqPWdTUj3yBjW-jg@mail.gmail.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Mon, 21 Dec 2026 06:38:18 -0500
X-Gm-Features: Aa3M54q0a7zP1YV2m7teR1hAWgrntfXZhua84SUDPxYU_zjTv8jIynfJMv1bG1k
Message-ID: <CAM0EoMm3E3H2bafBZN+f+am9tBe6fhdET6Jq8+42C_+4k0x9zQ@mail.gmail.com>
Subject: Re: [Cake] [PATCH net-next v20 2/4] net/sched: cake: use a dedicated
 split-GSO list iterator
To: dave seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Jiri Pirko <jiri@resnulli.us>, 
	Willem de Bruijn <willemb@google.com>, =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@toke.dk>, 
	cake@lists.bufferbloat.net, Victor Nogueira <victor@mojatatu.com>, 
	Stephen Hemminger <stephen@networkplumber.org>, 
	Vinicius Costa Gomes <vinicius.gomes@intel.com>, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 8:29=E2=80=AFPM dave seddon <dave.seddon.ca@gmail.c=
om> wrote:
>
> Dear Jamal - Goes without saying, but I'm going to say it anyway.
> Thanks for all the hard work!  I thought you were going to rage quit
> at ~ v10, but you're still powering on!  Great stuff!  The kernel is
> going to be better for it
>
>

In my view, in this human vs machine battle, perseverance and adapting
will be the biggest factor for survival going forward. If i give up,
then this:
https://x.com/DataChaz/status/2134614398220255408
The bots are learning from us and i am trying to learn from them and
adapt. I may burn out - not there yet and I wish I had more time.
I could give an hour-long talk just on this series. In the early
versions, I fell into the trap of adding "just one more fix" for the
issues the sashikos complained about. Since about v15 i stopped.
Note: This is a complex patch (36 files changed) addressing a
long-standing accounting issue involving multiple qdiscs each of which
has developed its own personality over the years and involving
hardware offloads which i dont have access to (I have about 3-4
private changes to netdevsim to simulate hardware offloads as they
come up, some very very ugly). So it could be an outlier.

Ive come up with a slogan (plagiarized from someone i used to work
with many moons ago): "no good deed goes unpunished":
Every fix one makes in response leads to: a) more corner cases found
because of that fix; b) more issues sashikos complain of in the form
"you did not cause this.. but here's another bug that could be fixed".
2 days later another 5-10 bugs sashikos complained about are
reported/fixed by other people on the list. In the tc world we got
blessed with the punishment because bugs are being fixed.

The biggest thorny issue still outstanding is the accounting
arithmetic (wraps, ceilings being hit, but it mostly boils down to "if
you had this qdisc on top of that which is on top of this other thing
on a lunar eclipse") i.e still ongoing corner cases being found.
Here's one of the newest: "unoffloading a hardware qdisc after a link
flap leaves sch->qstats.backlog wrapped" which applies only to qdiscs
offloaded by the Mellanox switch and nfp and i need to find a small
surgery incision that doesnt affect other qdiscs and scenarios where
those qdiscs are non-offloading (i leave a small thing out -> more
punishment coming)

I keep reviewing to see if there's a smarter way to fix things but it
is a futile exercise - it may come to me at some point.

In any case, here are some stats:
- patch v1 went out on 2026-09-22 (that is 3 months ago)
- mean time between patches: 5 days (lately mostly delayed by sashiko
nipa not giving its review for 7 days). Worst was 20 days (I think
this was due to the net-next closing effect)
- I spend between 30 minutes to 2 hours on each version (and Victor
has invested many hours reviewing); on average about 90 minutes per
release
- Perseverance metric: There are 33 tc submissions i am keeping track
of where the authors gave up. 65% stopped after v1.  20% at v2, 10% at
v3 and 5% at v4

I am leaving out many details, of course but hopefully no more than
two more iterations to beat the machine..

cheers,
jamal
> On Sun, Dec 20, 2026 at 4:24=E2=80=AFPM Jamal Hadi Salim <jhs@mojatatu.co=
m> wrote:
> >
> > skb_list_walk_safe(segs, segs, nskb) reuses the list head as the walk
> > cursor, so segs no longer names the segment list once the walk finishes=
.
> > Use a separate seg cursor to keep the head and the walker distinct. No
> > behaviour change.
> >
> > Reviewed-by: Victor Nogueira <victor@mojatatu.com>
> > Acked-by: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>
> > Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
> > ---
> >  net/sched/sch_cake.c | 22 +++++++++++-----------
> >  1 file changed, 11 insertions(+), 11 deletions(-)
> >
> > diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
> > index 694d1c2f0293..7b34107b0f13 100644
> > --- a/net/sched/sch_cake.c
> > +++ b/net/sched/sch_cake.c
> > @@ -1814,7 +1814,7 @@ static s32 cake_enqueue(struct sk_buff *skb, stru=
ct Qdisc *sch,
> >                 WRITE_ONCE(b->max_skblen, len);
> >
> >         if (qdisc_pkt_segs(skb) > 1 && q->config->rate_flags & CAKE_FLA=
G_SPLIT_GSO) {
> > -               struct sk_buff *segs, *nskb;
> > +               struct sk_buff *segs, *nskb, *seg;
> >                 netdev_features_t features =3D netif_skb_features(skb);
> >                 unsigned int slen =3D 0, numsegs =3D 0;
> >
> > @@ -1822,19 +1822,19 @@ static s32 cake_enqueue(struct sk_buff *skb, st=
ruct Qdisc *sch,
> >                 if (IS_ERR_OR_NULL(segs))
> >                         return qdisc_drop(skb, sch, to_free);
> >
> > -               skb_list_walk_safe(segs, segs, nskb) {
> > -                       skb_mark_not_on_list(segs);
> > -                       qdisc_skb_cb(segs)->pkt_len =3D segs->len;
> > -                       qdisc_skb_cb(segs)->pkt_segs =3D 1;
> > -                       cobalt_set_enqueue_time(segs, now);
> > -                       get_cobalt_cb(segs)->adjusted_len =3D cake_over=
head(q,
> > -                                                                      =
   segs);
> > -                       flow_queue_add(flow, segs);
> > +               skb_list_walk_safe(segs, seg, nskb) {
> > +                       skb_mark_not_on_list(seg);
> > +                       qdisc_skb_cb(seg)->pkt_len =3D seg->len;
> > +                       qdisc_skb_cb(seg)->pkt_segs =3D 1;
> > +                       cobalt_set_enqueue_time(seg, now);
> > +                       get_cobalt_cb(seg)->adjusted_len =3D cake_overh=
ead(q,
> > +                                                                      =
  seg);
> > +                       flow_queue_add(flow, seg);
> >
> >                         qdisc_qlen_inc(sch);
> >                         numsegs++;
> > -                       slen +=3D segs->len;
> > -                       q->buffer_used +=3D segs->truesize;
> > +                       q->buffer_used +=3D seg->truesize;
> > +                       slen +=3D seg->len;
> >                         WRITE_ONCE(b->packets, b->packets + 1);
> >                 }
> >
> > --
> > 2.43.0
> >
> > _______________________________________________
> > Cake mailing list -- cake@lists.bufferbloat.net
> > To unsubscribe send an email to cake-leave@lists.bufferbloat.net
>
>
>
> --
> Regards,
> Dave Seddon
> +1 415 857 5102
