Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796729534;
	b=Sc8asetA9KrW0jQLYFB2Lz8K33B9dIhmyDU2hVEgUXB9/hq0Wx8SpLv/1OzVh0M7hllq
	 vPO0qdX1erdc6n7doRw9LZbhI8pt6+HVBjXt7ycFkRkTtoiht3j2wTz4Rc3qcWKUF+kAH
	 3AInWdjXBEdP+1Xixy5NHFGARgpeT52SDF6MjLp7/aw+awnDx7ggg3/wqUu2MhDW/D6qP
	 +qL2PiRmiUF0qYhNRRTzxyn/hgODMlVqbRikOrLhjZHarZFf4ihnRTsRaNEZ97elzPJJ+
	 hm4zMGlNEz3zsFuoV6rR4cgoQRnbiSmelChuSwvxKltcDAnGFbdn/1w6eKmxM5JGMfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f9LsecHYMzFaXZUi7S2lIcuJbX46V8ooDhC2Fzu8EJI=;
	b=qClPlJPvyb0ymmslEvdLYzq7FS8a8YBU9pjsa7E71aDi3yaWBEA1MHeo+/SayowRO2pO
	 +/FLD4ldBuvjDlP8uXpiYP8PgQbdNEaCfdxIX6pOclKmBMi/Ed0iATxq5UH4RuDjHTpL7
	 42Rj6U/J/nCXUJyz+Wgoemic2BCawQaC33uBsUMC0HClOeVwIdAaWoG3uXOTatfdvlcic
	 q6Zb+nZctXnGSyxcDrzLScMaAM0Cg/tsG9ZAeGq11L+fgF0i3Vv0UGDUkc4PQOoJAjfVe
	 LziRLNgxmEdwLfP30FiereZxObZ6GjeLRYH73bPWp3+AIGWZ9jDzY0D1teyTNd1ucmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=E49hwmFh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7CC606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 11:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB7CC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=E49hwmFh
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so1284477a12.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 03:32:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796729532; cv=none;
        d=google.com; s=arc-20260327;
        b=NCSbq/ewaa45akyH771fuM6YoI8dTd5rKsOCqdUKJIycMjhZZ0+KIV7y35rqSXsRcu
         F3XdmNUlJg8JOnkoyxvqcdjC5rSXP6ivHl/fJfZjOoTmtCeUOnYiW0oNsk9DY/jer4E+
         Oh8NL5t/+AKTuTidsBryT5qePbHXeVbWwpotDh5BHr3KBTl6EP+Uj5o7Q5mWO2YOZBUW
         Cr53MFKChdGxnqZt2MqzA9bRqFUksAf7rdel8dqPp9laZ2va6vgwNBiAaHCIm4i9Y2RF
         wvmq6PSJxV5HAB4BYfvt2IxyquOV5cj7qMXvDt61pIkiJHn8RHQab0pf2KlNFQYISsp/
         lnOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f9LsecHYMzFaXZUi7S2lIcuJbX46V8ooDhC2Fzu8EJI=;
        fh=IP/nMhsp/7seSgJtf3R4CBEyp+HCNsLeGYG9zKDMGe8=;
        b=W2PTCzQs6d4sN3e93vFKj1uOsovkhnqw06RJzAL0gy3Kv6VRs0iGXoZHUKqFIX8DS/
         ypo+c6oYGbBwbjdpNghqgWhR6K0d32teHwVTqndAo7n4VSkVk+1K0sO/tUd63nc7690P
         5a1fW97eqJLkn41sClcjzZUJCCc2xZTIrnskOiRagNAAvahzbTTBdXjAFUPNxLGqOapR
         U+CL6BfCtkBfuPHlbKl7eXacOGS2D6moUvui1MWUtuYax9uKWTfEQ4J8weFgECQlk7Fz
         OjW4eWbJ5qyRc0yYVQYd7kRxvS+Okq7R+vK6HB14tf8rrVizokDSj5vgs+X0qyHjg/eV
         zdeQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796729532; x=1797334332; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f9LsecHYMzFaXZUi7S2lIcuJbX46V8ooDhC2Fzu8EJI=;
        b=E49hwmFh2Jy4bMPvuk73b6I96Aa09AZu2xYVFlbqmtte0TEb+MkES/6HYIWiaBAMrl
         kEkyHkVSA2Rldw6PZYrYhzU+BQqRV5YGrtEklyPSdqQ9gkIhsadzokd9JViC3GIc6ri2
         +Q5sycAgxrV7hv4Hg50fRlWIT4rmB/MHc8Jqc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729532; x=1797334332;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f9LsecHYMzFaXZUi7S2lIcuJbX46V8ooDhC2Fzu8EJI=;
        b=jwwCcP+D/+V2FMmhZ/2RMwVKYlDvusUlGmkYzpnD1eOWHWb9keKxxctve6ks/QUY6w
         Hinb+E3JwNkFmNtzBjhenYlNtuvS3wYNXFrSloLqHEmtbKyrnV5mK9dfuSVxBj3pQna3
         YBuNaxFi9ram+bl+4FXEwwcvc2AF54OiRtbhv+VtJ7kHiW/z19wDPVCA4hY3BcNjGrIX
         vpx8fCzMbdws64H/4Xg/hpzwNDTpkzO/s0AFWDdDhxjUhnKEBuoaGzytJTMaqexZ8rl0
         XZ/345fc0psbUZw8VJTk5ZAYu3DUhrF/tpMKvicRjsrDY9hWUsqIJsKly5dAuhb3knoq
         sQiQ==
