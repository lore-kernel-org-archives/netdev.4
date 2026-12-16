Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418054;
	b=GchYK1WHLl9sC5Zx4ks2ktB+Bpp1g21NM4beHX63AAxOJaGdy3oln6wIzm96+4nEpAZV
	 K3fjApJx37t95UG6l5qDSeEhcCe6RdPtMFoi8u/ruzGX3F+QHY8pg2D+bDBx07xe++ehL
	 1TtbesDd+crXfbTWf4LKeU52xNUBhQGQ4mpZkmcNjEW5Qsdx87oIL9FIYK9ey54Gbmax8
	 /Su4DjywyKz8LrKfNEzvJqam+z/GDsPiqsnddiR6f+RTnV/pQNvtVrWTy0xlRscOgrvpY
	 hJa5AXi8c2t4C80qD1Ezgi7sl+I2EqfRaTikjsmxpZ/InDJvHlDgeNPWtPFe+lvf2iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418054;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=xwqMq6LbMXgg715/Ax/dseXzoIfkblAZ8iuunVg03Ts=;
	b=dLkw6ap/gZ/cymelSYo94XTkQlP9n194IiAmfi2fw/dbYEYw8cq5VAKlt9Jpelo0GKz9
	 vspLmFKezBkKt6bJIckHuqYmk/+Ps5/LXV83Nj2LRAI8oWeGkhUdKyOZBN/le+nrtZrkk
	 22pSDzyemF43OnxkfDLIz1YZ+WJRMsMPRbUKIKjd7RnR8YfHY8dURkHKt4zUovkf2Ppuc
	 CUOKvw54yv7opvyVGV3CIxgVXoja3wuHd3Dm2Ot/z8eBPLZOCb/D7yccB5vey6/fs2nSM
	 vAzjno/spyRg7K+EVvcudKgR/2s8jivj1R8vCsviKuupGB4y110fE1QATf9AKr7+lyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jL1rcVQ0;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF86606A31F;
	Wed, 16 Dec 2026 10:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF86606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jL1rcVQ0
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C8A671A1ADD;
	Wed, 16 Dec 2026 10:47:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 86E1B60887;
	Wed, 16 Dec 2026 10:47:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C0966103C1EB1;
	Wed, 16 Dec 2026 11:47:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797418046; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=xwqMq6LbMXgg715/Ax/dseXzoIfkblAZ8iuunVg03Ts=;
	b=jL1rcVQ0J2oUSMiTiBwoUw5YdEbEbuLnvxTJpIdk+lD6aEuW8ebzsg6K/IBp9lLuR66NFa
	7Zrrsdw4H6Nm+nzYt0zK4mnUAFdZ9XikiqVDk5t8PMGQs3It/6CKyFWfGPYNMr6KlzTZMp
	I8BOlDtRVsIXfeHIdP+jnIX7gjcZWQnwvU4NRp+cXNHiEleu6tblge41t6WRcY4MjwmzVY
	FGABlAgr37i302qlw0q6Chy9aIsGj+SffGVcHtYvMkUZ8u2fgo/uca9H3rBgq+pTXGhEX5
	ATkvapTtPLyTm9s7xxWS7RijHtjnlGEC3p9jW6H6iDXtO6SVqHl4Fo44Tq6VYQ==
Message-ID: <de6ab791-2097-4fad-92e6-a2b7d1216b8a@bootlin.com>
Date: Wed, 16 Dec 2026 11:47:21 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH net-next v3 02/10] net: pse-pd: Add a voltage check to
 avoid integer overflow
To: netdev-bot+sashiko@kernel.org
Cc: o.rempel@pengutronix.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, roman@damex.org,
 maxime.chevallier@bootlin.com, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Phil.Edworthy@addsecure.com, devicetree@vger.kernel.org
References: <20261215-feat_tps23861-v3-2-a6c9edeaf9e8@bootlin.com>
 <179741669528.3136.458640254731130167@kernel.org>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <179741669528.3136.458640254731130167@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/16/26 11:24, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
>> @@ -1976,6 +1986,10 @@ int pse_ethtool_set_pw_limit(struct pse_control *psec,
>>   			       "Error reading PSE voltage");
>>   		return ret;
>>   	}
>> +	if (ret < MIN_PI_UV) {
>> +		NL_SET_ERR_MSG(extack, "Voltage too low");
>> +		return -ERANGE;
>> +	}
>>   	uV = ret;
>>   
>>   	tmp_64 = pw_limit;
> 
> [Severity: Medium]
> Can this message be triggered at will by an unprivileged user?
> 
> pse_pi_ops always sets .get_current_limit, so the regulator core
> exposes the microamps attribute for every PI regulator. That attribute
> is DEVICE_ATTR_RO(microamps), mode 0444. microamps_show() calls
> _regulator_get_current_limit(), which ends up in
> pse_pi_get_current_limit().
> 
> With this patch, every read with a non-zero voltage below MIN_PI_UV
> logs "Voltage too low" through dev_err(). As noted above, pd692x0 and
> si3474 report a per-port measurement. An idle, discharging or
> classifying port can stay in that range for a long time. A loop
> reading /sys/class/regulator/regulator.N/microamps would then flood
> dmesg and the journal, limited only by the speed of the controller
> bus.
> 
> The existing "Voltage null" dev_err() already behaves this way for
> 0 V readings. The new check widens that from a single value to almost
> the whole range below 44 V.
> 
> -ERANGE is already returned to the caller. Would dev_err_ratelimited()
> or dev_dbg() be enough here? The same question applies to the copy in
> pse_pi_set_current_limit(), although that path cannot be reached from
> the read-only sysfs attribute.
> 
> [Severity: Medium]
> Is 44 V the right bound for this check? The uA overflow only happens
> below about 46.5 mV. With MIN_PI_UV set to 44000000, every non-zero
> reading below 44 V now gets -ERANGE. That applies here, in
> pse_pi_get_current_limit() and in pse_pi_set_current_limit().

I think I will rather clamp uA to the max current supported instead.

pw-bot: cr

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

