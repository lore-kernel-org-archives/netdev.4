Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.99.251.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609235;
	b=5WNmkIgfzjfUK3g4maib56cHSxPFNPuPKZukmdyPhSh4Pals6RPMn80EYKQYnAdtedJN
	 UrRKsHhm1EmMlSNf7s1YywVA4lqi3F+ZvP2hL+xjzXvk43YLQLCRtWgYlmWM4JM50+uPd
	 2Dsk1uWHkL3YgeSMCc2eVQdFBzkiZBclQUIgbqPXnJqLVVpYihb+iM/5uYWvPmaGhVAk4
	 EsEPDXH0zDXS6+bwUA1TTIMHpNkz/PTblVGoBTNQp+X6uVz3MG9b7hBiRTswV1nhUuBtp
	 EmH2sOyTRGpBRFLjzjDlmmJJu7mVq9Zno/qH7syRvAUx8g2tRZf58yfHrD98eQaGBJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609235;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:DKIM-Signature;
	bh=W/x3Y1gAIS+4heRLup+5QRFAGylF66kCVw/MJcGaCic=;
	b=j2Mv2S+E4CFOeb9q1DuwecerVONqHhVmjg0kPspgmoxpi6wltDrExht04u8rJvu6rilK
	 Bc0xHhN9ls5fFyaNJiUuWVSCc13H3H3R+LO/EPUyWbwpOfY9FJf9+kQkuyJ7OsvIHj2zD
	 d1P1ICv5D3Ie/w3U/VijAwxDBA3Nif2q/d9GEdxt2BLBZwC5ci1MtkZDO/CKcnxTV9sDJ
	 UK5CePUP1ooLG2nqA7/kXzc1yre3+ZHeJeaZcoljZL7hozyFDHsGp0nryYLrMSaY6Z9wp
	 BjJEL9lW/u0mGWxtE0CAYG8mkSGufDU4rz861pgpwZd3S9cuRVxc3usR+ANLOviNGvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fyffe.ca;
	spf=pass smtp.mailfrom=fyffe.ca;
	dkim=pass header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=ZCwOqubi;
	arc=none smtp.remote-ip=192.99.251.43
Received: from mail.itperspective.ca (mail.itperspective.ca [192.99.251.43])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CADB3606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CADB3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=ZCwOqubi
Received: from [10.10.10.117] (bras-base-toroon0569w-grc-50-184-147-187-18.dsl.bell.ca [184.147.187.18])
	by mail.itperspective.ca (Postfix) with ESMTPSA id 219157FF71;
	Fri, 18 Dec 2026 10:53:51 -0500 (EST)
Message-ID: <402f576b-0119-482c-ab3a-1936a5b963d7@fyffe.ca>
Date: Fri, 18 Dec 2026 10:53:29 -0500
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
From: Ian Fyffe <kernel@fyffe.ca>
Subject: Re: [PATCH net] r8169: suspend and resume phylink during system sleep
To: Thorsten Leemhuis <regressions@leemhuis.info>, netdev@vger.kernel.org,
 regressions@lists.linux.dev
Cc: Heiner Kallweit <hkallweit1@gmail.com>, nic_swsd@realtek.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Russell King <linux@armlinux.org.uk>, Javen Xu <javen_xu@realsil.com.cn>,
 Brian Norris <briannorris@chromium.org>
References: <20261218010636.260827-1-kernel@fyffe.ca>
 <678d13a2-3e70-4e50-a7c7-c0dd4dab469b@leemhuis.info>
Content-Language: en-US
In-Reply-To: <678d13a2-3e70-4e50-a7c7-c0dd4dab469b@leemhuis.info>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fyffe.ca; s=20180930; t=1797609233; bh=W/x3Y1gAIS+4heRLup+5QRFAGylF66kCVw/MJcGaCic=; h=Message-ID:Date:MIME-Version:From:Subject:To:Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding; b=ZCwOqubiAvcaGuhRNcTGJBFigDOxGFRBCZBA5vDR7Ztm6wBjao4uYOVBiXvWinHLijOXOdhK/kE5k2QhpXYuAQsBR+7Lcv1H31BgzziWb2f3nyHO0TrUJQv1BW7Mr9yGvMfzO4utfFEeQPAeRgJ9awHcoPXBoYEi7i4Jd4MNpPo=


On 12/18/26 1:30 AM, Thorsten Leemhuis wrote:

> A fix for that culprit that sounds related was posted by Brian and
> merged for net-next; does it solve your problem as well, or is your
> problem a completely or partially different one?
> 
> r8169: convert to runtime PM autosuspend and drop runtime_idle
> https://lore.kernel.org/all/20261201115920.net-next.2.I545ce58606cd838e64ebecc272cf6fe982729d69@changeid/

Hi Thorsten,

It's a different problem. Brian's two patches only change runtime PM.

They don't touch rtl8169_suspend() or rtl8169_resume(), and in net-next
phylink is still only stopped and started from rtl8169_close() and
rtl_open(). So phylink keeps running across system sleep, which is what
my patch fixes.

To be sure, I tested net-next (d3b2e59b3), which includes both of
Brian's patches on the affected machine. After suspend to RAM with
WoL disabled the link again came back at 100Mbps with no link change
logged.

I've also applied my patch to net-next and the link comes back cleanly
at 2.5G with no warnings.

Ian
