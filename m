Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796396916;
	b=frHCbKphYPuWn37/dWgwWT3wJJUmVcflJF0z3NGb94rmHcMbI7iidxdgt8J6DGZbYGS4
	 DnDGPLQPIt32FUVVG99extGWrVM3mDjE7b2FcmMRgxon/BbXLQJlP5o7HkmUHT9bnysBP
	 nuYNLU3aVVjMut1AqqY79nDHoLyz+Z8wR7yjtr+izSr+z/xYBfE5OWvk3talmqx9n4/Tk
	 nDFIOPweshT94nub26orhiekIGcp9ILlRrE7yUrfh+czZL2heEZYzJC20EoasjlK6UXrr
	 OLMTAi2HR0E8zKjt5oShUPWGBUiIEkkAp/wSdJZEJymh6mEVDTRAnxlR6u3LMiNkfIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6VoeD87wbk0tZr5v7SpR4IZL220BEN5U3nPQ+PeZaog=;
	b=0DRKkHrAoRhZ/jWH0R51j3FAJO4DQEEzJwHUakXUHkskQwBpvLzG+Arm702CZTweRx/D
	 kL1xFAvxCP6UOzkRw3fJoq0x2jqepcbRp2WxWi2RmVuVI6jHF24PMASrCKpclfGLByimi
	 k6Qq5bVw1dwFW/wHJ2huWq+8zOT6tx8AES0wHYCY2zugvNH3+YoI2EOX94zci3t6LiolJ
	 aeDjJfGOOKXYkzKUsP05tpX/i6+p6Mpw6y9Xq4gP4jeZNfQn4DDwC6ymU4pXj2AyyVUwb
	 SmA6G5npzfQejtGJrrGMHgThrfQwgZuIhn2HPfg9UOYjF1MaSA5fH7oGRpQLTQeIhiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jlOBbowj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C94606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 15:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3C94606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jlOBbowj
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so1057549a12.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 07:08:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796396914; cv=none;
        d=google.com; s=arc-20260327;
        b=WmeH79R4AbgSOzJbGXn7Fb0h/vSh6g5BVunSCnmFl8U91r+70ZNpdnY8gB1Hgjd2PQ
         j6CUZlKLQXyA2aTgADuAZZTp//9s/sZkm9KBNURLfS8dBZfgoOBMBKD/rBIDyRq10hi4
         ofvxxTiLVT4Ydj5/JuF8aU3yO6u0NS127k6NFiqBmJLXG+BdbBNdrXq/JRNsKHL5VAsY
         oqx1ZPhAoHOXNGCWE+4bx2kHAHd9c0X3zVesaSI2XlvMvhQAPXnKi+sscjjnmEPVYTnO
         Vemv5kSXzPuVAiMF5obgafMjR9IdGygYakmfit9GzupdSzRPQXOJ8PYO3cyDVphaObpD
         DMnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6VoeD87wbk0tZr5v7SpR4IZL220BEN5U3nPQ+PeZaog=;
        fh=YEYHlTqzSC1SaGlad6+QKXDeRZtYM8wnsMH97jegmG4=;
        b=ozqnC4IKiODOPdD3vGaMAgSFwntWl16dtGLL4IBT8S7ToSEj6BVkmMxBk1MmpoeKaR
         T+pG6D1gc9Y1LKW8MuPHZVJhMS/zDrF4FdfoRP60FiPOyT30kgLsEcuebS/uq601Gal7
         MTli+938DCjrJiiYcSGqiWg302ol6a67IZpO7iSRLTUElK/O+Ywc9XJ/uBnfw/YHK5HZ
         8IMti8BRgZlhggtMypxuGUXLGDeNNbjTpb+FggT5Zle6vBQnbk76Y7bH/T7UgSIApkQd
         9DUz6sFXS3hCS5RLRKUJQphlu8In64YxOWZEMlvF8mHELZMdH58K3V+R2yQmNVuT9Mv0
         GKTg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796396914; x=1797001714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6VoeD87wbk0tZr5v7SpR4IZL220BEN5U3nPQ+PeZaog=;
        b=jlOBbowjrL92f9KcZ963PMLJzXu4mYq7jqGc66YwaHEdZ6ReXNzSo41naJlN+Hkm2M
         0ioWYfvTKvEhCQmeZ2KZAt9jsUbZFe3JffPXDy8dXV73VlfbOS0PfI8E+3/PV0cblUX4
         itGpqicORpOHS5xV7mR4GfzgfoUEhQAeJVXz/0O+SXTHierj1adGb1nmOlN1vBdeB+6z
         tHepHhCV28Lyd2RYTKNYb30TJiGMkxcrCAdUGg22AwDLW31b+I4sS+mpjCiS+QNE4jRi
         r07V0dZACGlfNs3hHCKgaFETjHuEfNb6Kxb+9b5dEMjm6FIF/6OSk9LhqiaXrHdPizC8
         ZrJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796396914; x=1797001714;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6VoeD87wbk0tZr5v7SpR4IZL220BEN5U3nPQ+PeZaog=;
        b=eJ8b/MCgdttrVCoVfdId9CrhuzwVXUY9+eRGk2/nlkc2SVtfbR4svAd+9fb444WAsy
         wUvkkAkp7W+msJESsQbUMEyzmTUBOOD4jn4g1WXuGgrm+rMyxVcpQgb5UgClMbfGDWbI
         tOhzCyXk5LT4t+7EFZ8fGSd8FALVZYwWAoXTUGb6HBuw4/bZ+LbXQduP7f9T6haXRwgs
         pC2lBlFvu16Ked0EpcWd1NdIXKIBW+SJAitV5sLATRcGGsc82j6Neinl9aVqR7dtjPMN
         hfMcfxWLpiMdoUw3r9CzcbK2LbfZfaS5BT7Mav/6xVgOsLYm4BR3ULA3+tK+m2qP/+QS
         j5yw==
