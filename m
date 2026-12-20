Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802687;
	b=CDskkPHx/vYvHtzYb96zmXmaABv9zBxZbcT7XPV4UP6pzzYxn2/JHtQPxvDJO1wpVYC6
	 rQG9hSXCLIJQ6GZpPKr0cADzKz5OEQLIPVqyoDLy4FAWe8DsXXwUmQSAbInQJdY5VKnke
	 J5C0FJ+O3P+PFpyigy55wf4XyjvkaRUtRMkwZO0gZ1q+OwAcU7yHByJvAYg/HuwDyIb7/
	 5SrUDsPOXlaOTMn6mQs70mId0Od9f0EW7EZv08b3w8gRlzvbQEqOtFRX/jpf/gtIgSUTi
	 yuPdD4t4wmFRcxI1bcHBqvrNzgB7Rf3m8kNs5Z66WDpTCme3xtiQ8Ljq0s6wfXAhUfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802687;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=/UQ83bZgOfgqoTiSoUGrHdF/apzE3RpXfUZP4gX9BCw=;
	b=ZrjJ2GnL/L+ZdOpF0/y/lt4PkLWk5NX6wAsJQsAs86Ipy57g7uOu5QaYa8gPigeVUCwD
	 7yh94kPcGjKc3vUiLoH8FxIHBWL1RuFS+V+qIOtM7+VzfjYFwkgykJN/1ARMsCEO+DXla
	 seUWSFBlHnaRUntkYPt524CjzV8Hgp/PFo5NZN08QVmOmlS8F3Ws+bPyCSkjWI4c/TV4a
	 YWfaycxKYuyQyBIdFeWEJHEy1lgAOajrMMBgXNInkr7hqTLSPD61/jqKFZO/cIp8l/kOI
	 oBWrS1gdbaEbUfA0/0Uznh0w3yCn0+c24CRCmScmidpRqet6lWj5MLX6HTsYV/cpNYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhOFEi8u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86548606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 21:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhOFEi8u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4663F1F000DA;
	Sun, 20 Dec 2026 21:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797802687;
	bh=/UQ83bZgOfgqoTiSoUGrHdF/apzE3RpXfUZP4gX9BCw=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=OhOFEi8uMU1riS7sSZPvjtaEZWRb1K77SgAQYIir2bPjfpDUR99kps0psFUhlmI1T
	 rPGp5hpqF4+Ue2qQBNOXKVjThLhsDo3a2BpLemt0wNyMwpe/7t69AOq0Erjt2J8m0/
	 NniH3li1nSLVxT0AtaQtdGiah21BLrkqmAPsdiVJwz7QRcTCWS2+gs7bdUHFGl14la
	 APTHReLYKECuwAdNO6PZqyHA3Pq7pccNY1Pn8XybWS9sRJb0GTjfWjeUfqjBYZ6qF8
	 bJpi2UVdMBrZ/0/TwcDb5yHi/ocBz1+vMs2T9ypgSplGuVrEcEBsuJkEWrNa2w88A6
	 FMDDj/ZO4vF+Q==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 6B55C198003A;
	Sun, 20 Dec 2026 16:38:04 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Sun, 20 Dec 2026 16:38:04 -0500
X-ME-Sender: <xms:uUooa0207jN7OJQg6FjELOVI3TqBApprO4KP0qza-IFzYcRpR-Px8Q>
    <xme:uUooa57GKmsyd0lPtY10xFBqmKadw78cn_cpRN542ocFpuJc4cWDiiPiPOyO1ExPu
    -Q5NBgGefVg-6A8hTQruhpRF56ItmHndslPnPFimz2zJxYDAroAryc>
