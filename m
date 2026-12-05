Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435265;
	b=jQyh3rhl6+8BRIi0H+/yuu1w/n4alRfqTpyNgqFj97F3VQ1oRi8hPRUJ3dKO0j2XtDUw
	 KPIJx5SvpiEdqg+5CldUsNB1LwRn5KXUqCwxFo5c6PjH1VgyWesFv4caWapUjhdO90pbX
	 KHiE1of2urDH/GfF5WELBLRQtx7+o8Dg4V0pkrFTNYRtTMWuEVkvVzCdlSuK6E2VIiPsf
	 0n1hXl3HiCyrUamhiMloWQrVhZwUF81A/Cuxg8Fw2GxcwtcGny8eugZJ5C6rIXTC0UogM
	 0nO/3rYhbwLiNuRqSf4Djiw5DrAytCGdxj5ofywVgnfmQUTWawsYVLN/rRvP++gQlGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435265;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:Date:
	 X-Works-Smtp-Source:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=rKfU8XQNfE8TZX99x/CbLhrgYeUECO9zZo+rAtrscLQ=;
	b=kqNboczgBcKFaprjTWHVQKXCmHa62d+iogbx53pg9whpfWvsvlYTCiJ8l/6zWu+mRNZ/
	 rKDpQTM9wF62yWd45DrmiHWSUbDqHekedxmEQuFtY0cbak585ERnyz9yLsGkfBWDjmpZv
	 JgVNFgqSYn8xllXsTvapCRnBtyuzV216qTvZ9BNSdi8EL6MLKMla+Z83LsAtq3Escxcxi
	 Bg3d8ZmNR+xulb8p9xlAD6HJdbIN3mWgjHloBTOo+4a6EkNeSKMT/LXu19q0HatPjFl/7
	 eY1/9p/QB/IrbSV+ZpjT09b0NBIdj5K1UeDN14KaywL8/f3czzEIJtEwZgKD0bpXP6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=t3vbsn25;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=gqHqJUZ5;
	arc=none smtp.remote-ip=125.209.209.78
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC4D606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 01:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEC4D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=t3vbsn25;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=gqHqJUZ5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435262;
	bh=rKfU8XQNfE8TZX99x/CbLhrgYeUECO9zZo+rAtrscLQ=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=t3vbsn25ws41zwRj8WgqsBVXF/Hgun2X6jcYiqWsuMzc9vSf4jNlAoRxahR7D8CIp
	 4OTOq/oTbZs/JPFAObIUGNYzUs9SbBGch78nm7aMbiTB3IiDzHje8hWUa5buMcWJEr
	 yQCK4jrKa4SQEzdyKar/X30euvYupbRFX0R8nEWIIueV52+ogUpjLPsuJ/T/V8EWbl
	 33GJBJJ4CrRQEnn+mWI3rW41q0p+NGUDi+cLlb9Vlz7txwm4dCxOn1qBsJ2a2WzCvC
	 Rg0DpOwgYsWNFWkr8VkCSxG5sJY5nyVrlGGMC5SyI0J3mo5iDNVILZaqnOaUeoXWrY
	 o0e2iai7kBtfw==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id pfFxA0r0S1a6RWA6K3nANw
  for <netdev@vger.kernel.org>;
  Sat, 05 Dec 2026 01:47:42 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435262; bh=rKfU8XQNfE8TZX99x/CbLhrgYeUECO9zZo+rAtrscLQ=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=gqHqJUZ5B3pP79cfqvKqg563ZzHvDx8AIBWx4PXdrNYff9WLLyr5FX/PHV+zcXMfx
	 VVBEheQfQf+zm+ORX1bp1zc+gUBW2XturvIgv2PM2ld1PbsgsmIfZQQaOAxLE49M35
	 UvzYsB2ZfdGprXFf64BV12wlvtXUKpmB3NTj7bvHafmFIe1w9L7+O1YalJQqVF+9OE
	 lU2H09isBEJ/EUCmMt13UfyNT4zkdoVWkq309BQa5ziZPJ099fUrh3C6I58sbhUGFH
	 g+lr/JXjz5vdF60uP1d5LVjH+5I0ExLnFoDgl64az9m7HOHxRJjzK5yArVV26EvOsG
	 JEBNjfyBNRDww==
X-Session-ID: CYt3VxaDQJa59FyPr0Hrlg
X-Works-Send-Opt: wdbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAuqjAuraAvqKAU/FokYjHmm
Date: Sat, 05 Dec 2026 10:47:42 +0900
X-Works-Smtp-Source: sqnmFAMlFqJZ+HmZFo2Z+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id CYt3VxaDQJa59FyPr0Hrlg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 01:47:42 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>,
 David S. Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Kalpan Jani <kalpan.jani@mpiricsoftware.com>,
 MPTCP CI <wpasupplicant.patchew@gmail.com>, netdev@vger.kernel.org,
 mptcp@lists.linux.dev
Subject: Re: [PATCH net] mptcp: pm: preserve the port when removing ID 0
In-Reply-To: <d021e6e0-1c96-40f0-8aca-e6096761eb85@kernel.org>
References: <179633974213.577499.3953204420789445318@skku.edu>
 <d021e6e0-1c96-40f0-8aca-e6096761eb85@kernel.org>
Message-ID: <179643157808.1720724.7878838225779958071@skku.edu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 12:05:09PM +0100, Matthieu Baerts wrote:
> I think the root cause of your issue is there: an ID 0 ADD_ADDR
> shouldn't be announced with a port
>
> Could that help for your case?

Yes. Your changes address the root cause by keeping a nonzero-port endpoint
from being reclassified as ID 0 and by normalizing the MPC endpoint lookups.
My patch instead makes removal tolerate a port-specific ID 0 entry that
should not have been created.

I will rework v2 around your approach and run the full MPTCP selftest and
packetdrill suites in addition to the reproducer.

pw-bot: cr
