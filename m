Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=145.239.82.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795878299;
	b=sOMhP31BNCogz8OuD84QsVjhdotob4GU6YSfYcZuGrBavmMO9auWOwf1Ht1eDLTTYAIY
	 7F6+BPMHrTvKam5rrgp3qPSYmRLtYV7cWw4fMKHyzeLMTH8jtTrXNuUtMa8HzF6KjBB6f
	 BIE8lD7BFBG0caNP5RPUCfJShVPrIR4fdLS0Ay9zU1knWQEBezsFwtrv0C8/TbAvzNiib
	 xyYFA7ab4ZmloA7IVr4gdiQVFrmn8ViE3++vOapztOS5kqk8Nx9aGJRC1oDWpa7ueMxXS
	 HUa7ksnUEymQ013A3kRaBfhqplxi9yi/R2BbrkIWH60eM2fiSziA2pi0/Jz+6dZcj/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795878299;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:
	 Disposition-Notification-To:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:Sender;
	bh=XQYaC1OGjjaYawwDE0pW25W49/SGHQua3j6bpgylExg=;
	b=sCX0zSCJIEfWgcYq9cZNg0k1uaH4PU/l7uHLtLPutXpVBFVoap9JpWldRe80WLwdKqb2
	 lnS0SxXX4y1DOLJXlYO7UhgwRSjFo+ZFE+8h7L5i4XSLp50tllBSxI36hhZu7MCqEPBUt
	 IGT4wLMaoUB7FEro+r3mBpiyVD5RlkxYz4shivxKYKL82nGwjrN4tjEh7gVeS3ZP+OFyv
	 WvT1sd7aUa7XVPdy9LaWXkqW+Kd+e42pK6y17N8SktSS5PgWesGbqs0bfBOBTeyMUPF94
	 K0XehwIy6qH9TpwCCygr65zRSzNHK4eLquqw0M3znNiV0Uw0Rv7i2ceXZ0YW1TLsD/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=maciej.szmigiero.name;
	spf=pass smtp.mailfrom=vps-ovh.mhejs.net;
	arc=none smtp.remote-ip=145.239.82.108
Received: from vps-ovh.mhejs.net (vps-ovh.mhejs.net [145.239.82.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1675C606A321
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 15:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1675C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=maciej.szmigiero.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vps-ovh.mhejs.net
Received: from MUA
	by vps-ovh.mhejs.net with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.1)
	(envelope-from <mhej@vps-ovh.mhejs.net>)
	id 1xXJyk-00000001Kto-1Qtd;
	Sat, 28 Nov 2026 16:04:42 +0100
Message-ID: <26f19a1f-8f60-4402-afc8-96fe46611998@maciej.szmigiero.name>
Date: Sat, 28 Nov 2026 16:04:37 +0100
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
Subject: Re: [PATCH net v3 2/2] net: wwan: iosm: re-bind the driver when the
 modem rebooted during S3
To: David Westen <davidlwesten@gmail.com>
Cc: netdev@vger.kernel.org, Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Sergey Ryazanov <ryazanov.s.a@gmail.com>,
 Johannes Berg <johannes@sipsolutions.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
References: <20261126194143.32283-1-davidlwesten@gmail.com>
 <20261126194143.32283-3-davidlwesten@gmail.com>
 <fd2a9a0a-106e-467b-acd0-7045410305e3@maciej.szmigiero.name>
 <DN659J3QCZRL.2PU3PICXJW6K9@gmail.com>
From: "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>
Content-Language: en-US, pl-PL
Autocrypt: addr=mail@maciej.szmigiero.name; keydata=
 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
In-Reply-To: <DN659J3QCZRL.2PU3PICXJW6K9@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Sender: mhej@vps-ovh.mhejs.net

On 27.11.2026 17:46, David Westen wrote:
> Hi Maciej,
> 
> Thanks for taking the time to review this again!
> 
> On 27.11.2026 14:49, Maciej S. Szmigiero wrote:
>> That's a much more intrusive change than simply re-binding the driver
>> and to be honest, feels like a hack around various paths in the iosm
>> driver that may be touching a modem that lost its power and then crashed.
> 
> Fair point about the size. The aim was to avoid behavioral changes
> unless the modem rebooted, and, unlike v2, now also avoid possibly
> re-binding on s2idle or opportunistic sleep.
> 
> On my laptop, the order is the other way around: the modem crashes
> during suspend entry, from the FORCE_SLEEP doorbell (which my s2idle
> series removes), and writes CD_READY to the shared memory. Then it
> loses power and boots again during resume. So after resume the modem
> is fine, and only that stale CD_READY says otherwise.

Interesting, I would presume that doing things that crash the modem
should, in principle, be avoided.

However, if the modem loses power or gets hardware-reset anyway during
S3 cycle then it effectively matters very little whether at the point
of that reset it was fully operational or in a crashed state.

> A plain re-bind of the unmodified driver after S3 worked in my tests,
> but those had no port open and wwan0 down; with this patch I also
> tested wwan0 up through the suspend. The checks are there because the
> driver and the modem are out of sync until the re-bind, so the cleanup
> shouldn't wait for replies or send commands the rebooted modem knows
> nothing about. If you prefer the plain re-bind, I'll keep only the
> detection and the re-bind, and test that with a port open and wwan0 up
> before sending v4.

I think for the issue at hand (S3 suspend/resume) currently the cleanest
and less intrusive solution is to unbind/rebind the driver as the
hibernation path already does.

Especially considering there's AFAIK no programming documentation
available for this modem so one can't be certain of possible side effects
of more intrusive changes.

>> Also, wouldn't the problematic things that you describe in your cover
>> letter as happening at modem unbind during suspend also happen without
>> any power transition if the iosm module is simply unloaded from the
>> kernel (presumably with modem still connected)?
> 
> Yes, rmmod and hibernation run the same cleanup, and both problems
> are already in mainline: unbinding with wwan0 up hits the
> use-after-free that patch 1 fixes, and unbinding under traffic lets
> the modem DMA into the freed MUX buffers. I reproduced them with my v2
> patches applied, which leave that part of the cleanup unchanged.
> 
>> If yes, then this new approach is simply papering over bugs in the
>> iosm module cleanup that really should be fixed at some point
>> independently from any suspend/resume transition issues.
> 
> Agreed they need fixing, and I'd like to rework the teardown for
> net-next. But the re-bind doesn't hide them: a modem that lost power
> holds none of the driver's memory, and the remaining races are as
> exposed as with rmmod today.

Sure, the cleanup bugs are still there and would be good to fix these,
regardless whether they can be triggered by unbinding on suspend or
by removing the iosm module.

However, these fixes should go in separate patches from the S3 fix,
maybe even into separate patch series.

> Thanks,
> David

Thanks,
Maciej