X-Forwarded-Encrypted: i=1; AL+hErHWs0wzcZGbQE6jRCB2x6ImlA8dpSfJKi7NEgZyhFSfAf8QIdgz+R6kX9HBXuzRQkaMuzaUIgE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TBZn4O6PU+4uKRf8/CPbo5GSUDtFo3w+rx+rlbGPHHpsrb4MF
	N8IVVGtv0qRxyYtItjaMtnfO4P4U2hiJ0uP95FlDm2D2f1jcNSOcT6paNQCj6aT6Wd1wCYFETY4
	pX73E6G26m6mw0r8h+oE7Wol+fIpyNSk=
X-Gm-Gg: AZFdTZe36CF/x+ynhdqkS1+Ndyfqg5T57tW6NENjQ/1z5kDDf+1MB/+b0pFA4EQXKEg
	/e0fK4cyIuGDdZdWGv0rusSxrf9qz0ZP7dqkK+BPu0xI+aTYT/eSqiDjfQ+MBD/u7Vcai4BtmFv
	WRkwJZ63nBC5Nd/f7we9UAeEmOF44qlmb0eBZAlazpulm7byQV8c3utMaCfnX6nrVV4ec+90YuS
	nnWEvRwEZPt/KPNRzlkKj7eIfCpkUaPmYAKOi3KGfe96lmS8nVLSCk8bvTc2tYGouNFPmtlmXTP
	Ivd4hKlVEaphXBceJqTTnyWI/q6o9LNYpJ5ZH3ev7+mCl5081fIu5IIW/b9zHXY4k2BkEMz0I/q
	TVS12Aup8waNP9HHNUUPHSpNJ42HELO1bFxSfxvM=
