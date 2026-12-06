Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546464;
	b=brrhWHU3D/8zZyNHhwPFK4EUT2pwDq/gFc2baQFvYdDdw0bcabZZwxI6xPT/+DwJ/LSB
	 2Yyv1n1SgFDdlCrnlk2mT3dUhQ0qvs8kcAa8o4ZvPtGs7PtZhL+QHPZgxkDgvI94H/GL/
	 JcZALMfcaqzjTiVxInqoPKRZ1xIM6cjKVcp2r86BHudMEXrhTb8Z7KUe16sp2kgSv2npe
	 E6k7nnQBXvKXpmQqrE0rDJ+IXjyYksxUze5hOhdXTIRCfvNupZSTHQ036yeR/mdVAnNBl
	 /RmStXRcJ6Dse8Jv0Ln6TmvUvfCA5LFKJPRygAv1sDtkvL87TEJYrcrKxJHRBkjWIcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546464;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=vRAZr56K7VrFzcHfFTlAbsubxDesqIMihwfciU+uxZo=;
	b=chvHY49+jUj/9FM39Ql0mRfJLfuG8RzkOG/68YbTRdyjx9F+Jz3Yd9/qKKslJmkb56mg
	 YDabA/0M/MFzAH7dh9CqTf/N3q3a+AB7LRm2O2wW+rnR4wTaGnhxnmpvT12o5AawE5HyS
	 QWRewcKfLOdglvHogfJT/dXbXHrWEhb/cSDo5/R6nITBXbg8rqQYpRlrAtdNCWpNoGoyQ
	 Q1nvCq21IWjv3lccJaouU6G5JciAXvNRaQErDxkuZcdkQ7ujovjjkZgcKAbpynBMZN/ve
	 iqJPSiKpgr6HGikTUrb5SgMsD1DPvrVFiiz+7i/Qy3hIGK2dvs7r/O+ENY/o+7gB0Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XduL9VB3;
	arc=none smtp.remote-ip=209.85.222.97
