Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796035459;
	b=GmHCuIsZNcYChCn2W4IOAwJ7VM8oJug+K5Z1OHKFQ7gfthyCppfwqppHqxiPJKqZYDOy
	 5U1duGUm90Fx4F52t37Kw3AXWEKSMbumwaODTL2KxRNffz2Zfz4Qhw838TJa10CCtQzpk
	 5UCgXerIVyehh9ZJ3lQU3pzU3qeLze2Ndfw0eaOmbLcGCN6lMtcXD6Od9rDT4XhlS4MhE
	 zVQxKmYV4LK/uL4H5cFITaQV38Y59Lpp0YHusSWlEO76qFllx1o1SrfmH5UXy/nO2MWQE
	 2JwFYj01FaAkEv4QyPZzj4yd/Q6YZtAalfk1H6djTFLJbZaTVcUQggfNDsix7hXk63w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=5CS30cAxJEpqoAcT/ok9ybLQwjdEdBGXG2C1Ap+JY54=;
	b=ym82f3NO+KMfwnNf90M4hfi1JhRhsgpu0jBSIQV1ytRmkvnUgsVAQbz+9kxtSgrHn1UL
	 FEWvGCRm1yZCfdZGOCIV6UTfP8P5NPbmeNVsqGfsH/UgO1aWH5m133X0ZtgHmHwrrywZd
	 iIaHPyfsz7H3y8+yu3eEXxf00KfXMZIWSIK6/I2R9vQvY2vH/8EYWK2/LBGCAJUVx4gzO
	 Hudu/XOJ5hDw7gjbeCYSqlrc8C6acd1XaXq25qKPzhV4x7GFusQ/lEVNhoPavQgR8fFgb
	 6ImM8sJcxeUt9nTgF7IM07dvjkAmHege2wArw9VZiLGWdbWLOKiYaCFYQoKQ/MqNzjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=sh2IPOlQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEAAB606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 10:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEAAB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=sh2IPOlQ
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so5346670b3a.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 02:44:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796035458; cv=none;
        d=google.com; s=arc-20260327;
        b=BYTIWA8XB/JQhZo+9736PSihtcvyaTcRl9wW0/O5OBBIPJoSrJ0xdADin71NEbdN6t
         vy2svlnFwY8bd30E0cbn6cheMG+FXxJ/Gg+C8gsGtoeGeIhjOmIEAtTqFNXaqtFHAT65
         6jhL4nmFTn2/ozG0K936KjnWjEnppcVYPMxtJNUYluAdHCZKrpI/XHf/DytYUKOBehND
         mlvZQZphZAibWI79JkfVfRqDqzarfFuDjQbepj2CbPg/oRLUXgDhXfQ3ux+X+E9iBnMG
         qgSxy3yhWVFbZhytC86iS0rNqLRH2tShlQVpf7Kw5xSFpnP71xWeXRXoXzlU6XGub4Rs
         dyDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5CS30cAxJEpqoAcT/ok9ybLQwjdEdBGXG2C1Ap+JY54=;
        fh=/JRo5etiqGp9Zy1NWi56ZZYX/xbM6ZRXnWa93KmCb24=;
        b=jsk3ss+qcK9dGjS+Xcb59GoMySbse18ggxPOjARQSdjOIpMxgIkIy6ALsv2Z/wnp9O
         ik+aHe9w0K1N+mggbT4DRN8SGtQ19OC8C2GLQKl+0Da68DvAcbK9HBqbspItaZrmC9AR
         qyTxA9wL8xPjEBuho5t9zYMt6JY0zTgBkSTw+eic7E/vsDRsunsUocTUp2zH1PVxw2fS
         GFDSBKAxmvsvNS80AuJ1LPiejnsKoigbNdYxOX7yQZ0+ZYEwiX4GZSZy9U6ZcNCmNahd
         zjO6aLHFpfcTnli1z6TqQYOZRZpiXu/X7X5RcaTVePaCc7A6xNnSp5qytcZL9abXRJUS
         MBaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796035458; x=1796640258; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5CS30cAxJEpqoAcT/ok9ybLQwjdEdBGXG2C1Ap+JY54=;
        b=sh2IPOlQN3ZOdLvbspO9BjXc+l9/G6lYgyoMy15CC1EuucWzbOZVwlFCVb9sOfXXdi
         zz5TUBUGSWqBQGiOlH3xqLL1Trcxb2jvaA1QwJUj4UoloG/7dQhyKT4jDmRiT2xhpHvw
         y3YoPncGc7SVBUBpFG56vlByYc2VwkKPh3rQU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035458; x=1796640258;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5CS30cAxJEpqoAcT/ok9ybLQwjdEdBGXG2C1Ap+JY54=;
        b=bLRJk5ES3zEdGV9FFPxto4O1/BzjbG/6zWTxvIuERa6aUPQQ83n/wcuML99t/+C0WZ
         ugHBAFzJUj0iNf7DkpIfHtDMO38ur1NN3m4fVFTMsQ6KAfGdpT5UpATwqhoHsjvpJMEy
         DjBgx4GL4KAXPIxqFo2FuD9VCaPcJlh+msElhpY02LAkxErmflQTk6fJx3jg9sls3Um8
         IT6H8oE/AhezkjF0P1aAQOoZZXEcJYiUze4Rx4lxOrZsz091pO4X2V9JmPU69gbkwglS
         TXgkXpvK5ze4KgIbpC5Of6o5VXCmGzVC82Q9tS5B0vmCTNFNMun9iLrWiWwHZALyIy9k
         O//g==
