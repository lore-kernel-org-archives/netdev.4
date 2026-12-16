Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797413735;
	b=3CNM7/NLcWP2o4nY7rgUe+4aHSZtw7foy9LcxeWjeXluEXMEaFRS68w2uLwgCR8xkzKz
	 V3MsUdMq8Hd5yp5yZ0GgtyYWegKlkqbfEiszC1PdGEbzb8Fv35hC2cD27OxoM1KaNQpOZ
	 5TUDcuEhdsBfLRHQFsiRrRKqDiSRLThFGfKsyNqZv3rAE0L5Lnt6aBbiBDepj8uDs8tUF
	 zssI5+lksPAmTIr//quWKQbj0b3sO8xLoQjH8RW9jHUadeJ+NUDd24OFJ6N0Wp/LBCmvu
	 WrUT8wqUZMryIA1dUKnggxwG1cwrwntpJS4YqFqAH/osVWHrErI5p5O2YIu6Y5X0UTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ud6hcRiTtZnSxBNyw2V7iDElF1aA42GvefTQs1HyuNI=;
	b=PG8w3Tmpw0RvC6vweBOratHj3UIIU2QCV983CT6qhfJn+Pk5hHLxpMogV5T2sgzARxku
	 O2HnNYSix1rFaRePCNF7/dC5pEVaM1HYK70ybggm9meMHTmmlKEIUEOJpiXGRfXceVsla
	 Epvgd4lExCHEgNniOClLQrLFTH0aZVw6V46fzAAcWBWTIMLC1o99fXvycne0GASJ0vcS5
	 0+qFI7rZp9kH0Bir6EOGReobMWY+9dmpGvbMsHuoMSGZ7pGNYvQrzvjlNeM9A/hq8I4KQ
	 R1R4b6N2VrLM282rR6HYV1GHEH0q/L2wEvE0welysA/8OGptuIkhYNpVdF0RBhr4dnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Rxe6SXyF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F8C606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 09:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14F8C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=Rxe6SXyF
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so875859b3a.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 01:35:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797413734; cv=none;
        d=google.com; s=arc-20260327;
        b=sWORDvvfEkkPKqkx8KlhQ1ke1+paZuCXJgM/eX/jUmvE+RHKsUWzOdofQRwL4fMvm/
         +Zeot1Z8npF+xUrK1qvLrKC9lmsItavDDBmNQJnqritXk0zOIjbiWO07EO7meP1TkuNb
         MaAPGCjscYu97NTf89S7/6IH9uqqfvBRefSymqF9qcGWzzixh3OAy8RjgpWmgNe9PRLm
         b7l9+z+EWUxop1s7x21mNg4buui1mmLxGiX1PUTtLnFum5tKQ5htpFlcq09LsbNZeK+X
         L7cW+nlSb5aCUzFmFKQK9C7k7otP5tOZI6JdmUXAi/4Xy69b6M9mmcX5jsiFGxXkrt+L
         uOjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ud6hcRiTtZnSxBNyw2V7iDElF1aA42GvefTQs1HyuNI=;
        fh=DTisKhZpRiaj8A5/7D2WbHD+6bY3MGQ6FAhKjjmktrg=;
        b=Oh87cvaXDuFrhHdXN8fjaDlQrr1QLfH0+ejv2Gk1h+Ucw1j9Pfw6flU42cKLTUcIv6
         nZnz3iqs1qyDnQtt0Vzs9yhRSimdavihY8JyCpw46V/NK0G/twLZLN6qPno9MdhwaZZd
         Mfok+9PTq4JV43VyTud+lJV4uV2ggmwimrFwK3LqXUKcrD5wa6H9xG4NOpzaV+h9w1zh
         fy+0I254VzBbxvEavoSqJGWd77+gct85suIQicW+oSs+nqI6pFxsNPwJPTGq2BrDNNln
         NTGjxIhtyFxzsVtTtsNMBfGIq8AikmApeWSGjxirDDZ1fEL2pIykWkcifQYAeWOckBb/
         +vdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797413734; x=1798018534; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ud6hcRiTtZnSxBNyw2V7iDElF1aA42GvefTQs1HyuNI=;
        b=Rxe6SXyF6WEmO9Kqwn/SLNlQy2sm5wIZFjamh+C14409wkZtrBKEtGhSAWOBIFWm7h
         XpZ5ood+9ahyaGRVmGsT0fkxvykxR/JEut/D2Epl71q4Up6KUgJGqajdFQYcVRmHJ39o
         b6aAE8BPu1YNNQUBH0ThUjndAL8iafBEyfcwU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413734; x=1798018534;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ud6hcRiTtZnSxBNyw2V7iDElF1aA42GvefTQs1HyuNI=;
        b=LBXaVPePCB2+wLsNr3+PYa2yUuMx5vhtP3p8wt/Rc8ppoEux70HboJqQw938PRe9yY
         /Xu6FGvmHEph3vWCX5an5arkb/Q3v/DzIfOdGS/1pFgs83YtAcT3q99ey4F1kMRhp062
         LDi9kHqVFHXPUF5del9S1lE0uQfFRUPauRkWxDLrM02XtQ1+Opwhfb+4P9R9GN3pgwgF
         qOsfkiIG86LnDZEpP1sVWYdbmdJApzYj8HEcffLo9o95RXDLP1nLfosWjHwGtkiBdKjw
         SGJfq8f34OxJxxvsumywZa2nYLI5sRnSql8aYD1lSZX3M52ykglZD8dzsY4OqIoL0cd1
         j9uA==
