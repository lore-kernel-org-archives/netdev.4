Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.239.133.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618967;
	b=Y1ZkXwQ5KIemjqd/Ac+8cI1/UmYMvC3TxSLOBxfD3oheyCs+AAUuDf6azmvrseSsLWVp
	 +w9aAK2pwcd8zU7tQDCAGw30LZS08h+6THjBKYU5y3jmDSSOc4uH4+6LvnjLBRJVvsP58
	 r6Z2ur+hKlraM+5ujsblYbkTgSZYOVVUQDmUkzfo7w/0fVEwX2RytOb5iHOMD2exPYviE
	 er/pv2pp+D7xXtittKhD5bMut8kcJ3XXdZpePq0p2rOn+gVNL0LovgZkgkZTR3TJjj/3+
	 diOR0ckrfSbcPcV7U4dyLlP0prlL2irbuKD1QAQB4xxYJSiK38GyWHRo2GkiUd17zHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618967;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authenticated-Id;
	bh=Wig127D1bs8OHd5I+dyznFbTfeqbQc7r8DAavyrxBIY=;
	b=krGcxosTnmNG3hOyAo9vGAaryYjf7bF3cx3Yno3vivbJGj4fTQv+KeaRDX7cuKGeGrvB
	 PMEf0WUA3eWTee/bTJJOFyXcz6DbRg+XeY9b5qx89FvqTv9CDe7HmGDcAvelki7jm0GLw
	 rAwLJtOVmg4pfbVWh53tSrqiGZQFQ9Atgz14s7NOTiTfukz9+ehI6ET/JoAtJnDisiTdH
	 ZEMwb3+CrEgbxwERmSG/2IJYzN0FrJ6D3jK/1+2s7FFqnrlNYQs+/0TSDGC5UwqwsVIM5
	 VDpBQzxczenb2m58AItRns6v0oXQ7B/YilSSv4X3fpwAOPG13xgBXhk1cOIxaNpf9gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kubik.pl;
	spf=pass smtp.mailfrom=kubik.pl;
	arc=none smtp.remote-ip=213.239.133.35
Received: from mail-e702.seohost-mail.eu (mail-e702.seohost-mail.eu [213.239.133.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE39606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CE39606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kubik.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kubik.pl
Received: from static-46-238-236-132.awacom.net ([46.238.236.132] helo=[192.168.8.166])
	by h84.seohost.pl with esmtpa (Exim 4.99.5)
	(envelope-from <piotr@kubik.pl>)
	id 1xecoA-000000059p6-1krJ;
	Fri, 18 Dec 2026 19:35:58 +0100
Message-ID: <37f0ea0b-9ff7-4683-8f73-2a4635fc7918@kubik.pl>
Date: Fri, 18 Dec 2026 19:35:55 +0100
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
From: Piotr Kubik <piotr@kubik.pl>
Subject: Re: [PATCH net-next] net: pse-pd: report searching for a PI that
 waits for a PD
To: Kory Maincent <kory.maincent@bootlin.com>, netdev@vger.kernel.org
Cc: o.rempel@pengutronix.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 daniel@makrotopia.org
References: <20261218161229.3766387-1-piotr@kubik.pl>
 <b34cdc08-9ea6-49d5-b7ab-5ce779e0d7da@bootlin.com>
Content-Language: en-US
In-Reply-To: <b34cdc08-9ea6-49d5-b7ab-5ce779e0d7da@bootlin.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authenticated-Id: piotr@kubik.pl

On 12/18/26 19:14, Kory Maincent wrote:
>> a PI with a PD reports "disabled" after an admin disable and
>> "delivering power" after an admin enable.
> 
> What?

I suspect "what" is about testing part(?) 
I agree it is hard to follow. I will rewrite it to show only what 
the patch changes: 
an admin enabled PI without a PD reported "disabled" before the patch 
and reports "searching" with it.

> The comment is hard to read, or maybe it's because its Friday.
> I think you can drop it, the code is enough to understand it.
> With this you can add my R-by.

Thanks, I was debating whether or not to add it. 
I will drop in v2 and add your Reviewed-by.

Thanks 
/Piotr
