Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495960;
	b=O6sZemAuITJPzDQoHhWbK2z3PAtnxSYuXxmIXrfS/ijonahkDmcL7U3e8UtgOIZHO0xM
	 p3/ZPPg5WT8FAWEbqvDJwlKsGL8HwDnU45AnNDPm0KdPo9DwuJLoOE1BL5jRMBl+uCyvt
	 cgsyvdF9qlAfLotPN+TX2B21FBSd2lH0sEgiJAGvMyUYN8kuWXHU3YDkZ365L9B1teg4j
	 W8ZZ2sMCT8aRe5H38Xi51KkeRxNMALahroFO34Z1xgPehpWCXYCs6nNnKqjSdGtly9hn/
	 Oe4o2tJPDmhww1xI6CplVH7eip3xyuUkl0Ch1wAyAm4lYCq7KNh2FReAk4MH/vTEcmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kikxLikw9LBHD27/G3sK0qqqBR+BILTtYkRSfaUIsyE=;
	b=aaeKAi6gVsGoKVm6GLIrFZT9pmhr1f08+6Yw58ZIMhGHiFuRBHAe1yXbGBREa4/88Sai
	 S+bym4Kl1OqzUGnJ5puG2yEaBC+MSWrcQ4jv8BXi3wn69hxKUOPi01B6748GQ5QGZGTAP
	 zgsPE7gRcS1GWEP0Bccwe4OnP7SBB+h0jDbP6jDiZA02GMrmJQMalleDmbSlg6PqIfQxi
	 Y5OCE3s90jfSgM2pSfHDsaf5IQrw8KF0Rlzz5VAgZKcujayxEPqqUxCYGBoCDb6NP1dW3
	 sNjaCmhi5MpdSvbmWuv60Dz/0WBvRc8x7w1KiE5cI45Q10wI4cfdCvHvAkAfCmoUz1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eJVbU6zZ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 628CD606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 628CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eJVbU6zZ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so3515735e9.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495959; x=1798100759; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kikxLikw9LBHD27/G3sK0qqqBR+BILTtYkRSfaUIsyE=;
        b=eJVbU6zZQbnOOXpyMgVWKLTYlLVT3vsHwfrFkG7a2QvwoM2UEi9DJxetWE83CaxUtG
         AgYzZImWIA/90uIRM9cmNxpsw32joe8IfdRR3Efpf+58TWMfGOLggpNkRQzqQYFPqvGd
         lCWZuqoxwOhNEGqPcI7n0dxeUVr+fbuiTXn4tr8EAbJv7xH7t02cEs3D0SNRMWanVEFb
         BH4bE0bphbL//KRnOSjwEd1FxRAJ1OqJaHl+eoL3tdGnRL/dsYrX0YAWWB7ZPaqtWnVA
         /LKmFavE5/GWNE7YFpTsj/OPt2voPUExq4fePMrARMPsYjv//OKS+AjT3wfeh6KLxgoZ
         AJXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495959; x=1798100759;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kikxLikw9LBHD27/G3sK0qqqBR+BILTtYkRSfaUIsyE=;
        b=iklzonvPFAIn4HsRrE5bQzsidUoUVKaR9glo+5wcOvNIY9eDgnvMYJHmygnuuGUG8F
         O1GW2wAoQbDUe6/60Mdqm4ZMDUZQ9ZJX5//LaEA6vAyUAHk2DYbeJJVfFWfxJHHApzCe
         94iOaWpelI1mXIAAjJJD3wkMnet+N4oSlbiPseSa9mkoL5NIoxHJWprvB8cxzjAfUoRi
         w98YhlSrC/KPr0cj3rGBs8XTdTz/amEuSmubN+D7Aknkd8j0WRDZw6oSs48T9Ahbw3Aw
         mrdMejQkPsVYGdOFa5GGuSgrdr3GYP6NMakEl0J8XRzz5WrT53ViNVfb+OGw9mllVpla
         2dng==
X-Gm-Message-State: AB4q+uEoVC/mHV7MUnMf8oJAft/Tn45+2/RIMRopWa0WgMSfEly5bmcq
	NMR9YoZAkknQ6QhyYapsnsWuZz15ND10FHR9zSASElGxIuHLD5j76MF/