X-Forwarded-Encrypted: i=1; AL+hErFB2+e9VhaAnPf6rvNss3Hk0CSGneX6ByKdZqEBFvgbVhTke5bKHZzp3H1VoReyoVuOeXFyICU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJh9FxJp4QiXrR/5+sGwLdDUBTaM94iNPkrsYxRKScWDZR9hNR
	+KrMZ2zvywdwhSSEkv+qdN2DUfkXJrSQH1/BsswLRcd0G0HwGLrdfL0aCokqbvrjCJoJM/V0JLr
	UXUsXsuB5lwYzbJoAkiAUBxn7x/J1yAMIuvj56k4v0w==
X-Gm-Gg: AZFdTZc6U7v1a3WCyvtUbOrN4drYUF+tyLNsjdpxRDjdYsKacVq11aWw74jlXSnWldv
	7VFbxcohrX0UlZ6FhqMAdi2TTUB0I/6x0lXsZA8SdrA/P1jqJjqLQWjxUtNPAB9zjGIBAUPL8/K
	awG8tkyuy4Jw4Umtr+AuXzv3dNrSOP9LVpiLhDImqRyJ22e0pK2cslF3B8DZ2U9/QtWF+WBYHyT
	IF+4DxdK+SriQV8D/T6c0ujKOiFXiQ7Mra8HyhUzd5H9q2zajzypdl4w9+hEvTnpa/ZONJciyV+
	flgaidUH3mWbRiCYdfF6wKAfo/UN5SAOMEGK6j7+ANIcaitV1oUOlE4wuJrXaOgI3kXm2BQxeDY
	Pjo8eSxvshWymTJKoBnIlGilnPa/aucZwC3N+yStbKwNA0fEh0Z6QRoE8mQF6m596eFGjm+70wo
	6d/dT7Qf0nXp952BbBih0jE1VuIoNh28t8hJtBNWr8urlQI97sliZl6CM0Ov8rd4YUvrYD7ZszM
	OPE2A==
X-Received: by 2002:a05:6402:4590:b0:6ba:6fc6:b27 with SMTP id
 4fb4d7f45d1cf-6bcc1f2a981mr7326714a12.16.1796729532323; Tue, 08 Dec 2026
 03:32:12 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129171732.1877563-1-piyus@iiitd.ac.in> <179605927904.3146.1761227326662245564@kernel.org>
In-Reply-To: <179605927904.3146.1761227326662245564@kernel.org>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Tue, 8 Dec 2026 17:02:00 +0530
X-Gm-Features: Aa3M54oKCzj6AqJ600JSWK0DnpqhO3pugb0qMl36wiNJ5jZWs3iMR97tCcp6AK0
Message-ID: <CADq=QSyGSevkyxVBEz39X1nf3JQc02V5DaqXMma6sshCSri2Zw@mail.gmail.com>
Subject: Re: [PATCH wireless v3] wifi: mac80211: mesh: avoid duplicating RSN
 IE after vendor IEs