X-Gm-Message-State: APuU4Z9qtCud2ZttUHs2cAJNrmhydPMOX9F4ri8VXe9LXKFmctjyW5V4
	/+t7nTT0hcgcrVGWOZS7HgCXeuMTquAaJvqCmCAaJnP7H9R8yIID1uhWe29wzbS0l7Ax0xGBY65
	HhdIPcMn6fkIKYrEzqqXVGbnGAYG5eaX0M8QW1144
X-Gm-Gg: AZFdTZcvn1dD1wiIoyX88zwZnH0Gq+XM9BO5LHhyKOd40M2yqijkvNmCuOa3zwhRM32
	Inu7M1548KRpZ8t8MqhHg3/01cdMK7weaLz4rDtHco4cjHjdvgXCU7qLUqxsPDVcsCubjOgH9uf
	oXKVrMeBpT//mB809g41F+EN8f+uMlNmgrMQTxuJ2TURZJlNoPHojT+PR5xo/6lN5W26G0lonuY
	LwcvpqVLZnH6j2jnkBBvsJMuXx6HWpzeZ6gBJETfJ5tIwNkOwIeXfQHRU3yCePN4ZhQTHfTui3Z
	tyfRDB+zng9wLid8CH62hWMfaKQHXg98Y9Q6fWlCL3o0JbYusdCP7JlxlSQoI3OfeNOMSpjAPoG
	5kYIuCrglwBiOWUtfW9/Rq0FMpLrwYqMSRzaiN3u15Tm0cuM2EwKNgX7/FU2RYIAK1Ui6yFRIF7
	YpAJbpeBdilee5S3MQkQCn2uYqioZDPCbDV/0jkv9cFpzPMub2mWq9jrDn2kmRce7bm8EqMWSt+
	MB4hkDTVd8IOmlB+V9IVBFMsBYbSck=
X-Received: by 2002:a05:6a21:1b81:b0:3fa:17db:6e65 with SMTP id
 adf61e73a8af0-4014bc4bcf5mr33230584637.39.1796035458042; Mon, 30 Nov 2026
 02:44:18 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <QDISC-BA27.v14.r0.20261128181551-3@mojatatu.com> <179603287226.3146.11753213620888850974@kernel.org>
