Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553460;
	b=v9mv2DHZhFLJ6KqtTDiJ4CxXVwY3PD/olcvCyWq8trdOw8iGK53JFUeB8W1gqF8ealaT
	 lE2FC2HupGM45yOlG8BO3pgOAgz2Hw0G1kWBn/lO4tOCoBtckDLJNqBMkFDdcGISyVwmB
	 i5QVVXA+xYPhZFwZR+DAGPnyeJtmWAq4DQnQ5qK2Wn+bhstL/b5kFcygl0SEG+nEQgj0X
	 lLCNSFupa5CY9E+0TFZ6FEWbw2WSdUR3bmkHreUUtbQ3fPT8OF49VZGKl+sjIvkmk3YFz
	 WQoh1YZF2DV3mpAOIbDxYL6QLThk45y7EkySlIe6RL7KuvMSUdXIO0dDeCqQ+WeEXxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DFh9xeoc+LUzdGuYDlrPbcR71GRr/yNTL5u4+l+9l5k=;
	b=Om8dyDnZMLtEM48bKcfMCzeWKMKnjUb8SgIhARxCmh+QQI0GN1uIrxW1dRvxQTCaeNTS
	 00Tf8Bk57J4cEOam259osYn0JI8LDGrwfScBRMEiHKQHB208TXVePfZimHZ7A+QduaZ5U
	 VJVU47Pt92Jdb/2BIowunPMnAk0gsKfQjxf0nVq3ZtIAwXC4CEsnbYWeajgRLvM4Up+G1
	 NLAA4+DRcB7UVjdu0EtLfOh3DI3xWjpBqcweionstxwPn6BZkKthiHcqUukpOGzKnbHSy
	 igRiRbVNs4a2i7LcliKtnwiRQSHlnNAPCV4CvsicwJYDG/fR4TJHx4GQKkfHO1VvLWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGtZPiUY;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96BD606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 14:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96BD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGtZPiUY
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso1930062f8f.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 06:10:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553458; x=1799158258; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DFh9xeoc+LUzdGuYDlrPbcR71GRr/yNTL5u4+l+9l5k=;
        b=RGtZPiUYBGIeEMOESfPrYzf45fQTnmmZteW2dVHmQX7J45znP0m983GZ4ThQA0BO2e
         lSLI9xDjItW3bAyQlVD+BR5eSBnj8ena0uFlhyVMkMka9uL8OH5Yg/ROUeR6vmlo9IqC
         mPxjyDw4J7ktgmfmCIA3TcHF/1tLvZ/LebJCAj8XCGZBqtj03GrHU8/zXyLRMsYqp52S
         0b2P0BbB6jBImjUf2wDlDgF9LMGR6csc1KIFQKFge/NRIGdy1Z0wfflBNq0P+5gUkhpZ
         G13dDbn49Nt8tzDMfopZUibjCqr3IAFpmYx7gas9GQ+apwu3D741goZNDnKC2pEZEOvj
         eP3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553458; x=1799158258;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DFh9xeoc+LUzdGuYDlrPbcR71GRr/yNTL5u4+l+9l5k=;
        b=SvqrsvuOSryjvHMQC10El2kApciPzp9mYBBVELX+FwLDjuEkpkux5vtahS/tWxHJIc
         zAcw+IfBxM+bi+BJG4r/588BjwGDEwi6RzExwN8vBAROJNwaa/vUnDlvHLfvhClXJkz+
         iXzUSssZcJFhS1OVL8w9OvUDnchkpTwlPfEFqGq674aWtPdkm+F+DoT5gp7mDdWLzhqK
         xl624yGSykMh9ntBjXLIEAabVoYSMk7bhQaPR93yVBMPHFxCv50XBwKZRsd/twV2fero
         caZJww2Ge8kFOwpwEsBbVPRJwt0NWUTeQPRp1fEvr+bwURxyc06LwzzWlpqXHotmSAIp
         8HMg==
X-Forwarded-Encrypted: i=1; AL+hErFGEsJXDM7k1pBthmP/Rd0W/gV8NZyD8u3wkxAUcmfBryNROgFat8RFYQRmgLGVQioCCXVT6K8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnUKI7c4DiXERKIT80yEjvzJ3ZmRtMrEJD784sR8RseEOzeDeS
	pr8HiXXPrW56ywCXlhNKetYqFjW4WjKnz7+ZDhirgexMtv7t6740TC73
X-Gm-Gg: AZFdTZcPPNSol+USlN624bZpRp4k0lh5CzKEP2gXKY8T4CdE7H0eQn6COu9ssC/0SdZ
	auGGH/8wvXQQ4dotKK+sOR7fPrNDTpJXiJiharPMJoUPgNqAeXQiW/4DJS+InOl9x7WXl3s1t+m
	Hsv85Njh7iqsNtG+S6vA/7NuLUUgfYZlt7t0m72IMmLzcdigfakkFhR+rPxG4yBnOLJ+Eh+O82v
	nJt8k91f4t1JmxuR9O8YBD3i0wa2kE8Ul2R4BUDmW3T+FngouS3b75Tz1DklFPVdFt9Ghj6XK3N
	vu7t9GsPJRmXFm5q6qzOgH5/sHIP4M+2a8tp5pZaAcydzkSMZBylMDQ28mpWW2qwxkmr2zMk0jd
	+OWx25c6PaOSDeaSC+DC/oGW6PFrT2dvABszFOFAh8+NkdC99BB1AoVkzLaHT+YspwrKIZBpqc5
	2ytQD10wTowxy4WFwBp9wWNUu+BGAXWRaejTKfSDWYia4bhbDjBk7OiT9vQdoXQi/OtNwacC5Hl
	5fIs46LlsvQ4upap8bPxDHgLtPql55Xm1R7iP2/PvLQCjQ56erHQMFHB0wLIqOU7S0WqRWsJtoG
	grQwjEj7yVaKo/KP/YtXq3ZVkjQoh1txeKO+/2GeC0z/FuJWY7VC1YD+NeMX
X-Received: by 2002:a05:600c:e554:b0:4bd:c1eb:19a1 with SMTP id 5b1f17b1804b1-4bdcf8cd934mr274955165e9.22.1798553458026;
        Tue, 29 Dec 2026 06:10:58 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm391774205e9.9.2026.12.29.06.10.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 06:10:57 -0800 (PST)
Message-ID: <69986266-09e2-4114-951c-865ba9814156@gmail.com>
Date: Tue, 29 Dec 2026 17:10:56 +0300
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
Subject: Re: [PATCH net] vhost_net: do not busy poll a virtqueue without a
 backend
To: Jakub Kicinski <kuba@kernel.org>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org
References: <20261228140258.290752-1-omermetekaya0@gmail.com>
 <20261228145114.299232ff@kernel.org>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <20261228145114.299232ff@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/29/26 01:51, Jakub Kicinski wrote:
> On Mon, 28 Dec 2026 16:51:19 +0300 Ömer Mete Kaya wrote:
>> Subject: [PATCH net] vhost_net: do not busy poll a virtqueue without a backend
> 
> Please don't tag vhost changes as [net] unless you specify a reason why
> they should go via netdev and not virtio tree.

Okay I thought net.c should go to net like virtio_net.c, thanks for the
info.
