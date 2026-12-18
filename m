Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621647;
	b=FTviJk1OXAJapRJck0oPRpds5QDeVJAvkE0CqRBDAJdde2SnafnVfHy2rtQ1Ozl6cUf1
	 HzJ7X+5ZVNd+A0jmEk6i2Rwjcp8SG5ezgE3NPKKySyqAkr80C5AkY7YS1woK1OCvoPbBl
	 wtd8MYOSv0ldzFPYteXXJPDiuJCsGmmzf1aURpX0NZwwtdJjToepnrJOKaN3yG0fkJKgm
	 Kf3K6kcw7tCjvPHNiUjIG3CuQB98RP3+mx3oSJBRkVycnQeDg2axygMBNF41olB5ZTi7S
	 HJ1nMdsF2d83TwjaZLFUXICvrjIs0HJL61q9oAbxc35SusRjHp+LBNu77bfH/wnpyIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=yFKZ6NcCHM6gBdqcQnydMeXERsKT22e6XwSAvecYRRk=;
	b=wT4Z+TBAD6P9Xlwqa9CgHeXennlNl7UC7ox7bwjAOfjjOmbD3f9dSuK6Ypw/t3QGxZ6l
	 YGRehzyc9g2wxv6JnMNJOryZL23xESQBEeji5IogwryBbbU6nOkf2sD43raQDVccJDjwJ
	 gxwweGgwx6dC3uDPLNEAJcHw+a/VYsW67VVLfj/sF4JnB4WMvuPx+ZG7+P1T8pbA0bSLn
	 IZIFOiCiT28zXFsFZjcqUfVoM8kas1IsYkeqQks/jQFKLYR9KzHc1bA9hXByVIYNnMo1F
	 6FTCp5VM1EiIawPIczr9O4Dt956xiUtOnC8nwkWOAwU7s0M88YQ1ZCvIQmjMCqPnMXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=UZ6pmLay;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24568606AA87
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 19:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24568606AA87
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=UZ6pmLay
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso3296508eec.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797621646; x=1798226446; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yFKZ6NcCHM6gBdqcQnydMeXERsKT22e6XwSAvecYRRk=;
        b=UZ6pmLaypO8Rc9s4ZVNii951aXhU72QU7L99BQB3wWuDJIkMLbrdzKe0SyZkpdfVZG
         Gq4IskDPsDGmvP0/MsNSzZnwYFg3egq1WXEg7pyY9wFyUn+Hm5NXRH2ZzCMgXYqMqRBl
         Q06h7AheNHvxf03ARl0LYS57rSg2KbhHlFBlss7wUyfrVGJmnnQubTefaCtZ2bnf45wU
         gGEqJjTxyIEmeeg83AAzBhd6xPb37Ur+51LJmgzTjw0Hu8H8NE+ERa3GXdbps+6RISmK
         LFzMrPGt3zwGpHKHs01rf8uuwknhiG5IZQrLkQXNnQpRwEuXjGaUMrpdwRHoR2f/El98
         cNFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621646; x=1798226446;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yFKZ6NcCHM6gBdqcQnydMeXERsKT22e6XwSAvecYRRk=;
        b=NM1DCAcBtQMJmav0W2UXk/UWgL+PNUTaVaNY6QAbMLkJrz3Or/diWg+U4Tpu+nfLnY
         JnSuKPwFYEvGxKTm7rQi+sPrKhi/aOWkyQtBmHb/82vv6EBaIO3zBwZyvq2+oDoa8NV0
         1k9/Gs5w7vxtQ1ciplrJuJA3tq9mXtSVOdCEiEb1HVr/L0GdYm/gmPD3/81pA25qAtvY
         dN7noXHqiv8fByPdfkA4d4mKLcaa4hXTLVb4u3oo2OkrtvtvrO1++AVEm/p2E+YiBX5q
         0PF3qj+TAgqeniYoK7+q1XVLwm/6MSR02H3LwsYSqhC3+PE20WUD3/Nh698GQoQnEj+/
         thGw==
X-Forwarded-Encrypted: i=1; AL+hErGvE0omx8nGEv5/OL7Nk6vYmMUZE2AJAY1cqF8ay3jcqirDiIpNSyXp8H2d01tDAZVddFnIh8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4iZKNw046ZA2qOQ905Qo1CZavNJok3737hmNE2U5aSFV/ft+n
	uw8SISxqjYy+dx46LqL6VrL6hlv4rPy1CH7X/3vx6NXtMHplxypbDtiMCGpmuNPZ+8U=
