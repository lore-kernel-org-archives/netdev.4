Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572787;
	b=upw4GMmUmI85LGcis0iqMRLvazUQFfqDfAQQ90jbbQZnARN/T/8RfIL0fh3pxo6EzjgI
	 u0XISuXDJjcKzN9iruk5M5oJbdVg1E8PDUKnIcnzVHsU/oKLi0I4xcJNsqhP4OiA1N1bf
	 Um0X7yjD4WkV4pETD1+JZA3GQzxo2RhDzXD1Lic7HIC2JQyuf+g80sfmLkweuNvLW42sR
	 pf4p5AdMM4rJ1Ew1M7eJ7B3UpeogcA+l1iV1qYi5fMCRRF6ztNMpbnQHMVxAehVMgrOkH
	 ASBBvUuv99gfp8g6QjkcY7zYjdNX4YQSeH1To6VavfXmENumdWtphaY6geo2wULRlaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Xu5v9N5mkDdmYTOEEaXHmpq6YTodV++nd/S30PU+3bI=;
	b=GceFdXB0jsaZrkFK0F41a54QYQQWPhdXaw8tjwRdOWOO13m84FSjE0Jdx2ro16DHKdJr
	 O9woSYsjcXnWtMpnqwbMbqVVXluM3HDi3nbBA1cz4KT/ue3u5/2lk0vfptu2nETsmuhHv
	 gVMSN9z2u/erMd2Zya8AOS+S/g0mWKL8WXJDLUrGOPNKW+LI4HaxvK2lBDSpMf1L8B06f
	 53coiShlxW/CzahGiqdEbRWwUIjsw+PsQstnjPe8pBA7cKz36blhlLxkrI1X0Nk6NOOQw
	 b9trKamVa0rnTqr5ZNu1h/SpjSRp7UIIS9ffSrtcoQsj2mpSRweUr3gRWnS9OvtbI5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bUQloGl3;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29668606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 19:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29668606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bUQloGl3
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9525571f5ccso662481685a.3
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 11:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798572786; x=1799177586; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Xu5v9N5mkDdmYTOEEaXHmpq6YTodV++nd/S30PU+3bI=;
        b=bUQloGl3s10QdUriXWTf3nDhjB4r0JFv/VHkgOmmG2yhH8fSzwIHkcnK9S2FuZsBqy
         zLFMWaAocrjcNyQ5iAAxxJRVIDbxHiCakcM/2ZzdaWauJ2zWADBNM21EKYWe72AaPqr1
         ZfOkm9rZ7BiYzWpV84VxyHY1st1UZ5p7ML+RY2Y3dHivcF+Pb8wNuRDO1fS9uh/lJddp
         lSW4Lq/Y+o+r256riczT3RYLgDU368i9WeOH3grSuRyMrQbVtXWbZ7y42vTkrgriQVTv
         Q+m1SBQIlbAPaRQ1LziGWejaFxPPR6aCaSOzfubK0P9DuXCLsaauvGgnsItSiQ5XZpQi
         X55A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572786; x=1799177586;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xu5v9N5mkDdmYTOEEaXHmpq6YTodV++nd/S30PU+3bI=;
        b=guXbOWD/J1i5D5loNrsIjUrLqwxseepHF+LE+A74sxJjvAokC6ehu/8s1ROIOYIggG
         dXyUNQEUL6ypbi0l0JyHrjeoM7+LNNjQHwbcwCLNH/sBVq79JG3AO505THamQUwfJKCU
         qiCFskeV14y4ZwjgLYkXqYxJuPnhdAS97447V19ttgtq72H6evGvFUSqJ7abdHsvab1F
         5c3pqbRcB5asVqs/Bi6+Niff753tWnJNoWpmEH2QIfLTizyhiDuJfA7w+29d0cp2vPJZ
         tUYc/3YB21KXne86lO2S5mPcyVXGDAs4glKXTWXQ4GmFOU1xBSGx7p6mq5W0fB/GmQm8
         7Pow==
X-Forwarded-Encrypted: i=1; AL+hErG9wzPb4YmxnxIf1ZFQNKCaXU5kisVRN71AN7wi5xaveZ7qNOvo0ggXAqO+Yu78xSYKUPmTTJg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoJ6Z7kMdkbfNSjTAiu8fJtn/e6ahCB17AqT5TFsXBoORtzsdA
	HObGmIAZrgKOU2mB+4RaOTyirAQgGhz9OOla9yS+7fg2mbK7/B+Uny0DR/YqZ7PrT1RQazbSesJ
	nfhuJBI2CAw==
X-Received: from qkkh13.prod.google.com ([2002:a05:620a:10ad:b0:953:72a:3638])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:44c9:b0:94a:a95f:dc04
 with SMTP id af79cd13be357-95627c1e891mr4359895185a.12.1798572785838; Tue, 29
 Dec 2026 11:33:05 -0800 (PST)
Date: Tue, 29 Dec 2026 14:33:05 -0500
In-Reply-To: <179791709044.3133.12810552203870425210@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218052448.2344143-1-xy@heapracer.io> <179791709044.3133.12810552203870425210@kernel.org>
Message-ID: <willemb.12a3925e9c07a@google.com>
Subject: Re: [PATCH net] net/sched: cls_api: erase block->ports using
 insert-time ifindex
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, xy@heapracer.io
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] The patch fixes the xa_erase() key, but it leaves the same bug
>   class it claims to close (walkers of block->ports dereferencing a=E2=80=
=A6
>=20
> --
>=20
> net/sched: cls_api: erase block->ports using insert-time ifindex
>=20
> The patch stores the ifindex used at xa_insert() time in struct
> tcf_block_ext_info. tcf_block_put_ext() then erases block->ports with tha=
t
> stored key instead of the current dev->ifindex. This keeps a stale
> net_device pointer from staying in a shared block's ports xarray when the
> device's ifindex changes during a netns move before the Qdisc is destroye=
d.
>=20
> > diff --git a/net/sched/cls_api.c b/net/sched/cls_api.c
> > index bd0d635fe3fed..87336583352f1 100644
> > --- a/net/sched/cls_api.c
> > +++ b/net/sched/cls_api.c
>=20
> [ ... ]
>=20
> > @@ -1565,12 +1566,10 @@ EXPORT_SYMBOL(tcf_block_get);
> >  void tcf_block_put_ext(struct tcf_block *block, struct Qdisc *q,
> >  		       struct tcf_block_ext_info *ei)
> >  {
> > -	struct net_device *dev =3D qdisc_dev(q);
> > -
> >  	if (!block)
> >  		return;
> >  	if (tcf_block_tracks_dev(block, ei))
> > -		xa_erase(&block->ports, dev->ifindex);
> > +		xa_erase(&block->ports, ei->dev_ifindex);
>=20
> [Severity: High]
> This fixes the erase key. Can the walkers of block->ports still touch a
> freed net_device on the delayed destroy path, though? Nothing seems to wa=
it
> for an RCU grace period between this xa_erase() and the final netdev_put(=
).

This is a valid observation.

An obvious possible fix is to add yet another synchronize_net.

More elegant is to move the netdev_put for the qdisc to qdisc_free_cb,
which is already which is already scheduled via call_rcu() at the end of
__qdisc_destroy().

Please consider taking a look at that.

It's non-obvious enough to deserve a stand-alone patch.

I'll apply this as is.
