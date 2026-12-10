Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891309;
	b=Vt/7OoD2ev4b4m/UPsxFBaAPUyvq5bcns20RstY5SjCiy2lFlLwc6zgw73j/ayhIc3Tw
	 D0sthXc1Pp/vCW2onQQACKOWQXL3Fe9HIS0XlYRFMS/E2hf37AZk8RkvwO9fKDaL5aovT
	 3Vmzx1jLF0ZDIEWTkIdZJDmT+p/MAWxivP4iZyfso+5vLqJj91dJI69cusRTQCNsdPiu1
	 qZHiFq23xhl8Mo/mesifhp9OfiCVq5fZiEGMVWUvITyWwWWeos1CCpTr31oCVgxp7J1A8
	 EZcaMendlA6j4xF5XBH0hJbStZlGlyLXRMSZYEpfmEoNzkwG7G+7liU8peo4c9E6Vhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891309;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=C5WvOqSafh5AFj1BfynCaFxFeDg7ToJD6yg14+kbggA=;
	b=sGxwnSL7BBp3yrVHRiAHETDI5dIonuSMfkpfNIeiBsOCjA0xMKbVRwsqPwR6nwhM8IHF
	 sFw7ohkXSRwhY8QeMCX7BzVO0Uq/MhlNCoXz742ATm/WAWYfJU8E1KMUdLooN9V5Gz1Bd
	 5UnZf/XC9msTOXcUSYHozZ6F0eQ6aXzQH8RUiWl+3f2qlTuV11k2CJwd7mOsStG3YZJfh
	 QYbN186brH3nCThpf2u0Z2G7CCWOk2JEFYQ9tatI+TyyfI440YmRSOxPvIYiBWLZBfnj7
	 PvkFm/v81j87fqCc/xE8gEeJku9Qpy4DIv75QFWKuJh8WKYxs6wHlCKVJDwyqwJSgmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mKzlNkHw;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 456F4606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:28:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 456F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mKzlNkHw
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 628374E41944;
	Thu, 10 Dec 2026 08:28:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2E6A3604ED;
	Thu, 10 Dec 2026 08:28:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0B5EB11ED18CA;
	Thu, 10 Dec 2026 09:28:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796891306; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=C5WvOqSafh5AFj1BfynCaFxFeDg7ToJD6yg14+kbggA=;
	b=mKzlNkHwZZJaWcN0807K3x4QKtgt1XeVdvmdInzVS0qzxs2rVlkIcRA+mbeLvgUUDBGzuE
	XQXbToYDEUdA7In+pKMVSXKlzB51Kp3bTMz2ERXbBxdyH4prCKEsl5sSZCkm5DRTLM19s+
	wO3X7BOheF4otBllQpgeYjMSq5IjfFHdWXYaj6aZlqL5ZqSWtg2GIY20fv4q+OdcXobHou
	PxBt2617Ei6PbR6MrSN0c9UMPlFQs8PQwOv29qNwf5K9Y7zpys7P3AzlVNMQh1LYruTPzA
	Hfli3aPituS4DUEvPLALJZpceJN+jzHeuEuAccbvmtlSO2ZQgHOcclzMCkprhw==
Message-ID: <f9738396-9933-4df9-8f9b-95e79b84430d@bootlin.com>
Date: Thu, 10 Dec 2026 09:28:16 +0100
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
Subject: Re: [PATCH net-next 1/2] net: stmmac: implement ndo_set_rx_mode_async
 callback
To: netdev-bot+sashiko@kernel.org, lorenzo.bianconi@oss.qualcomm.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, wens@kernel.org, jernej.skrabec@gmail.com,
 samuel@sholland.org, rmk+kernel@armlinux.org.uk, jacob.e.keller@intel.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev
References: <20261207-stmmac-rxc-clock-fix-p0-v1-1-9ae54485710b@oss.qualcomm.com>
 <179686467423.3148.4449783753922969804@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <179686467423.3148.4449783753922969804@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/10/26 02:04, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] Four stmmac ethtool self-tests now fail every time:
>   stmmac_test_hfilt, stmmac_test_pfilt, stmmac_test_mcfilt and…

> [Severity: Medium]
> Does this break the filter tests in stmmac_selftests.c?

Yes it does :

https://minimaxwell.github.io/stmmac-ci/days/2026-12-08/series.html#s-30e572aea5dc-stmmac-selftests

But, that's not a reason to reject this work though. If there's any
issue here, it's the selftests.

[cl|s]ashiko says to use netif_rx_mode_sync() in the selftests, so far
it doesn't seem to be a function used in drivers, but for selftests I'd
say this could be acceptable ?

Lorenzo, can you add a fix for the selftests in this series ?

Maxime

