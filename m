Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320550;
	b=QwSKEp3aCH+GcTpTly/wRxNhxa3jUMpi+5njjmPgC/Uyhm0tNmW8M4IiWIDZKjzzhJ5G
	 2LuybKqcdtACmHl3+y9R7hOllTjm3CtdIwWxHBGho1nJaYNl7GhUOAUrN1PUxWT0Eb5zJ
	 zCzsO4GU3DW6zcLAuK4rhUKziGHBuEItE6EQMEBkdShaG9uJjmrbIZMFwG7rStOSXRp9p
	 9JtDMtRi+hZ1ikIwjZt3mRnowm1uz6TfkvgiqqwSqmzsjv2wMH7cki8fEJSeATiu2O5xI
	 6dc4ZGAXij27y+5fNxTyzqojiXQph0ykegxkUbZwriroSB6zVmYtEcXKtzCjPdKcSNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320550;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=9VBNfk/OR8xNljplGXuk+KCLpdI96lyvwduaBtuKSDk=;
	b=1s3I5fHvTKD1CnNR34+PNZ8X4di32shYGtpg4xuj/HqZhVJeezYaZIfbgP08rWDG9hdp
	 KhAx3wtge4a3nY9+q9muV0Uo6TOxKddzG91MSpdUEnqV/6J02mSPAMUirKUcQzYf4LHO3
	 /hITDZALA3Moi5jRfCo/kTzHLujRXh7QBSCveiX63wNJo9NFv6xClmBkEb5o2u0qLY6Gs
	 ExwoqEM18f5BsjtQmnmcjgnQWB7jKJ3ku8nPPMlZHY0U2Ffe8IwpmPvHi1eoXw1Ium+ea
	 IWNxaTY7HguUwD8+jqxTyb35SjNenUv7yiJZSKKYXOapVFtDoUsDjYBrJxE9XVCPWzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="GXO/DPL4";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F3E9606A326
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 07:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F3E9606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GXO/DPL4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B3AF84E41953;
	Tue, 15 Dec 2026 07:42:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7C56E60080;
	Tue, 15 Dec 2026 07:42:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E0A1E103C19D3;
	Tue, 15 Dec 2026 08:42:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797320545; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=9VBNfk/OR8xNljplGXuk+KCLpdI96lyvwduaBtuKSDk=;
	b=GXO/DPL44+J6QBa4XRNt3tT65bwYm+AzjfwZs2fzDsGDWZA3mxyriUiDCjSNii7gqiF+fJ
	fcsD5z8R5Q2flJkaZnxSFblwypHSZeqf880EQEG/LhMOSPb/htwvex/J//qsIXWURNxGeF
	LOVDzQKAO8V7r0navCauk+rh7hHKfBwUBWPqCfF7G0I+roKsaarGFIrvv16LtR5P34VVem
	jPK5hXj25pqbWdjlLp9klUxais3tjdpq0DToGavErahKHI2mgzXPRzbbb50cZF4RIlhH8K
	lsaLYRayoayzj+tIOO0YO9VWfcKNO7ErO/5oBSblViNghE/hBc468rJL9FckLw==
Message-ID: <85ebeb5e-c8a4-4a8e-8083-4d3ec44720d3@bootlin.com>
Date: Tue, 15 Dec 2026 08:42:13 +0100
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
Subject: Re: [PATCH net-next 02/12] net: phy: Introduce phy_mux, a MII
 multiplexer representation
To: Vladimir Oltean <vladimir.oltean@nxp.com>
Cc: davem@davemloft.net, Andrew Lunn <andrew+netdev@lunn.ch>,
 Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
 Willem de Bruijn <willemb@google.com>, Paolo Abeni <pabeni@redhat.com>,
 Russell King <linux@armlinux.org.uk>, =?UTF-8?Q?Marek_Beh=C3=BAn?=
 <kabel@kernel.org>, Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Gregory Clement <gregory.clement@bootlin.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 thomas.petazzoni@bootlin.com, devicetree@vger.kernel.org,
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 Christophe Leroy <christophe.leroy@csgroup.eu>,
 Herve Codina <herve.codina@bootlin.com>,
 Florian Fainelli <f.fainelli@gmail.com>,
 =?UTF-8?Q?K=C3=B6ry_Maincent?= <kory.maincent@bootlin.com>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 =?UTF-8?Q?Nicol=C3=B2_Veronese?= <nicveronese@gmail.com>,
 Simon Horman <horms@kernel.org>, marcin.s.wojtas@gmail.com,
 Daniel Golle <daniel@makrotopia.org>,
 Dimitri Fedrau <dimitri.fedrau@liebherr.com>,
 Frank Wunderlich <frank.wunderlich@linux.dev>,
 Pietro Ameruoso <p.ameruoso@live.it>, Aleksei Sviridkin <f@lex.la>
References: <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-3-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-3-maxime.chevallier@bootlin.com>
 <ayAX7Ez3dl1UGSiH@lxl00025.wbi.nxp.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <ayAX7Ez3dl1UGSiH@lxl00025.wbi.nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Vladimir,

On 12/14/26 17:28, Vladimir Oltean wrote:

> This isn't really a comment about the code, but I'm preemptively worried
> about a naming clash with the Generic PHY subsystem. A problem which,
> AFAIK, exists there, is that a Generic PHY (like SerDes lane) can be
> connected to one of several consumers in the same SoC. When that is
> addressed, I suspect the "phy_mux" name will also come up there :)
> 
> Could your data structure be renamed mii_mux without losing any of its
> intended scope?

Sure, this would make more sense :) I have no problem with that

Thanks,

Maxime
