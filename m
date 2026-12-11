Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985367;
	b=jzXG+ppSej+fDouAlQNdHCaUirZ4KYft+XGcbwYN8AcJoACoU/pJTk/PoPO8cE9q5RT7
	 ywTVCIMLmLt+T5u9tz5jgenPJI06+r2ak3BD11107wkBcJSx2Bwwj5Zr8xOwneJNLsQyP
	 Y673Exv4yYWaj+hUemGR2ed4aEhyT5cwWFR4bEBqkzD65nvSsnJg65GR41unAJzyiqgpI
	 QYS7+VNmV1x7+ceHR2bR0ens4B3o69gSB0L36qakeiflKFINebJ+RVFSKP2N5k0SH0+/n
	 csPHWdz9mu2QY5dHXtd4WMLnWANTv+mpkdCVdHq4hd3Om9qC08/R3mBc6hNuz54HFvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985367;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=ILTxL/EneM5RqjcIU2GHSiVsV4zeUvG8buaUNXHWjT0=;
	b=4H9gc93q1oGIkF0QkaYeDXudBZg2IfdmRM4x8oiTL7H+gD5c0GZAY3KDPitspQFrZEzh
	 KcYCkIWMjC+Onnx3xRDrswzb5QXPj4DO1D4Iv/A02h9Xw7+5yq0qyWsdC80V6peLrJfW4
	 lbaVFtNjtuzalAlt+HQwSZmZdtjkmyFUSixId7ozu3I5d9dpux71XCL2RB9zUPrMN5D3q
	 /+RSwEskqIBJhiRddlCFyLDXaiBsH29wYtcWnbWwiG1ri2amrOvbfZXpEuZEL7aBewVbo
	 1xmVQZ9n0Js0HD/egkbjJHJHhAnlMCKDy6b9g2TykIb3bPi42rDKHhaW8aN82xaQQog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OttaiboJ;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E314606A32D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E314606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OttaiboJ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C46241A1A42;
	Fri, 11 Dec 2026 10:35:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8646060223;
	Fri, 11 Dec 2026 10:35:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6505511ED10F5;
	Fri, 11 Dec 2026 11:35:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796985357; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=ILTxL/EneM5RqjcIU2GHSiVsV4zeUvG8buaUNXHWjT0=;
	b=OttaiboJKQHOCvAqpFNxR336ySH1fLUWbEetAKoM3B3ByecRJh3iGHrJph3iVqFsfCA/AT
	uzTKtb6NIuaD5HCuTHTG7QORrr7mBWksrugsBHngK5xqImBHFmzau0ZFLFQeM6va2x9vEG
	BBY9B5em+8hOUPII7QM5FQR5feOlbViAo1S91DKpOpZ78nhv8yOFQvHjyBm+dUiO+1pifT
	cnKJiUeawigCN2Ln3qKVSXU0GZRpoH6EeVvorLHoJkz5KTxsT1nckTLTQ7yFKOeHgZpeKI
	Dop3st3x7VfFwZMeGeKE2/YW2kQFWtKGmFTBiCf7RpNVscSPF/5z1MuADfo63g==
Message-ID: <84357f84-b76d-413e-99ab-da8a01ea472f@bootlin.com>
Date: Fri, 11 Dec 2026 11:35:34 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: phylink: make PCS phylink instance access RCU
 protected
To: Christian Marangi <ansuelsmth@gmail.com>,
 Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, netdev@vger.kernel.org
References: <20261210125914.1112762-1-ansuelsmth@gmail.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261210125914.1112762-1-ansuelsmth@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Christian,

On 12/10/26 13:59, Christian Marangi wrote:
> In the context of phylink_pcs_change(), phylink instance is dereferenced
> from the pcs pointer present in the phylink_pcs struct.
> 
> There is currently a fragility where this pcs pointer is never set NULL in
> phylink_destroy() and would reference invalid memory after phylink instance
> is freed.
> 
> In this scenario, if a PCS driver calls phylink_pcs_change(), invalid
> memory can be dereferenced and phylink_link_changed() is called on freed
> memory.
> 
> To address this, make the phylink pointer saved in phylink_pcs struct RCU
> protected and access it under an RCU read lock. Use rcu_assign_pointer()
> to update the pointer in phylink_major_config().
> 
> Also correctly reset the phylink instance pointer on phylink_destroy() and
> synchronize RCU to wait for any in-flight phylink_pcs_change() calls,
> even if phylink_major_config() already cleared the association.
> 
> Conditional RCU synchronize logic is used to handle case where a PCS is
> not used by tracking the RCU state for the phylink instance.
> 
> Fixes: 24699cc1ff3e ("net: phylink: add support for PCS link change notifications")
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>

Can we ever hit this without your ongoing PCS work though ?