In-Reply-To: <179603287226.3146.11753213620888850974@kernel.org>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Mon, 30 Nov 2026 05:44:06 -0500
X-Gm-Features: Aa3M54rMKRpc_utbNq6XNTpG7AiyhN5GjqqDr1r5heAecBBehoGjRaGvyxJMCp4
Message-ID: <CAM0EoMnx9HWhCZ-t9rO-1SakmoVY+XGX_d7Dv0LVEr_eanJJgw@mail.gmail.com>
Subject: Re: [PATCH net-next v14 3/4] net/sched: cap the accounted backlog
 before it can wrap
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	jiri@resnulli.us, stephen@networkplumber.org, vinicius.gomes@intel.com, 
	toke@toke.dk, victor@mojatatu.com, bjorn@kernel.org, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:01=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 11 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 5 =C2=B7 Low: 6
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The patch fixes a long-standing, user-namespace-reachable wrap
>   of the u32 sch->qstats.backlog, which leads to wrong AQM decisions and=
=E2=80=A6
> - [Medium] netem's GSO corruption split grows every ancestor's u32
>   qstats.backlog, and nothing checks that growth against the ceiling.
> - [Medium] taprio's u32 counter can still wrap when a child splits a GSO
>   skb, for example a tbf grafted under taprio running tbf_segment().
> - [Medium] qdisc_offload_dump_helper() clears the offload exemption latch
>   before calling into the driver and only sets it again after a=E2=80=A6
> - [Medium] net/sched: taprio_resync_backlog() omits gso_skb and
>   skb_bad_txq packets
> - [Low] The commit message understates what this patch fixes.
> - [Low] The commit message has an inaccurate statement and leaves out
>   several behaviour changes.
> - [Low] The new split-refusal paths in tbf_segment() and
>   dualpi2_qdisc_enqueue() drop freshly segmented skbs with=E2=80=A6
> - [Low] The comments behind taprio's new mirror accounting say every
>   child is TCQ_F_NOPARENT.
> - [Low] taprio_dump_stats() now calls taprio_resync_backlog() under
>   qdisc_lock(sch), which rewrites both sch->qstats.backlog and=E2=80=A6
> - [Low] qdisc_qstats_backlog_apply() is documented as taking a signed net
>   change ("positive removes, negative grows"), and=E2=80=A6
>


Thanks for the fast response. I will send a v15.
It was a mistake to introduce TCQ_F_HW_BACKLOG in v14 because the
sashikos will now open a can of worms on the offload path if i fix the
suggestions being made ;-> this series is already 31 files - and in
the sashiko philosphy of "no good deeds go unpunished" every added
file and every cross-file rule is another opening for findings, so I
would rather not grow the surface for something the cap does not
depend on. If i go that path i can be assured of going another 5
rounds.
Summary: I am dropping TCQ_F_HW_BACKLOG and going back to testing
TCQ_F_OFFLOADED (as was in the earlier patches). It is new state for
an exemption that is not critical for the wrap/capping (which is the
core of this series). Going back to TCQ_F_OFFLOADED removes the state
and the rule.

pw-bot: cr

