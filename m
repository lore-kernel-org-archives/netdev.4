Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796066400;
	b=0y6QyTnJ6hAIoca0SYJIjjzJ/vVBUaV2hiQV/caZqldB1WWt0yJy1xHiJAkwm+XGmHcR
	 zdv20Hwn/NAjYDiBVSytSbk7szYnBG50k9WtbbHFq2M1D1CPAb9zz9H8loqm8stNTe0b+
	 EGAfnKiAphOtPuj3h/z99CIpKOryEUyL2nHBHVLA9W9ynR8x4iL8WRf0Da5ikQpabRFoX
	 DI+4kUddDEwHwnfTRicZn5D8FUTudkGlY48Xtd6KuZ/CmOywmS1t8lGeEwJlCS/A3ZlaZ
	 RFwMak/FN8C7ANvPkU0g8iOeq33I1F5UEmASD+w2z29n4YtHCyUiO/sFmXK3Z68/gRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rb8EpG1jwxcaFMDpBIzBA25fKSfIJJqthO6/O5NjGNk=;
	b=d0qrc+h1aSPbB1w0CIuUIzw12impCmi8RRPox5WlWQkRq0nQMcAUDpjM5Cy2V05Woh/r
	 k0fymNDPl4UVmqhlG8Y/pY/sA6du14Ns4NzcfIpO6YR3uFklpd8xasSymJFoYXW5RKJIG
	 jpbyLZyYvEWDQYODuqx1VzUWa1zo3SGAkGZ1dg+GB80puTSEcegh5J4vWCBuIX6MotNXD
	 33Vpvu5tlUlOzBHsJf00CLcsGyVFwqnjtJg+Md64Yldispz3vzkp5m1BF/Cd+QFcL5Al7
	 KqJSmgOruRZftlJS+SBWNZn5s3XUGita/5S5f9Wo0wjo5HuIdzVujn7HQdVwqw2bY4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=l+p4dAm4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F14D606A337
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F14D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=l+p4dAm4
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so4146567b3a.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:20:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796066400; cv=none;
        d=google.com; s=arc-20260327;
        b=VvtSzlEhbw3Ied7cUyqjpOEsnkfghbpR1Lyo8QUXaRsEjeaMsJ8OSto4lF5u/afpvV
         LxGNG+oOcNZmKsYnmbeY6P6OXJOqR84KAOuOOOLFFubwDlKNbYNTB0XcAn1q6V4MG0Vb
         48C69KFmkoU8nuN3TEGbSfiLEF+0MmCR9ENyGV1rodZHt5P3tXiBYMRhw2SMuCHbwMAY
         DxDxIC0Qg017GoJP/3eQA/h7tS/rLTZFaZcdNK57ufey9hUt8raio9EmM9TlvF6QSySq
         GaEF00T/XOym9Pc/XdVteUQouRp233Wm/bPxH0+gm5jU6/oxTW6opxPNOpR5Fgr9yjMp
         otVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rb8EpG1jwxcaFMDpBIzBA25fKSfIJJqthO6/O5NjGNk=;
        fh=dlVy2H69TsIr6/kV18oBxbbbtjA5NSfZcJaY7jwY2Ro=;
        b=iYYDiYHgWu49fNbSL8i1CHzxEChDaD1UUks6NvMVLaMgkJg2fZlEPF4ZbYh50gw6so
         15kQYec3EAeE+3k9mphNagZb1oGRrYbYOvFLT9/krhJdHo9S7Ta39FPhPimSDDXRWPEl
         TXLL9A90kkS87Ju92bNr/jOMh6Zp+O688A9xVBXXr8GHYfV6c9Noy63E4RuT7+i2g70Z
         kK6SpZZ86lGlk4Vxvs2yKzE9MWHg5yaRNzYy3RDJWwCMnRR2D47CMbTw7RLqz+efrhGN
         1bzHIIHnVNoJfSC0g50ueqavrD4DxY/om4mC0vy/VkCWvhpnXzSSzRp/c88LAmUXpqn+
         jQMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796066400; x=1796671200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rb8EpG1jwxcaFMDpBIzBA25fKSfIJJqthO6/O5NjGNk=;
        b=l+p4dAm4H+QntNk4MPA9kjeSxaI+onYhe/S9eVMf7zTpri/g17JJcZzSWMXJT/BNJD
         gb0QHjRKVempIZKqa3LNIuTbN8RjS+8A/Ux2QA4W1/VsOPWoDdMq4jPprgukHsQ9i3Ku
         aoFocaI/bmqU94VkDAtBMRr6xZzAerveNJML0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066400; x=1796671200;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rb8EpG1jwxcaFMDpBIzBA25fKSfIJJqthO6/O5NjGNk=;
        b=cdXa+DXba2uqkvM1fzfrpWN0Gz+jIHQ44XTYZIIrn1dFWwuARZ70qC0SqU2h7pKxta
         AbPoXaEX4tBHmOuXdSVud+u7u+doifABtdqlRw7knubaHvyFQ77kFqKQcgHpRHIVkQ4T
         /JHmmCSsdXRqsKqpB0nexQV9N4oX21rTxXC8KmkrR1kimqWPyAMUB7d2FX/+b2rHZUWX
         nMMRcVV2U+jM7R2XUvTxFYkgNANX/PkeBXTAenQWp0lVy1qT0anb35bhKTyjcEe6j+vY
         3xoZ7nSGdVohVSaqmU1CkcFC4Y1rPTVUTSN6QgTrbiR/ZvwKkAS9ZIDvHj/qFIbTpfSs
         2XUQ==
