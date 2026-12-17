Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493019;
	b=Vi30upauD3mduBh0HRb3rwXco0srU92MQj1lCTCJ3sGzz7xf/t6F+b2WWDCwn5mRVjYi
	 4oOZRETx6XMbv3D+U3S2SBgmZiZo8CtudUpHJCvopQkxLM0wFD8EdkvQOVRNGgrboDhlT
	 v5OFH7G1pdEgToYj1dUcpO9ovlJeZp0WUu5iZAdHXKCTz34c4ANFGPVUYQIAL0qxeO1si
	 WFKneGSDwGYMaF/evS/35ZTXOq+sYlKcV3PESqYN6A2uQ19xJf7N6Qg1SAGgnsFwUt9Hk
	 EUb/GIsYVLO++PW4a1v7wKJubEtDyFcqRwA5+sspSnLUQNKOwEBGbyXPHDMGFa+OkvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493019;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=GT+6stTAGShecyEkd0C+uxl3xxcJkCXCRBQZcWJwofE=;
	b=YBcGbFukRJ5nwBFrPgXv5xmy9R6mejKteM+18BvwEYQQQFf2ake6xJ0HyzHEDMrLJyV3
	 EfEZK8X0jBdRtXWJCCnP/q2smvKf8wMDgDt4Fo1QYyiRJQ99waqH0t8+r+A3lkwys26E5
	 L+x/e1lcbpSCRUtFrRwTWOh5s8A8mJ7RMDf8YUhxdceq6GpVoufFstoatwCN7TH2LLpSx
	 EOqoC/1JdWn3lyvbpsMbySTmJqsDrPu6NEH3OFX/LaGgiTSbvS7rSKJATlXJYLoM+VmnU
	 6vLQSpxpaUQmxwwsNWvhnoYcmxHrTa898SUB61OQT8qK4BPmRwAGpoH8G4aG3UmX+wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vLlrOY62;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FC9606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 07:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1FC9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vLlrOY62
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 08202C072A0;
	Thu, 17 Dec 2026 07:37:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7ADF7604ED;
	Thu, 17 Dec 2026 07:36:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EFB26103C1FFB;
	Thu, 17 Dec 2026 08:36:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797493015; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=GT+6stTAGShecyEkd0C+uxl3xxcJkCXCRBQZcWJwofE=;
	b=vLlrOY62JELBB/8ht7czGdQ4xE96yf/6tZ98qA05Z9EMyX8Z8hV9vFaAOUOUsGjAUseOoL
	rVnoSVFdiBzwvYQm0BplHuLB24G72Qj0sAOXVCt9Q3nINZ5JP4RggRzlJqZpSaBUP+xt7c
	7VmKgn0ODovSeZdeCCFemfdWxopX9GwZOGCwA1woDzoavv9oltDuXSrN5pNZdDhzWLvlWN
	1rNXMnGr++kynex4kyX8qIR3tU0Jot/VwaVz75aSvVZvpy3iKA2hNeS5nTJsk0daycJTD8
	rKm+QFEmwf68vjkXqovU1BOxyPbpbzNArrGwuB+U3KvAAVge+TwvErRAcxCLqA==
Message-ID: <e6bc3cbd-acd1-4c6f-8d9b-03ee3e993f4b@bootlin.com>
Date: Thu, 17 Dec 2026 08:36:48 +0100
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
Subject: Re: [PATCH net-next 2/2] selftests: drv-net: Introduce a selftest for
 ethtool EEE
To: Andrew Lunn <andrew@lunn.ch>
Cc: Jakub Kicinski <kuba@kernel.org>, davem@davemloft.net,
 Willem de Bruijn <willemb@google.com>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Russell King <linux@armlinux.org.uk>, Heiner Kallweit
 <hkallweit1@gmail.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 Florian Fainelli <f.fainelli@gmail.com>, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org
References: <20261210155631.149671-1-maxime.chevallier@bootlin.com>
 <20261210155631.149671-3-maxime.chevallier@bootlin.com>
 <37e6bb37-9cd5-42e7-ae37-541fc4c451e8@lunn.ch>
 <5ceb7e9f-6423-4ce7-ae22-2154cd241db9@bootlin.com>
 <81eff0ba-ec42-47a5-92dd-5f8aca93cfd7@lunn.ch>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <81eff0ba-ec42-47a5-92dd-5f8aca93cfd7@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/17/26 08:33, Andrew Lunn wrote:
>> I was also wondering if we should throw-in some tests that would actually
>> run traffic through the interfaces with LPI on/off on each end, as a poorly
>> configured EEE can also create instabilities, but that would also substantially
>> increase the tests's runtime...
> 
> Is it possible to actually determine if LPI is being signalled? I
> don't think there are any standardised counters we can use.  It seems
> to me actually testing EEE is working is pretty hard. I ideally wanted
> these tests to find the issues being pointed out by review. Review
> cannot actually say EEE works, just that the negotiation looks O.K.

Some drivers report these kind of stats, but we don't have an EEE stats
group :( maybe we should, but for later then

Maxime

