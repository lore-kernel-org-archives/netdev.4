Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797650304;
	b=XhMjebQ6xU3loVvcL4TvvNq9r7vUC7K5CxCut2aiUbBA8UUGFtEvuiKBBrAc0SSwrdgR
	 E0FWWY1x22wgK2VZ4pO85ZwYjYpu5K7pCxMM3BkiG1ZmDSfdNMnE9I+RJegA3C7GbCCZ1
	 ZcLfF5XZEveEpq0Nenp4+2BGGKDrVUu8iHweSzCO8nl2+siqkpjpFdU+1Zfy+IknAI7Fb
	 SEc9siGoMEe/15InemDwxJeCzSyZfLo1OmpumEN6wJXSoiG6PmoXBoVXTJpNLUFMJzRst
	 JE4GFY2XhwKfxs0wilhXK1PiAX0PDOTm6N/Ax8nAUgR9Yh1JZu83SyEO4tNPzr5QNOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=lH6RPKvP39gQ2hZslVwNzg7YkFpOiKIAaZq35bxlEok=;
	b=CGqqwUH1z3b+68hpgmeLNhHGoQ8Ef7xCKId6N1Jt/7Smtig1QZkA7ADHIeku27qv876K
	 XUimVS33eua0hXj2dxcr0m7hlrcr+frsK7I5bF0QmClkEzqpde1P+Qajdqkf4L3mHZULg
	 sAKp2m/KYoLPlzg2mM8Jo1mqM6f6xNpb0a4a2BecAn1zWOWWAJ9TJ7eqm6DLXo1KVp8rS
	 J6FruTibqMSqhq7avFZebl9mgVDrQaFR4MAzgdysK2iEFmx3TFVo8zULsnfaDbmLmDE02
	 4pCaSpJB96QpL6OsZZ/rZywkFenIQwXXMozXEkqviiGruA4adKP2u3rvCCf/xVuv08A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4bIS9wz;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA292606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 03:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA292606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4bIS9wz
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso691349b3a.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 19:18:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797650303; x=1798255103; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lH6RPKvP39gQ2hZslVwNzg7YkFpOiKIAaZq35bxlEok=;
        b=b4bIS9wzYYqjaH5qPAd9wqui4m5hQVr2TchC+mRJNrLo6Pc/RJzuPXsRGiusVQ/qFE
         8MfhhuPSrcAApHf8jJw0rTpjUUxNB1+feE9aFn0CgxfzgpPGrNVNSCoUBcCuflEfunb5
         6AWK1g/UbzfOpxiBGDch+0WcZf9J4tOeb3MLK+V8HMvb55JMslbhX2+xNgd8WadCIzTA
         yYmzlOFECJG7jsm9LDQYN98IITqhrkr1veP90pTbkUWb+usgQbUhvYDHK+CcMGxV4Ng0
         2DkKuyziA0gs1Akb7Gnffhnvzv8rpcBvBiTJpAOhDXsE2svKtf0YW8ql9c9v3Usc28x+
         AoBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797650303; x=1798255103;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lH6RPKvP39gQ2hZslVwNzg7YkFpOiKIAaZq35bxlEok=;
        b=mbwfRlH17vtHZwfT1iMw5ZSL942pE9KCsS3drOW/K07dl+0Pae/kGjmXdOM9psHKex
         PnNmrsYcLUgYiqwdf39fRy9l4o+R2S5bQy8urOKeCwb+DMEcOM6wFw4YFrdMQGwkAMEZ
         /2l1TWEZF2pfE0bQd5Y0xWZeit8cePkBvMoJq88glsRCScdz1FfG9wA9S2GqNgw7fZlS
         W2ntOwh5/gpInXj+k5czpul/Nf7lb9lxLKhs1qlJx7JTC/9amr4pWM/PATw+Mza4qdaf
         yWgeYT6gBDsLuTXTVcXm4czRvhyZaQBMOM8HSoYZ+ExDYdMtvDPayu3HG64ICkGzWsYY
         90wQ==
X-Forwarded-Encrypted: i=1; AL+hErHkDbtL6XuLWZ/ev8SG7AYVW7oPTGZKQrTUzl6WbTigiryaQx7m/tpTwcIWEZxLHI1MB8CiKsk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHGNcjDLN7BmKdcy5DuJkvhb4rOD/v26R6s9XwOPeA09GoLHyH
	ChxxuYFgEFuHm9/2jw+2suRZvPfSRltgt9qRjRqSGQbSvkwOOoAFTnT3
