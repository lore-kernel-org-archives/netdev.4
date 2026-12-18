Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797564151;
	b=i2euEUZWMJSBci5fbyIUFndm3CnpiV5TLRaZzgpOOFdSos+ro07F44tLCb9L9Qxjvi7S
	 yUn/z9/ayaLNN1a7/fTAJQtbdE0W4yJUo/XbPelymPYOWg0YfPTUUDg3/u2QdP9cNADWM
	 IA5pAzeInlXF7Vu4UPLRpAOmRVqTTlzm6v7RVOKGv7yAB1+eaHdOnZhQsCwPHW7eyVhLm
	 GMoioRkqpYQEY5Zb54+CmYFmpFhj+Vjd6gWNBrhfW+/8jjxaCQ31sBEv+hTISTWRLfE31
	 Wb330B1eKUrAzWxDT9axD+hWXo0ToCfK9wMNUwnwkTIwZ1rKRoEv95Jg45a6Xk/DnNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=VsOB5KNXsg1FkWMkhD1KKB9eqQ5T/8tOnjByws9dyUo=;
	b=NKbwzwNt08z4eQm4DkkRIIigRjxnxVEDlxNRE5a/jTlAHZl/WgVUChae8TIhLC2b+XDn
	 d+amy/o41IDBHZorDx12dty9Vlrbf8fteOtzFqmkkIAl0bOulh+AQriNVqW2GUOf/q38P
	 fRAlREfZ0b4blJMrJCmb/AdNrBejVQNoajoZ7JbDvcWYY+z44bXH+alrTcnGFZUqvR3vl
	 P+ovu2AEpYDBNPYVu6gAL0FAsdKuceAE3FdwlpUGfGD7ygmuNRmYT3Ve5E9a/S7SgOnWt
	 6XS1wLc6TjEJRAujyNOWPdoFgLvHg/JUdNsCAH3fzZn9NmnkJqHPiEcg+WzGSS1ljbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UA3gvo9K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC48606A686
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DC48606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UA3gvo9K
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1973513c88.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:22:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797564150; cv=none;
        d=google.com; s=arc-20260327;
        b=sfldRlO7KKlPkUiWComNarw6zYPZ0pVFb68UNSuXh6cNFPcW9JvrrHz8vvsLUjZ0qr
         uxjGfxMGbcmSDJijPXkTsNZ+lB/lRoacIFwpIHS4DrL4IozH5M6+SlhNceNjgCfOdTFZ
         +nSudZ1/ZNXDUyOyVUUt/K21mULR1l2pGAWt1H1Byhpf88i7PltSAm1grcB2c1J/E3dx
         UZrFcKHW5AN3FqtqhfUsqzFBKPeZKXplGCtusLkjOdgwvtnfBoEAdn4noJ8sGb1IVmFQ
         NCgnwrQs+Ivf6QEjCKyTVlB8skcxX51QCKwK6AfResfWyTAfl51ojkynbLo586NjFAQ4
         YWJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VsOB5KNXsg1FkWMkhD1KKB9eqQ5T/8tOnjByws9dyUo=;
        fh=9URCCjZ7cb1qsYFnuB3w5PaoywkaNSOWZbqBFqV+H2o=;
        b=ayLl9U7rMqTb/hFAI6XshnwMMwwm1UFGyRbKlbjVYc4sTsyKoHmE2lGVt535yCfGPu
         YK5R5LBINlguj7I9V7x4/58AGrEa8Jp2hOLv+Ad81I65IMojB1GOP0WJiUMk4WthgCIf
         9mALkBTZoDf37UfyKiA35VG9IexKSLTb3tpg7OA6srvwBQl6gE2APA3/eejbIVVxD1j0
         aWyD1Amqs9qfR6jgqVswGj2Gmdq0wJiY1JhvpnHssxBb6q0zl2TTKhmeauw4DeXPFqQM
         w0VrI07zTlbdUmo75Z4GiLB3Hq3ErxasRpntqBmgWPcRQwcQxyaC0RiJMAFXZiGuSrbW
         GWhA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564150; x=1798168950; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VsOB5KNXsg1FkWMkhD1KKB9eqQ5T/8tOnjByws9dyUo=;
        b=UA3gvo9K4xU5azzE2N/YtBj3gygXbCg7J7BYS4iuRsU0GuRZ4BAlpFjEn4uNSMNOST
         0ptXPW9ZYdkvlAWtXjwr+yDyQrqzTIXNyhew7sVHFRrtNzt8Np/WDTV+QfPiSqXZEJiY
         dcIN1hTBn+zojqwILto8tqQSC4RTd9QP5HLsgik7oQnro+DFbOhfJYqv+T25IbLjHQQS
         uef/1w5FrOTLmCQZrfQNVKqgh9DG4upbGfU130NwuAIY/lJ440WkAUlUJ4fRHlnDUZP9
         8or3AO7PqtMY8O9kgfeWD0a0omSqDXbjW2eftehaTIuQTHBDyY3fJTyUspiG2h8+FUnD
         JvHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564150; x=1798168950;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VsOB5KNXsg1FkWMkhD1KKB9eqQ5T/8tOnjByws9dyUo=;
        b=e0uTN4vebodvWQKMdn25VJ8EuKJA0weXsdXXqWwrjc7gdoCvV265Ge/NNBFC4uM2ca
         0Tb7vUsxilLmgpa/+u5R3B3Qp4LcualkZE8KuIl3J78p597A0qIe9IJkC03yomrDfITs
         g+3mrx+OvLf+iUR1ArOFZnzOM7Ceq2xYCnoEXpN0y5jONMhuldb+hMKMQ5chRJ8Q50sL
         NtR4zO0HleD8UPI6pJBRqrRzSaYodWuYoyWgJIAotAl7SCAAzlPm10Fa3eVGPb5eQn58
         K9LLWdzJ/2K4f09SSEx+yU4/bmU1GDzQVKHX7ShnKFncAvToqmAkekA+vwep28SqFsNt
         5Pfw==
