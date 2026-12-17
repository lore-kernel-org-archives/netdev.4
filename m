Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797517887;
	b=rnsozEFhxw158HgpJZc58WsHlXZ6SFtzysJzMklv2qD+gVaz1s07s0g/qtRBqVbWa4T9
	 BFI5Vg/uy/xYIexRGlI95PLbe49qIuH17kL5fPMhML5278oWtTmz9sgIOxIOjy1+4pb4S
	 ga7nCo4SxNvoqYM3bGzGSFjEoTr+gHfO2dcwcApgOxi6OQeCppvgBsXQwfMK2wWGBbnfD
	 6ONlGo53UEwCmao+ZmSTi1v9knOt7v1mbCT5Ow6cAOizweKVKNulbiQU7skDeZ8rD+vVr
	 yx0HNJGSvje9ITOuDlJe31mXsCY1cg1YobaTDPBHWRerXhCRlT4sc7cbsTMuTpypw9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pHMWlr1MZVca9ftiYeiOTR5KhC0+lkU0RZTYukL0RrE=;
	b=3oFCuxmx3nTpl++dFxDAKPDwfGAaKrKp0ebFrx4/dXfLu7wccU1LJEYTDQLxD7fP+zUB
	 /KACrywKPPFu9UD8PY9z7rYbVq9D7LlZ6+EqPAnKV6i3fiCgAFdxaR9xt6Z/k6wH8TKD6
	 Ym07m7/ZCePw9znLDLJ16t4ISjdN6FI+tHckQUWGDxRcRD5ITlMb37LK2j7lWT6xA0Ddh
	 gnyccEPZNTvfOFEMwq0gg78I51u6dBCaBcW+ApHapWDv2R2GP9gDPLnIFKPt13Efl1H8h
	 HNyhx4xpMm5AbGLQ5h025tXx8tK5nGrZL3hJhxRlssKldvBvTY1fPa7Lax+idDbvP0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=HyizF5G2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742FF606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 742FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=HyizF5G2
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so369504b3a.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:31:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797517886; cv=none;
        d=google.com; s=arc-20260327;
        b=bPucqTMpaRs1nVbGuDIKR443/tm7aHv16a0XBb8GX6GVBMbMqprFtk+fCPYu+YeYuM
         bJalrfYj3qSU1AlyyoC4y6c97NAY0eKhO1GV62jTSuHvyPvX2x+bkVN6gUJ4jfD7pfwb
         utrZ26kUgeEjBWBgt+v5zUtHnEC6/2niNQAMQBTdRHY9kbrKRZzJeaXi55W300kfPOtN
         nsedY0PFdGIlXarqd+7wpyJMSX/c8O77w8smCJiTj8eCu0bVSXZN1L9UFdWbTAexUT3f
         gyKXIwjDLWChx6CR9NGHuWW86Ixf2OT63Dm2qZS0xYCc98vvMB38q+IA73l0be/vol0Z
         tUDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pHMWlr1MZVca9ftiYeiOTR5KhC0+lkU0RZTYukL0RrE=;
        fh=xSXfmwE5hXJT+ti7PXaSgb366FJOpd1mnxmcHbMXHRo=;
        b=Nqw17T35/ZgM1Js6eLlzHRA+6cGFyUryRmDDPXWEEebFawpDjm9wE9uUyasZ/hdLWW
         NbT4jL4pnUCHC4KxZ8YfCYjRI5Nv2G5GhjpMX9e2VCjVm+ta6dqwh4BUG/ubEpPShQbZ
         L2VNoBSx3ap3WpfTMX0bYASkIr+AwXPGUnpsfXTG/Wq9iqswFigUTDGA+S3Fz+EMhGK1
         Ti2O/dKkEzHAIqgPVqOgdY5gbHjALjOgcXlLb5PtpY/2Z2TFP92oS4XYss1ox2R8wTL7
         Y7/6GDzQN+ukNFF8EBq/0eqebYpyJhWqn6sTVT2IXEa9G5A837+YNHJ0XmKWIdl3Zixj
         f7wQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797517886; x=1798122686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pHMWlr1MZVca9ftiYeiOTR5KhC0+lkU0RZTYukL0RrE=;
        b=HyizF5G25yfgXzfpsNN5SyZSd5t51yH84ltTKI1Qrb0MRcmPFsNqV3rwTqVwPv0BR2
         4sUwbPceBxmrf9IV7OtMzdjTkRJm5T7pFRorUGkYbk9XQBPTXc591+ziCObeIvXRxXMz
         B7Pvvpfy7tKkcNzHbO9jE0mhWe7/1nGFG/7Cs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517886; x=1798122686;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pHMWlr1MZVca9ftiYeiOTR5KhC0+lkU0RZTYukL0RrE=;
        b=zKIt1PdTptIQzTuEUD6FxlqodinWWMs9pehCdzn9Ego5ux3MFE9RfS6qV99nNiPEUJ
         tvNQuaYPqQQOTYWAlV7PbT1xZjop2ycmW1deo5ridi/YoeNgcQLaxVXzCA/tty6InFGl
         ojF2dqeM1/BJsoWTxasvF1xUcWokc0NE27zt+48YBRnRLZve2R22o3TXSSj3apdal96A
         WoXKLP+sQkNV2kgYFGptvkKy3tMTT/aVcE2c24SFnDcZTxT2dbgt51ReajWWpIIWVvNV
         kqf3D3L/SskpaEvkEoBwCMK7e0rlmyZ3+jjdfPevXO7ZdRvM9s0JbdKwoMccBqAQB12L
         y1QA==
