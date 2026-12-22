Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942035;
	b=DJfEWvUUoBwCe4jbzJouYLb6CkHuojlWm+AjHAIQQHXZ+jw++b+QKUquawj+GdMeOy3R
	 yrwI8xAWim/61T/ZWnAQnohR6mHf2fSMV4GnaL5rW2wKoEV0uOxxk5N0MzhaRqTDR5/gL
	 oOOa+AWG5asvF4F9cMSN5vHvhIiZtavINn2TTMzZCgtGIaXaNjJteoKSgy6PPHszSRSox
	 PPEqieSsBt7rAVArxZjlFAZ6+KHuc5POY/PURk2CwA8morvTUq4K8Bl1VTDG1OLTSDnLs
	 gTzwjW+fe07zClJ1j4ySP0xSAw7JHNYUwXDmWh/++PVCTHKpAjqgX+f6E7EmlnUKaeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942035;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=W9+uqZZfs7+cPo0HKs+D8S4F2LUhyMtTz3H6A79418c=;
	b=dlmLbNYkWsyul80BGOKwjqKi8pYa2bFn5v5V9Zks0rzpRIR1TABon6B9bvv4aqgsC3bY
	 ZRc6rPCM3sJLUzBaedEjv2k18ijngHsp6gPte0tT5Sp3ZaOyWmDy5/sea08EJ0F8QegZf
	 oRjyYr49jn2EDrZIpMAmWSA7GLRFtroHLW9S4xyegsBaaTLdO1WE9am1dCWBJ+2RS7CIy
	 SQ1PJGmnBt1Us1PxKW95zNn1okIQ8C/4MdX2SzUJ/DA7ZDIp8/yHuJkokIuCp7N0SVOT6
	 cSTsRUBfrNKAXWVbgEvaki2yA5h1R7N2wPRftmJN9+rHOJ9lL0E9m8uU4uSc11pFbnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fbQorVo0;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=A+LCvIij;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770BC606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 12:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 770BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fbQorVo0;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=A+LCvIij
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797942033;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W9+uqZZfs7+cPo0HKs+D8S4F2LUhyMtTz3H6A79418c=;
	b=fbQorVo01KLDklGnZWbyTwUvrp3DlwB+C2SmlXhzNzb4bBNxzUwzmxfRSB8Mb7PWeCvwYz
	xivf+I0AipeuADvLfNEh26HFn+aNlBTkdEQ6oR2/BvVJ6ZJrH3ShvRcTttWQmChBNsLGKl
	UEREO1RTlKRmM5hxxcEnAcDYKWGkaJg=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-1-jd4y-1NfMNiCKc6KkFbcDQ-1; Tue, 22 Dec 2026 12:20:31 +0000
X-MC-Unique: jd4y-1NfMNiCKc6KkFbcDQ-1
X-Mimecast-MFC-AGG-ID: jd4y-1NfMNiCKc6KkFbcDQ_1797942030
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4effafc7e82so468105f8f.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 04:20:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797942030; x=1798546830; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W9+uqZZfs7+cPo0HKs+D8S4F2LUhyMtTz3H6A79418c=;
        b=A+LCvIijUyW1aP9Q/PVR5qqbkPoVw/yh9vp72oJ55IoIUl6L5KEoa0c89FVIsx1kBr
         5fon/qWK9jawEcUbP2YLO7q+sp6Bm1wr8jKQ/6XbrVMRNPG8lGZyvvbfHGtFqBuVkexK
         HhIrIq+2ddACrJK+ruPp3Px89AxMewVbDkXCuMm1ueR0S1IrvYF0Cd2oxWCQF0urqLui
         +vdXDo+I5hNW4ivRP8xQj4vFpd2ha3nyOUHISzHCGg1gj/y1xl46mGd/T94fi7Qu3tid
         9l8XMrZ0QAhtaPnYaCzKUchCHtPIqD5NwkGX9J9lAioiIhnmJq7x2+gTQGqI4DE7x+W8
         QS+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942030; x=1798546830;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W9+uqZZfs7+cPo0HKs+D8S4F2LUhyMtTz3H6A79418c=;
        b=Nt1USMh/xqn4y/UQ/OPtyWKz3CODIHo7maHd6GwdYOlt2EK45YSRrM6jroUpCi75gA
         Gj5rGHHgkBTArZO/NcNCx5jCnjveaJkWOoa07ovd5Mek4TabiFw3Xy6rzLyClvCokiAF
         GY2HEc2Dq2+FcZXjPbpqKI9SUrRkNEZOu+s9LJKOgPDgCPQs5rzYR+HwpczrUZUt5OEw
         4AGTZzr/JO59s2ArImudhJUEKOcd17QZvBkIWRV3PGHVbCYMj/90bIkPvg0zY9Rq1MUm
         BD0wPbEiElj8cX5/yI2YBM6aPFgHWhEsr7YnRrV/zWgcR2vTeV5KBin8cEbINXsMAdZt
         sWXg==
