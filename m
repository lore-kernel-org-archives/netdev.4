Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250953;
	b=DZlnnPDbfHoF14z1uHL7fVtUbZIBw3vsV7OXeECUiQHAaJkV/sMFXWfPBwO7CGmeCJpc
	 smzrnhIT/Rp8Uh7rgUZc7ByyaNdVl7q2vFYYmj/xG5GRYypC7JO/CGAGJ6hSKHHS5KAlw
	 KXLWXUC+E7bequCvIEunmc0LCZn0UDtjWhPkoO6sK6yRIUi1w3NJLTboTU3SY980V5asv
	 ER+SJ7Isd97cwQSLBYLneL8yUmCoRTi4F9wpp1hY4YmVOTjYUItWsDxJfuMId/W4sJIab
	 9NkLc/J+jPMSmd9ijsT5+qrbpOObBDAUiALjZmrmPH9VyImQS2RQ6lu+XqZgIJiM3Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250953;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=AjLO+yXuCQYuPTcPaF6bKgen86K64lUt44nP638MZTY=;
	b=dfPHMW4mXORVT0+Z3coJC567z2ndveXpSWzsyocMMHUCQso5L/1eofPW0ZG3lcfwKXMH
	 DRTMeAE9NS4nWtP9HGM8etj1DX9KAdtlvbfjWIiWtPM7jif7Z2Aw3FRrXGaI4LTcvEBbq
	 aAwKMgs2aKwwo5ZT35RdNGExwZupDb9wFEN3d8JkM4iykJ4VH7L3z1wibMDFF7on7bhUx
	 EbMvqd+zEMVYzxMYPt3hAhAhGeegCPK2457A1gEl+1K0FbPtCv5S6EszbCf8YmXA1Clp+
	 8fhM6Zyo0xbxE+PG3fEYMYYBqn4EZvlE+eWXZS2UpgR6+JGzK5E9AqkgfcRSI0iIWXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V0dcKjuB;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XfsuVVtP;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24AED606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 12:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24AED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V0dcKjuB;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XfsuVVtP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797250953;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AjLO+yXuCQYuPTcPaF6bKgen86K64lUt44nP638MZTY=;
	b=V0dcKjuBLVLWO9dmSKefX7Hgb1qDa7HUqeUduDEyzolfuMUoKbZ4Dhg+UbpG0dqfEgmAr5
	9FQ1SkovUqoUI9ONOQn2bUV0HoBw9dEWUzI4pi/r1zeGQQNY+F2KUsi8R4nlwmwDD0zWWI
	7cME1xHtWA7rdKKOx8HR57lURmYbcv4=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-153-o6AU4jsXNECD9fNhddMB-A-1; Mon, 14 Dec 2026 12:22:30 +0000
X-MC-Unique: o6AU4jsXNECD9fNhddMB-A-1
X-Mimecast-MFC-AGG-ID: o6AU4jsXNECD9fNhddMB-A_1797250949
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb818d8dcfso19169905e9.3
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 04:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797250949; x=1797855749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AjLO+yXuCQYuPTcPaF6bKgen86K64lUt44nP638MZTY=;
        b=XfsuVVtPW5lnugBk+0kASPZN/7/xZb0jU/qCKEHnlU55jZrRZgpf3ZEkeFvjTD7NsO
         Yb6k/hk4GB7HfUj50rNA7TXknpgQzedb+1MgWuAD+8WZRXPQZYMRorEMaSr7wT1FAAQz
         VjKd4UquKggGLODknPB0pkAY0i/yk4FdfmaGfGmadsbyWJJxVluzYZB88npgYYmjUkSf
         GkK7WUFjVo4z80KLMA+ahUbB9NyrJtBwyZGe/xvtLtFTh9+o5XyNoE4MlUawV3lnPE9C
         SD+h1tnj5fLByMhJ3wjmqi+8l2KY/+24yBNa6yZjTUDGcWCyFfSN78Kit8vcWvhhyRAW
         8RsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250949; x=1797855749;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AjLO+yXuCQYuPTcPaF6bKgen86K64lUt44nP638MZTY=;
        b=nEtgcKQ2bVLm/GuOn68OMhSczlYPF7994F3rHTJ9//HFJ0yyZMtfXg6L+oQWkeBWPG
         +NHESVssWXHHAiRg+1H4nDz840YU/aOJdNUgQF1Kl1eIlyEPQRTpBKQl17HJSod4JlBO
         kvpyAQFQUKcm8+AOnTAPhY2NdrIlLCFdYXFZgxOT6ZciKQuUyVD4gbVzaCuS4wm0bOWU
         r5ZthtFcP2K1kFvkamFiV0KTJ9vTT1dbM1kyolIO7dLqgIIGXcRkFMZkNJG5QXSS6uZo
         K8qYIjvciy9z5yr9s24uY0MHyKfvaewkVNydWY5X0h96QjcCO6ccmftDWbgI9vdWk9cj
         FXbA==