X-Gm-Message-State: AB4q+uFrf8OoRBwEY4c/8hSDeen7sNOBfPH6+0oQR6JknZ+MkeAAnRhg
	hiXJ4gyOIMbnjtI5FG2SjuVkYFI95Hr/2+Ic0NaYNVHXUbK+LS4o+g899FTyrYv4E+TsjPbQjpO
	HHY4WZAdMRuIfIcIPLgCmFtLp2AJjtH4=
X-Gm-Gg: AZFdTZcCm04Ie2OjHU0D7QNY52/SLvE9YDy/7iYexoDMjTy4ZorA9E/AUYZ3BmwYlOF
	dp8K7Fs48SoGpcOKYREnwgbdwdOrmozwecZuRbZXG1DUj0n2eV5zkb1v4GLMc5K6a1Gvr8GKJsv
	64wPU8dKuPMdB6UlZNvTPPMi5OyNH6FBaQji8oRPA4D2RbHmC3qfIVfyUjM1gqcnrLMOhs88w0J
	pcKmcMwM0nx+Dyra4H1kYPl9hu9/Lzoh6B78JNIKVFNBtFFsWwHwBd5PKFRgGah50QsG+L39Dvz
	3Xki0a8px6tFDrC/A5U4CMWQ0WCYv7xjxMsilGVQpXo+CvioQWIOlQVOgprNsmllKXnyu8mXhB4
	mfeSeuGETjWXoUPIVfMGnt3AktXDEpR1Gg/F2RTUl0qGpPPu5guTkPoMjP6JgsNJpbKar6htaNp
	3LrAvYrJiVfSpzdEhnkJ5mjD0ThxPdKxJoTVkA5A==
X-Received: by 2002:a05:701a:cc84:10b0:1b8:aa8f:b066 with SMTP id
 a92af1059eb24-1be999f152amr669827c88.30.1797564150347; Thu, 17 Dec 2026
 19:22:30 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215072830.974227-1-quan.nn24022000@gmail.com> <179753574016.3147.17891727111507691183@kernel.org>
