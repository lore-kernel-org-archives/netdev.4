Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828144;
	b=RsDy4eFYOMv9i1myWGgkyytIeIhDgJwEolDIhzlslIhIqCbweXI1mr8NcnVpIq2o2DBP
	 OZnU8VyJrbXd8eP8q8f6micsa0aTvPnyv3zYNJloMjdGbBo3MtoFfwMdeiQpdgzoFH9ik
	 7yTkZakWHNXs/YgCW9tML3VA+CP7aEf6gPAyAHOmHlBImzFU31LhTeQajYhoBbP9jVstJ
	 SKufK3XkmZJCgqwtr4cfWllT9Y1pjeNTnV92VJ+3v9i1Wby2PBza8t0LeA/KD1cu3ZP+N
	 z0y0XCPKAUUPMVZQaJKGtZCert3H3LzTnPMZb6xZuMv86D3mBFwqctmMlBvOcfJ5duQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828144;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=r3od83KtckBRnEw8YWrDXi86naB34bJKKb1HJQ6ix8M=;
	b=4KBnGTo7dx8fcIo8bsnxBOwChj/bBmjgvrriwiKXMAx4yOJLkvnL58qh/GbeHpOuT7io
	 klFcQkX7E1cv5sBCF0dy5iWXBjUNyXLlWVzeiUBSswB5G1d9SiYZxch5cgx+15yx1n3+M
	 Z6vHCYm7ldj1/c0Tg3iuEGzCvbhnny5NCcIuKGHkz6kJ9rUOJ2XMgOErBzreCVwXSNdHA
	 by57HyZNwHsq6dYdjVhhKDKZJCSGWev0NTlYlrFor218oJKi34jfU+DWg9RT8fE6q8ge/
	 2bZy3GBKAmvMUqSytfSK2cHFDDzqkIjHuw5Xn5jVzbnodoCKCym7QjjPq9rgdlULzTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hNIHXaf2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="g4m/miUp";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D6E606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 14:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0D6E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hNIHXaf2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=g4m/miUp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796828143;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r3od83KtckBRnEw8YWrDXi86naB34bJKKb1HJQ6ix8M=;
	b=hNIHXaf2kxA8vTNBhpfpCEAUmLOkX2EdgvKvw23raOyyEWPdZrmIukU26JSrgGBxnOyTtv
	BKAYG0xsrb/M1TBT+1Srh3ptktlzTbRyFmb+JsvRDioyrTYdw7zTLz5o1QWe/nZK0KkyTQ
	TdbZTDs02ZeH6yvjpfwkpL/lnoQ0fHI=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-395-pu_b9i_cOuWHGvWmDdAIAA-1; Wed, 9 Dec 2026 14:55:41 +0000
X-MC-Unique: pu_b9i_cOuWHGvWmDdAIAA-1
X-Mimecast-MFC-AGG-ID: pu_b9i_cOuWHGvWmDdAIAA_1796828140
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a20e41008cso7712215e9.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 06:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796828140; x=1797432940; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r3od83KtckBRnEw8YWrDXi86naB34bJKKb1HJQ6ix8M=;
        b=g4m/miUp6SQG3c2QeEc1zhIEAZKEWMBcFwl8J5E39dmKxLkFu0JcnKoSxM4Js5wbIZ
         8P5FcutIJVfIXnhzCstrEU0gZyVH7e94aVMY+/cK7jfa7kZwn9O1dtH/V1z4JDnAwUls
         Fd0raZ6DwHnXDqkh3+fevwTZ4meiRBpuKonoblCeZ2dI40MdK71WmIPKUgoyCfYpJOJ9
         h0TRRiK4y+SP5vZ5h9wR7RKYkoqEybP/Jv2x/9inVJr6WhjNWbfOXlBsSCxyOZr4LUMs
         fkjR/+RZbvyfleu+z1INz8iA3El/IIQwgwxJaGnwVLXsrmEghdWKLj4kFpjVRMWX/8BM
         BDSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828140; x=1797432940;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r3od83KtckBRnEw8YWrDXi86naB34bJKKb1HJQ6ix8M=;
        b=ALHxEovd03zGp90yGoUi1id7kafS/0bXEsvow1+ryNPLmOJSXRXw5REDsh5XHjR5nS
         05OBKRF7FZg/cZ872fDCt1/IsxlL2kWcKiYyiK7Xy6BqR2CgHec42c5iNXUT59J+woZw
         lt2Y4MTRZ9Lgv2ZcolxTDV2wZoCykm8t66cXbUcJ0GI+CN9OpqMhgb/ZHapS8pAerftv
         CGbO2UE8fA1vqglfSTtMFMj1Z200DHWcpFE9kSDnziXcXf0LzlV6xUbnIwt5QSOyKLOF
         RRmebOWzcGFmsxBIfdsb8RnsKBN56TrtHNQl99t8jIqJ0oSeyxREWrT3ngCkMsfYyvbd
         yNxA==