X-Gm-Message-State: APuU4Z8kp0XJp24gGQfAH+L9GsevQIJNAWf5qqmeIe4Ici//jCscNcVu
	cfgEz2uMetg5S0fRFngUpqOf2lRH76nqBA574fHZ1JWuzO23Sj9TkRPKosmpRfWRRqLPDd2saZW
	46Tcd9j/IwgGlTqazbrYs9j+DqAojUZv9STSF0CZbbMPu+/YoDgn65i2UHg==
X-Gm-Gg: AZFdTZe+VrfXY/wQOqNzLjPauIML8juU2dDUt2aF7Uv57ElzrGaeVmeZzKG/O0ASVo9
	su0vW67NjeCdiUi4YxdifzesvUJRaVJInCtUgG8+Rmk3n7XurBc/WLZV1YUZTiw8z3HnL7LUtT/
	qYVKk6nOzzJ6SAMXTSPE41QQGaoWyxpTHtlTw4PToEb/arnCmD99ebq36dy7O2dWHUBcEugpAeg
	VWWPCsNtAfgNJqVLx4rZYBgGPhiAtIYrZKoKiZUIkvQ62tdkFGOIZ+liwRBbmjSaUb8U8TeDk30
	oVLVFKQGOotRd9AqBDoAcO2YBPHTsVRJ6UbcNnaOXWQAUdJ/YVUGICzWmu707o3V/B01AyCUVv+
	2KlhSEqusoktD+DERGacieI5EMBAxHg2x1ZDX6FdH0ZDPbVbEza+yh1ln48qoUtFRYlYkq8tR+p
	Fw7+BZuh176/+wz82WiXkuBoIxFK1SVZTaisjL2YmBNHn1
X-Received: by 2002:a05:600c:871a:b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bd89173967mr3627555e9.22.1797250949069;
        Mon, 14 Dec 2026 04:22:29 -0800 (PST)
X-Received: by 2002:a05:600c:871a:b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bd89173967mr3627065e9.22.1797250948643;
        Mon, 14 Dec 2026 04:22:28 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc3a45a387sm161262485e9.13.2026.12.14.04.22.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:22:28 -0800 (PST)
Message-ID: <de575c7b-f3b8-4a31-a1dd-4c62a355b137@redhat.com>
Date: Mon, 14 Dec 2026 13:22:27 +0100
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
Subject: Re: [PATCH net-next] net: phy: bcm7xxx: add BCM47622 GPHY support
To: netdev-bot+sashiko@kernel.org, hjf3108@gmail.com
Cc: netdev@vger.kernel.org, florian.fainelli@broadcom.com,
 bcm-kernel-feedback-list@broadcom.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org
References: <20261207045314.623520-1-hjf3108@gmail.com>
 <179674884155.3148.13532702522568636490@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179674884155.3148.13532702522568636490@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/8/26 17:54, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 3
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The new BCM7XXX_28NM_BCA_GPHY entry in
>    drivers/net/phy/bcm7xxx.c uses the shadow-counter statistics path…
> - [Medium] BCM7XXX_28NM_BCA_GPHY sets .resume = genphy_resume, which only
>    clears BMCR_PDOWN.

Please take care of `Medium` sashiko's findings.

/P