X-Gm-Gg: AZFdTZcvnMKUP43VS6RwMV/fVwHCDpk5aRVczGBkfco1W3vkLkyCGfDT2yMHBbB0B2k
	0XJLy3Ihtr0LAIyqlQrvqNhHW7Tnq0MNl+ByQKtkGe0ND046mnpHWrWDDrxGWsN9alonQqcl3u8
	9FD6IG8FO43ucZX1pZqc1TQ+UQg2qSGKVludcVtOqxs/da+6jADyhbEPbebABR5Ok5tqsR4cMlQ
	UwsZY8JIBS127PwIwy1T1FBBIWf/iqRazeBOatOiG57lL79xDHjBF0tKfJG2nm+ju0Ysze+Ilwy
	8uYlESD7AHnytX48dEJPyjXfj6ZgiUXYxhO7xh7HGYFxWq6l4ZpGbud8+PRZVfAd710XVy5eBSK
	4xMLu4l+5krVlyMJvbo+dZw1gtvFrQlx9Ax/95JQtsV7LH584YrTVpW3QfX2rOQWJd9FLl4U9+4
	HfnYitYZPGMR6xavrsy6pffRfT4us24TCkzKQGUoaSbt6VVSsd7wBSKMWgKku2CaQe1Ltw0k4M3
	hO/jMC/SkaW/tuBhw5o6oiZyoGeHoURdbEm2ZGUv9fsipjWmSv/himhF173LpgOw+a5R57+zhlE
	zZyP4GuQPpC3zJ6Zn5bTuDvXZm4jge7bQuaDjWpEQLGkR7Zpk8Hj+2o/Y4gRmuGSkqZtqAeR0pb
	9RklJ6f7+hO4u+akUmxsf6wn/VGnNSNnOC72zkY3V9yyNWw==
X-Received: by 2002:a17:90b:3e89:b0:3ab:55de:e089 with SMTP id 98e67ed59e1d1-3b9a65d624bmr1039866a91.40.1797650303019;
        Fri, 18 Dec 2026 19:18:23 -0800 (PST)
Received: from nichuang (125-227-38-127.hinet-ip.hinet.net. [125.227.38.127])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm191954b3a.52.2026.12.18.19.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:18:22 -0800 (PST)
Date: Sat, 19 Dec 2026 03:18:17 +0000
From: Nick Huang <sef1548@gmail.com>
To: Wanhui Fu <fuwh1120@163.com>
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com,
	mbloch@nvidia.com, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	shayd@nvidia.com, netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Subject: Re: [PATCH net-next v2] net/mlx5: Destroy the completion EQ if
 xa_store() fails
Message-ID: <ayX3eQ0Palywzg-3@nichuang>
References: <20261217111001.3839958-1-fuwh1120@163.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217111001.3839958-1-fuwh1120@163.com>

On Thu, Dec 17, 2026 at 07:10:01PM +0800, Wanhui Fu wrote:
> If xa_store() fails, the completion EQ is not added to table->comp_eqs.
> Therefore mlx5_eq_table_destroy() cannot find it, leaving the EQ in
> firmware and leaking its buffer.
> 
> Call destroy_unmap_eq() under a common destroy_eq label if either
> mlx5_eq_enable() or xa_store() fails.
> 
> Found it by a self-developed static analysis tool and compile-test passed.
> 
> Fixes: e3e56775e913 ("net/mlx5: Implement single completion EQ create/destroy methods")
> Reviewed-by: Shay Drori <shayd@nvidia.com>
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---
> Changes in v2:
>  - Use the Fixes tag suggested by Shay Drori. Thanks, Shay!
> ---
>  drivers/net/ethernet/mellanox/mlx5/core/eq.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eq.c b/drivers/net/ethernet/mellanox/mlx5/core/eq.c
> index d11ec263d53c..9a4cf27e3024 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/eq.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/eq.c
> @@ -1025,10 +1025,8 @@ static int create_comp_eq(struct mlx5_core_dev *dev, u16 vecidx)
>  	if (err)
>  		goto clean_eq;
>  	err = mlx5_eq_enable(dev, &eq->core, &eq->irq_nb);
> -	if (err) {
> -		destroy_unmap_eq(dev, &eq->core);
> -		goto clean_eq;
> -	}
> +	if (err)
> +		goto destroy_eq;
>  
>  	mlx5_core_dbg(dev, "allocated completion EQN %d\n", eq->core.eqn);
>  	err = xa_err(xa_store(&table->comp_eqs, vecidx, eq, GFP_KERNEL));
> @@ -1040,6 +1038,8 @@ static int create_comp_eq(struct mlx5_core_dev *dev, u16 vecidx)
>  
>  disable_eq:
>  	mlx5_eq_disable(dev, &eq->core, &eq->irq_nb);
> +destroy_eq:
> +	destroy_unmap_eq(dev, &eq->core);
>  clean_eq:
>  	kfree(eq);
>  clean_irq:
> -- 
> 2.25.1
>

Looks good. The shared error path ensures that destroy_unmap_eq() is called when mlx5_eq_enable() fails.

Acked-by: Nick Huang <sef1548@gmail.com> 