X-Forwarded-Encrypted: i=1; AL+hErE+er6KS7e8rR5hj0CbxzkhM+9JocWtdSEAqdEKACzj6vm46zOOA7+djp6SmzQmqn/s4vD6isQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YRn63oFPZLriEpR2Li1+d6rwKFOalJm7dqh8Kyufk86OlpxUF
	kYUXC4/dlPPVDlJSr9EmvLwk4yQinm3/nQtw5GL3eZnPZ3lSsXYqMZhcZ58dd5JpQlsCo+gR2+H
	79B7kF4gzCm/DN3fCxo5kyTsjAsU+9zNCoNrB2zJYpAWROjssWv2/WJCmZw==
X-Gm-Gg: AZFdTZdbnwpknOchn8zGooi6A/JC2eUINr5dQ/Kh/10QN3UeRUGRp5sVxnOSu6Jhiya
	eEYYPS9ROdyeeOXV6j6+Jih3dQ5Mn+NZMTLZ1nbKDR534/xpQhUXLcgAC2ML1BkJB+UFRG1MVuN
	I3s/DGGii8abZd+qKUADiPI7wAezGYbR+aqqbVO/8HBUeuKEVpko+gjdQKK8XHNeyyn3IKgvNmk
	cvPT10OSo/jAcdUrrIXsVqHh9c3TDrXUxZ/9ga6CPSQyxEnkPNNIZaSWbTmN8im7K5RkcsUwnAo
	DxdlnIbBpa6HY8TFuJSUJcXSyIyOH224HDi2PtyRUeTgNQJxcxkFZZZBJ9EZWuhvfhgWTIlfR4I
	eLN6DIaGVgpLM2SHzSzmfuZh41R15PV0ORWFdjPqamo3k8EM721NjFSjSjE5k/xXbH5Uv76eKGm
	nzMGUzJPMTsAAHTed+6WwBQTQ5NVPVprcNOlhW4wg6H5Y=
X-Received: by 2002:a05:600c:4694:b0:4bb:ac6c:de67 with SMTP id 5b1f17b1804b1-4bc0ed24d49mr57680475e9.14.1796828139836;
        Wed, 09 Dec 2026 06:55:39 -0800 (PST)
X-Received: by 2002:a05:600c:4694:b0:4bb:ac6c:de67 with SMTP id 5b1f17b1804b1-4bc0ed24d49mr57679975e9.14.1796828139336;
        Wed, 09 Dec 2026 06:55:39 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02867144csm6932557f8f.22.2026.12.09.06.55.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:55:38 -0800 (PST)
Message-ID: <aac8f12f-88d9-40ac-80f9-3d4a18f6e8b7@redhat.com>
Date: Wed, 9 Dec 2026 15:55:37 +0100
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
Subject: Re: [PATCH net-next v2 5/7] net: dsa: microchip: ksz9477: do not
 learn addresses on the CPU port
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: netdev-bot+sashiko@kernel.org, o.rempel@pengutronix.de,
 woojung.huh@microchip.com, andrew@lunn.ch, willemb@google.com,
 f.fainelli@gmail.com, kernel@pengutronix.de, idosch@nvidia.com,
 razor@blackwall.org, daniel@makrotopia.org, bridge@lists.linux.dev,
 UNGLinuxDriver@microchip.com, edumazet@kernel.org, horms@kernel.org,
 netdev@vger.kernel.org, kuba@kernel.org, olteanv@gmail.com,
 davem@davemloft.net
References: <20261201-ksz-stp-link-local-v2-5-5dd1201d67c6@pengutronix.de>
 <179638565405.3146.5813472222670938710@kernel.org>
 <93ed92ea-e840-45fd-9006-5d71c4c70e1d@redhat.com>
 <20261209-falcon-of-uncanny-resistance-ef5e41-mkl@pengutronix.de>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261209-falcon-of-uncanny-resistance-ef5e41-mkl@pengutronix.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/9/26 12:51, Marc Kleine-Budde wrote:
> On 09.12.2026 12:14:37, Paolo Abeni wrote:
>> On 12/4/26 13:00, netdev-bot+sashiko@kernel.org wrote:
>>> Thank you for your contribution! Sashiko AI review found 4 potential
>>> issue(s) to consider.
>>>
>>> Critical: 0 · High: 0 · Medium: 1 · Low: 3
>>>
>>> If you believe none of the issues are legitimate, please reply to each
>>> issue of Medium severity or higher and explain why the AI is wrong.
>>> If any of them are legitimate and you plan to respin, please let patchwork
>>> know by including "pw-bot: cr" as a separate line at the end of your reply
>>> (one such reply per series is enough).
>>>
>>> - [Medium] This patch adds a new refusal path to ksz9477_hsr_join()
>>>     (drivers/net/dsa/microchip/ksz9477.c:1959-1965).
>> The above looks like material for a follow-up to me, not blocking
>> this series.
>>
>> @Oleksij: please note that you are expected to handle/reply to
>> sashiko nipa comments.
> 
> FYI: Oleksij already left the office for End-of-Year vacation :)
Thanks for the head-up

/me is green with envy :-P