X-Gm-Gg: AZFdTZeG5HAX0VOkEyk4VsPkRkRZRJr+9ZseQncxTI8uQrFMb1j15Z/iWqPPrgszg3V
	bY7Y0fDJOYk8lL5QubIS6sPHRMXT0WQnazOrW9lHzlEdwFp1G72kYav8CMi8XsQkkxM5XyBOmsR
	qUX7EdsgzjPCBWBqQDR9goTCVnO2wWm+RJdgKI9cMUyFXlk9uJxhVq1nborD+/3b3keZbnkvROk
	RBdlkU3DvIw/k/M1ljBSKfbpeNY6QtHvG8OezIpdTow8GuzZ/PEf0iNAo2TfpugvSbv3vE/t+eN
	K2KndMvDIS36e1zbKiElfMiOtE0iiWEHz9+AB8I1OPka3Fg3jHnzDTrOSnlgFisHxlsr5UKSBTl
	7Gzuhn951M37Ox/46k0kGZk+WVykGSin5QBv8z+5DrmV+NQaHj6so6VZaLYfcYBrShTuf8fJ7Vz
	S20+pBW0cUElQlWj10rY34h3JCWg+qdLY85tFdwBl/gjOqPrzMUdw4AZIa6qOLHNnHscxeJR6pa
	Heas9fE3I8s4jw3+h92JMuSkDoNi3SarH5efry1tF1Tq+R23LVOUp9xaF95TiKGb+Hsfsmwi1HP
	/N1fWZNrYcjCp3MZeVs087J+lQY5ZJNCKLdlDWWnUglHfIdAojHJuLX4QYWPw8G4t0ZuzZQ=
X-Received: by 2002:a05:7300:80d0:b0:387:717a:9086 with SMTP id 5a478bee46e88-38a725f0702mr8196520eec.21.1797621645669;
        Fri, 18 Dec 2026 11:20:45 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm35566019eec.13.2026.12.18.11.20.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:20:45 -0800 (PST)
Date: Fri, 18 Dec 2026 11:20:44 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: netdev-bot+sashiko@kernel.org
Cc: saeedm@nvidia.com, tariqt@nvidia.com, leon@kernel.org,
	mbloch@nvidia.com, netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com
Subject: Re: [PATCH] net/mlx5e: Hash aRFS-steered packets like RSS
Message-ID: <20261218192044.GB3591-mkhalfella@purestorage.com>
References: <20261215195256.4123856-1-mkhalfella@purestorage.com>
 <179745248317.3136.496094221873462193@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179745248317.3136.496094221873462193@kernel.org>

On Wed 2026-12-16 20:21:23 +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 3
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] When CONFIG_MLX5_EN_ARFS is enabled, mlx5e_init_nic_rx() sets
>   MLX5E_RX_RES_FEATURE_ARFS from the Kconfig option alone.
> - [Low] mlx5e_get_pf_num_tirs() now adds MLX5E_RX_RES_NUM_ARFS_TT (4)
>   TIRs per channel to the PF reservation whenever CONFIG_MLX5_EN_ARFS is…
> - [Low] mlx5e_rx_res_rss_set_rxfh() and
>   mlx5e_rx_res_rss_set_hash_fields() call…
> - [Low] The commit message describes a long-standing, user-visible
>   defect: aRFS rules for steered mlx5e flows are repeatedly expired and…
> 
> --
> 
> net/mlx5e: Hash aRFS-steered packets like RSS
> 
> This commit adds aRFS TIRs, one per channel and per aRFS traffic type.
> Each one points to the channel's direct RQT but hashes like the default
> RSS context. aRFS rules now point at these TIRs, so steered packets keep
> the same skb->hash they had on the RSS path. The new TIRs follow changes
> to the RSS key, hash function, symmetric setting and hash fields, and to
> LRO, and they are counted in mlx5e_get_pf_num_tirs().
> 
> > diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c b/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c
> > index 8520394705448..efba2d1bf53ec 100644
> > --- a/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c
> > +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c
> 
> [ ... ]
> 
> > @@ -261,8 +328,15 @@ int mlx5e_rx_res_rss_set_rxfh(struct mlx5e_rx_res *res, u32 rss_idx,
> >  	if (!rss)
> >  		return -ENOENT;
> >  
> > -	return mlx5e_rss_set_rxfh(rss, indir, key, hfunc, symmetric,
> > -				  res->rss_rqns, vhca_ids, res->rss_nch);
> > +	err = mlx5e_rss_set_rxfh(rss, indir, key, hfunc, symmetric,
> > +				 res->rss_rqns, vhca_ids, res->rss_nch);
> > +	if (err || rss_idx != 0 || !(key || hfunc || symmetric))
> > +		return err;
> > +
> > +	/* aRFS TIRs hash like rss[0]; keep them in sync. */
> > +	for (tt = 0; tt < MLX5E_RX_RES_NUM_ARFS_TT; tt++)
> > +		mlx5e_rx_res_arfs_tirs_update_hash(res, tt);
> > +	return 0;
> >  }
> 
> [ ... ]
> 
> > @@ -292,7 +367,13 @@ int mlx5e_rx_res_rss_set_hash_fields(struct mlx5e_rx_res *res, u32 rss_idx,
> >  	if (!rss)
> >  		return -ENOENT;
> >  
> > -	return mlx5e_rss_set_hash_fields(rss, tt, rx_hash_fields);
> > +	err = mlx5e_rss_set_hash_fields(rss, tt, rx_hash_fields);
> > +	if (err || rss_idx != 0)
> > +		return err;
> > +
> > +	/* aRFS TIRs hash like rss[0]; keep them in sync. */
> > +	mlx5e_rx_res_arfs_tirs_update_hash(res, tt);
> > +	return 0;
> >  }
> 
> [Severity: Low]
> Should the return value of mlx5e_rx_res_arfs_tirs_update_hash() be passed
> back to the caller here and in mlx5e_rx_res_rss_set_rxfh() above?
> 
> Both callers ignore it and return 0. As a result, ethtool -X and ethtool
> -N rx-flow-hash report success even when the aRFS TIRs were not updated.
> 
> mlx5e_rx_res_arfs_tirs_update_hash() can fail in two ways. The first is
> a builder allocation failure:
> 
>     builder = mlx5e_tir_builder_alloc(true);
>     if (!builder)
>         return -ENOMEM;
> 
> This returns without a warning, and no aRFS TIR is updated.
> 
> The second is an mlx5e_tir_modify() failure on one channel. The loop
> keeps going, so some channels end up with the new key, hfunc, symmetric
> setting or fields, and others keep the old ones.
> 
> In mlx5e_rx_res_rss_set_hash_fields(), mlx5e_rss_set_hash_fields() has
> already committed rss->rx_hash_fields[tt] and the indirect (and inner)
> TIRs. Nothing rolls those back if the aRFS update fails.
> 
> Would the affected channels then hash differently from the RSS TIRs? That
> would bring back the skb->hash mismatch and the rule add/expire churn this
> patch is meant to fix.
> 
> The existing mlx5e_rss_set_rxfh() also ignores the return value of
> mlx5e_rss_update_tirs(), so this matches the local convention. The new
> comment, however, says the TIRs are kept in sync.

