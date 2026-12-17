Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530835;
	b=aMtQrOW0pmOgWicjsHGCTAnWyRC8hNOpaZTjTgGFz+J2/5Py8evdN/kRYrijCUlOEnDt
	 S/7uGBBPH9utW9uP07rvhy48mddQ8IJjLUHNbT1/Zt2WY6ZE+zMc7QJiQp+Z45OLz+IzP
	 nFsnB65onzmOjO9dJ6J2oyyn+U8h2DT+eXEKc4+SpZgKofDPU+cMIk4VoYDTDg1v+Ab7m
	 U6UPxeJvjo2XCkq8VvQhTSntilht7GCL/nZffS5pjTV4XpBJtwiRxX81OAXlQKkbDm2s/
	 a7/S0mS6fzPn5piM2g7lh4CPpOSdtBeYMn4nMBaWJQ/tqhYRC2OXqIJF9HfUilMykJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530835;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=7rzFOGQXKHMaqT/im/rAh5VxdHcNhpRUqZZTco7cjeo=;
	b=ARYsvtcOgB2dJMooutpRoUeaYoJesSA/7dJpWiRqWdllH5EFv/LjqZa7Ipm2uKsBTUc3
	 LUfM2SDUEKJrevctxqowfiLQfyH0NCUZgfbS8CWwKinPLaIX8kJiH2h10nfHYDlpFlOKB
	 5o3VHWeGvPrgoqk2bJY8dKbJjZ8GlfwJk4wn5/SjZcewNOQ3QeniI7ISMSHK0Zlx82oHf
	 uAfcIfEjEaa0taOMS+zTReLQwRc98+kkCwqqQ4xGKQ3osngBkqoJiCQxYljX40wWLKMmb
	 pYJvelKXaRTTqIr0Qyrr3qkY1BaIvhc3wi8YSU04/saoNwB2cvU9Umvz/gCFNP80xVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=V76+ZdZK;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97707606A333
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97707606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=V76+ZdZK
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 3EE081A1B08;
	Thu, 17 Dec 2026 18:07:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0979E60439;
	Thu, 17 Dec 2026 18:07:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 078E4103C1126;
	Thu, 17 Dec 2026 19:07:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797530828; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7rzFOGQXKHMaqT/im/rAh5VxdHcNhpRUqZZTco7cjeo=;
	b=V76+ZdZKY1DptK3Iq/uLKle9wKQc9MbI/Q0hu6a46NLGD6sc5S+BqlOdAT83Yr0i9dFOKE
	H3R2oSd093+JFq6SrvTpkpmq0fI8jcnUs+eEm5/Qx7xwipKV5tRbuh+SDnset89G/OXbyz
	2AhxwPK2wfzz779oC8yUmzsIDHd+AWdhujVflloPiMuLDuA1e1yG7m2PGt3OfIbmkOIYjo
	jHKkd0/3g39bmImxfaGCcwwWJoqSAYP5unX+UKNfQQYkezp+xXZ+qsJ18z/1OdcBfoVZLe
	wW7+h/lz6XTBlcyAe/f8/2LafnkR5dokMOwVxxj+CCFLMGanCI9PR6bonn7nPA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Wong Steve <shyckless@gmail.com>
Cc: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>,
  alex.aring@gmail.com,  linux-wpan@vger.kernel.org,  pabeni@redhat.com,
  edumazet@kernel.org,  andrew+netdev@lunn.ch,  davem@davemloft.net,
  linux-kernel@vger.kernel.org,  michael.hennerich@analog.com,
  horms@kernel.org,  netdev@vger.kernel.org,  kuba@kernel.org
Subject: Re: [PATCH wpan v2 3/3] mac802154: Hold the RTNL while the scan
 worker restarts the device
In-Reply-To: <CA+X8SdgWyTycCPU849SSQKJpWiboEQfDJZ5V+BJj--cD6=oEXA@mail.gmail.com>
	(Wong Steve's message of "Fri, 18 Dec 2026 01:56:10 +0800")
References: <20261214-wpan-v2-0-c4688fefa57a@gmail.com>
	<20261214-wpan-v2-3-c4688fefa57a@gmail.com>
	<87bj6l9tr1.fsf@bootlin.com>
	<CA+X8SdiyX-zGXcr0CL3aq22jyZXbN-=1UZ1OQAA5JEPi=LcUow@mail.gmail.com>
	<874iccdjbz.fsf@bootlin.com>
	<CA+X8SdgWyTycCPU849SSQKJpWiboEQfDJZ5V+BJj--cD6=oEXA@mail.gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 19:07:01 +0100
Message-ID: <8733rvdbne.fsf@bootlin.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

On 18/12/2026 at 01:56:10 +08, Wong Steve <shyckless@gmail.com> wrote:

>  Hi Miqu=C3=A8l,
>
>   Fair enough, I'll drop 3/3.

You can try another approach maybe, but this requires a wide human
understanding of the problem.

>   1/3 and 2/3 don't depend on it. Can they be applied as they are, or
>   should I resend them as a v3 without 3/3?

Please resend.

Thanks,
Miqu=C3=A8l
