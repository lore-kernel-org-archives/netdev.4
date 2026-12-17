Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518913;
	b=1jrixZM1Lf4NrRSHQn/6ljdbDkQnC1EYc6eTdQmo/an4orLTjvah9uK5wXpsDpXQetHk
	 uZNDCvllA1PeB5BYiZWuiofvHU+goRz6xdaxnNl6vFZh3oJD2C/eTn26EE34ItH0eCkOK
	 tbRJm61CP1V+R6yaSrrzLrezRDO3UiesUVeIImuObF0vVhoFAeMwG2+w+I1575WfbHflN
	 14CmVhAZBzYX79cDIlRaRw4r9RkUcJi41gfJDuGttve4WWv6wbqFMQGxnxdq3TAdpdSmO
	 mENykQa6GRrr4ag0abIBqGkqOzBEI2cVXCYqWv/CgwjPkP/GIMVsBsGzGyyalreSusg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518913;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=3oN2nlQtZB8W2qoSPThAhslj6hEaw0uWPz1+uANmw6E=;
	b=XlEFyUANDy35stvVqYQe9jhXuqQODoFcVq1kPqYNmT+raJ5Jp+gCwXusYDl6mqTADJxX
	 gv448z3YPT512hwJ+xIWCfCa7zvBCQG1XYW17DbHwZ9WNOx4o7GlPAo0bXCY9fyqcAAvu
	 3spr1KQQ1TETPhS1cwG75pWpAKBTuKYmU0uw9Za6w7/gr6JoQBuvQYXg/CMGYOdaBLHhN
	 13CF6srczQEhwpKbExwi8W9mb+fal8bkOyFENpExR+YrD0NSDLPM5zflk/qiEt41xT0Ts
	 VmLfEejtCA5jbi69sivedAdeVc9HymyPl+0Qr6uPnk1sT7lmNbQru3bNjf5FirX/CjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=voFoRDIC;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46028606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46028606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=voFoRDIC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 77F0D4E419FE;
	Thu, 17 Dec 2026 14:48:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4AE66604ED;
	Thu, 17 Dec 2026 14:48:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7B2DC103C1F28;
	Thu, 17 Dec 2026 15:48:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797518906; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=3oN2nlQtZB8W2qoSPThAhslj6hEaw0uWPz1+uANmw6E=;
	b=voFoRDICHEvQchhbY9Ytwu9SPKt171iqS6xJxKeFoYnqW1mpyMOOJd7cLASN7wJNoef+hq
	XsIQeMIW0PF5lugN34mxPwlAi0hhPOjZzXDQTmWkjbu4WqlJdMRU8WaMADBldFSGqLBReY
	igmTq0kCtM/C4OuvEM3/jnzpsT8ud4w3A0HsYPjYBNR6km6QifHuK0wnbEbtE/UwYFRMIv
	gcBS26CWodmez/vMlNDQ2Pv4wlaV12SJe2B6e0C1h32qQG22twuFGc7o+TdivxhmJaqAp/
	x/OWUoO75sb6YuSobOkeShSyI0fVtztaevL6faFr/UvXFbDnaf9qrIH1Gp16EA==
Message-ID: <2e8b3cb4-9d4b-4513-8951-b7670e728615@bootlin.com>
Date: Thu, 17 Dec 2026 15:48:23 +0100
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
Subject: Re: [PATCH net-next] net: altera: Remove unused link state fields
To: Tobias Klauser <tklauser@distanz.ch>,
 Boon Khai Ng <boon.khai.ng@altera.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org
References: <20261217143643.19287-1-tklauser@distanz.ch>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261217143643.19287-1-tklauser@distanz.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Tobias,

On 12/17/26 15:36, Tobias Klauser wrote:
> Remove oldspeed, oldduplex and oldlink from altera_tse_private. These
> fields are no longer read or written since commit fef2998203e1 ("net:
> altera: tse: convert to phylink").
> 
> Signed-off-by: Tobias Klauser <tklauser@distanz.ch>

Ah true yeah, forgot to remove that :(

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
>  drivers/net/ethernet/altera/altera_tse.h | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/drivers/net/ethernet/altera/altera_tse.h b/drivers/net/ethernet/altera/altera_tse.h
> index e5a56bb989da..f7ec9a3d4fe1 100644
> --- a/drivers/net/ethernet/altera/altera_tse.h
> +++ b/drivers/net/ethernet/altera/altera_tse.h
> @@ -462,9 +462,6 @@ struct altera_tse_private {
>  	int phy_addr;		/* PHY's MDIO address, -1 for autodetection */
>  	phy_interface_t phy_iface;
>  	struct mii_bus *mdio;
> -	int oldspeed;
> -	int oldduplex;
> -	int oldlink;
>  
>  	/* ethtool msglvl option */
>  	u32 msg_enable;

