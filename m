Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797714520;
	b=5DyfBCR9l9kiIjSO7vsQ3aF4ZdkqoEbN+HHie2xMZCR9YU7tFght+CSe2zO6NeIJaWx+
	 /bE1ZhLpfpLfxnk0CqJcxSMlZ3YutlNadIGQ4HtblmhZN3oV9rtSIFgFB8pPu/r66rD5I
	 n053xSyky3zc3UnNrXo2esPtGvWwBNKYs9bm4AtgH2t8gfpxvDfk9immc6MfRti6EsFvT
	 nFcwMz4fCVsCG0zhJlv4QPISeC1Y8LMII1YemwvNkR62DhuFAceILHnxr/Ms4RyU4HKy1
	 U3e+9fpZg2ALYg6+CPH7sizHOMFpIYrDa6YCAKOt/N84BD7jZFjpkXnrOUthWjazDlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797714520;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rwvxzNhGlBQ8C42JCHJUbNLGNij1aYhzVbFeDgaQVBY=;
	b=ADXzUalhA/LIzNX1mzxdBJ9ZN0WJJvKDhn/uOsY6ETXUB4aXOoHW4ZM6mjCCkpzMKsyu
	 sNF2xMCd8ymQRjBetwqULhna5udhEI/kd9QP2vA46jwl/yZeDkOx8or2KaJlwvpls4Mq6
	 dAyn0XLuYIMAJGozuFO0DyfyVviRZkfyOpJ+v3OWuNj1W0H24vWl7yXEXGX+wGomMmnT1
	 frHeCFlzFPBHos6EW86IO5COdm1BWC/mTW8P7/bb0WhEolDQiHXYwdck9fktSshXMdLba
	 eQ6Uf2q9vYp4itzPtmxo+sQqWRpSAX6Bfoo96j6wg+JT7pzcb2nfV7YKpQStfr8hFCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C+F3/9m8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1278F606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 21:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+F3/9m8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 420531F000D9;
	Sat, 19 Dec 2026 21:08:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797714519;
	bh=rwvxzNhGlBQ8C42JCHJUbNLGNij1aYhzVbFeDgaQVBY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=C+F3/9m8xbv3frdqFarsHt6xNLLL6cK4bmxuMjHzhOFUc+8syKCgMXw66PDD24utk
	 Fd5OhfmErUeHKyRKlcQ0DdMLXlQIvpb+f1KCJ4eOZS/ouX1h+5U5QXSfnDfqrc7MCo
	 +v/wEi+f9gOtsz6CDxWMDpTSb1tHHkn+ZI0pAdB/qXO+CGn6+ORx23ZBIsbtBvefY1
	 GqFccPTxHjfkf2HczeYfCfJHTBzJGOadx0f7Lsm2eSeUAQnbKFuprXQu9xxWvNKrm8
	 N9SjM+IEZ8xyrBzAQ03hjKG/O4XwHSp5SF9NvTTwQQKOo+kW9ZnPGSumBfSEJ6JDxE
	 5fvlHVOBykipw==
Date: Sat, 19 Dec 2026 13:08:38 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: netdev@vger.kernel.org, Florian Fainelli
 <florian.fainelli@broadcom.com>, Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net-next v2] net: phy: bcm7xxx: add BCM47622 GPHY
 support
Message-ID: <20261219130838.7726b16f@kernel.org>
In-Reply-To: <20261215071917.2814663-1-hjf3108@gmail.com>
References: <20261215071917.2814663-1-hjf3108@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 15:19:16 +0800 Ho Jie Feng wrote:
> Support internal Gigabit PHY of the BCM47622 / BCM6755.

We seem to have an unanswered question here and merge window is upon us
This will have to be reposted after new year, please try to respond in 
a timely fashion.
-- 
pw-bot: defer