X-Gm-Message-State: AB4q+uHqf6XsPZoI797SrsYsj98NAqRSqBTNAhF4iTP9fixSko3KOJnf
	25z2X6uwKqE//hV5E5783tDEVNvCrfOa+WBcLbzllk0Bmw0cBwUM+NVkVxB8A+tAB2qiwU7CgAc
	1tVBq0aeqKdUz9NfxpcLZetJY/OsogcYcERo7gBWD
X-Gm-Gg: AZFdTZd9XQ5Jhh84d2peS3E4jb6rAvU0PsAf2Q4+gLwy2wZ9ocqrWud7v3H62PSNQa3
	t5tSKI28ds7xiWDMOYCC/WMm2vXyTkaxd1xTV6xvcXn6DVyATD6PbCrNXE9NRVANBw/Rg+1Lfkq
	2CgxuXOOZ10UDNL4DwHfoxOir/aqK9venIqk9lTFWWhcI8GIXK3PWJ8FgMc4W6LpItRf46PVkB+
	mQa+o+/gJPPs+MwLYifVRaaWX3FMlUuKWEb1TE53ONbDOPvkdZ3KYKSvYFA7NpufMwNWZy31vjQ
	Mddsigg5jUgHGX1qLV5XUW47HBvTZMwn49kqM0wI15X66ZA0xfuywBEc8BK2fQDHV8W4m18NbBN
	uZb5kyVDHu8LbcHp5p/ryjxC8Lg2zd9rzC441QUIbc8Qmkpkm6gFiR13sCu2AkD66uywGbOpzFD
	CzlUFTwXoHQpgEr3STncb/DB6DXpo+rOzPdlGBKiLOEXLKDHtAFioCUUqSaj10+xKTPDrpPcQIZ
	eFlG0MyvMGNWbvdulJ1Dm2ESUlZ
X-Received: by 2002:a05:6a00:181c:b0:8e3:b1f8:f3ee with SMTP id
 d2e1a72fcca58-8f20dbe46b6mr1707697b3a.2.1797517885646; Thu, 17 Dec 2026
 06:31:25 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <QDISC-BA27.v17.r0.20261210000809@mojatatu.com>
 <QDISC-BA27.v17.r0.20261210000809-4@mojatatu.com> <87mrqds57o.fsf@toke.dk>
 <CAM0EoMm==_rOm5paOknxj-XRU9uHXrAs090wpDW_GiUGCwiyXA@mail.gmail.com>
 <87ik10syma.fsf@toke.dk> <CAM0EoMnhXay8tPUVuBvqw9p+xq3X6D-DWD9Nn_5z=ud6yUwxsg@mail.gmail.com>
 <CAM0EoMnZC7mywUhSy0f9hNqm-EeJ+Nwxy-=Ko7LzwQ-BWQw=9A@mail.gmail.com>