I will change v2 to return the error from
mlx5e_rx_res_arfs_tirs_update_hash() in both callers and to warn when
the TIR builder cannot be allocated.

> 
> [ ... ]
> 
> > @@ -516,12 +666,18 @@ mlx5e_rx_res_create(struct mlx5_core_dev *mdev, enum mlx5e_rx_res_features featu
> >  	if (err)
> >  		goto err_rss_destroy;
> >  
> > -	err = mlx5e_rx_res_ptp_init(res);
> > +	err = mlx5e_rx_res_arfs_tirs_init(res);
> >  	if (err)
> >  		goto err_channels_destroy;
> 
> [Severity: Medium]
> Should a failure to create these optional aRFS TIRs make
> mlx5e_rx_res_create() fail?
> 
> mlx5e_init_nic_rx() sets MLX5E_RX_RES_FEATURE_ARFS based only on the
> Kconfig option:
> 
>     if (IS_ENABLED(CONFIG_MLX5_EN_ARFS))
>         features |= MLX5E_RX_RES_FEATURE_ARFS;
> 
> So mlx5e_rx_res_arfs_tirs_init() creates 4 * max_nch extra TIRs up front,
> which is up to 1024 with MLX5E_MAX_NUM_CHANNELS = 256. This happens
> whether or not the device can do aRFS.
> 
> mlx5e_build_nic_netdev() only adds NETIF_F_NTUPLE to hw_features when
> flow_modify_en, modify_root, identified_miss_table_mode and
> flow_table_modify are all supported. NTUPLE is also off by default, and
> it is removed from hw_features again if aRFS table creation fails.
> 
> In addition, mlx5e_get_max_num_channels() does not limit the NIC
> profile's max_nch by log_max_tir.
> 
> Suppose one of these CREATE_TIR commands fails, for example because a VF
> or SF hits its TIR limit, or because of a firmware error:
> 
> mlx5e_init_nic_rx()
>   mlx5e_rx_res_create()
>     mlx5e_rx_res_arfs_tirs_init()
>       mlx5e_tir_init() fails
>     goto err_channels_destroy
> 
> The NIC netdev then fails to come up, where it loaded fine before this
> patch.
> 
> mlx5e_rx_res_get_tirn_arfs() already falls back to the direct TIR when
> the feature bit is clear. Could init clear MLX5E_RX_RES_FEATURE_ARFS and
> continue instead? Alternatively, could the feature be set only when the
> flow table caps allow NTUPLE?

Yes to both. I will change v2 to set MLX5E_RX_RES_FEATURE_ARFS only when
mlx5e_fs_has_arfs() is true, so the aRFS TIRs are only created when the
flow table caps allow NTUPLE, and to not treat a failure to create them
as fatal: mlx5e_rx_res_create() will warn, clear
MLX5E_RX_RES_FEATURE_ARFS and continue, and aRFS rules will then use the
direct TIRs as before.

> 
> [ ... ]
> 
> > diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c b/drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c
> > index 6baffc76de3a0..f66419411a57d 100644
> > --- a/drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c
> > +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c
> 
> [ ... ]
> 
> > @@ -588,7 +600,9 @@ static struct mlx5_flow_handle *arfs_add_rule(struct mlx5e_priv *priv,
> >  		       16);
> >  	}
> >  	dest.type = MLX5_FLOW_DESTINATION_TYPE_TIR;
> > -	dest.tir_num = mlx5e_rx_res_get_tirn_direct(priv->rx_res, arfs_rule->rxq);
> > +	tt = arfs_get_tt(arfs_table - arfs->arfs_tables);
> > +	dest.tir_num = mlx5e_rx_res_get_tirn_arfs(priv->rx_res,
> > +						  arfs_rule->rxq, tt);
> 
> [Severity: Low]
> This isn't a bug, but the commit message describes a long-standing,
> user-visible defect: aRFS rules point at the direct TIR, which hashes
> with INVERTED_XOR8 and no hash fields. The patch has no Fixes: tag.
> 
> Is this meant for net or net-next? If it is a fix, should it carry a
> Fixes: tag for the commit that first pointed aRFS rules at the direct
> TIR?

