Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796066297;
	b=KiKCqnkPQ8KT05jXAgt7WiNeHMfA8A9T5+yKRSLaeiM/Z0iftwbRMVUuK62HwcHRDFpY
	 NdP/36YGMe/RZNumhuG7oOcPb7qPkQpaoczrmz4kBgBgGWOg9sXPSBEbcmyda7VgtWcxg
	 o6uy01oc5568jG9muLZNsQrM6ZEo8GTSA2gAveKH5YqtcMl/r6tBuzk4gatWXoEJvi1tY
	 3h+yk+Q3o9QvNTfi8KQigW8MzixVuEYPIo4pp2FhkwFZlkoXTPA5Ka/4xcoBnF3BeYi2W
	 ttFEAkdlpQjVb0gguMSAHHVZ2jRpDzyHJH3VCo+4+iY6NxKJA7FdAoAL8fGumOXuX7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Fay5FQ9QhnJcR/mPPJnNeD1B31WXVezelAeUfsQ9BEM=;
	b=GcjQSylVgilbDr115q5fsrhpro7PyfrDLXD0fn5Bj9Dv7SMAgH+r/qGuWzxdE0F0ZTyN
	 V4sPQX3V6d88QveN3YZiG+Kl5X+Cs9PWfILObwj5ErEWIK2r4bE91ldK13AAHye1RXlJI
	 zUUAJ+FvtXIvrPXtRY/vqQ0QdQSkwnJ5LLBJPto0RKAwPeX6aYzOZhw2oku/lWON+xbC0
	 1AS/1toFKW+pZU8LhD0O+8sUe7V5sXUMYwVLrtVSVmz4ns+WbztK2Wo0mr+5kca4g6Cmf
	 FFx8YOagT+LKhNhblHIUWK3dgzhf4ree4lqLFz3nmR3/K1Ax2SBSD6v031TQFybwwhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=exKm19No;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A8C606A337
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A8C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=exKm19No
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so8610526b3a.3
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:18:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796066295; cv=none;
        d=google.com; s=arc-20260327;
        b=dGgJU0Y0LwtSr5tW7JFCd9fXE50K89KB+BW+UnufZ6w8LecTz2UQkqnjH1YYW/Rxnu
         jHYW3gB+TfKkgaJiSQ7tCthjJ6VppkoTSeV5ni2RYm/10c7lXj30j3x5bkzDFA1bWzqF
         r/fOaQALvmILSKnKBTaAZ/6CbpXbf+d9kESy2lCtY324RtHEDoukXU2tu0BdFiB7rDza
         i6xcLmRKNbeB0HFM9nlJH5JI+TciK03Yu0ubcl5GuMBQb2CsPLi5CvgVPZPnuoWCzX+m
         hg3LyFH3U5BBNmUiqhqSYagKXmMTFz7lSAfk42NML3ExcytwFAjJPWM0r+5Gmgz94/zG
         R+xA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Fay5FQ9QhnJcR/mPPJnNeD1B31WXVezelAeUfsQ9BEM=;
        fh=dlVy2H69TsIr6/kV18oBxbbbtjA5NSfZcJaY7jwY2Ro=;
        b=NYUCJDPnmGjPdwy3sn9X5vocmyhEgILKtM4LeB2sPxFr13hUNcfQ7iZrFFJ59ntrCr
         l0sThj7evyYcCjP9EaRSDgkBD+ZKhtAr5Q7HaXYT7Dl2OAc1ls3gU/ognzHsMpfFS3zr
         DOlsvOcflgjvlA4E4UJCQp1QTYP33qjs7c/rKyLAhVc5qb/9iudBXXpvejho1MwghrOV
         ZLzm3sJRydf7rIKoXXaALnVacUZMeSYBW7GDyaX4c1koz7JLhy5u7mX7wV29MUzfkbG8
         gVsjMW7kuyYF4X7j0uX1g6mt12dfIdHRvboUyd098s41DMY91mLNubl2oULc3dTGUErP
         ZD+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796066295; x=1796671095; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fay5FQ9QhnJcR/mPPJnNeD1B31WXVezelAeUfsQ9BEM=;
        b=exKm19NoMekRxzCc7dJg2UDneW2c6mY3VGxW8k4sYWXs2dICoOQJtIsOd8bXhKYAy1
         sXq+nCou0d10vV7mB78AceT++wRNqrCJHCVhOqLoQUVKBmSRttcIa9ameFWrsbbHGrQb
         is5E5QT4pcuKuJlH+HALX+I5O2r3o1yqAMcW8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066295; x=1796671095;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fay5FQ9QhnJcR/mPPJnNeD1B31WXVezelAeUfsQ9BEM=;
        b=kQb5smp6u4t/6sxO8ijuTrI36kILySzkusFYBVgdSwXzXE4TlqhoUUAkFcshvLPLMK
         /0M/bUrBUziwAegMf23YkVXp585fh5Ursm7BnvNhKpmTn4Gft7SgBXgPIWj7dJdWEPNw
         wpUOveSH8Nkq/nUp+oKjOfq6UrUNLFDhV9E2Buj4xrQjBF5TKVfhm2Y8J0AZpYnrFt1K
         /cRkXiI7bEG/YpwOL6vxFhxXrMmIXFnbkKgb1z0Vu69OhW8uG6iettCN/shBQoW3PVe8
         dfF0Re1fMt4XIuoFzo1Qn2oPsN/EvHgsMshMDGRIpSb2O/PBTPXOEKZKgPtEIlqMU//l
         Ohtw==