In-Reply-To: <CAM0EoMnZC7mywUhSy0f9hNqm-EeJ+Nwxy-=Ko7LzwQ-BWQw=9A@mail.gmail.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Thu, 17 Dec 2026 09:31:14 -0500
X-Gm-Features: Aa3M54q3cLRgQLfOOs5d3nqOuxrMtcA8JZ-WI-N77fJO3NqC5fIQ0kFnAzoYt7Y
Message-ID: <CAM0EoMm8tMqE6=eUOLjN210QOY1JAD8VKVYcwoJyjOPwjHvPJg@mail.gmail.com>
Subject: Re: [PATCH net-next v17 4/4] net/sched: cake: resolve the flow only
 after the split is admitted
To: =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@toke.dk>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Jiri Pirko <jiri@resnulli.us>, 
	Stephen Hemminger <stephen@networkplumber.org>, 
	Vinicius Costa Gomes <vinicius.gomes@intel.com>, cake@lists.bufferbloat.net, 
	Victor Nogueira <victor@mojatatu.com>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 7:59=E2=80=AFAM Jamal Hadi Salim <jhs@mojatatu.com>=
 wrote:
>
> On Thu, Dec 10, 2026 at 6:25=E2=80=AFPM Jamal Hadi Salim <jhs@mojatatu.co=
m> wrote:
> >
> > On Thu, Dec 10, 2026 at 2:51=E2=80=AFPM Toke H=C3=B8iland-J=C3=B8rgense=
n <toke@toke.dk> wrote:
> > >
> [..]
> > > >> > +             reserve =3D 2 * max_t(u64, slen, len);
> > > >>
> > > >> Why the 2* ?
> > > >
> > > > is for a "duplicating parent" -  ex: netem clones and reinjects the
> > > > skb before the original slen is charged, so the ancestors can have =
two
> > > > copies of the split queued at once and the check needs room for bot=
h.
> > >
> > > Erm, but the clone get enqueued on its own and will be subject to the
> > > same check, no? So why can't we just check for the one copy here, and=
 by
> > > the time the second one comes around, that same check will trip and t=
he
> > > clone will be dropped, no? With this it sounds like you're trying to
> > > preserve some kind of "clones always travels together" kind of
> > > semantics? Or am I missing something else here?
> >
> > I think you may be right since the path is serialized by the qdisc
> > lock. Note, this was not something any of the sashikos made me do -
> > just my own paranoia around v15, and they havent complained so far.
> > "travelling together" was not a good choice of words because my target
> > was atomicity because the room check reads then books, so two parallel
> > entries can both read the same value and both pass. But.. that doesnt
> > seem possible considering the qdisc lock.
> > I will run some experiments but wont do pw-bot: cr yet, let me wait
> > for the sashikos to see what else they find (this is 30+ files of
> > changes so there's a lot of corner cases they seem to find)
> > If they dont find anything and my experiments do agree with you I will
> > still send v18.
>
> Theory proven with traces. And one of the sashiko's complained about
> the offload path (didnt complain about what you caught). I was dealing
> with generic offload in a way, but I was afraid one of these pedantic
> babies would catch up and start making claims on some obscure offload
> path and the google one just did. Hopefully it doesnt lead to another
> 5 revisions. Note: I am not complaining because the issues found are
> real which i would never have thought about of "fixing" pre-AI. I am
> complaining that the workload has gone up about 10x (although by far
> this is a very complex fix)
> so:
>

I am afraid i will have to undo some of this (cake is fine) - sashiko
gemini and nipa both raised an issue for netem and tbf which require
the 2*slen. So i will restore those.

Longer story : v18 reserved one split copy for every caller, following
the review of the 2 * form. That is right where no second copy exists
(cake and dualpi2 keep one copy) and too little where a duplicate can
also be accounted for, which is netem's duplicate clone and tbf's
child duplicating the segments it is handed.

cheers,
jamal
