Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695383;
	b=I7V2Kv9JxuMTRJktDFl9R1CcAF7BceRFiYaq2v2PJj3xSKh4YWA+aAm9bM1FV3+SQjCs
	 hbYF0EzoMMVMR0R17zDC4V6e85/4waI41d/8c0pzdGF8ipTkHuj6xTu52+KSNwV7/qcTz
	 cqW4O0oGAHN4Z4KlTyFZW6K2L0bHIzIpczF60jD+8R1Mo7+1S9bzro4/TxtNO+9G+2vWy
	 gEQ3Ci1Lnilu4304Obzd9DNAn2l+TEVKKD4eFi8+IZEiL2xni8QkWiej8c7Gnb5Cq/dqg
	 XbYhLqbG0rd5S9aO63wKIXO8hWXcWlxmswUD7RqWhhQOdUkF8tWVuRcAFEYJ2rd/vlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695383;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dYzWWusR6HGl7QktSZSH6ydRFnqTNbBnd/K6Lb9KxVI=;
	b=ppcYm2bXFBe0euZUMUjENp+R46qqeoa2tFQQpGoYjBpow3YnH//rK+afuzlhCHhB8hTX
	 e7PC4w7MNrJ/UIhJDPju0kHkMuaBCmsbQI0PuO1t7zjWQMMJGxHS2HQvh6oYmKHCgtlfH
	 AloiM34A+9MrjU+Yi70H7KruK+WM5HRTVEwHw/BrZDvzdclVTCOj1QBvYhXQaa9Zkz0H1
	 39A6zEVysU9Ztg3Ag4tdFTniJzyldtQzIYIcaGI9v8kv5cQGbuytzdQccAn2LT1MUMp9E
	 WTN/AKhCvXxIYjmKIQ1aRCqhy/HwQiD7t+549dwWAPPaeh1KMn0Vs/xxxeAuweFN7Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C704F606A684
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 15:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C704F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xeuyX-000000007Mw-1UnX;
	Sat, 19 Dec 2026 15:49:31 +0000
Date: Sat, 19 Dec 2026 15:49:23 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Piotr Kubik <piotr@kubik.pl>
Cc: netdev@vger.kernel.org, Oleksij Rempel <o.rempel@pengutronix.de>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net-next] net: pse-pd: report searching for a PI that
 waits for a PD
Message-ID: <179761351323.2125668.5487785601697949273@makrotopia.org>
References: <20261218161229.3766387-1-piotr@kubik.pl>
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
In-Reply-To: <20261218161229.3766387-1-piotr@kubik.pl>

On Fri, Dec 18, 2026 at 05:12:29PM +0100, Piotr Kubik wrote:
> @@ -1745,6 +1745,15 @@ int pse_ethtool_get_status(struct pse_control *psec,
>  	status->podl_pw_status = pw_status.podl_pw_status;
>  	status->c33_pw_status = pw_status.c33_pw_status;
>  
> +	/* Under software power control, an admin enabled PI keeps its power
> +	 * off until a PD is classified, so the driver cannot tell it from a
> +	 * PI that is admin disabled.
> +	 */
> +	if (pi->pw_d && pse_pw_d_is_sw_pw_control(pcdev, pi->pw_d) &&

Nit: pse_pw_d_is_sw_pw_control() already returns false for a NULL
pw_d, so the pi->pw_d test is redundant.

> +	    pi->admin_state_enabled &&
> +	    status->c33_pw_status == ETHTOOL_C33_PSE_PW_D_STATUS_DISABLED)
> +		status->c33_pw_status = ETHTOOL_C33_PSE_PW_D_STATUS_SEARCHING;

Tested on an SDG-9000 running OpenWrt's 6.18 kernel with the si3474
interrupt series: an admin enabled PI without a PD reports searching,
also after its PD was unplugged and after an admin disable and enable,
an admin disabled PI reports disabled, and a PI with a PD reports
delivering power.

Reviewed-by: Daniel Golle <daniel@makrotopia.org>
Tested-by: Daniel Golle <daniel@makrotopia.org>