Received: from mail-ua1-f97.google.com (mail-ua1-f97.google.com [209.85.222.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E5B606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 08:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45E5B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XduL9VB3
Received: by mail-ua1-f97.google.com with SMTP id a1e0cc1a2514c-9906a5410f5so2867678241.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 00:41:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546463; x=1797151263;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vRAZr56K7VrFzcHfFTlAbsubxDesqIMihwfciU+uxZo=;
        b=C3WaQx8H5GGnzFU7/lytO+F7Lz05lXvRR789D9UjJKoR1cfCwiGD5TmXXnKPg7C19X
         xnr4oPxCdgwnK8oZplLUvMy5POM94nF2oxvdJ0Nw9NM84+2S3sEHyRvk9q/TL1Jo9FQ9
         YsXrHUOcrWRVADQEoZrxAZYPGnm+zvV1zukjPePnUAn7o0ouQmQmoXikAUY8MRdAgvU7
         /PbMR+oMrtjmIBd6W+iGxdJ9hyldjy/sq6qvDQefSivg7eHQiT9VGFVyW4gqy40LiEYj
         P32d7xk+Pn/2p1wuO9WAnzFuE/mNrrby6l9fgijPX3MKJj1Zah+S8IJ9+0o8WxW+AB0O
         WYRw==
X-Forwarded-Encrypted: i=1; AL+hErFjMrbCEQF9d4pwNMd/Gx9UmR7wtER45vePd9ux1Kxnq82zjv8NbPfoBBm0j52mqbWzpJH418o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJfvWFDcV78gomFbMCdu9mkr6xquWzFT+tQLerBADOIhqcZKqy
	/ENLmQLLxRblJlC5k3UDkhmcp9DS4NiVoUmEimyvAiyI0Mu0oGNP9W7lK9sYE2mIBQXCj3WpzJ0
	NdtL13k7b37D1p4w0huI4ymVnE/2zsCv13cbgOoPghDQmDLKOfW2LmxWasxgBnWewVeuBwOVMwu
	YEfogDI+heBLaqSG8iWmCEqBulTmPPFqRlBNPZl8M337v0xsfGlwvrXXv7Tx7Us9ItSAE8XvUbt
	1GIxMqVZw==
X-Gm-Gg: AZFdTZfET72LAZQvFUDTkEPyV5z11BzleYfAZM7JR2y8rTVUZ9r1df0h1c9WH9rqlol
	b+S0KrsSFSCeCj/WrZuEJ8vajAi7/UgfInkeu2yWYMX7gjrrw0Xh4zaTdHtf9DdcV1AfvlWsXPT
	+CtRwE5R0WtbnWRtgvko1CPtmvCzvvCu5CTnuXic7pTZN/UoAVIshXIku3EJLnKiTPSIEGIVsv+
	ZxVBA5rb727jC1DxubeTO+vRkKucxTpZrl1dzGxDcL4VnHRD1wkgPTOew8s/Mbu22REgDodHNwM
	494hFWA6jTihRBKOhPXQs9WX9azo+a2cCQ6YOrPV/lGcs92DTrDj2Gj4yqACt9H74HNJTirKmCU
	CNMkKGMmUcXxLkxxaxQY/OKzNtamDe9b0TDGMMRAU0ciTltVR6ZvluU32DuKb+di6j5nlUAhywI
	dR2VeG1619QKe7r2aBLOotdCuBCUjceA7CpQ==
X-Received: by 2002:a05:6102:1627:b0:7d2:d876:fb3c with SMTP id ada2fe7eead31-7dad6af1691mr7164638137.35.1796546463116;
        Sun, 06 Dec 2026 00:41:03 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id ada2fe7eead31-7db19165965sm1054137.26.2026.12.06.00.41.02
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 06 Dec 2026 00:41:03 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc01d48a1bso2643884137.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 00:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796546462; x=1797151262; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vRAZr56K7VrFzcHfFTlAbsubxDesqIMihwfciU+uxZo=;
        b=XduL9VB3+iNJASMFpFQMRpRiF+J7NSpYQVkYZNaJ3w8qGB5+3j404hpSA5jQ68v+Nw
         N0GHkZwRawySJeBM5pt/sk1xKg+3RtDR1fVdvqcxKkgVQJAdSgMzgBQCu3f8sZpJ9CNU
         ZL3PFM9/7P4TuzmpNvTyEmSYyOvL40q80qcyo=
X-Forwarded-Encrypted: i=1; AL+hErENM77Z+zzMXZRt0AFFb+fAB5cFjhftqdXPb4j9iqG4zG/heESUEXU0QoRjq96wvzOqLsByZAU=@vger.kernel.org
X-Received: by 2002:a05:6102:2921:b0:7b4:db17:bca4 with SMTP id ada2fe7eead31-7daec7c4580mr4014260137.9.1796546462442;
        Sun, 06 Dec 2026 00:41:02 -0800 (PST)
X-Received: by 2002:a05:6102:2921:b0:7b4:db17:bca4 with SMTP id
 ada2fe7eead31-7daec7c4580mr4014251137.9.1796546461972; Sun, 06 Dec 2026
 00:41:01 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201132011.2705569-9-vikas.gupta@broadcom.com> <179648198035.3146.10955388662827175312@kernel.org>
In-Reply-To: <179648198035.3146.10955388662827175312@kernel.org>
From: Vikas Gupta <vikas.gupta@broadcom.com>
Date: Sun, 6 Dec 2026 14:10:50 +0530
X-Gm-Features: Aa3M54o73sTJXVlygJagZgVZimgu0ryTwBsfx_OWq4WIAqSjnpERGFRzCLQI2gs
Message-ID: <CAHLZf_v1LbAnbtdFVK0rz4SYOoqqJWbXKhWA4QcFsL8i32rDzA@mail.gmail.com>
Subject: Re: [PATCH net-next v12 08/10] bnge: add NTUPLE filter support in ethtool
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org, 
	pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com, 
	vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com, 
	dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000bd983c0661f3113e"

--000000000000bd983c0661f3113e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 8:16=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] bnge_srxclsrldel() in
>   drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c ignores the return=E2=
=80=A6
> - [Low] The commit message says user filters "stay in software while the
>   interface is down" and that "bnge_cfg_usr_fltrs() programs them in=E2=
=80=A6
>
> --
>
> bnge: add NTUPLE filter support in ethtool
>
> This commit adds ethtool get_rxnfc/set_rxnfc support for ntuple and
> ETHER_FLOW rules. User rules are kept in software across down/up and
> programmed in firmware again on open. The unicast address filters now
> share the L2 filter pool with these rules, and NETIF_F_NTUPLE is enabled
> by default.
>
> > diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c b/driver=
s/net/ethernet/broadcom/bnge/bnge_ethtool.c
> > index 99a69f16a0a62..77edcd564b619 100644
> > --- a/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
> > +++ b/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
>
> [ ... ]
>
> > +static int bnge_srxclsrldel(struct bnge_net *bn, struct ethtool_rxnfc =
*cmd)
> > +{
> > +     struct ethtool_rx_flow_spec *fs =3D &cmd->fs;
> > +     struct bnge_filter_base *fltr_base;
> > +     struct bnge_ntuple_filter *fltr;
> > +     u32 id =3D fs->location;
> > +
> > +     rcu_read_lock();
> > +     fltr_base =3D bnge_get_one_fltr_rcu(bn, bn->l2_fltr_hash_tbl,
> > +                                       BNGE_L2_FLTR_HASH_SIZE, id, 0);
> > +     if (fltr_base) {
> > +             struct bnge_l2_filter *l2_fltr;
> > +
> > +             l2_fltr =3D container_of(fltr_base, struct bnge_l2_filter=
, base);
> > +             rcu_read_unlock();
> > +             /* The firmware filter is gone once the interface is clos=
ed. */
> > +             if (test_bit(BNGE_FLTR_VALID, &l2_fltr->base.state))
> > +                     bnge_hwrm_l2_filter_free(bn->bd, l2_fltr);
> > +             bnge_del_usr_l2_filter(bn, l2_fltr);
> > +             return 0;
> > +     }
>
> [ ... ]
>
> > +     rcu_read_unlock();
> > +     bnge_hwrm_cfa_ntuple_filter_free(bn->bd, fltr);
> > +     bnge_del_ntp_filter_rcu(bn, fltr);
> > +     return 0;
> > +}
>
> [Severity: Medium]
> What happens here if the firmware fails HWRM_CFA_L2_FILTER_FREE or
> HWRM_CFA_NTUPLE_FILTER_FREE?
>
> bnge_srxclsrldel() drops the return values of bnge_hwrm_l2_filter_free()
> and bnge_hwrm_cfa_ntuple_filter_free(). It then tears down the software
> filter anyway, through bnge_del_usr_l2_filter()->bnge_del_l2_filter_rcu()
> or through bnge_del_ntp_filter_rcu(). Those clear the sw_id bit, unlink
> the list node and kfree_rcu() the object. Then 0 is returned to user
> space.
>
> bnge_hwrm_l2_filter_free() returns the result of bnge_hwrm_req_send(), so
> a firmware busy error (-EAGAIN) or an HWRM timeout can reach this point.
> bnge_cfg_rx_mode() already treats -EAGAIN from the firmware as a
> transient condition.
>
> Once the object is freed, base.filter_id is freed with it, and nothing
> can release the firmware filter later. At close,
> bnge_hwrm_clear_usr_l2_fltrs() walks usr_fltr_list, and the node is no
> longer on it.
>
> For an ETHER_FLOW rule, could the leaked filter keep steering the MAC to
> the NTUPLE VNIC ring after ethtool -n stops listing it?
> bnge_del_usr_l2_filter() would also program a default VNIC unicast filter
> for the same MAC while the stale filter may still be active. A leaked
> ntuple filter would likewise keep steering or dropping the matching
> flows.
>
> bnxt_srxclsrldel() uses the same pattern. Would it be better to return
> the error and keep the software filter when the firmware free fails? The
> last patch of the series still has this pattern.
>
> bnge_hwrm_clear_usr_l2_fltrs() has a weaker version of the same thing.
> It clears BNGE_FLTR_VALID before a free whose result is ignored. That is
> the close path, though, where ignoring release errors is more usual.

We deliberately ignore the free HWRM return values here to keep consistency
with the other free paths in the driver, and plan to address this as
an enhancement
in a future series for other free HWRM calls for other resources as well.

>
> > diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_filter.c b/drivers=
/net/ethernet/broadcom/bnge/bnge_filter.c
> > index 3ebb3cae4829b..639c36d571f24 100644
> > --- a/drivers/net/ethernet/broadcom/bnge/bnge_filter.c
> > +++ b/drivers/net/ethernet/broadcom/bnge/bnge_filter.c
>
> [ ... ]
>
> > +static void bnge_cfg_one_usr_fltr(struct bnge_net *bn,
> > +                               struct bnge_filter_base *fltr)
> > +{
> > +     struct bnge_ntuple_filter *ntp_fltr;
> > +     struct bnge_l2_filter *l2_fltr;
> > +
> > +     if (list_empty(&fltr->list_node))
> > +             return;
> > +
> > +     if (fltr->type =3D=3D BNGE_FLTR_TYPE_NTUPLE) {
> > +             ntp_fltr =3D container_of(fltr, struct bnge_ntuple_filter=
, base);
> > +             l2_fltr =3D bn->vnic_info[BNGE_VNIC_DEFAULT].l2_filters[0=
];
> > +             ntp_fltr->l2_filter_id =3D l2_fltr->base.filter_id;
> > +             if (bnge_usr_fltr_ring_lost(bn, fltr) ||
> > +                 bnge_hwrm_cfa_ntuple_filter_alloc(bn->bd, ntp_fltr)) =
{
> > +                     netdev_err(bn->netdev,
> > +                                "restoring previously configured ntupl=
e filter id %d failed\n",
> > +                                BNGE_MAX_L2_FLTRS + fltr->sw_id);
> > +                     bnge_del_ntp_filter_rcu(bn, ntp_fltr);
> > +             }
> > +     } else if (fltr->type =3D=3D BNGE_FLTR_TYPE_L2) {
> > +             l2_fltr =3D container_of(fltr, struct bnge_l2_filter, bas=
e);
> > +             fltr->fw_vnic_id =3D bn->vnic_info[BNGE_VNIC_NTUPLE].fw_v=
nic_id;
> > +             if (bnge_usr_fltr_ring_lost(bn, fltr) ||
> > +                 bnge_hwrm_l2_filter_alloc(bn->bd, l2_fltr)) {
> > +                     netdev_err(bn->netdev,
> > +                                "restoring previously configured l2 fi=
lter id %d failed\n",
> > +                                fltr->sw_id);
> > +                     bnge_del_usr_l2_filter(bn, l2_fltr);
> > +             }
> > +     }
> > +}
>
> [Severity: Low]
> The commit message says:
>
>     User filters stay in software while the interface is down.
>     bnge_cfg_usr_fltrs() programs them in firmware again on open, and
>     bnge_clear_usr_fltrs() deletes them when NTUPLE is turned off.
>
> Should it also say that bnge_cfg_one_usr_fltr() permanently deletes a
> retained rule that it cannot restore on open?
>
> The rule is dropped in two cases. One is when bnge_usr_fltr_ring_lost()
> reports that the target RX ring no longer exists. The other is when the
> firmware refuses bnge_hwrm_cfa_ntuple_filter_alloc() or
> bnge_hwrm_l2_filter_alloc().
>
> The rule then leaves usr_fltr_list, the hash table and the sw_id bitmap,
> so it disappears from ethtool -n. Only a log message is left, and
> bnge_open_core() still returns 0 after bnge_cfg_usr_fltrs().
>
> The ring-lost case looks reachable. The ethtool core stops ethtool -L
> from shrinking below the rings that rules use. However,
> bnge_reserve_rings() in bnge_resc.c can still lower the ring count at
> reservation time:
>
>     dev_warn(bd->dev, "RX rings resv reduced to %d than earlier %d reques=
ted\n",
>              rx_rings, bd->rx_nr_rings);
>     ...
>     bd->rx_nr_rings =3D rx_rings;
>
> bnge_check_rss_ctxs_lost() already handles this case for RSS contexts.
>
> The commit message covers the other caveats in detail. Could it also
> note that rules can vanish after a down/up? This behavior is the same in
> the last patch of the series.
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261201132011.2705569-1-vikas.gupta%40broadcom.com

--000000000000bd983c0661f3113e
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
ZKzsTDzWEhPsCM5DcbMg/B7eD9n+rBWHxsk+yKJKdkLpkpTKdxxTd1Y5Ln+k5KCTjxlCUQQ7Q2Zz
qYU8bfRq5ZMwUVJD3NZCqEKbEIgSX2vXFS61zdPwnLyHyaC/erAWmgHLu4kzpk/V10NcnUjX9FYK
f/Ggi9MeMNG20gEIUbCg3RgYf89YLXUJDOuoz/Yajw/VuiVlwS81wF44DmJhAVcGzrI00uydpksG
oQY2qVlhYsvNTqU2V/uaBrKQnyM0PkU140cCAwEAAaOCAdwwggHYMA4GA1UdDwEB/wQEAwIFoDAM
BgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3NlY3Vy
ZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEFBQcw
AYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1UdIARe
MFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZo
dHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBo
dHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwIwYDVR0RBBww
GoEYdmlrYXMuZ3VwdGFAYnJvYWRjb20uY29tMBMGA1UdJQQMMAoGCCsGAQUFBwMEMB8GA1UdIwQY
MBaAFAApNp5ceroPry1QLdugI4UYsKCSMB0GA1UdDgQWBBQI6pBWVwIN47wGrC1m7lYfqN94QjAN
BgkqhkiG9w0BAQsFAAOCAgEAOdSnSEyuTvTtsnmEilB0JfgRKx1MM7kNdv0pfWcINJhssfHD8Fc5
wm+JzenYR9yJAkntX0Lr9yv+OG0Jqhvy7u9gKljfI4jXO4qxZ2jf1YvI+fDK29/NV3JAQuipT3Vs
IxBI73CQO11VwMePOTsUNM1s+9cWT5zLuqOEEu+95jRo5KEtH1/4nahrToLU1Y+flylsBaAUhB72
KoBBzdewa+psa32lY8X23AWDoczIlUBmPt0hmApBvHOUCYszSiBu4/VhVDuq2iMBtnYAj2j9Q7Ct
pZHPj6fQv247S9dTDDym05r8arHAsUw7B29KvPfxeaqexL4gwQQjIsfdZeh88XYLXA+mvEej6OlO
YO3546G7bczFxIjO6V9RrvYEeAb+n7udXYymuIm02XtxIkr/Uk0gRuFoOpG2Dw1OH8xsOUER1+16
qGb2QKMgaKL/IIM3gXAuCxNVBOT+Fj/wh5hw7MFvTTXPFA8IKusoHZYpxdrr9xjoJ/wt6j4/E6K4
IO/WuSc4nM6kshiwIu5c6r97213ZtJFOrjoITiBIYFP0WQsTsEbWvaBX/7daT5IVr9rvCOCk2JA8
bOWwP4OYXCKJY5nZOntb0ECSI7RM0kGelGY4MAD42+OBWHxKU1Qvt5WK4kIXdKpdFp9Drv17PyCU
dR4AvAJyWnkqZyi5QuRg/hMxggJXMIICUwIBATBiMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQKExBH
bG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBDQSAyMDIz
Agxt8eaxmNwH4eu5pUowDQYJYIZIAWUDBAIBBQCggccwLwYJKoZIhvcNAQkEMSIEIJbuHB2d1jCM
cqPWEWCkAzZ6+RnRwXoM9ZPruvE2uesKMBgGCSqGSIb3DQEJAzELBgkqhkiG9w0BBwEwHAYJKoZI
hvcNAQkFMQ8XDTI2MTIwNjA4NDEwMlowXAYJKoZIhvcNAQkPMU8wTTALBglghkgBZQMEASowCwYJ
YIZIAWUDBAEWMAsGCWCGSAFlAwQBAjAKBggqhkiG9w0DBzALBgkqhkiG9w0BAQcwCwYJYIZIAWUD
BAIBMA0GCSqGSIb3DQEBAQUABIIBACJsA/jzIUdo0Xf6aS7zH6VEX3QfIA4cNwnWcHgrW42GFYDh
qOioleLjPbXvIrrTV2wV5h7eLsMT5KmQuUliV57j9QrWZ1rF0JYKPUOKosQ5DmWCCBpENGX+Htrd
9w4Q1VxoPd5dy+TUiC6s2d5HQUV3tfxiv7ZBgrdJZoMiGIwFfBJ85iCllzoKZ4+5kN40c0gPKcbq
BSUtF1oBfXiY8DvZbZFdcGb1wgmMxc1T4N5AwKMhhabi1qaVxjlC94FDWSLHBVnXztV9RnVBOUnZ
hHIcVFpnI/xBWoQIvi4t+fbvLpcXfGgXAGoAdJolTSZaWqeMWK1GVme9SoV04/P1uq8=
--000000000000bd983c0661f3113e--