This should be net-next I feel.

Maxime

> ---
> 
> Sending this out of the phylink PCS series, to reduce series
> delta and since it did introduce some additional RCU API and
> worth discussing separately.
> 
>  drivers/net/phy/phylink.c | 32 +++++++++++++++++++++++++++++---
>  include/linux/phylink.h   |  2 +-
>  2 files changed, 30 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
> index 6b6c521f7b35..d53b60ef4b1f 100644
> --- a/drivers/net/phy/phylink.c
> +++ b/drivers/net/phy/phylink.c
> @@ -17,6 +17,7 @@
>  #include <linux/phy_link_topology.h>
>  #include <linux/phy_port.h>
>  #include <linux/phylink.h>
> +#include <linux/rcupdate.h>
>  #include <linux/rtnetlink.h>
>  #include <linux/spinlock.h>
>  #include <linux/timer.h>
> @@ -45,7 +46,10 @@ struct phylink {
>  	struct net_device *netdev;
>  	const struct phylink_mac_ops *mac_ops;
>  	struct phylink_config *config;
> +
>  	struct phylink_pcs *pcs;
> +	unsigned long pcs_rcu_state;
> +
>  	struct device *dev;
>  	unsigned int old_link_state:1;
>  
> @@ -1240,6 +1244,13 @@ static void phylink_pcs_neg_mode(struct phylink *pl, struct phylink_pcs *pcs,
>  	pl->act_link_an_mode = mode;
>  }
>  
> +static void phylink_pcs_clear_phylink(struct phylink *pl,
> +				      struct phylink_pcs *pcs)
> +{
> +	rcu_assign_pointer(pcs->phylink, NULL);
> +	pl->pcs_rcu_state = start_poll_synchronize_rcu();
> +}
> +
>  static void phylink_major_config(struct phylink *pl, bool restart,
>  				  const struct phylink_link_state *state)
>  {
> @@ -1295,10 +1306,10 @@ static void phylink_major_config(struct phylink *pl, bool restart,
>  		phylink_pcs_disable(pl->pcs);
>  
>  		if (pl->pcs)
> -			pl->pcs->phylink = NULL;
> +			phylink_pcs_clear_phylink(pl, pl->pcs);
>  
>  		if (pcs)
> -			pcs->phylink = pl;
> +			rcu_assign_pointer(pcs->phylink, pl);
>  
>  		pl->pcs = pcs;
>  	}
> @@ -2070,6 +2081,7 @@ struct phylink *phylink_create(struct phylink_config *config,
>  	if (!pl)
>  		return ERR_PTR(-ENOMEM);
>  
> +	pl->pcs_rcu_state = get_completed_synchronize_rcu();
>  	mutex_init(&pl->phydev_mutex);
>  	mutex_init(&pl->state_mutex);
>  	INIT_WORK(&pl->resolve, phylink_resolve);
> @@ -2157,6 +2169,15 @@ void phylink_destroy(struct phylink *pl)
>  	if (pl->link_gpio)
>  		gpiod_put(pl->link_gpio);
>  
> +	if (pl->pcs)
> +		phylink_pcs_clear_phylink(pl, pl->pcs);
> +
> +	/*
> +	 * Wait for readers that may have obtained this phylink through
> +	 * a PCS while phylink_major_config() was clearing the association.
> +	 */
> +	cond_synchronize_rcu(pl->pcs_rcu_state);
> +
>  	cancel_work_sync(&pl->resolve);
>  	kfree(pl);
>  }
> @@ -2621,10 +2642,15 @@ EXPORT_SYMBOL_GPL(phylink_mac_change);
>   */
>  void phylink_pcs_change(struct phylink_pcs *pcs, bool up)
>  {
> -	struct phylink *pl = pcs->phylink;
> +	struct phylink *pl;
> +
> +	rcu_read_lock();
>  
> +	pl = rcu_dereference(pcs->phylink);
>  	if (pl)
>  		phylink_link_changed(pl, up, "pcs");
> +
> +	rcu_read_unlock();
>  }
>  EXPORT_SYMBOL_GPL(phylink_pcs_change);
>  
> diff --git a/include/linux/phylink.h b/include/linux/phylink.h
> index a7b6294cc4a0..27515d0bc57e 100644
> --- a/include/linux/phylink.h
> +++ b/include/linux/phylink.h
> @@ -494,7 +494,7 @@ struct phylink_pcs_ops;
>  struct phylink_pcs {
>  	DECLARE_PHY_INTERFACE_MASK(supported_interfaces);
>  	const struct phylink_pcs_ops *ops;
> -	struct phylink *phylink;
> +	struct phylink __rcu *phylink;
>  	bool poll;
>  	bool rxc_always_on;
>  };