This is meant for net-next. aRFS rules have pointed at the direct TIRs
since 18c908e477dc ("net/mlx5e: Add accelerated RFS support"), and the
effect is rule churn and flows on the wrong CPU, not packet loss. The
change also adds four TIRs per channel, so I don't think it is a good
fit for net or stable. I will tag v2 for net-next, without a Fixes: tag.

> 
> [ ... ]
> 
> > diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> > index 30f1eaba06a11..0d06c2ab9fd7c 100644
> > --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> > +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> 
> [ ... ]
> 
> > @@ -6375,11 +6377,17 @@ mlx5e_calc_max_nch(struct mlx5_core_dev *mdev, struct net_device *netdev,
> >  
> >  int mlx5e_get_pf_num_tirs(struct mlx5_core_dev *mdev)
> >  {
> > -	/* Indirect TIRS: 2 sets of TTCs (inner + outer steering)
> > -	 * and 1 set of direct TIRS
> > +	int nch = mlx5e_profile_max_num_channels(mdev, &mlx5e_nic_profile);
> > +	int tirs_per_ch = 1;
> > +
> > +	/* Indirect TIRS: 2 sets of TTCs (inner + outer steering).
> > +	 * Per channel: 1 direct TIR and, with aRFS, 1 aRFS TIR per aRFS
> > +	 * traffic type.
> >  	 */
> > -	return 2 * MLX5E_NUM_INDIR_TIRS
> > -		+ mlx5e_profile_max_num_channels(mdev, &mlx5e_nic_profile);
> > +	if (IS_ENABLED(CONFIG_MLX5_EN_ARFS))
> > +		tirs_per_ch += MLX5E_RX_RES_NUM_ARFS_TT;
> > +
> > +	return 2 * MLX5E_NUM_INDIR_TIRS + tirs_per_ch * nch;
> >  }
> 
> [Severity: Low]
> Does this reserve aRFS TIRs in the only mode where this budget is read,
> even though none are created there?
> 
> The only user of mlx5e_get_pf_num_tirs() is mlx5e_rep_max_nch_limit():
> 
>     return (max_tir_num - mlx5e_get_pf_num_tirs(mdev)
>         - (num_vports * REP_NUM_INDIR_TIRS)) / num_vports;
> 
> That function only runs when representors exist, which means switchdev
> mode.
> 
> In switchdev mode the PF runs the uplink rep profile.
> mlx5e_init_ul_rep_rx()->mlx5e_init_rep_rx() creates the rx_res with
> features set to 0:
> 
>     priv->rx_res = mlx5e_rx_res_create(priv->mdev, 0, priv->max_nch,
> 
> So MLX5E_RX_RES_FEATURE_ARFS is never set, and no aRFS TIRs are created.
> NTUPLE is also disabled in switchdev mode.
> 
> The budget therefore reserves up to 4 * nch TIRs that never exist. When
> the TIR budget is the limiting factor, each representor's channel limit
> drops by roughly 4 * nch / num_vports.

Agreed, no aRFS TIRs exist in switchdev mode, which is the only mode
where this budget is read. I will drop this hunk in v2 and leave
mlx5e_get_pf_num_tirs() unchanged.

pw-bot: cr