X-Gm-Message-State: APuU4Z989LsvyfPCA+Z62c5FmWphIgFuuovfdsk8cdaRTCT+O9r5Tfc6
	mJ7bIdtzLk356JmaJevC8mm/n1VdKuwMJSDWpGN8A1LpnTefY39s0OoOxDBhMlQGLLNo4VJ92vw
	gT7U6p8RJPqutI1Dcufv2vU3zuNxwTxDxQs+7UQyI
X-Gm-Gg: AZFdTZeFumQhOrGWX3bNurGggEVrR/9yP4dFFxch87ianv2CXGh2O5w2jaPzpsE193U
	3DxLNzBhjpISkwwuNWOuhAd0aOqxXtja3t656NvFakQYnotmH8WpiN5zMG4cYmxjW19blt4/1g2
	1TrYtSJGyvBfEzwzMHMGmFUzYZQAbV1c+LrywmKkjNs5K6Jjn0Lm2uVxrKXu32Ovp2i9gpfYyJD
	w+3Fbd0TGIzAAnyiHKJh6wmeysrRIrFre3yH1DzspMM2nJJ+ryNWVy+OzqrhR90ZoJti4F7rh6N
	1yxTtT5l9g1Fs2bo4g37YBy3e6QbWajqR/R4q2Ovgihkve7uhm4qFcAmP28eSFtiQcxmGRrdTpI
	KvK+eyrugIQvy5xfxqUur0shW4ElWlhTKpguIPl/RZUJ68YJg95A94xIVm+lSgMeNBIRe+FLogj
	3dXC7hHLVdOcJXW2VtOCHbeIbY98Txo2TVVbsk8pXsC3StjZ5Co10HwhT3bFzCNk2H7vw35f4cg
	TQtY5WFHUc=
X-Received: by 2002:a05:6a00:1994:b0:89f:454d:8e6a with SMTP id
 d2e1a72fcca58-8c87bdb4398mr35037263b3a.10.1796066295136; Mon, 30 Nov 2026
 11:18:15 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130123028.516696-1-jedrzej.jagielski@intel.com> <20261130123028.516696-4-jedrzej.jagielski@intel.com>
In-Reply-To: <20261130123028.516696-4-jedrzej.jagielski@intel.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Mon, 30 Nov 2026 14:18:04 -0500
X-Gm-Features: Aa3M54oJu6ZmczpF5UlOrXgOyXd4ba4nMNjgIc5ZbzizGngCluYODtw5EC5_n_0
Message-ID: <CAM0EoM=yfzeWGjRKwJ9DYd4zxn8j0660dMSwRs73G_EPJo_hmA@mail.gmail.com>
Subject: Re: [PATCH net v3 3/5] net/sched: cls_u32: don't remove old HW rule
 on failed knode replace
To: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com, kuba@kernel.org, 
	jiri@resnulli.us, edumazet@google.com, stable@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 7:53=E2=80=AFAM Jedrzej Jagielski
