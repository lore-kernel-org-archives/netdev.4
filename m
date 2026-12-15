Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326471;
	b=F6x17LWZ0+J4lQ7xE8lfwxvDng/0eLK2+ZTPQ8tD9ipNQpUpPB7VilL/zkngrAE8gmSN
	 LqPaZcyjwXpgGMa6R4iiQP3P123uenb088yhjabVljJ64xAF+QZv9D+g5aO47VaTP2bn6
	 P1h6dNVUFdFZtfaVJHL8nccAe0bNQ0uP4M201TNABSGZ7rosW6vo8Dtu59gWLg+kzgAbI
	 RGPm76yk3SPA9EZVxmZpFwOUY76cBiiVR5jHBYMy6EOaJ3WTtveAA99c5YQQwR7IpVyU/
	 6G4xyie3gMuJOyDEPK2715QO90RmLa9h5nUjNyiuyZuNM8o2TuByJPYDITscJY1cAWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326471;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=f7Z9oesyyRBHLQItkma7tysyeqDOZfKWv8vrZQvLZbo=;
	b=fMFPTLkRBnYcTm5SfrzNIZUchF8YLedz7TPmgaf1OdU6hpvaUfFyUGxn7D/YNjGkZGTD
	 ie7LBXOVHroUARt2eehdbjIZNrD2Ybx5ELN7H1ilNdGQn7JwrRr8lfEU4oxS88yXxWRzM
	 YjNyTYI53i65XwpujIhmlLTVQelEeOvUqBQeToJDd7fBGIjV9/8R1LpqNqL5a3r5Tdmem
	 Ij8PktCIFlSB7Ou/BAvvDmpMgrIRrIIqgxU83KO+6Pa6qrKbUA99NXSMmEq9sbDSUzmWD
	 xOPQ9s1MjZONgKIIRJX/usJGGzNFOUVgpY3UXg7zG6SXVP78MR4bwz/TM8XfDgqc9XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=smVhPYuw;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78198606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78198606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=smVhPYuw
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9CEBFA1583;
	Tue, 15 Dec 2026 10:21:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1797326468; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=f7Z9oesyyRBHLQItkma7tysyeqDOZfKWv8vrZQvLZbo=;
	b=smVhPYuwYMaucrAkAgkYqkUei6u4/UAuDVhIpbrWvO7VTFte8aOk208n7wOvX5iO41sZya
	3d06itSq302UnCXaUaNu43kTfNg11uyfUplY0IPmkKP17vmEzIZ67uy6c7oNNPXnDSmi8A
	A3NDc3p2/xOn+RDcp1xQ4GkQZwP3fBxpGnO3rDIOqudisQlO1shSzkT19YYXhy8eX4+RaD
	xcHwyCY9EnIZwTiJzUnWiNF2Z694vUjYcwwDjqvtXa31FpUct3Hc+FAlyQcDGRiFHloax2
	ntfAqacSV40t8QbWrnhhRJo+ChEZ/7tY7yAwv8Ikj3JYoGcE+pnHnAXC3y85Sg==
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 10:21:05 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org, Doug Berger <opendmb@gmail.com>, Broadcom
 internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Andrew
 Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>
Subject: Re: [PATCH net-next v5 2/2] net: bcmgenet: add support for
 NETIF_F_RXFCS
In-Reply-To: <20261215001835.3649787-3-florian.fainelli@broadcom.com>
References: <20261215001835.3649787-1-florian.fainelli@broadcom.com>
 <20261215001835.3649787-3-florian.fainelli@broadcom.com>
Message-ID: <4a38e9acef106e40e90dfe1c27a23e71@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Florian

On 15.12.2026 01:18, Florian Fainelli wrote:

> [...]

>  		/*Finish setting up the received SKB and send it to the kernel*/
> @@ -2683,7 +2722,7 @@ static void init_umac(struct bcmgenet_priv *priv)
>  	/* If UniMAC forwards CRC, we need to skip over it to get
>  	 * a valid CHK bit to be set in the per-packet status word
>  	 */
> -	if (priv->crc_fwd_en)
> +	if (priv->dev->features & NETIF_F_RXFCS)
>  		reg |= RBUF_SKIP_FCS;
>  	else
>  		reg &= ~RBUF_SKIP_FCS;

nit: both callers of init_umac() call bcmgenet_set_features() 
afterwards,
which programs RBUF_SKIP_FCS. So this could go ?

> [...]

Also the series needs a rebase with the merged MTU series.

With that:
Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>

Regards
Nicolai