X-Received: by 2002:a05:6402:159b:b0:6ba:bdfe:e46e with SMTP id
 4fb4d7f45d1cf-6bcc1f30bf2mr1403965a12.44.1796396914181; Fri, 04 Dec 2026
 07:08:34 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203063745.75353-3-juanagusnicco@gmail.com> <179636888625.3146.13455568232369265321@kernel.org>
In-Reply-To: <179636888625.3146.13455568232369265321@kernel.org>
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Date: Fri, 4 Dec 2026 10:08:21 -0500
X-Gm-Features: Aa3M54pObbDOQ25ApP2Y--V7EfZNRPt8pAFZnDeWgYSICxcAuFz81_1i-Gx2kcc
Message-ID: <CACQ4AcjKv+s1C=CdY2rjcWQcL7d3NOE7-v=9atM-A0V24r=2+Q@mail.gmail.com>
Subject: Re: [PATCH net 2/2] macsec: drop the conntrack entry of delivered
 clones to fix a double free
To: netdev-bot+sashiko@kernel.org
Cc: sd@queasysnail.net, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org, kyuwon.cho@skku.edu, cratiu@nvidia.com, 
	haseebulhaq55@gmail.com, paulb@mellanox.com, marcelo.leitner@gmail.com, 
	yossiku@mellanox.com, jiri@resnulli.us
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] macsec: Fixes trailer cites act_ct instead of macsec clone-path
>  commits
>
> Pre-existing issues:
> - [Critical] This problem wasn't introduced by this patch, but the double
> free it fixes in macsec can still be triggered through macvlan's=E2=80=A6

These are the same two issues the bot flagged on patch 1/2 but with a
different title and severity rating.

Agustin

