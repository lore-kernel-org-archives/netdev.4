Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981437;
	b=3ehJE0Mx2u4K5psr/8uah2/rcF/slxHPRBZZ1navso/3UGTpAn/lwQ+Pl3ULRjjDw8hH
	 MkqPIDD8aN+mOV3WsKfY2/50ZDKW8D4z2wQa5urnAmoeunqzUESP8DDj6ahdFSnIzWxGN
	 NRy5HWEPkU6g5s+9vRLzazMBGV7WKaBDWP0bam3Pw4gaaHFUYvLAQv+n8GGpummzQCmKM
	 NUt37qUsq8qfAgDqYnldUHAKhKbhI2TOiDVr6yck4Cxsaw4GDZofDLgH+f/d5fALJNtRi
	 UThwiviwOJ/sdS40T6L4BbvCGGGS2l2z8RRanRvs3I6p0J3lLbdHMlflVIhupU9hvQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981437;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=efueeIUXhVgMpdJezFeSKdjfNgXgmQ9xUbG+uUkGrgQ=;
	b=HgLH4MC+YceYMeTJQJvIjiQ+XMofyUrC/YkKjwbKiNiHgP+Q8cv05J8DfLv4UtJYZYLy
	 a1pXzS9DFiRzZErfN+92gTKSTLh/lUg+HLGo9VVa6JtVIwOeAH1wQRub5GnXLDsg1Rvm7
	 mqP12TpcCen+wRKJ52ziH5wXEdBNnANZXGw3qh6TdKQGfS8GnVAaAXot7sliDAZaojIro
	 1QuLpj4nO3Wa3McMBOjiIKa+o+nfImsbxVeMUTcNXKHo6Odsian2SQSrthYKfZoz8rZd6
	 0Mr8mWQybyEa3IHWNEoQa3f8ur7i42HReAO2hgV66gfzzZ7NLX0/40HdFF+b9gIrfqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="trAprD/i";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47301606A330
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47301606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=trAprD/i
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 70B344E41968;
	Fri, 11 Dec 2026 09:30:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2BDF060223;
	Fri, 11 Dec 2026 09:30:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0A46D11ED1199;
	Fri, 11 Dec 2026 10:30:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796981433; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=efueeIUXhVgMpdJezFeSKdjfNgXgmQ9xUbG+uUkGrgQ=;
	b=trAprD/iJhY3ZSnPWWkhIDKJTr01xFGOriJ9xm7nnvlcTPaxohxW11n91H9hXgJ4vVs/UX
	BV/ZiW+FcohZZPbw7xNXmTDVES4uOwRdEWYnAQ724NhMt5A72Dr5wU0fO7Um7IfiT1rGuR
	JiZ2VnOScEX7wCt90hJ4axiAunlnvOs60h9Rh58reMlHRkxocsnd2Nd7VGGnCSjbc3S4al
	eNgElmCPIeOKa4CkmsJzTL1L57kOoT3GO+wUOtcmfwA5PyJQsDvxkXsAtvSo7ttYwN9TPV
	pFVajUoopQGqotl5Q0qemglf9Wh4KK0XG5bBD/dMo3C5anJ1Pj/54k/SD2AlVQ==
Message-ID: <54094518-d8f1-4433-b0cd-edb7f830f25e@bootlin.com>
Date: Fri, 11 Dec 2026 10:30:25 +0100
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
Subject: Re: [PATCH net v2] net: phylink: prevent PCS polling from restarting
 during stop
To: Christian Marangi <ansuelsmth@gmail.com>,
 Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
 Vladimir Oltean <vladimir.oltean@nxp.com>, netdev@vger.kernel.org
References: <20261210125113.1109878-1-ansuelsmth@gmail.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261210125113.1109878-1-ansuelsmth@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/10/26 13:51, Christian Marangi wrote:
> Link replay can leave force_major_config set when another disable bit
> prevents resolve from being queued.
> 
> If phylink_stop() runs before resolve consumes the force_major_config
> flag, a resolve pass during stop can re-arm link_poll for a polling PCS
> after the timer has been deleted. The timer can then outlive the phylink
> instance.
> 
> Clear the pending force flag under state_mutex to synchronize with any
> major configuration already in progress. Delete link_poll after
> disabling resolve so the worker cannot re-arm it after deletion and
> flush resolve again to complete any work queued by a timer callback racing
> with resolve disablement.
> 
> Fixes: 96969b132bf1 ("net: phylink: introduce helpers for replaying link callbacks")
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>

From my understanding, this looks correct

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
> Changes v2:
> - Add second flush to address race condition with concurrent
>   phylink_pcs_disable() or a subsequent phylink_start()
> 
>  drivers/net/phy/phylink.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
> index 6f5af388210d..6b6c521f7b35 100644
> --- a/drivers/net/phy/phylink.c
> +++ b/drivers/net/phy/phylink.c
> @@ -2723,13 +2723,19 @@ void phylink_stop(struct phylink *pl)
>  		sfp_upstream_stop(pl->sfp_bus);
>  	if (pl->phydev)
>  		phy_stop(pl->phydev);
> -	timer_delete_sync(&pl->link_poll);
>  	if (pl->link_irq) {
>  		free_irq(pl->link_irq, pl);
>  		pl->link_irq = 0;
>  	}
>  
> +	/* Synchronize with any major config already in progress */
> +	mutex_lock(&pl->state_mutex);
> +	pl->force_major_config = false;
> +	mutex_unlock(&pl->state_mutex);
> +
>  	phylink_run_resolve_and_disable(pl, PHYLINK_DISABLE_STOPPED);
> +	timer_delete_sync(&pl->link_poll);
> +	flush_work(&pl->resolve);
>  
>  	pl->pcs_state = PCS_STATE_DOWN;
>  