To: netdev-bot+sashiko@kernel.org
Cc: johannes@sipsolutions.net, linux-wireless@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, kapil@presceralabs.ai, 
	stable@vger.kernel.org, kuba@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sorry, we somehow missed this email.

> Do the two helpers still use the same boundary when the split position
> is 256 or more?

No.  The u8 offset in mesh_add_vendor_ies() wraps and the RSN IE is
copied twice even without a vendor element, as you describe.  With
your 511-byte layout v2 still writes past the beacon here, and so does
the reproducer from our original report, which takes the same route.

> Could the u8 truncation itself be removed instead?

Yes.  v3 makes ifmsh->ie_len and the lengths in both helpers size_t
and drops the clamp, so it no longer depends on the separately posted
"wifi: mac80211: store the mesh IE blob's length without truncating
it":

https://lore.kernel.org/all/20261208112510.4039322-1-piyus@iiitd.ac.in/

Best,
Piyus

On Mon, Nov 30, 2026 at 10:51=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 (1) =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The fix is incomplete.
> - [Low] The Signed-off-by chain does not show what role Kapil Vaswani
>   played.
>
> Pre-existing issues:
> - [Medium] The uAPI policy and the internal field width disagree.
>
> --
>
> wifi: mac80211: mesh: avoid duplicating RSN IE after vendor IEs
>
> This patch limits the RSN element search in mesh_add_rsn_ie() to the part
> of the mesh IE blob before the first vendor IE. The goal is that
> mesh_add_vendor_ies() and mesh_add_rsn_ie() no longer both emit the same
> RSN IE. The split offset is also clamped to ifmsh->ie_len, because a
> truncated u8 ie_len can end in the middle of an element.
>
> Link: https://lore.kernel.org/all/20261125043805.883952-1-piyus@iiitd.ac.=
in/
>
> > Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> > Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
>
> [Severity: Low]
> This isn't a bug, but the From: author is Piyus Kedia, the first
> Signed-off-by is Kapil Vaswani's, and there is no Co-developed-by: tag.
>
> Documentation/process/submitting-patches.rst says co-authors get a
> Co-developed-by: tag, followed right away by their Signed-off-by:. It als=
o
> says the SOB order should follow the patch's history.
>
> Is a Co-developed-by: tag missing here, or should the SOB order change?
>
> > diff --git a/net/mac80211/mesh.c b/net/mac80211/mesh.c
> > index 8f88141253758..3e1a3273801be 100644
> > --- a/net/mac80211/mesh.c
> > +++ b/net/mac80211/mesh.c
> > @@ -377,14 +377,27 @@ int mesh_add_vendor_ies(struct ieee80211_sub_if_d=
ata *sdata,
> >  int mesh_add_rsn_ie(struct ieee80211_sub_if_data *sdata, struct sk_buf=
f *skb)
> >  {
> >       struct ieee80211_if_mesh *ifmsh =3D &sdata->u.mesh;
> > +     size_t prefix;
> >       u8 len =3D 0;
> >       const u8 *data;
> >
> >       if (!ifmsh->ie || !ifmsh->ie_len)
> >               return 0;
> >
> > +     /*
> > +      * Only search before the first vendor IE: mesh_add_vendor_ies()
> > +      * copies everything from that point onward verbatim, so an RSN I=
E
> > +      * after a vendor IE would otherwise be emitted twice and overrun
> > +      * the beacon allocation.
> > +      *
> > +      * Clamp to ifmsh->ie_len because ieee80211_ie_split_vendor() can
> > +      * overshoot if a truncated ifmsh->ie_len ends mid-element.
> > +      */
>
> [Severity: Medium]
> This is a pre-existing issue, but the truncation this comment mentions
> seems to come from a mismatch between the uAPI policy and the field width=
.
>
> mesh_setup_params_policy in net/wireless/nl80211.c accepts up to
> IEEE80211_MAX_DATA_LEN (2304) bytes:
>
>         [NL80211_MESH_SETUP_IE] =3D
>                 NLA_POLICY_VALIDATE_FN(NLA_BINARY, validate_ie_attr,
>                                        IEEE80211_MAX_DATA_LEN),
>
> copy_mesh_setup() in net/mac80211/cfg.c kmemdup()s the whole buffer. It
> then stores the size_t length in the u8 ifmsh->ie_len without a range
> check:
>
>         ifmsh->ie_len =3D setup->ie_len;
>         ifmsh->ie =3D new_ie;
>
> So any IE blob of 256 bytes or more is cut down modulo 256 without any
> error, and the cut can land inside an element.
>
> Would beacons and peering frames then carry a partial or malformed
> element? When the length is an exact multiple of 256, would they carry no
> IEs at all?
>
> > +     prefix =3D ieee80211_ie_split_vendor(ifmsh->ie, ifmsh->ie_len, 0)=
;
> > +     prefix =3D min_t(size_t, prefix, ifmsh->ie_len);
> > +
> >       /* find RSN IE */
> > -     data =3D cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, ifmsh->ie_len)=
;
> > +     data =3D cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, prefix);
>
> [Severity: High]
> Is the clamp enough to keep the two helpers' ranges disjoint? The clamp
> exists only here. mesh_add_vendor_ies() still stores the same split resul=
t
> in a u8:
>
> net/mac80211/mesh.c:mesh_add_vendor_ies() {
>         u8 offset, len;
>         ...
>         /* fast-forward to vendor IEs */
>         offset =3D ieee80211_ie_split_vendor(ifmsh->ie, ifmsh->ie_len, 0)=
;
>
>         if (offset < ifmsh->ie_len) {
>                 len =3D ifmsh->ie_len - offset;
>                 data =3D ifmsh->ie + offset;
>         ...
> }
>
> Suppose ieee80211_ie_split_vendor() overshoots to 256 or more. Here,
> prefix becomes ifmsh->ie_len. In mesh_add_vendor_ies(), offset wraps
> modulo 256 instead, so it can pass the offset < ifmsh->ie_len check.
>
> As an example, take a well-formed 511-byte NL80211_MESH_SETUP_IE with
> three elements:
>
> - an RSN element with 252 bytes of data at offset 0
> - an element with 0 bytes of data at offset 254
> - an element with 253 bytes of data at offset 256
>
> The call chain then goes like this:
>
> copy_mesh_setup()
>     ifmsh->ie_len =3D 511 & 0xff =3D 255 (full 511-byte buffer kept)
>
> ieee80211_ie_split_vendor(ie, 255, 0)
>     walks 0 -> 254 -> 256, returns 256
>
> mesh_add_rsn_ie()
>     prefix =3D min(256, 255) =3D 255
>     finds the 254-byte RSN at offset 0 and emits it
>
> mesh_add_vendor_ies()
>     offset =3D (u8)256 =3D 0
>     0 < 255, so all 255 bytes are copied again, RSN included
>
> That is 509 bytes of IEs. ieee80211_mesh_build_beacon() reserves only one
> ifmsh->ie_len in tail_len to cover both helpers.
>
> The skb_tailroom() checks look at the scratch skb, not at the beacon_data
> allocation. If unused optional IEs (HT/VHT/HE/EHT) leave slack there,
> those checks pass, and the final copy writes past beacon_data:
>
> ieee80211_mesh_build_beacon()
>         bcn->tail_len =3D skb->len;
>         memcpy(bcn->tail, skb->data, bcn->tail_len);
>
> Can this still overflow beacon_data the same way as the KASAN report in
> the commit message? mesh_plink_frame_tx() uses the same two helpers. Woul=
d
> it also still emit a duplicate RSN IE in peering frames?
>
> The commit message and the new comment both say the two helpers cover
> disjoint ranges:
>
>   Restrict mesh_add_rsn_ie() to the prefix before the first vendor IE so
>   the two helpers cover disjoint ranges
>
> That doesn't seem to hold for this input. Any of these might close the
> gap:
>
> - compute the offset in mesh_add_vendor_ies() the same way (size_t with
>   the same clamp, or a shared helper)
> - reject setup->ie_len above 255 in copy_mesh_setup()
> - widen ifmsh->ie_len
>
> Would one of them make sense?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261129171732.1877563-1-piyus%40iiitd.ac.in