On Fri, Dec 4, 2026 at 2:21=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] macsec: Fixes trailer cites act_ct instead of macsec clone-path
>   commits
>
> Pre-existing issues:
> - [Critical] This problem wasn't introduced by this patch, but the double
>   free it fixes in macsec can still be triggered through macvlan's=E2=80=
=A6
>
> --
>
> macsec: drop the conntrack entry of delivered clones to fix a double free
>
> This patch adds nf_reset_ct() to the skb clones that macsec delivers to
> its upper devices, in handle_not_macsec() and in the unknown-SCI path of
> macsec_handle_frame(). Without it, the clone and the original share one
> unconfirmed conntrack entry. Concurrent nf_ct_ext_add() calls on that
> entry can then double free ct->ext through krealloc().
>
> > diff --git a/drivers/net/macsec.c b/drivers/net/macsec.c
> > index 240ba0ae07d1e..a50266490f4a2 100644
> > --- a/drivers/net/macsec.c
> > +++ b/drivers/net/macsec.c
> > @@ -1090,6 +1090,7 @@ static enum rx_handler_result handle_not_macsec(s=
truct sk_buff *skb)
> >                               if (!nskb)
> >                                       break;
> >
> > +                             nf_reset_ct(nskb);
> >                               nskb->dev =3D ndev;
> >                               eth_skb_pkt_type(nskb, ndev);
> >
>
> [Severity: Low]
> The Fixes: tag points at b57dc7c13ea9 ("net/sched: Introduce action
> ct"), but that commit only added net/sched/act_ct.c and did not touch
> drivers/net/macsec.c. Is it the right commit to blame here?
>
> This hunk patches the offloaded multicast clone in handle_not_macsec(),
> which did not exist at b57dc7c13ea9. It was added later by
> f428011b90ec ("net: macsec: support multicast/broadcast when
> offloading"). A stable tree that has act_ct but not f428011b90ec has
> no such skb_clone() for this hunk to apply to. The stable tooling may
> still try to pick the patch up there based on the tag.
>
> The other two clones, the untagged delivery in handle_not_macsec() and
> the unknown-SCI delivery in macsec_handle_frame(), go back to the
> original driver, c09440f7dcb3 ("macsec: introduce IEEE 802.1AE
> driver").
>
> act_ct is also not the only way an unconfirmed nf_conn can reach these
> clones. Consider macsec stacked on a bridge with bridge netfilter
> enabled. br_nf_local_in() and nf_ct_bridge_in() leave the entry
> unconfirmed on purpose for PACKET_HOST frames. Such a frame can arrive
> at macsec_handle_frame() with an unconfirmed ct attached, and then be
> cloned the same way. That points at the macsec clone paths themselves
> as the origin of the bug, rather than act_ct.
>
> Would it be more accurate to cite these instead?
>
> Fixes: c09440f7dcb3 ("macsec: introduce IEEE 802.1AE driver")
> Fixes: f428011b90ec ("net: macsec: support multicast/broadcast when offlo=
ading")
>
> [Severity: Critical]
> This isn't a bug introduced by this patch, but can the same double free
> still be reached through the macvlan multicast and broadcast receive path=
?
>
> This series fixes the macsec clones here. It also fixes the macvlan
> source-mode clones in "macvlan: drop the conntrack entry of source-mode
> clones to fix a double free". Neither commit changes the external branch
> of macvlan_handle_frame():
>
> drivers/net/macvlan.c:macvlan_handle_frame() {
>     ...
>                 hash =3D mc_hash(NULL, eth->h_dest);
>                 if (test_bit(hash, port->bc_filter))
>                         macvlan_broadcast_enqueue(port, src, skb);
>                 else if (test_bit(hash, port->mc_filter))
>                         macvlan_multicast_rx(port, src, skb);
>
>                 return RX_HANDLER_PASS;
>     ...
> }
>
> The original goes on up the lower device and keeps the unconfirmed ct
> that tc act_ct attached at ingress.
>
> macvlan_broadcast_enqueue() calls skb_clone(), so the clone shares the
> same _nfct. The clone is queued to bc_work on the unbound system_dfl_wq,
> so it can run on another CPU even without RPS. Broadcast is always set in
> port->bc_filter, so no extra macvlan configuration is needed.
>
> After that, macvlan_broadcast() clones once per vlan:
>
> drivers/net/macvlan.c:macvlan_broadcast() {
>     ...
>                 nskb =3D skb_clone(skb, GFP_ATOMIC);
>                 if (likely(nskb))
>                         err =3D macvlan_broadcast_one(nskb, vlan, eth,
>                                         mode =3D=3D MACVLAN_MODE_BRIDGE) =
?:
>                               netif_rx(nskb);
>     ...
> }
>
> For externally received frames, mode is a combined mask such as
> PRIVATE|VEPA|PASSTHRU|BRIDGE or VEPA|BRIDGE. That never equals
> MACVLAN_MODE_BRIDGE, so local is false. This skips __dev_forward_skb(),
> which is the only place that would clear the ct:
>
> drivers/net/macvlan.c:macvlan_broadcast_one() {
>     ...
>         if (local)
>                 return __dev_forward_skb(dev, skb);
>
>         skb->dev =3D dev;
>     ...
> }
>
> As a result, each clone reaches netif_rx() on the macvlan device while
> still holding the shared, unconfirmed ct.
>
> Suppose an nftables "ct expectation" rule matches on both the lower
> device and the macvlan device. The original and the clones would then
> run this chain at the same time:
>
> nft_ct_expect_obj_eval()
>   nf_ct_helper_ext_add()
>     nf_ct_ext_add()
>       new =3D krealloc(ct->ext, alloc, gfp);
>
> Would that free the old ct->ext twice, as in the KASAN report in the
> commit message? With several macvlan devices, the clones could also race
> with each other.
>
> The only nf_reset_ct() in drivers/net/macvlan.c is in
> macvlan_forward_source_one().
>
> Should this path also get an nf_reset_ct(nskb) before netif_rx() in
> macvlan_broadcast(), or in the non-local branch of
> macvlan_broadcast_one()?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261203063745.75353-1-juanagusnicco%40gmail.com