X-Forwarded-Encrypted: i=1; AL+hErGlVvOR2bJY9ChGV943v5HYwOcijuIDVE54yBxNmPNe4/Woz8fRD0GzpxFF9fSaxLz0uyHr5PI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCi9l0cISZIght4aBOANynoV9ZHTSu1h5mB8Ih6KvWwdkm2jCA
	De5tyFKQ+bBoLmEXd0K6vu1fXdXkMJfckXa0+E2YegYBjGlL13UcQA4wptfxvtlabUlOMurdDU7
	gZ5QUR/B4qd73Gs7bRte69UOBHRpx7nCcFDwBpvRO+RlBxM7Z49KIfWVgqg==
X-Gm-Gg: AZFdTZfDCLs/PteS9GL3m7A6RLCsFHtG9+cmyofob3wDg/DAu+36v6w8IiEuC/Nf3gU
	FSGHuu4yfBxPofM1IeYXeooBBdlkDbpGE8L/l78nxruuDlrIX0uBH2yp7ciS1LEX07exnXcULoc
	PCeRkfN6Xgf2e+oe60PNl1B5/7bxx1DxYRYm4riwDDrbDQxWzrumYCtD+D13OU1w9+mYNwFFFlz
	hrkjKU1qdMeN/56gacyLkyW6lG464tZfjDhsq6dCFVUCMhg2i7NGhw5Lh/9WcztAcOL2tvOOEr4
	1WQHtzNvwiq31pNQhWyXC0wMOk0Mpl/Zj1y4TyHcoGhoPMTgMmif9Im3i6F0oacBteBDD4jVw1M
	2JrdHScU712D99Qy6vkT5VSQIJzLDSz7Apx34WJKLFAMmaI1g2k0h07XcJ/I+Kd6E8koro0ZBMu
	uKTBW6suD5VUbWJ6ADdS47kPF4WnY7ZEswWiLJ5mQtJ15EEprv4X4ny84=
X-Received: by 2002:a05:600c:1d02:b0:4bd:d20f:7991 with SMTP id 5b1f17b1804b1-4bdd20f7c8dmr26858695e9.2.1797942030179;
        Tue, 22 Dec 2026 04:20:30 -0800 (PST)
X-Received: by 2002:a05:600c:1d02:b0:4bd:d20f:7991 with SMTP id 5b1f17b1804b1-4bdd20f7c8dmr26858085e9.2.1797942029694;
        Tue, 22 Dec 2026 04:20:29 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93fdsm300628045e9.4.2026.12.22.04.20.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:20:27 -0800 (PST)
Message-ID: <11710a70-f8dc-40e5-889f-dfab98e670ae@redhat.com>
Date: Tue, 22 Dec 2026 13:20:26 +0100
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
Subject: Re: [PATCH net 2/6] net: mscc: ocelot: walk all ports of a bridged
 LAG and pass on errors
To: netdev-bot+sashiko@kernel.org, koralilgun@gmail.com
Cc: vladimir.oltean@nxp.com, UNGLinuxDriver@microchip.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 andrew+netdev@lunn.ch, alexandre.belloni@bootlin.com, ioana.ciornei@nxp.com,
 netdev@vger.kernel.org, koral.ilgun@adtran.com
References: <20261213194301.3216915-3-koralilgun@gmail.com>
 <179742509108.3136.5864907896040940346@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179742509108.3136.5864907896040940346@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/16/26 13:44, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 3 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The new predicate ocelot_netdevice_offloads_lag(lower, dev)
>    (priv->port.bond == dev, ocelot_net.c:1554) does not do what the…
> - [High] In the nested-LAG case, this patch adds a join-error path that
>    leaves the earlier ports half-joined, with nothing that ever cleans…
> - [High] The patch makes every port of a LAG run
>    ocelot_netdevice_bridge_leave() when the LAG leaves a bridge.
> - [Medium] ocelot: unrolled-back bridge join on later switchdev notifier
>    failure
All the above look relevant and IMHO should be addressed.

/P
