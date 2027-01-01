Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798824232;
	b=OQ/OJFNK0notOhEPxHhiECi8yu4El+8j7RBhX3IZARe+68QQHjSrBaSuM+4FZ5Nu8ptd
	 hnVgFrnFb3AfK8Prbc8Hb8OMoXcMBBtSjOwb0IvcBf5cwSkhTupm2HOtW1y3EOuWD4XsT
	 EV6+/F0Dfv72N0PJ9dYB6f0K2AeUMSyeoS3sL8kpaTve+FjzVa1WIcYoWczAGMI5feccZ
	 TKBuKpb1Xyyy6h/KOFD+j2fODV1S9MxrssnmBGMSwDUJNUFO1nnstqXUBnCIVj1etwRV2
	 tDeDvYkMcpVZ/xFYNsp0DaVBsOj1zwAMNRn2P9+WpQvS9ebP2Ze30DHZC2fwKZ+mrUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798824232;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=epqyNAVCl9tId2KpF/x/S0ojSXl5lGiFMeizTFE32xQ=;
	b=h9IX1442DROWfj8XZ0YGQSYRqdCLbbhfCJqcAByTPCRiQHQyRnDGZvbUHKgRdmVKi4N7
	 hEOAx+ha3Ef0kC4ZP0BbOR2cwF6hsaUWmfpfc0C80eY/vndv99lQ0sTezx29lB2OY5Sft
	 P3zD3inq5wi36ykShsg9uaMeLYBknLVrYETVTmWYiFxGaWCz2/pb/MxtZdwfgPTZpkTA4
	 4RNK92zweL2nbrC6zByGYm31dKJHnsPj+TSI3PcyzTOIdLwfSUy+OHQJ+9tP+LYradJ1A
	 JywI3NE//gH0JGFVlmoRB5oj3ikbcm56eCc1f9wzLFGq4Mf4ktZ+Ke/lxUHm7KFE09A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=C4sRNFsp;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43248606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 17:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43248606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=C4sRNFsp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=epqyNAVCl9tId2KpF/x/S0ojSXl5lGiFMeizTFE32xQ=; b=C4sRNFspvElTSOnOZhCo9JENQq
	hE6x6htxy5sgfEpEYISIS4cse9t5mKoqhHHlOulN6nqpit4FJZ6tVPm8nS/m4MN3fkREo0i+2oimB
	Chm3Vf5GSrracQgCLRSGiXceGb0dVGaSd5njwzYuBdOla5XJ+00+CE4C1M8qkWAI7XGE=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xjgM0-007rJH-Ly; Fri, 01 Jan 2027 18:23:48 +0100
Date: Fri, 1 Jan 2027 18:23:48 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Victor Irzak <victor.irzak@zomp.com>
Cc: netdev@vger.kernel.org, linux@armlinux.org.uk, hkallweit1@gmail.com,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com
Subject: Re: [RFC PATCH net-next 2/2] net: phylink: fall back to 1000base-X
 for SFP modules
Message-ID: <b27c32ef-4e46-4c62-9633-874d3a0c36fe@lunn.ch>
References: <20270101144259.2064618-1-victor.irzak@zomp.com>
 <20270101144259.2064618-3-victor.irzak@zomp.com>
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
In-Reply-To: <20270101144259.2064618-3-victor.irzak@zomp.com>

> +	/* 1000base-X fallback for optical modules, see phylink_sfp_fb_work() */

There needs to be some thought about wording here. For me an Optical
module is 1000BASE-SX, 1000Base-LX, 2500Base-SX, 2000Base-LX etc. Such
SFP are passive, they simply convert the digital bit stream into light
and back again. As such, 2500Base-X will link up because the peer
supports 2500BASE-X, or it does not because they are incompatible.

The broken devices you are handling are not passive, which is very
much part of the problem. So you need to make it clear you are dealing
with a GPON device, and limit the scope to just broken GPON modules.

> +enum {
> +	PHYLINK_SFP_FB_IDLE,	/* not armed */
> +	PHYLINK_SFP_FB_WAIT,	/* at 2500base-X, waiting for link */
> +	PHYLINK_SFP_FB_TRY,	/* at 1000base-X */
> +	PHYLINK_SFP_FB_RETURN,	/* back at 2500base-X after a 1000base-X link */
> +	PHYLINK_SFP_FB_STAY,	/* 2500base-X failed again, stay at 1000base-X */
> +};
> +
> +#define PHYLINK_SFP_FB_WAIT_MS		10000
> +#define PHYLINK_SFP_FB_TRY_MS		5000
> +#define PHYLINK_SFP_FB_RETURN_MS	10000
> +

I would probably put GPON in these names. We can consider changing it
if we ever find a BASE-T SFP which is similarly broken, which in
theory could happen, but it seems to me, base-T PHYs are of better
quality than GPON devices.

> +/* Some optical modules, such as GPON ONT sticks, do not link at 2500base-X

Again, narrow this down:

Some GPON ONT sticks, ...

Please look at all the code you are adding and make it clear from the
comments and naming it only applies to GPON ONT sticks.

And with this is mind, are you making use of the GPON stacks which
have been discussed in the last couple of months? Since this could be
done from user space, should we be putting the workarounds in the user
space part of the stack?

	 Andrew