In-Reply-To: <179753574016.3147.17891727111507691183@kernel.org>
From: =?UTF-8?B?Tmd1eeG7hW4gTmjhuq10IFF1w6Ju?= <quan.nn24022000@gmail.com>
Date: Fri, 18 Dec 2026 10:22:17 +0700
X-Gm-Features: Aa3M54rmfdLGtL6uCe0yNeGUy_TR66czUcUxR_az3kj5E-2Xd4u8Qvd1ZrqwbFk
Message-ID: <CAPdv2ct+yE4brg7E1-SsSH=tm5v4vRLmroPtHjzAbsGG2JG7Yw@mail.gmail.com>
Subject: Re: [PATCH net] net: dsa: lantiq_gswip: use the PVID of the port, not
 of the bridge
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, hauke@hauke-m.de, andrew@lunn.ch, 
	olteanv@gmail.com, daniel@makrotopia.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> [Severity: Medium]
> Can priv->port_pvid[] get out of sync with the bridge when the bridge
> rolls back a VLAN add?

Yes, this is a valid problem. When the bridge rolls back a new PVID VLAN,
port_vlan_del() clears the PVID of the port, although the bridge keeps
the previous one, and the port then drops untagged traffic.

v2 takes the PVID from the bridge port in port_vlan_del() instead of
clearing it. When the bridge rolls back, the bridge port still has the
previous PVID. On a normal delete it is still the deleted VID, so the PVID
is cleared as before.

> [Severity: High]
> This isn't a bug introduced by this patch, but the motorcomm yt921x
> driver in drivers/net/dsa/motorcomm/chip.c seems to have the same
> problem.

This is a separate driver, so I will leave it out of this patch.

pw-bot: cr