<jedrzej.jagielski@intel.com> wrote:
>
> On knode replace, u32_init_knode() copies the handle of the existing
> knode into the new one. If offloading the new knode fails,
> u32_replace_hw_knode() rolls back with u32_remove_hw_knode(), which
> issues TC_CLSU32_DELETE_KNODE for that shared handle and so removes
> the HW rule of the old knode, which is still installed in software.
> For a skip_sw filter, u32_classify() skips it, so the filter matches
> neither in SW nor in HW, while userspace is told the replace failed.
>
> Add @new_handle to u32_replace_hw_knode() and roll back only when the
> handle is not shared with an installed knode, i.e. when adding a new
> one. On replace, leave the old HW rule in place, in line with
> tc_setup_cb_add() treating a failed add as non-destructive.
>
> This is a trade-off for blocks with multiple offload callbacks.
> tc_setup_cb_add() stops at the first failing callback, so callbacks
> which accepted the replace before it keep the new rule, and its
> link_handle may refer to an hnode no longer referenced in software
> once the new knode is destroyed. The removed rollback deleted the rule
> on all callbacks instead, including those which rejected the replace
> and still held the old rule. Since commit 695176bfe5de ("net_sched:
> refactor TC action init API") skip_sw is ignored, so the same split
> HW state is left, but silently and with the new knode installed in
> software. Let userspace know via extack that hardware may be
> partially updated, without overriding a reason set by the driver.
>
> Rolling back per callback is not possible, as tc_setup_cb_add() does
> not report which callbacks succeeded and drivers identify u32 rules by
> handle only. Re-offloading the old knode is not done either, as
> drivers which reject an existing handle (e.g. ixgbe) or handle
> REPLACE_KNODE as an add (e.g. cxgb4) would not be restored by it.
>
> Drivers which destroy the old rule themselves when REPLACE_KNODE fails
> (e.g. stmmac, nfp abm) still lose it, which is not changed by this
> patch.
>
> This is a forward fix for currently dead code, which will be uncovered
> by the upcoming patch "net/sched: cls_u32: feed u32_replace_hw_knode()
> with correct set of flags".
>
> Fixes: 245dc5121a9b ("net: sched: cls_u32: call block callbacks for offlo=
ad")
> Cc: stable@vger.kernel.org
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/2026081312224=
2.1690024-1-jedrzej.jagielski%40intel.com
> Signed-off-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
> ---
>  net/sched/cls_u32.c | 13 +++++++++----
>  1 file changed, 9 insertions(+), 4 deletions(-)
>
> diff --git a/net/sched/cls_u32.c b/net/sched/cls_u32.c
> index ae1b6476f921..bf4dc4244b84 100644
> --- a/net/sched/cls_u32.c
> +++ b/net/sched/cls_u32.c
> @@ -548,7 +548,8 @@ static void u32_remove_hw_knode(struct tcf_proto *tp,=
 struct tc_u_knode *n,
>  }
>
>  static int u32_replace_hw_knode(struct tcf_proto *tp, struct tc_u_knode =
*n,
> -                               u32 flags, struct netlink_ext_ack *extack=
)
> +                               u32 flags, bool new_handle,
> +                               struct netlink_ext_ack *extack)
>  {
>         struct tc_u_hnode *ht =3D rtnl_dereference(n->ht_down);
>         struct tcf_block *block =3D tp->chain->block;
> @@ -576,7 +577,11 @@ static int u32_replace_hw_knode(struct tcf_proto *tp=
, struct tc_u_knode *n,
>         err =3D tc_setup_cb_add(block, tp, TC_SETUP_CLSU32, &cls_u32, ski=
p_sw,
>                               &n->flags, &n->in_hw_count, true);
>         if (err) {
> -               u32_remove_hw_knode(tp, n, NULL);
> +               if (new_handle)
> +                       u32_remove_hw_knode(tp, n, NULL);
> +               else
> +                       NL_SET_ERR_MSG_WEAK_MOD(extack,
> +                                               "Replace failed, hardware=
 may be partially updated");

Nitpick:
The extack msg is a bit misleading saying hardware may be partially
updated even when the block has no offload device and no callback ran.
This can only be true if the block has more than one callback and an
earlier one accepted before a later one rejected.
On a block with a non-offload device, tc_setup_cb_add() returns
-EOPNOTSUPP before invoking anything, and with a single rejecting
driver nothing changes either the common cases get a false warning.
The caller can't tell those apart; i dont have a good answer but maybe
add !block->nooffloaddevcnt and word it as "hardware rollback was
skipped"


cheers,
jamal

>                 return err;
>         }
>
> @@ -951,7 +956,7 @@ static int u32_change(struct net *net, struct sk_buff=
 *in_skb,
>
>                 u32_bind_filter(tp, new, base, tb);
>
> -               err =3D u32_replace_hw_knode(tp, new, flags, extack);
> +               err =3D u32_replace_hw_knode(tp, new, flags, false, extac=
k);
>                 if (err) {
>                         u32_unbind_filter(tp, new, tb);
>                         __u32_destroy_key(new);
> @@ -1189,7 +1194,7 @@ static int u32_change(struct net *net, struct sk_bu=
ff *in_skb,
>                 struct tc_u_knode __rcu **ins;
>                 struct tc_u_knode *pins;
>
> -               err =3D u32_replace_hw_knode(tp, n, flags, extack);
> +               err =3D u32_replace_hw_knode(tp, n, flags, true, extack);
>                 if (err)
>                         goto errunbind;
>


> --
> 2.31.1
>