X-Gm-Gg: AZFdTZdlboYOKTWwMndX1KcHS94+KsC1LYP99KofQPTGMBfYTtcudlfmZFJDS2mXMFx
	lzU4K3yYqwakkcn5SIrOGEuRPKogQrBre4ph7j511dVH4mVf3EUZ8sC/s9zm+68if9XinBGpE5n
	0pm8hMdt5dxXddTUTw/HfdLcIbuSdSJnNfhK0PFKbRnt0oGXG1yM2aNFHmN3RVwRo0H6jibgd4H
	kbN333uBieAsQnGuxw2TKzQ47VYqfAev+V2vNnSCcXdLlQdDM7Splz8kD6rbEkpPOEznfcAjNfi
	BPl9x6ZZeTrCLX9KrFIlctywO8+K6HdAavuMwlJWntnjvBEgrqDXz4BmhL2HFYmNKTCfTqnfE9Y
	ak/46Ov94ON4CGTlfF8g/+MYa4TOl8yvOHMgZykl2vfjqkhmNLS9iYD3zU40tO+41PS5Mi5xcrR
	NacL3abqk+A63JfeaHeAj7rYqGTX5z+48sVJyYTSr/y6cYOFwW0+Vg7g1ZlilIW2xEXPF6ctjFM
	fm26vIM7VXRWGYQ4uKu4PLAUEQfwwvPac9C9W+Yc1kPrhvA6V3vCpRLWVwvh4MRFkHHYPbHaiIh
	n9dOhqtp+rwwUVEIMnuRpeVXOeSQaEwnWW1ti18BXE0LGEeFrT1nmqXZoh9cwg2DVj+c7dTwiu9
	UuL8kFlhQvSUf/4u8MMpHWgLCw0DUX/arOwMXMA2wVA==
X-Received: by 2002:a05:600c:8b27:b0:4bd:95c1:1454 with SMTP id 5b1f17b1804b1-4bd9e0b422dmr19059675e9.5.1797495958652;
        Thu, 17 Dec 2026 00:25:58 -0800 (PST)
Received: from [192.168.15.3] (83.8.136.88.ipv4.supernova.orange.pl. [83.8.136.88])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0ebf1df6sm2623047f8f.56.2026.12.17.00.25.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:25:58 -0800 (PST)
Message-ID: <823f9a0e-dd54-405f-9f62-26b9c7180593@gmail.com>
Date: Thu, 17 Dec 2026 09:25:56 +0100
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
Subject: Re: [PATCH net-next V6] net: dsa: b53: prefer CPU port 8 when
 available
To: "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Jonas Gorski <jonas.gorski@gmail.com>
Cc: netdev@vger.kernel.org, Rosen Penev <rosenp@gmail.com>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>
References: <20261216125615.11734-1-zajec5@gmail.com>
Content-Language: en-US
From: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
In-Reply-To: <20261216125615.11734-1-zajec5@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

W dniu 16.12.2026 o 13:56, Rafał Miłecki pisze:
> Port 8 allows using all switch features as in opposite to port 5 (& 7).
> 
> This change may affect devices with multiple Ethernet interfaces &
> multiple CPU ports enabled (like some Northstars). In general, network
> setup refers to non-CPU switch ports (e.g. "wan", "lan1", "lan2").
> Setup may need adjusting if it refers CPU-connected Ethernet interface
> directly (e.g. switching from eth1 to eth0 may be needed).

According to patchwork check [1] my PATCH fails to apply:
Conflicts with pending/net patches (net-next-2026-12-16--15-00): error: patch failed: drivers/net/dsa/b53/b53_common.c:2903 error: drivers/net/dsa/b53/b53_common.c: patch does not apply

I cloned the latest net-next.git [2] (got da33363d4e38) and tried
applying my PATCH – it worked cleanly. Am I missing something?


[1] https://patchwork.kernel.org/project/netdevbpf/patch/20261216125615.11734-1-zajec5@gmail.com/
[2] git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git
