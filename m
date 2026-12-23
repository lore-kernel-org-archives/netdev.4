Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.99.251.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992970;
	b=V3XlHTR/4KZPy/km7YTlRWUMo+3TYb1C9rJXl+NbQC/RYWItWqBc+VWUINe5V2x+cOun
	 y/4+tgnulDCkG9vLvwl+C2LIz/i8nVejgKkIrEa6YdzLh4WEARDbEo6TAX0bhDvBxDmCj
	 6QTn7iDtrNIe7CBQZRHSGEcoRC+MhKXrI2yE27h1zd6f6R9Zm6l3Jbr/UYIlO+jPi7pxI
	 9aCzK3Iscyd6uNl3dDT4kG/eZ5H3zzyiOxATI2XGtbqjq+Y67S72vyvL0TYVz9nzfP3sy
	 cZTB+kVxdTusu8c+qMPl5ldxyD8pOP0PSVXaphNKKHAzXMfzuP94KH328e1RL7eJJPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992970;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=Pqz7NnQUCb4KPw0S4XQgooFJju+t/Z+H7m6Nvcd081Y=;
	b=GzgarOPha4uBqKXxmNVjjGjQeCIq58UuRybKnWLufqRLtE11nmX2ybpCszyKdMHy98rg
	 2PCMSKRzIlnLfUCiOE96xPdNHd0O3krTi+I9XlO3DIRwWC/zVRIdTz8OGtagkrwpE6z0B
	 5Ea7VKrA/ZyHIsvYKt4/8GCB63hVvENm0hyl/Cl/PrTlyejA3WnGWL1qmv/aGxy+xfosb
	 cySOdWSw2dGtwD3VP+UPi7fGwrpKfaB+PhtGDtMGXhsQPAOXn8haU8njfh9SF7uyFrHgl
	 l0hP8k/1AVLkICTVQ3cq415mx0pqm7eMVOrj+5hNG5ho/jZaQyhoPkK1rR+R31Iehrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fyffe.ca;
	spf=pass smtp.mailfrom=fyffe.ca;
	dkim=pass header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=ooteU3w0;
	arc=none smtp.remote-ip=192.99.251.43
Received: from mail.itperspective.ca (mail.itperspective.ca [192.99.251.43])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7BFA7606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 02:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BFA7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=ooteU3w0
Received: from [10.10.10.117] (bras-base-toroon0569w-grc-50-184-147-187-18.dsl.bell.ca [184.147.187.18])
	by mail.itperspective.ca (Postfix) with ESMTPSA id 858D780069;
	Tue, 22 Dec 2026 21:29:27 -0500 (EST)
Message-ID: <b706cfd9-87f6-4eba-868e-3c4d62d825a3@fyffe.ca>
Date: Tue, 22 Dec 2026 21:29:27 -0500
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
Subject: Re: [PATCH net] r8169: suspend and resume phylink during system sleep
From: Ian Fyffe <kernel@fyffe.ca>
To: Andrew Lunn <andrew@lunn.ch>
Cc: netdev@vger.kernel.org, regressions@lists.linux.dev,
 Heiner Kallweit <hkallweit1@gmail.com>, nic_swsd@realtek.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Russell King <linux@armlinux.org.uk>, Javen Xu <javen_xu@realsil.com.cn>,
 Brian Norris <briannorris@chromium.org>,
 Thorsten Leemhuis <linux@leemhuis.info>
References: <20261218010636.260827-1-kernel@fyffe.ca>
 <369eebcb-ec1c-40df-9be7-d9dcde7b941c@lunn.ch>
 <7f23c675-2fbe-4556-b47e-d6e8ca6daccc@fyffe.ca>
Content-Language: en-US
In-Reply-To: <7f23c675-2fbe-4556-b47e-d6e8ca6daccc@fyffe.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fyffe.ca; s=20180930; t=1797992968; bh=Pqz7NnQUCb4KPw0S4XQgooFJju+t/Z+H7m6Nvcd081Y=; h=Message-ID:Date:MIME-Version:Subject:From:To:Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding; b=ooteU3w0no+Ge3YuMx+xfA7YlHvh34MjSavQdErBRr8beVJpEeMChuaNvPjWZIdjRBFqNSmGOZurr1TXPCJbsWzXMfHYzLXPfBDHfoKg2bHjauZEHmHtku14WUwgL1JnNaVQcRuyfi6vq3ScSVmOafSS9Hh/QSQSL9Ym6qCziR0=

On 12/18/26 11:44 AM, Ian Fyffe wrote:

> In the 100Mbps state ethtool shows both ends still advertising
> 10/100/1000/2500baseT/Full, so the advertisement isn't left reduced.
Hi Andrew,

I was wrong about this. I was going by ethtool which shows phylib's 
copy, not what the PHY is really advertising. Checking with mii-tool 
shows that after resume the PHY only advertises 10Mbps and 100Mbps modes.

So the advertisement is left reduced, as you suspected, but not by 
phy_speed_down(), since WoL is disabled. The PHY seems to lose the 
setting during sleep, and since the phylink conversion nothing calls 
phy_start() on resume to write it back.

v2 (incoming shortly) fixes that. It also does the WoL speed-down before 
stopping the PHY, as pointed out by Sashiko, so with WoL enabled the 
link drops to 10Mbps during sleep.

Ian