X-Forwarded-Encrypted: i=1; AL+hErGeznuUjEiaLfI8Uf5T4zTnZ8RC9vIX01PAGOtHkaLN0tR+DZ3wYuf3ghZI0ekOhGstsg54TZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFk21n/V8wKSGSDwJIREwHxXli0p4/bWskuS5LkslcxNuRD9qr2
	aFO66zY8QFmJiw3i7k5B+M/7AGA7r9VfEp6WDVe54iRUDDVdzAREwsiLsmcccxNW7Hde6y7GozQ
	h/U1Ul8GD/Kr6a95myjEJ1ELl+mDAW+PXuU5geXim
X-Gm-Gg: AZFdTZfx2SX6EQNQBHQzijjk1s1AzcgATDI2DvByvJ3LaA2rgkCpmwFhc6M6Fw5FT6N
	ZffAQdJVVldBiz5os2u2fNvejCbcl8uFaRnZVbZpm4A6y3byt9b00XUFT+hUx2wdwGLE2fAFTng
	nWLKGIspabxbSG+50jRw+Gp4PmalXqyc6l29NOjnaC6oS+z3Nm87RPuqEOACej7aTjTxevpBmXN
	Pdvjr3xOsA7c1Hr3d4+qIptQwyq/j7Q4pe7N80qGrWEpGXjBh8Q3hKh4XeUsvKfdUJw+8yKvaz8
	3T0FquPMPCpogwJTOVmk2Ie9MM8KTG1tHbzBBvxvdtozXa+rPXsuPLK8P6mQFwOjOZ7yebsSGRm
	lPhXp82bu6bDnbbTjRYyxVjuTAprD4QaU9OZEvExrZLNV8xyMOGDHDpRDWIRnAh2piUPR5txjkI
	uBBXn2rwf3MHCqSg9ttcaMGa4LeCocsPfMJ52dskbQTZI29EG6ZKBaInaouGYU8QARBOhLgKPBH
	dylGsXrleUucg9h/M5+CLmZRm7v
X-Received: by 2002:a05:6a00:23c5:b0:874:705d:f659 with SMTP id
 d2e1a72fcca58-8f08d3de904mr1820789b3a.39.1797413734372; Wed, 16 Dec 2026
 01:35:34 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216082959.90885-1-z2ad0nam@gmail.com> <CAM0EoMkso6=+3b_Eg3A9pFuyOaipvfhXMB8FrGvK+tgAYq6ecg@mail.gmail.com>