cheers,
jamal
>
> net/sched: cap the accounted backlog before it can wrap
>
> This patch adds qdisc_backlog_overflow() and calls it at enqueue in most
> qdiscs. A packet is dropped once the u32 sch->qstats.backlog can no longe=
r
> hold its accounted length. The patch also makes the backlog removal helpe=
rs
> saturate, changes qdisc_tree_reduce_backlog() to take an s64, adds
> qdisc_ancestors_backlog_room() for the tbf and dualpi2 GSO split paths, a=
nd
> reworks taprio so it mirrors its children's net change.
>
> Closes: https://lore.kernel.org/netdev/20260818101130.16203-1-jhs@mojatat=
u.com/
> Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260818101130.=
16203-1-jhs@mojatatu.com
> Link: https://lore.kernel.org/netdev/CANn89iLfMJV7ancKH1Gjzzm7ZUG-gKcrczk=
JjJEWN5sCuWd-ug@mail.gmail.com/
> Link: https://lore.kernel.org/netdev/CANn89i+GOFH_8g+vSV0jUj0aBqLYVWuFOrH=
uDggZu9kPC_m6tQ@mail.gmail.com/
> Link: https://lore.kernel.org/netdev/87a4oottcj.fsf@toke.dk/
> Link: https://lore.kernel.org/netdev/87pkxks68f.fsf@toke.dk/
> Link: https://lore.kernel.org/netdev/179231932946.3135.749747899018638568=
8@kernel.org/
> Link: https://lore.kernel.org/netdev/179269577131.3135.396791539040313801=
5@kernel.org/
>
> > The issue: every AQM qdisc accounts each enqueued packet's stab-adjuste=
d
> > length into the 32-bit sch->qstats.backlog. A crafted size table inflat=
es
> > qdisc_pkt_len() to QDISC_PKT_LEN_MAX (1 MiB), and a BIG TCP aggregate a=
dds
> > the headers replicated per segment, so a few thousand packets wrap the
> > counter mod 2^32. The AQM then reads a small backlog and drops from the
> > wrong flow; in fq_codel a wrapped per-flow backlog can make
> > fq_codel_drop() pick an empty flow.
>
> [Severity: Low]
> Is "pick an empty flow" the full consequence? It looks like this ends in =
a
> NULL pointer dereference.
>
> q->backlogs[] is u32. 4096 packets clamped to 1 MiB add up to exactly 2^3=
2,
> so that flow's backlog reads 0. In fq_codel_drop():
>
>         unsigned int maxbacklog =3D 0, idx =3D 0, i, len;
>         ...
>         for (i =3D 0; i < q->flows_cnt; i++) {
>                 if (q->backlogs[i] > maxbacklog) {
>         ...
>         flow =3D &q->flows[idx];
>         ...
>         do {
>                 skb =3D dequeue_head(flow);
>                 len +=3D qdisc_pkt_len(skb);
>
> If the wrapped flow is not flow 0 and flow 0 is empty, idx stays 0.
> dequeue_head() then reads flow->head (NULL) and dereferences skb->next.
>
> The reproducer in this message only needs CAP_NET_ADMIN in a user
> namespace. Should the message say that the unfixed kernel can oops?
>
> > This is a followup of commit 709f34f7c28d ("net/sched: fq: add overflow
> > bounds to quantum and initial quantum") as reported by Sashiko.
>
> [Severity: Medium]
> Should this carry a Fixes: tag and a stable Cc?
>
> The wrap does not come from 709f34f7c28d. __qdisc_calculate_pkt_len() has
> inflated the length this way since size tables were added:
>
>         pkt_len =3D skb->len + stab->szopts.overhead;
>
> Blame points at 175f9c1bba9b ("net_sched: Add size table for qdiscs"). Th=
at
> hash was not re-checked here.
>
> Without a Fixes: tag, stable trees may not reliably pick up a fix for a
> wrap that is reachable from a user namespace.
>
> > Some context: qdisc_pkt_len() stays truthful for every input, so BPF
> > wire_len, act_police and the HTB/TBF shapers read the real length. RED
> > books the packet on success again, matching upstream RED's accounting
> > at the base of this series.
>
> [Severity: Low]
> Is the RED sentence still accurate? At the baseline, red_enqueue() alread=
y
> does qstats_backlog_add(sch, len) on NET_XMIT_SUCCESS. This patch only ad=
ds
> the guard there, so the sentence looks left over from an earlier revision=
.
>
> The body also leaves out a few behaviour changes that are in the diff:
>
> - plug_enqueue() now checks its byte limit against qdisc_pkt_len(skb)
>   instead of skb->len. With GSO or a size table that makes the limit
>   tighter.
>
> - hhf_enqueue() and skbprio_enqueue() now call
>   qdisc_tree_reduce_backlog() on their NET_XMIT_CN paths. That is a
>   separate fix to parent accounting.
>
> - taprio_enqueue_segmented() no longer adds child drops to taprio's drop
>   counter, which changes the tc -s output. Only the version changelog
>   mentions this, and that is dropped on commit.
>
> Could the commit message describe these as well?
>
> > diff --git a/include/net/sch_generic.h b/include/net/sch_generic.h
> > index 1acaadb3e2cf0..e73de3c011411 100644
> > --- a/include/net/sch_generic.h
> > +++ b/include/net/sch_generic.h
>
> [ ... ]
>
> > @@ -991,13 +1029,37 @@ static inline void qdisc_bstats_update(struct Qd=
isc *sch,
> >
> >  static inline void qstats_backlog_sub(struct Qdisc *sch, u32 val)
>
> [ ... ]
>
> > +/* Apply a signed net change: positive removes, negative grows.  The
> > + * negative form is a contract of sfq's head drop and of the tree
> > + * reconciliation.
> > + */
> > +static inline void qdisc_qstats_backlog_apply(struct Qdisc *sch, s64 d=
elta)
> > +{
> > +     u32 backlog =3D READ_ONCE(sch->qstats.backlog);
> > +
> > +     WRITE_ONCE(sch->qstats.backlog, (u32)(backlog - delta));
> > +}
>
> [Severity: Low]
> This isn't a bug, but the comment describes a signed contract. Several
> callers this patch leaves unchanged only satisfy it because of the (u32)
> truncation. They still pass growth as a wrapped unsigned difference, whic=
h
> zero-extends to a large positive s64:
>
> sfq_enqueue():
>         qdisc_tree_reduce_backlog(sch, 0, dropped - qdisc_pkt_len(skb));
>
> pfifo_tail_enqueue():
>         qdisc_tree_reduce_backlog(sch, 0, prev_backlog - sch->qstats.back=
log);
>
> fq_codel_enqueue() (prev_backlog - pkt_len) and taprio_enqueue_segmented(=
)
> (len - slen) do the same.
>
> Read literally, those values are multi-gigabyte removals. The v13 clamp g=
ot
> this same ambiguity wrong.
>
> Should these callers get the s64 casts that hhf, skbprio, tbf and dualpi2
> got? Or should the comment say the change is applied modulo 2^32?
>
> > diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
> > index f36c41224bccf..2f314414bb5d5 100644
> > --- a/net/sched/sch_api.c
> > +++ b/net/sched/sch_api.c
>
> [ ... ]
>
> > @@ -891,6 +933,8 @@ int qdisc_offload_dump_helper(struct Qdisc *sch, en=
um tc_setup_type type,
> >       int err;
> >
> >       sch->flags &=3D ~TCQ_F_OFFLOADED;
> > +     if (!READ_ONCE(sch->qstats.backlog))
> > +             sch->flags &=3D ~TCQ_F_HW_BACKLOG;
> >       if (!tc_can_offload(dev) || !dev->netdev_ops->ndo_setup_tc)
> >               return 0;
> >
> > @@ -899,7 +943,7 @@ int qdisc_offload_dump_helper(struct Qdisc *sch, en=
um tc_setup_type type,
> >               return 0;
> >
> >       if (!err)
> > -             sch->flags |=3D TCQ_F_OFFLOADED;
> > +             sch->flags |=3D TCQ_F_OFFLOADED | TCQ_F_HW_BACKLOG;
> >
> >       return err;
> >  }
>
> [Severity: Medium]
> Can the data path see TCQ_F_HW_BACKLOG clear while the driver is writing
> hardware bytes into the counter?
>
> This runs on the dump path with RTNL held but not the qdisc lock. The lat=
ch
> is cleared before ndo_setup_tc() and only set again when that returns 0.
> Inside ndo_setup_tc(), drivers add signed occupancy deltas into the same
> counter:
>
> mlxsw_sp_qdisc_update_stats():
>         stats_ptr->qstats->backlog +=3D mlxsw_sp_cells_bytes(mlxsw_sp, ba=
cklog);
>
> nfp_abm_stats_calculate():
>         qstats->backlog +=3D new->backlog_bytes - old->backlog_bytes
>
> Suppose the counter is 0 while the driver's base still holds B bytes. Tha=
t
> can happen after qdisc_reset() on a link flap, which keeps the latch
> because TCQ_F_OFFLOADED is set. A negative delta then wraps the counter t=
o
> about 2^32 - B.
>
> qdisc_backlog_overflow() would then see the latch clear and a counter abo=
ve
> QDISC_MAX_BACKLOG. It would drop every enqueue until the latch is set
> again.
>
> The nfp red/gred/mq stats paths adjust the backlog and then do:
>
>         return qdisc->offloaded ? 0 : -EOPNOTSUPP;
>
> Once offload has stopped, the helper turns -EOPNOTSUPP into 0 and never
> sets the latch again. Could the qdisc then drop all software traffic unti=
l
> it is reset?
>
> The plain &=3D and |=3D here can also race with read-modify-writes of
> qdisc->flags on the data path under the root lock, for example
> qdisc_warn_nonwc() setting TCQ_F_WARN_NONWC. Can that race lose
> TCQ_F_HW_BACKLOG?
>
> [ ... ]
>
> > diff --git a/net/sched/sch_netem.c b/net/sched/sch_netem.c
> > index 1dc2924890eb5..c25ce4c3175e9 100644
> > --- a/net/sched/sch_netem.c
> > +++ b/net/sched/sch_netem.c
> > @@ -467,6 +467,12 @@ static int netem_enqueue(struct sk_buff *skb, stru=
ct Qdisc *sch,
> >       unsigned int prev_len =3D qdisc_pkt_len(skb);
> >       int count =3D 1;
> >
> > +     if (unlikely(qdisc_backlog_overflow(sch, skb))) {
> > +             qdisc_qstats_overlimit(sch);
> > +             return qdisc_drop_reason(skb, sch, to_free,
> > +                                      QDISC_DROP_OVERLIMIT);
> > +     }
> > +
>
> [Severity: Medium]
> Does netem's GSO corruption split also need the
> qdisc_ancestors_backlog_room() pre-check that tbf_segment() and dualpi2
> got?
>
> The commit message says "A split whose segments would grow an ancestor pa=
st
> the room is refused before any segment is enqueued". When q->corrupt fire=
s
> on a GSO skb, netem_segment() splits it. The finish_segs block re-enqueue=
s
> each segment with pkt_len =3D segs->len and then does:
>
>                 /* Parent qdiscs accounted for 1 skb of size @prev_len */
>                 qdisc_tree_reduce_backlog(sch, -(nb - 1), -(len - prev_le=
n));
>
> Each ancestor applies +(segment_sum - prev_len) through the modular
> qdisc_qstats_backlog_apply(). Their own enqueue guards only saw prev_len.
> With a size table, prev_len leaves out the headers replicated per segment=
.
> An ancestor sitting near QDISC_MAX_BACKLOG would wrap once the segment su=
m
> goes past about 2 MiB, if a segment sum that large is reachable.
>
> The duplicate re-enters at the root with tc_depth =3D 1. The corrupt chec=
k
> does not look at tc_depth, so the duplicate can be split as well, which
> lowers the threshold to about 1 MiB. The later cake patch in the series
> does not change netem.
>
> [ ... ]
>
> > diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
> > index 5a1dca9d5e9de..67bd2f8b56a71 100644
> > --- a/net/sched/sch_taprio.c
> > +++ b/net/sched/sch_taprio.c
>
> [ ... ]
>
> > @@ -585,10 +589,79 @@ static bool taprio_skb_exceeds_queue_max_sdu(stru=
ct Qdisc *sch,
> >       return exceeds;
> >  }
> >
> > +/* taprio's counters mirror its children, but a child's ->change() can=
 drop
> > + * queued packets without an enqueue or dequeue to measure (the child =
is
> > + * TCQ_F_NOPARENT, so its own reconciliation stops there).  Recompute =
the
> > + * aggregate from the children when it matters.
> > + */
>
> [Severity: Low]
> Do the default software-mode children actually have TCQ_F_NOPARENT?
>
> taprio_init() creates one pfifo per tx queue with qdisc_create_dflt() and
> does not set the flag. taprio_attach() only sets it under
> FULL_OFFLOAD_IS_ENABLED(). Only children grafted later through
> taprio_graft() get it.
>
> For a default child, qdisc_tree_reduce_backlog() would walk up to taprio.
> taprio_mirror_child() would then apply the same change again, so it would
> be counted twice.
>
> pfifo never reconciles with its parent, so this is harmless today. Still,
> the mirror depends on an invariant that nothing enforces.
>
> > +static void taprio_resync_backlog(struct Qdisc *sch)
> > +{
> > +     struct taprio_sched *q =3D qdisc_priv(sch);
> > +     struct net_device *dev =3D qdisc_dev(sch);
> > +     u32 backlog =3D 0;
> > +     u32 qlen =3D 0;
> > +     int i;
> > +
> > +     for (i =3D 0; i < dev->num_tx_queues; i++) {
> > +             struct Qdisc *child =3D q->qdiscs[i];
> > +
> > +             if (!child || child =3D=3D &noop_qdisc)
> > +                     continue;
> > +             backlog +=3D READ_ONCE(child->qstats.backlog);
> > +             qlen +=3D qdisc_qlen(child);
> > +     }
> > +
> > +     WRITE_ONCE(sch->qstats.backlog, backlog);
> > +     WRITE_ONCE(sch->q.qlen, qlen);
> > +}
>
> [Severity: Medium]
> Does this resync drop the packets that taprio itself is holding in
> sch->gso_skb and sch->skb_bad_txq?
>
> In software mode taprio is the root qdisc of a multi-queue device and
> does not have TCQ_F_ONETXQUEUE, so dequeue_skb() goes through
> try_bulk_dequeue_skb_slow(). Any packet dequeued for a different tx
> queue than the head is parked with qdisc_enqueue_skb_bad_txq(). A
> driver requeue goes back through dev_requeue_skb() into sch->gso_skb.
> Both paths do:
>
>         qdisc_qstats_backlog_inc(q, skb);
>         qdisc_qlen_inc(q);
>
> That increment lands on taprio's own counters. By then
> taprio_dequeue_from_txq() has already removed the packet from the
> child, and taprio_mirror_child() has already removed it from taprio.
>
> taprio_resync_backlog() overwrites sch->qstats.backlog and sch->q.qlen
> with the sum over q->qdiscs[] only, so the parked packets drop out of
> the totals. When __skb_dequeue_bad_txq() or dequeue_skb() later hands
> them out, qdisc_qstats_backlog_dec() and qdisc_qlen_dec() remove them
> a second time. The backlog saturates at 0 under the new helper.
> q.qlen is a plain u32, though, and wraps to 0xffffffff, so
> qdisc_is_empty() reads false until the next resync.
>
> This does not need the rare overflow path. taprio_dump_stats() now
> resyncs on every dump, so an ordinary tc -s qdisc show while packets
> are parked is enough.
>
> Should the resync also add skb_queue_len() and the qdisc_pkt_len() sum
> of sch->gso_skb and sch->skb_bad_txq? Or would it be simpler to fold
> only the children's drift into the mirror, instead of replacing the
> totals outright?
>
> [ ... ]
>
> > +/* The child cannot correct us: taprio_graft() marks it TCQ_F_NOPARENT=
, so
> > + * its qdisc_tree_reduce_backlog() stops there.  Mirror its net change=
.
> > + */
> > +static void taprio_mirror_child(struct Qdisc *sch, struct Qdisc *child=
,
> > +                             u32 backlog_before, int qlen_before)
> > +{
> > +     /* apply() takes the amount to remove, so a child growth is negat=
ed
> > +      * and a child eviction adds.
> > +      */
> > +     qdisc_qstats_backlog_apply(sch,
> > +                                -((s64)READ_ONCE(child->qstats.backlog=
) -
> > +                                  (s64)backlog_before));
> > +     WRITE_ONCE(sch->q.qlen,
> > +                sch->q.qlen + (int)(qdisc_qlen(child) - qlen_before));
> > +}
>
> [Severity: Medium]
> Can taprio's own counter still wrap when a grafted child splits a GSO skb=
,
> for example a tbf child going through tbf_segment()?
>
> taprio_graft() does:
>
>                 new->flags |=3D TCQ_F_ONETXQUEUE | TCQ_F_NOPARENT;
>
> qdisc_ancestors_backlog_room() tests the child's own flags before it look=
s
> up any parent:
>
>                 if (READ_ONCE(p->flags) & TCQ_F_NOPARENT)
>                         break;
>
> So the room check in tbf_segment() returns true without ever looking at
> taprio.
>
> taprio_enqueue_one() only checks qdisc_pkt_len() of the original skb.
> taprio_mirror_child() then applies the child's whole segment sum through
> the modular qdisc_qstats_backlog_apply().
>
> If the segment sum goes past about 2 MiB, taprio's backlog wraps to a sma=
ll
> value. taprio_backlog_overflow() then never triggers a resync. Even if it
> did, taprio_resync_backlog() adds into a u32 backlog, so it would write
> back a total that has already wrapped.
>
> [ ... ]
>
> > @@ -2550,6 +2653,10 @@ static int taprio_dump_stats(struct Qdisc *sch, =
struct gnet_dump *d)
> >               .cmd =3D TAPRIO_CMD_STATS,
> >       };
> >
> > +     spin_lock_bh(qdisc_lock(sch));
> > +     taprio_resync_backlog(sch);
> > +     spin_unlock_bh(qdisc_lock(sch));
> > +
> >       return taprio_dump_xstats(sch, d, &offload, &offload.stats);
> >  }
>
> [Severity: Low]
> Will the qlen reported in the same dump match the resynced backlog?
> tc_fill_qdisc() samples qlen before it calls ->dump_stats():
>
>         qlen =3D qdisc_qlen_sum(q);
>         ...
>         if (q->ops->dump_stats && q->ops->dump_stats(q, &d) < 0)
>         ...
>             gnet_stats_copy_queue(&d, cpu_qstats, &q->qstats, qlen) < 0)
>
> When the mirror is stale, one dump shows the resynced backlog next to the
> old qlen. The corrected qlen only shows up in the next dump.
>
> > diff --git a/net/sched/sch_tbf.c b/net/sched/sch_tbf.c
> > index 58c9687efb0fd..76ae871cbe400 100644
> > --- a/net/sched/sch_tbf.c
> > +++ b/net/sched/sch_tbf.c
> > @@ -221,6 +221,24 @@ static int tbf_segment(struct sk_buff *skb, struct=
 Qdisc *sch,
> >       if (IS_ERR_OR_NULL(segs))
> >               return qdisc_drop(skb, sch, to_free);
> >
> > +     {
> > +             struct sk_buff *seg;
> > +             u64 slen =3D 0;
> > +
> > +             skb_list_walk_safe(segs, seg, nskb)
> > +                     slen +=3D seg->len;
> > +
> > +             if (unlikely((u64)sch->qstats.backlog + slen > U32_MAX ||
> > +                          (slen > prev_len &&
> > +                           !qdisc_ancestors_backlog_room(sch,
> > +                                                         slen -
> > +                                                         prev_len)))) =
{
> > +                     consume_skb(skb);
> > +                     qdisc_qstats_overlimit(sch);
> > +                     return qdisc_drop_all(segs, sch, to_free);
> > +             }
> > +     }
>
> [Severity: Low]
> What drop reason do these segments end up with?
>
> qdisc_drop_all() never calls tcf_set_qdisc_drop_reason().
> __tcf_kfree_skb_list() reads tc_skb_cb(skb)->drop_reason. That field is a=
t
> cb offset 32, which overlaps SKB_GSO_CB, so each fresh segment carries
> whatever skb_gso_segment() wrote there.
>
> With CONFIG_DEBUG_NET, a value of 0 is SKB_NOT_DROPPED_YET, and that
> triggers the DEBUG_NET warning in kfree_skb_reason().
>
> The split refusal in dualpi2_qdisc_enqueue() has the same pattern. Every
> other refusal this patch adds uses QDISC_DROP_OVERLIMIT, and the later ca=
ke
> patch in the series tags each segment for exactly this reason. Should tbf
> and dualpi2 tag their segments too?
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/QDISC-BA27.v14.r0.20261128181551%40mojatatu.com