X-Gm-Message-State: APuU4Z/lL9tdZGj1Gww/TAedy2DWObFcsfZy+piUIZ3QG0noWsTVr4cF
	6m8e7GtaKZcl0OcA3B9ZUiYX6XFYKJR5twD1D1IS+C6q+tfzm1Es4lPlDLNYuDT7BnHRkcsMERD
	YfYV1S+fuJWjr10YMEFI6W42po8G/jxgQkUBZPVhH
X-Gm-Gg: AZFdTZcIM/Pl3SAmFZWCiq3ZxDjbWmABxXWuPj27XWrKmqKplK1da/UhWysPawjlOl0
	MFCJTNdbjOGf3df6aNqRLnxmUbJksl02ydCGjZ7MbTJb/qUxy7a4baF4eOtjaTotrQbCe+lwyIH
	Xd6WNSSYgh8Xgpk2QYi5vAPC49ozrDXsE2cPahYgnJi8j5d9szlu9UWWhz0YV1cdmqWuVcjwQT9
	YGiecslNbVjDzI+k+ujCFa67EQThsR1kqMYumoRQ8k3nI4pNmLXcNhLgY0k5qNQD0SIB53R71Qx
	5utGVtiREMJP7u+shlB8BsxJFN7iZVfKVQ154ofVUbvrRsjoX/DHVld0t5q5+b6KKoJ0oihE33r
	BypGhv0qMgdCwGTSpZ99aByqXTp53IDgmSBSTINp/+KzZR+kuYHOxSB1zFRgqZnLg3XJ8Q8k9zY
	UT7wlGcMvCqqA4rDdJn5hM0SfAXA7VJmhAHbMEqhHWM4KvB0lEazPltwf0C8yPun17q29+/PtH9
	uD+nocuprw=
X-Received: by 2002:a05:6a00:3992:b0:8c4:b3d2:f2b5 with SMTP id
 d2e1a72fcca58-8c87cc42226mr30390571b3a.42.1796066399687; Mon, 30 Nov 2026
 11:19:59 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130123028.516696-1-jedrzej.jagielski@intel.com>
 <20261130123028.516696-4-jedrzej.jagielski@intel.com> <CAM0EoM=yfzeWGjRKwJ9DYd4zxn8j0660dMSwRs73G_EPJo_hmA@mail.gmail.com>
In-Reply-To: <CAM0EoM=yfzeWGjRKwJ9DYd4zxn8j0660dMSwRs73G_EPJo_hmA@mail.gmail.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Mon, 30 Nov 2026 14:19:48 -0500
X-Gm-Features: Aa3M54pZzj5xLzKvLM9qeAnZGQif270WHgRcMEgygDogShrJr-z4sxsh1ZkGs7k
Message-ID: <CAM0EoMnZDuvDm7yi_nwykWsQpfdCiba58=CACqwaMBsfxYg_pw@mail.gmail.com>
Subject: Re: [PATCH net v3 3/5] net/sched: cls_u32: don't remove old HW rule
 on failed knode replace
To: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com, kuba@kernel.org, 
	jiri@resnulli.us, edumazet@google.com, stable@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 2:18=E2=80=AFPM Jamal Hadi Salim <jhs@mojatatu.com>=
 wrote:
>
> On Mon, Nov 30, 2026 at 7:53=E2=80=AFAM Jedrzej Jagielski
> <jedrzej.jagielski@intel.com> wrote:
> >
> > On knode replace, u32_init_knode() copies the handle of the existing
> > knode into the new one. If offloading the new knode fails,
> > u32_replace_hw_knode() rolls back with u32_remove_hw_knode(), which
> > issues TC_CLSU32_DELETE_KNODE for that shared handle and so removes
> > the HW rule of the old knode, which is still installed in software.
> > For a skip_sw filter, u32_classify() skips it, so the filter matches
> > neither in SW nor in HW, while userspace is told the replace failed.
> >
> > Add @new_handle to u32_replace_hw_knode() and roll back only when the
> > handle is not shared with an installed knode, i.e. when adding a new
> > one. On replace, leave the old HW rule in place, in line with
> > tc_setup_cb_add() treating a failed add as non-destructive.
> >
> > This is a trade-off for blocks with multiple offload callbacks.
> > tc_setup_cb_add() stops at the first failing callback, so callbacks
> > which accepted the replace before it keep the new rule, and its
> > link_handle may refer to an hnode no longer referenced in software
> > once the new knode is destroyed. The removed rollback deleted the rule
> > on all callbacks instead, including those which rejected the replace
> > and still held the old rule. Since commit 695176bfe5de ("net_sched:
> > refactor TC action init API") skip_sw is ignored, so the same split
> > HW state is left, but silently and with the new knode installed in
> > software. Let userspace know via extack that hardware may be
> > partially updated, without overriding a reason set by the driver.
> >
> > Rolling back per callback is not possible, as tc_setup_cb_add() does
> > not report which callbacks succeeded and drivers identify u32 rules by
> > handle only. Re-offloading the old knode is not done either, as
> > drivers which reject an existing handle (e.g. ixgbe) or handle
> > REPLACE_KNODE as an add (e.g. cxgb4) would not be restored by it.
> >
> > Drivers which destroy the old rule themselves when REPLACE_KNODE fails
> > (e.g. stmmac, nfp abm) still lose it, which is not changed by this
> > patch.
> >
> > This is a forward fix for currently dead code, which will be uncovered
> > by the upcoming patch "net/sched: cls_u32: feed u32_replace_hw_knode()
> > with correct set of flags".
> >
> > Fixes: 245dc5121a9b ("net: sched: cls_u32: call block callbacks for off=
load")
> > Cc: stable@vger.kernel.org
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260813122=
242.1690024-1-jedrzej.jagielski%40intel.com
> > Signed-off-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
> > ---
> >  net/sched/cls_u32.c | 13 +++++++++----
> >  1 file changed, 9 insertions(+), 4 deletions(-)
> >
> > diff --git a/net/sched/cls_u32.c b/net/sched/cls_u32.c
> > index ae1b6476f921..bf4dc4244b84 100644
> > --- a/net/sched/cls_u32.c
> > +++ b/net/sched/cls_u32.c
> > @@ -548,7 +548,8 @@ static void u32_remove_hw_knode(struct tcf_proto *t=
p, struct tc_u_knode *n,
> >  }
> >
> >  static int u32_replace_hw_knode(struct tcf_proto *tp, struct tc_u_knod=
e *n,
> > -                               u32 flags, struct netlink_ext_ack *exta=
ck)
> > +                               u32 flags, bool new_handle,
> > +                               struct netlink_ext_ack *extack)
> >  {
> >         struct tc_u_hnode *ht =3D rtnl_dereference(n->ht_down);
> >         struct tcf_block *block =3D tp->chain->block;
> > @@ -576,7 +577,11 @@ static int u32_replace_hw_knode(struct tcf_proto *=
tp, struct tc_u_knode *n,
> >         err =3D tc_setup_cb_add(block, tp, TC_SETUP_CLSU32, &cls_u32, s=
kip_sw,
> >                               &n->flags, &n->in_hw_count, true);
> >         if (err) {
> > -               u32_remove_hw_knode(tp, n, NULL);
> > +               if (new_handle)
> > +                       u32_remove_hw_knode(tp, n, NULL);
> > +               else
> > +                       NL_SET_ERR_MSG_WEAK_MOD(extack,
> > +                                               "Replace failed, hardwa=
re may be partially updated");
>
> Nitpick:
> The extack msg is a bit misleading saying hardware may be partially
> updated even when the block has no offload device and no callback ran.
> This can only be true if the block has more than one callback and an
> earlier one accepted before a later one rejected.
> On a block with a non-offload device, tc_setup_cb_add() returns
> -EOPNOTSUPP before invoking anything, and with a single rejecting
> driver nothing changes either the common cases get a false warning.
> The caller can't tell those apart; i dont have a good answer but maybe
> add !block->nooffloaddevcnt and word it as "hardware rollback was
> skipped"

Along:
} else if (!block->nooffloaddevcnt) {
       NL_SET_ERR_MSG_WEAK_MOD(extack,  "Replace failed, hardware
rollback was skipped");
}

cheers,
jamal

>
> cheers,
> jamal
>
> >                 return err;
> >         }
> >
> > @@ -951,7 +956,7 @@ static int u32_change(struct net *net, struct sk_bu=
ff *in_skb,
> >
> >                 u32_bind_filter(tp, new, base, tb);
> >
> > -               err =3D u32_replace_hw_knode(tp, new, flags, extack);
> > +               err =3D u32_replace_hw_knode(tp, new, flags, false, ext=
ack);
> >                 if (err) {
> >                         u32_unbind_filter(tp, new, tb);
> >                         __u32_destroy_key(new);
> > @@ -1189,7 +1194,7 @@ static int u32_change(struct net *net, struct sk_=
buff *in_skb,
> >                 struct tc_u_knode __rcu **ins;
> >                 struct tc_u_knode *pins;
> >
> > -               err =3D u32_replace_hw_knode(tp, n, flags, extack);
> > +               err =3D u32_replace_hw_knode(tp, n, flags, true, extack=
);
> >                 if (err)
> >                         goto errunbind;
> >
>
>
> > --
> > 2.31.1
> >