X-ME-Proxy-Cause: dmFkZTFXh79XpEBnbDxqmxpUyuL8btda1Phx9yM2AjI//h78qu8GyktNyzntZB8MqWbDI9
    C9eKlwWjx9Jpgi/NdzhYM446FMh+hShIQP0Dq9recLynIq7UdpDPVZZZDNW8t/ShdAOfz6
    otFREtKC7p2Qg7pLto825MGNPALTPy/ArPYYDXcKFG+QMXqIbZIS7WYZPSrZMJlezkseRf
    ksyEEcS2TnupPTHXccFOOOPByp4+0P+wuSmRc+lQIeAU7YSMrTEKbO+/ZoGmsTeGedVwbM
    00M5i5WyQaagDcfIbuyoe4H9fKBDYG/9qO/xAdkUKFrhkIRd8yNVWzxGpZxVVcJBWOpuGC
    ByMtzu8jvO+AaQv+Dgqp5498EtyIwdxvQA5qc7GVUfVcsFXqywbly/M20IvfG8AvQ20iWt
    3AyibnozBApfQIeNZVSZHD1eOnKByR4FoHfnoyPOgH4GbBq7L4XyjHR0EobHR6YGQZC9uY
    LVuKitQ7MAYoL8xq95ramhsSLGxvBZTwARxhlbRMyLqusCJbGigfGq0fVG0SzNGLyeNQ8X
    UltlkvUQ8Hrp7qwzAemriBLIp4egdsAwjpjZqTZbLXdHABDVQAzTh7JqgyQxF9aew7uQSi
    v3hbfCtX5MQhlKMzCacq5ov9vWVKXRsG79RWXaZeSQ57vizJ+ioGQ/1QuiyA
X-ME-Proxy: <xmx:vEooa70aWJCgeiGsxgDMKfAClzIKbH1nAjY382qZGp51MsD2xqY4dw>
    <xmx:vEooa2oXkaFyUJNZLePUplwjIUjsdnuN1Ad8p0GtfApb54EVbzLRbQ>
    <xmx:vEooawVtLhu_DmtZO4rm4lTPZoYXZRnI5YoKPfL1wei3zWPaIzaFpA>
    <xmx:vEooa3rqx08k0zuJAknsUOAyRYZfb0g1JJSFNPV6Txrcbnn5y_6JZQ>
    <xmx:vEooa_BJXuWCIMe_8NXMi9cLWLRXTMMzDnMdQsBIfbWptJXVVfUFj3_p>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id D50902F8005A; Sun, 20 Dec 2026 16:38:01 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A3ULhegf_uu7
Date: Sun, 20 Dec 2026 22:37:00 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: "Jakub Kicinski" <kuba@kernel.org>
Cc: "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "Andrew Lunn" <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>,
 "Willem de Bruijn" <willemb@google.com>, linux-mips@vger.kernel.org
Message-Id: <809093a3-318a-481a-aa2e-ba81c0405d9a@app.fastmail.com>
In-Reply-To: <20261220080203.6892aec0@kernel.org>
References: <20261218180147.6721-1-kaloz@kernel.org>
 <20261220080203.6892aec0@kernel.org>
Subject: Re: [PATCH net-next v4 00/14] net: sgi: ioc3-eth: error reset, locking and DMA
 fixes
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Jakub,

On Sun, Dec 20, 2026, at 17:02, Jakub Kicinski wrote:
> On Fri, 18 Dec 2026 19:01:33 +0100 Imre Kaloz wrote:
>> When the reset in the error interrupt fails to allocate RX buffers, the
>> handler goes on to process TX completions on the emptied ring (1), the
>> old RX buffers are freed again at close (2), and the queue keeps
>> feeding the dead TX ring (9).
>
> Looks like there's a conversation going on and I need to wrap up our PR
> Please resend after the merge window.

Will do, and thank you for applying the two IP35 changes.

I know the old drivers cost review time out of proportion to their
users. The next version takes Andrew's suggestion and moves ioc3-eth
to phylink and NAPI, which replaces most of the code the review tools
kept finding old issues in, so only six fixes remain in front of the
conversion. I hope that makes it a lighter read.


Thanks,
Imre