In-Reply-To: <CAM0EoMkso6=+3b_Eg3A9pFuyOaipvfhXMB8FrGvK+tgAYq6ecg@mail.gmail.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Wed, 16 Dec 2026 04:35:22 -0500
X-Gm-Features: Aa3M54pY1ddfaqRz7Vhwt1SItxnhhFjcFMaEJiaxG37FW4XE7j2mBkwRYPHlkqQ
Message-ID: <CAM0EoMmQwFL=JgGUYOfYmRm9JtVSuBkajhvhpD_6yUej4H=VLA@mail.gmail.com>
Subject: Re: [PATCH net] net/sched: act_ct: restore tc_at_ingress after defragmentation
To: Sanghyun Park <z2ad0nam@gmail.com>
Cc: Jiri Pirko <jiri@resnulli.us>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Paul Blakey <paulb@mellanox.com>, 
	Yossi Kuperman <yossiku@mellanox.com>, Ilya Maximets <i.maximets@ovn.org>, 
	Zero Day Initiative <zdi-disclosures@trendmicro.com>, Aaron Conole <aconole@redhat.com>, 
	Eelco Chaudron <echaudro@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 4:33=E2=80=AFAM Jamal Hadi Salim <jhs@mojatatu.com>=
 wrote:
>
> Hi
>
> On Wed, Dec 16, 2026 at 3:30=E2=80=AFAM Sanghyun Park <z2ad0nam@gmail.com=
> wrote:
> >
> > When a fragment that is not the first one completes a datagram,
> > inet_frag_reasm_prepare() morphs it into the head of the queue, so the
> > skb that act_ct gets back from nf_ct_handle_fragments() carries the
> > header fields of the first fragment. tcf_ct_handle_fragments() puts
> > the tc control block back after the call, but skb->tc_at_ingress is
> > one of those header fields and stays as it was when the first fragment
> > was queued.
> >
> > The first fragment may have been queued by act_ct on the other hook.
> > If it was queued at tc ingress and act_ct on the clsact egress hook
> > completes the datagram, the skb leaves sch_handle_egress() with
> > tc_at_ingress set, although __dev_queue_xmit() cleared it before
> > running the hook. A mirred redirect in a filter of the device's root
> > qdisc then takes the ingress path: it does not clone the skb, passes
> > it to the target device and returns TC_ACT_CONSUMED. The qdisc
> > classify functions do not handle that verdict, so the qdisc enqueues
> > an skb that has already been transmitted and freed.
> >
> > Save the flag before calling nf_ct_handle_fragments() and restore it
> > together with the control block.
> >
> > This was found with the help of an AI coding assistant. I reproduced
> > the use-after-free on unmodified x86_64 kernels in QEMU with KASAN,
> > with a reproducer that I can share privately. With this patch the
> > reproducer shows no KASAN report, and the reassembled packet is cloned
> > and redirected as it is when both fragments go through the egress
> > hook. The existing tc-testing tests in actions/ct.json pass with the
> > patch applied.
> >
> > Fixes: b57dc7c13ea9 ("net/sched: Introduce action ct")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
>
> This issue was reported earlier by zdi-disclosures@trendmicro.com -
> can you work with them to get a proper fix.
> For act_ct your patch touches partially the root cause but does not
> fix it totally for the angle reported by zdi.
> Also Ilya had a resolution for the ovn side.
>

Should have added:
pw-bot: cr

cheers,
jamal

> cheers,
> jamal
> > ---
> >  net/sched/act_ct.c | 3 +++
> >  1 file changed, 3 insertions(+)
> >
> > diff --git a/net/sched/act_ct.c b/net/sched/act_ct.c
> > index 7602733d7f..96df055d80 100644
> > --- a/net/sched/act_ct.c
> > +++ b/net/sched/act_ct.c
> > @@ -852,6 +852,7 @@ static int tcf_ct_handle_fragments(struct net *net,=
 struct sk_buff *skb,
> >         enum ip_conntrack_info ctinfo;
> >         struct tc_skb_cb cb;
> >         struct nf_conn *ct;
> > +       bool at_ingress;
> >         int err =3D 0;
> >         bool frag;
> >         u8 proto;
> > @@ -873,12 +874,14 @@ static int tcf_ct_handle_fragments(struct net *ne=
t, struct sk_buff *skb,
> >                 return 0;
> >
> >         cb =3D *tc_skb_cb(skb);
> > +       at_ingress =3D skb_at_tc_ingress(skb);
> >         err =3D nf_ct_handle_fragments(net, skb, zone, family, &proto, =
&cb.mru);
> >         if (err)
> >                 return err;
> >
> >         *defrag =3D true;
> >         *tc_skb_cb(skb) =3D cb;
> > +       skb->tc_at_ingress =3D at_ingress;
> >
> >         return 0;
> >  }
> > --
> > 2.47.3
> >
