Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796900266;
	b=GcT1XLVwVP3dl7gqdgCv+e9KsSzum/pDKpo7jCyZiYqpHUDUn3GMVmMvLphSQvPEddvE
	 gKEAA12HBvZ01jzGdM6I2pHk6Hii97qU20svUo/rfJD3QA4PNj9OZytSB/RdXNyhqVKPf
	 4bsBH4K2krBInfl+t8ZFWkxoGpcxVCS+n3EuNavRfra+jOx6/s4Cb7xOVPwftE+cJvnxe
	 /V+DH8LjLv58MVa0GUkri2jrJHc9aUGPqOh/rovjlOfc8EPT5/Sg1i5mkcAcPXXMuLHVx
	 Lsp9NFPGPP0628Xrz4Gnv5sPlJahseOLKvTMck+lbujjDPB55FpFiK9pyXOdGaOJIpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/cOhIUXXEvVIzGyqsRC0516FqwKYIP79sT8SmZLf4sY=;
	b=y+Gk36E2GiFa7kaNFZaZWmBsgnPxsZ4dkyTYrjZEU1MlRBOc6eFBNq2DvWsEunu3efcB
	 vjJZmVLv70cqNVBflD1nqvIO/GkrmG9hwYFDyC3CrTGIHX+t+PWH3b+xbCcVHfgUefBda
	 ar8v66+q1tfVXYKsb41IlA+4Q7OOU5bG5/GldvEmZeYdNpETHme1BpKuxIqgMxcow3d6K
	 T8Qk+thdNv22OgW2LbT1tZEcxe3wWwXPDwi2YbgGu0PFzryJPUIRW4I0ts5NlgZldypo6
	 fdsB2DP8Mmgb7pmTjoE6tGFZDhg/a1reUWbm4VoIxL0laV8Phrhm7XeIsMemfsAnBAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EMdfBZ5F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB01606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CB01606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EMdfBZ5F
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-49d611f6938so107579f8f.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:57:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796900265; cv=none;
        d=google.com; s=arc-20260327;
        b=RbVcrK/u3x19C18CAxPDran4V3BX20dJ8jNKq/4VDDJDVM24oRKnGw8UmzEgGkPhVS
         x2O70ehFueNemsxoKpTjg7kgI4yEK0P7YvuUQQf4DxHXB6xGqk4fH/ykPuu4rzqij3Lz
         iXRZQGg/n0JQzDHuj1C7dyOZVgHXgJR4TtVkGEPpwAcjUe+7j2tFQIHupSpEZOmsYctV
         UwSF5HaGwn096tGckHqXeLbrnONn+DhFWBhL+G15KLB6Z0DuR518EEaR63RXshEAqbBX
         JIKo1V+oewYKtDmGl7qVsT87O6tOLP06znAK/PBXVouDACES4I5amyTWXTQJKMk7ywuT
         x5uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/cOhIUXXEvVIzGyqsRC0516FqwKYIP79sT8SmZLf4sY=;
        fh=nvJ9bohOQy4aCYIIVkxjO/wVzyJT7KyszVCBUXm0wpA=;
        b=dvn235pRrPRhVR7poZ63mP8FMoU7vx3CiXXcR+tU1gPkhY0G3THyHumpFGrNQ0+CVr
         9C3t2hK7rSpcg3/z8shPEGfnCRELsTqLdk9PWjLkBxK0Eb4W3DAobrBoxwvAzxbMSo5J
         6UagCS9uNSA1oxhkkfqhbUfknrkfccIua/jUiEcxL+b6OeNgZOYvxMIySs3nNQsyN9P8
         sm6iH/0G3xJntX5ET1jNTZvrZEhVxORhiAZYPojiYuDm8lUWEvMs8gOedkbOzR3coMzH
         +SGxRhdPdDPYnNbZfqpC5d1Meuy+ZLBaE+IFHYLo3IxzfZfljdGAGk83IGdtNyCAEj4J
         y2SQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796900265; x=1797505065; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/cOhIUXXEvVIzGyqsRC0516FqwKYIP79sT8SmZLf4sY=;
        b=EMdfBZ5FEFw98cXN//F8krDJgy3UkoQ2s58nU6urX9IFg+l/NlQ1GZ76suF5R85ynG
         3xMTgoQUmH2KC7HRH2V5RzZP3dGHsEUJpRxvwZbIhtZUaj19absM/uu/BlS0QoCuo2ro
         mOZdlZ0zEAeRSMoGXMnvzOzVFXnBBa3cCgdkwKx7XuzbVxvLIoVQc9BZxsxNwApkA+TI
         j6Uc92N3M8Uh3daN7k5++gTsNsPmc+5FrSACiV2uG9JMp0A09PZBkZdkcx7jSD2Ub/fF
         T0VUxsx4woo2zt/iNVWqrrMvHpMhcLQoLKY2Tz7Jcjobu982m7y4mfvq/SYfPW7o33hO
         endQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900265; x=1797505065;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/cOhIUXXEvVIzGyqsRC0516FqwKYIP79sT8SmZLf4sY=;
        b=Ri2k2w8rrQQSF26a9ZWvcCRgtcIb3rbZlQ9R7KPUoruIiO29Q54sk/Y/G/hMf2t93r
         zMO5ftB6p79kpDXTRRydyfbeyWFGJruqzIPaqRfrrZs7ihd9h7csnoEDHM1q/PKs9uVb
         /G7I4VYoRvKHxtFGty2o1YigBRff8/ygVK9NoBD3bYpnD2iOEzBvxmZmVUHtc1U5mQvK
         LX2S2OFATEMW5HzYRqevi22nLMjgwHAk6XyUjVSxmdQ/n+puMzVs0OAZDiqQBo7Xv31k
         cBJ+g1p+bIgupSvYv2Eo8v5t+0Q8IYv1Dp9GljT6qah222KmOzxnveiAatFsjDhHLiIR
         w3IQ==