On Fri, Dec 18, 2026 at 2:29=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 (1) =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] This patch adds a per-port shadow copy of the PVID in
>   priv->port_pvid[], but that copy can drift from the bridge's state=E2=
=80=A6
>
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but the motorcomm
>   yt921x DSA driver has the same bug this patch fixes in lantiq_gswip.
>
> --
>
> net: dsa: lantiq_gswip: use the PVID of the port, not of the bridge
>
> The commit stops passing the bridge device to br_vlan_get_pvid() in
> gswip_port_commit_pvid(). It keeps a per-port copy of the PVID in
> priv->port_pvid[], updated from the flags passed to port_vlan_add() and
> port_vlan_del(). It also skips the VID 0 lookup for VLAN-aware ports
> that have no PVID.
>
> > diff --git a/drivers/net/dsa/lantiq/lantiq_gswip_common.c b/drivers/net=
/dsa/lantiq/lantiq_gswip_common.c
> > index 861d9df4ff80b..b055b25ce9d6f 100644
> > --- a/drivers/net/dsa/lantiq/lantiq_gswip_common.c
> > +++ b/drivers/net/dsa/lantiq/lantiq_gswip_common.c
> > @@ -524,10 +524,11 @@ static void gswip_port_commit_pvid(struct gswip_p=
riv *priv, int port)
> >               return;
> >
> >       if (br) {
> > +             bool vlan_aware =3D br_vlan_enabled(br);
> >               u16 pvid =3D GSWIP_VLAN_UNAWARE_PVID;
> >
> > -             if (br_vlan_enabled(br))
> > -                     br_vlan_get_pvid(br, &pvid);
> > +             if (vlan_aware)
> > +                     pvid =3D priv->port_pvid[port];
>
> [Severity: High]
> This isn't a bug introduced by this patch, but the motorcomm yt921x
> driver in drivers/net/dsa/motorcomm/chip.c seems to have the same
> problem. It passes the bridge device from dsa_port_bridge_dev_get() to
> br_vlan_get_pvid(), so it gets br0's PVID and not the port's.
>
> yt921x_vlan_filtering():
>         else
>                 br_vlan_get_pvid(bdev, &pvid);
>         res =3D yt921x_port_set_pvid(priv, port, pvid);
>
> When filtering is enabled, this programs br0's PVID into every port. It
> also bases CVLAN_DROP_UNTAGGED on that value.
>
> yt921x_dsa_port_vlan_del():
>                 bdev =3D dsa_port_bridge_dev_get(dp);
>                 if (bdev) {
>                         br_vlan_get_pvid(bdev, &pvid);
>                         if (pvid =3D=3D vid)
>                                 res =3D yt921x_pvid_clear(priv, port);
>                 }
>
> Take this sequence on a VLAN-aware bridge:
>
>   bridge vlan add dev lan1 vid 10 pvid untagged
>   bridge vlan del dev lan1 vid 1
>
> Would the delete of VID 1 match br0's default PVID of 1 and call
> yt921x_pvid_clear()? That would set the lan1 PVID to 0 and turn on
> CVLAN_DROP_UNTAGGED, so lan1 drops all untagged traffic.
>
> In the other direction, deleting or demoting the port's real PVID when
> it differs from br0's PVID would not clear it in hardware. The non-PVID
> branch of yt921x_dsa_port_vlan_add() does the same bridge-device lookup:
>
>                         } else {
>                                 br_vlan_get_pvid(bdev, &pvid);
>                                 if (pvid =3D=3D vid)
>                                         res =3D yt921x_pvid_clear(priv, p=
ort);
>                         }
>
> Would that driver need the same kind of fix, taking into account that
> the bridge notifies switchdev before it commits the port PVID?
>
> [ ... ]
>
> > @@ -1059,8 +1064,20 @@ static int gswip_port_vlan_add(struct dsa_switch=
 *ds, int port,
> >       if (dsa_is_cpu_port(ds, port))
> >               return 0;
> >
> > -     return gswip_vlan_add(priv, bridge, port, vlan->vid, untagged, pv=
id,
> > -                           true);
> > +     /* The bridge updates the PVID of the port only after this call
> > +      * returns, so keep track of it here.
> > +      */
> > +     if (pvid)
> > +             priv->port_pvid[port] =3D vlan->vid;
> > +     else if (old_pvid =3D=3D vlan->vid)
> > +             priv->port_pvid[port] =3D 0;
> > +
> > +     err =3D gswip_vlan_add(priv, bridge, port, vlan->vid, untagged, p=
vid,
> > +                          true);
> > +     if (err)
> > +             priv->port_pvid[port] =3D old_pvid;
> > +
> > +     return err;
> >  }
> >
> >  static int gswip_port_vlan_del(struct dsa_switch *ds, int port,
> > @@ -1080,6 +1097,9 @@ static int gswip_port_vlan_del(struct dsa_switch =
*ds, int port,
> >       if (dsa_is_cpu_port(ds, port))
> >               return 0;
> >
> > +     if (priv->port_pvid[port] =3D=3D vlan->vid)
> > +             priv->port_pvid[port] =3D 0;
> > +
>
> [Severity: Medium]
> Can priv->port_pvid[] get out of sync with the bridge when the bridge
> rolls back a VLAN add?
>
> In net/bridge/br_vlan.c, __vlan_add() calls __vlan_vid_add(), which
> reaches gswip_port_vlan_add(), before it commits the port flags with
> __vlan_flags_commit(). Several later steps can still fail: the master
> br_vlan_add(), br_vlan_get_master(), netdev_alloc_pcpu_stats(),
> br_fdb_add_local() and rhashtable_lookup_insert_fast(). They all end up
> here:
>
> out_filt:
>         if (p) {
>                 __vlan_vid_del(dev, br, v);
>
> That path goes through br_switchdev_port_vlan_del() into
> gswip_port_vlan_del().
>
> For example, lan1 has PVID 1 and "bridge vlan add dev lan1 vid 10 pvid"
> runs:
>
>   gswip_port_vlan_add()
>     priv->port_pvid[port] =3D 10
>   __vlan_add() fails later, goes to out_filt
>   __vlan_vid_del()->...->gswip_port_vlan_del()
>     priv->port_pvid[port] =3D=3D 10, so it is set to 0
>     gswip_vlan_remove()->gswip_port_commit_pvid()
>       vlan_aware && !pvid -> idx =3D 0, VINR_TAGGED
>
> The bridge never committed the new flags, so it still reports PVID 1 on
> lan1. The switch, though, now drops all untagged ingress on that port
> until the PVID is set again.
>
> The previous code read the PVID from the bridge at commit time, so it
> did not have this desync. mv88e6xxx uses a similar track-on-add and
> invalidate-on-del model. Even so, would it make sense to restore the
> previous PVID here instead of clearing it to 0?
>
> >       return gswip_vlan_remove(priv, bridge, port, vlan->vid);
> >  }
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261215072830.974227-1-quan.nn24022000%40gmail.com
