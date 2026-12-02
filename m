Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230347;
	b=KPdhQZU7/3xIoSsFGxoB4HI0MhLaavGmci9hYDO225rZ3bhbi2ZHXR9BUOZHkLOsZMBU
	 iZfPErfkr1/9gIjeVXRuYbGKRpyyoObF9jF7vKzlx7j3uF2MIFP8SROUx3kwUI0zTHC2y
	 ydl4XD8y+b2B6+EGWO01Ror5Pdx7bB72Z3/HIfq+BlysZrn/brzEABf4qQo6Hhp2QvtKu
	 FXb8s75ZUcx3JFhH/tEaGGqlZR+v+qH+UfdzEi7bKx+fjmAKdIScm6OXxZAQlOs7OdtBT
	 zqRYEnlMyWZUx4V9Qwhl1heUBOVQBfrfxabsU5hiOnyjNVt3y3WrVn9oelGKLec8VIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230347;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=n4p4c/Nl+SjIsrDbGSl4Ba5ZX2GhM9FnIHmqw+tg3yw=;
	b=ZbAiSexT4ouPKj7q4uUOTsRNQt9JHPxLp/PjEETgV9U7MkR1nv5Kky1zVIHMOY2P0pr8
	 30y2CuNGpuXWFhzMpbuq9ItvjSpex5s8bildt171y+esVDqWViT8JZrDjqLvyc+NQnjx4
	 yC7PE21gsfrRo1ZxdD9MfOU3XR8CoJeA2cV8e/LSSFXnJCb7uo2K+6tA6u2PS4KbRIUmB
	 Po7iGUxixl4VytRB/FEZrZdGqfezvGwTQ8QNgWxT7U/6dIAs4z/+YnQlA07GCMiQvcNoj
	 oogUnohCyRE8AQbHclaa4CJT5LGIYrpsKVF1oxLqKZudCoKz6GuRtMPiQ7wEqBgrrzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dGyW1WOH;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9EB606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 16:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B9EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dGyW1WOH
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 8E0591A18E5;
	Wed,  2 Dec 2026 16:52:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5968F6075F;
	Wed,  2 Dec 2026 16:52:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5150211EA1C8F;
	Wed, 02 Dec 2026 17:52:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796230339; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=n4p4c/Nl+SjIsrDbGSl4Ba5ZX2GhM9FnIHmqw+tg3yw=;
	b=dGyW1WOHQgbyu/MkxT26aWivz50H7jLgR/XdtoMiGqkSGLe1kzYIQaVV/lB10UbVKLD1cj
	/8OdmNbrdSQ3smI+cjz3TyUyUf8u4mdwo7PPYSRt/sPY24cpEY1suyXjxSEf/YJw/So5FC
	yAtHcMxagkRgLbLbUcnGF3+2ADJpdHHAgQzufPTOzyBelTt0k0oJuIdg31V+xJlqtzhkG4
	nc0uDkVC/ZNKsCvLBsql9tnONdG7TYkPWwyQ1wyFtRnh63xlCxLAfUhthwze9pE05kqQV0
	QZUCtRwRm/z5QienSYnLyLyLzcUcv+EcUztnvleZt1ztgIpit0zgZrZsJvWrfw==
Message-ID: <917cbde0-8fa9-41ac-9991-61e3d82eb2da@bootlin.com>
Date: Wed, 2 Dec 2026 17:52:10 +0100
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
Subject: Re: [PATCH net v2] selftests: drv-net: pause: ensure the link partner
 sees the link when probed
To: Andrew Lunn <andrew@lunn.ch>
Cc: Jakub Kicinski <kuba@kernel.org>, davem@davemloft.net,
 Eric Dumazet <edumazet@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Russell King <linux@armlinux.org.uk>, Shuah Khan
 <skhan@linuxfoundation.org>, Bobby Eshleman <bobbyeshleman@meta.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Breno Leitao <leitao@debian.org>,
 matttbe@kernel.org, thomas.petazzoni@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261128101725.17398-1-maxime.chevallier@bootlin.com>
 <8c278a5e-588f-4b8e-a89b-2dfcafef2e64@lunn.ch>
 <10030baf-4e67-43df-b7bf-f3471c5c96a8@bootlin.com>
 <de504369-b7b4-4713-b553-7d4c5eec0809@lunn.ch>
 <c0004932-913b-4f6a-8de2-17661ca03f3e@bootlin.com>
 <c432fb2c-e551-4a31-bd73-ae59410d9ed8@lunn.ch>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <c432fb2c-e551-4a31-bd73-ae59410d9ed8@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 11/29/26 22:16, Andrew Lunn wrote:
>> True that's a good idea, I could actually wire that up for the CI,
>> I have one such setup I can use with dwmac-socfpga + PCS lynx,
>> and I have some PCIe SFP cards that should support 1000BaseX, I'd
>> say this is a valuable test case to add.
> 
> Cool. That would be great.
> 
> There are also some PCS refactoring patches flying around it would be
> good to have some basic regression testing on. As Russell always
> complained, stmmac has an odd integration of PCS, so if anything is
> going to break it is likely to be stmmac.

It's been running this for a few days, already some interesting findings...

As you guessed, the autoneg is very fast in the fiber case, a few
milliseconds and it seems the Lynx PCS version we have on Socfpga
doesn't latch the link-down as it's supposed to, so we miss the
link flap in the selftest. I need to dig deeper into that.

And also, the peer is an intel card using ixgbe, and the drivers suffers
from the same flow-control oddities as IGB (bad advertising, support and
autoneg handling)...

I'll send all these fixes, then let the runner be part of the CI :)

Maxime