X-Forwarded-Encrypted: i=1; AL+hErFt9/Vl5D2vV8RB1VXQnd+3jUzSwegCpZzMwLGwtuYai2lCBF4uxut95AmV0OK/3VeliArlhHI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhgLAzdPlr9bV++TRMN26JYjwX4Kt9Is2GffMRJMptdSsffpuC
	CM1frx3wuhySZB/YK1r17Rj+okIIIz/9x8AZOliyjCQxw0a7wY44SVZKs+VaIPokRaIMpr0m0HS
	L5LLKih3n+NOX/2nse8R7/7lbT6B4JIA=
X-Gm-Gg: AZFdTZd8pBwK3tGEETVwpVg25mWUz5lwtEw8VywH3ZvCf3SmTDy89ZnfuwQZW2Kz1Nf
	d6nMrT+6tyrxx8WU56+Ho2ugD3FntQEkI/GPsCwS4tJIUePvvKsscdXbu1SQz11gI+qIXG5/WMs
	ZS+shHC253JaCkioEqJg9/8MizQDikwFeEso71ujhARFg4H/ep9Oy3yt1s0s3F2psGnvc+qYa63
	vlf1koJ0en3xGJjRdiYyHYFMIoyv/DKul0QXFji688Q95dOHctdK1BeIWBz8cCoQEn8zHcVy30S
	/Gs+cAr/QOlWEH23gVQe0i1+UkH6ziqRosOXX2w46Un3m8cL2eTv+p+SBaGW1LixLitYxuWBWVh
	W42WxXKVYtxb7phULEa2OBdtRozCOwhYbOpFf
X-Received: by 2002:a05:6000:4807:b0:48d:f4e6:7b2 with SMTP id
 ffacd0b85a97d-4e0f72cc03cmr7414913f8f.3.1796900264389; Thu, 10 Dec 2026
 02:57:44 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130140215.66953-1-ziyuzhang201@gmail.com>
 <740d9273-5005-4562-9a84-7d56aeac7fe9@nvidia.com> <5ba974ea-ed45-4df2-837d-d54000305e5e@nvidia.com>
In-Reply-To: <5ba974ea-ed45-4df2-837d-d54000305e5e@nvidia.com>
From: ziyu zhang <ziyuzhang201@gmail.com>
Date: Thu, 10 Dec 2026 18:57:31 +0800
X-Gm-Features: Aa3M54pTDhazgiUZS70aF1rOt1c2VRcEXO34bdTUoxrwJZlDso6L-7omXqLnJSk
Message-ID: <CACPoYJy90-M5hJ4aA6LB6XsEy2kDR_Tgmrm2R24J_7KiXEtqkg@mail.gmail.com>
Subject: Re: [PATCH net v3] net/mlx5e: Wait for flow setup outside encap_tbl_lock
To: Tariq Toukan <tariqt@nvidia.com>
Cc: saeedm@nvidia.com, mbloch@nvidia.com, leon@kernel.org, 
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, roid@nvidia.com, 
	baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 02:39, Tariq Toukan <tariqt@nvidia.com> wrote:
>
>
>
> On 01/12/2026 19:14, Tariq Toukan wrote:
> >
> >
> > On 30/11/2026 16:02, Ziyu Zhang wrote:
> >> A post action can attach an FDB flow to an encap entry before flow
> >> setup finishes. A neighbour or FIB update can then take encap_tbl_lock
> >> and wait for init_done. For a TUN_RX flow the add path still needs the
> >> same mutex in mlx5e_attach_decap_route(), so even a successful add can
> >> block indefinitely. Parse error cleanup also needs the mutex to detach
> >> the flow.
> >>
> >> Wait on the eswitch until all flows attached to the affected entry or
> >> route are ready. Drop encap_tbl_lock while sleeping and rescan the lists
> >> under the mutex before applying the update. A waiter holds no reference
> >> to a partially initialized flow. Failed adds can therefore tear it down
> >> and wake the waiter after detach. Successful adds publish their state
> >> before waking waiters, as do flows retained for multipath retry.
> >>
> >> Process the encap entry even if no flow reference could be taken. A new
> >> flow can reuse that entry before the deleting flow detaches, so the FIB
> >> event must invalidate or rebuild its cached header.
> >
> > unrelated change?

The empty-list change came from Sashiko's v2 review [1]. I kept it
because a new flow can reuse the entry while the last flow is being
deleted. I'll split that out and handle the post-action teardown
separately too.

> >
> >> Remove post-action
> >> rules, including an extra split rule, before signalling del_hw_done so
> >> the update can release the reformat object safely.
> >>
> >
> > unrelated change?

Yes. As Jianbo pointed out, handling the extra split rule in neighbour
and FIB updates needs a separate fix. I'll take that change out of the
deadlock patch.

> >
> >> This possible bug was found by our experimental static analysis tool,
> >> which analyzes lock usage and completion-based synchronization to detect
> >> potential deadlock patterns.
> >>
> >> Fixes: 8300f225268b ("net/mlx5e: Create new flow attr for multi table
> >> actions")
> >> Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
> >> ---
> >> Changes in v3:
> >> - Drop encap_tbl_lock while waiting for flow setup in both the neighbour
> >>    and FIB update paths. Rescan after wakeup so failed adds can detach.
> >> - Update the encap entry even with an empty flow list and retire
> >>    post-action rules before signalling del_hw_done.
> >>
> >> v2: https://lore.kernel.org/r/20261126084216.26436-1-
> >> ziyuzhang201@gmail.com
> >>
> >>   .../ethernet/mellanox/mlx5/core/en/rep/tc.c   |  3 ++
> >>   .../ethernet/mellanox/mlx5/core/en/tc_priv.h  |  2 +-
> >>   .../mellanox/mlx5/core/en/tc_tun_encap.c      | 43 +++++++++++++++++--
> >>   .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 27 ++++++++++--
> >>   .../net/ethernet/mellanox/mlx5/core/en_tc.h   |  1 +
> >>   .../net/ethernet/mellanox/mlx5/core/eswitch.c |  1 +
> >>   .../net/ethernet/mellanox/mlx5/core/eswitch.h |  1 +
> >>   7 files changed, 70 insertions(+), 8 deletions(-)
> >>
> >> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c b/
> >> drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c
> >> index e1ebc9b2d061..1522458213bf 100644
> >> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c
> >> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c
> >> @@ -103,6 +103,9 @@ void mlx5e_rep_update_flows(struct mlx5e_priv *priv,
> >>       if (encap_connected == neigh_connected && ether_addr_equal(e-
> >> >h_dest, ha))
> >>           goto unlock;
> >> +    wait_event_cmd(esw->offloads.encap_flow_wait,
> >> mlx5e_encap_flows_ready(e),
> >> +               mutex_unlock(&esw->offloads.encap_tbl_lock),
> >> +               mutex_lock(&esw->offloads.encap_tbl_lock));
> >
> > How do you bound this wait?
> >
> > Today the update keeps encap_tbl_lock while it waits, so no new flow
> > can attach, and it only waits for the flows that are already in setup.
> >
> > Thanks,
> > Tariq

You're right. I dropped the lock so flows already in setup could
finish, but the rescan can pick up flows that attached in the
meantime. I'll rework this so those later arrivals can't keep the
worker waiting with RTNL held.

Thanks,
Ziyu

[1] https://lore.kernel.org/r/179577195076.3135.5834107513573731411@kernel.org

>
> pw-bot: cr
