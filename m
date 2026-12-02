Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796243554;
	b=e+XjyAMziJDSkfsWC+KZC3k5ydHmOHigHjp27iMOTkcKljfADO0/eqkc/NQT/5cSPHwO
	 hoYi8HD50nek1b215lrz+9EitQkXTqwDvWPpwbCE3eMSJ2gdW/wcU4m2To31U4gCjkUQF
	 giIeaxrIIV/e0jCOvdhj+HD6heAMHK8HGsa/6SzOidnkg0oAbbB9BUVpP2Wk/9VdWiBLp
	 qWYqbcOAkM7v+niauwcrE5kKX6vUVbBWJKC/8pPs5c+6rTYhzNR4OZF27wqaGaCetaROk
	 ZV/qkDLUGAi9pa8BCt9ak4VqntHeaIcZ/246xeLUDKSI0H8F/aWRVGLA3U6joltBt+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zjWyryaS7kTaHGzfsR+Zm06XtI37IM61CPwA0zA37fE=;
	b=Z5dEKHqnYAeeo9rQL2wikVFpcUPabzCtrXq834Z7dwctVXQdaePx0NnIXii/cCSuAZxs
	 I2UavuxodTaGQBZLUhvFwouK0/wttrRnGqEvxrF3oSHlTQmSgexITMCS87jXv1FSpFCAb
	 jN9naHVwCvc56SOYVuCIfEUzksOJ8SfzWyJnd+zB6unmi+91ndf3I+TlIP396qJjUdZdQ
	 xk0i0ZQ/2sG5CPyZsoNw9iePVB/eNstpV+vZBcCBB+Gf+9s6j6ci/BxZk98w3OVLaKh/p
	 mW4fOFDua3jXdvOmh5lGFJxRgvkc8y93S9H7HQbWevQpTcg81ciWLUXcufviBzg5fJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ugBxu/TB";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30200606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 20:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30200606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ugBxu/TB
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so139784265e9.3
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 12:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796243551; x=1796848351; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zjWyryaS7kTaHGzfsR+Zm06XtI37IM61CPwA0zA37fE=;
        b=ugBxu/TBnP8IFFIzRSxOjdqGKGo3Fejumi+42zG8HIC/umK7VbMTqyxuVHqn2VtIuL
         M70RrDZuweeMVL1hmCSAJmm6+54FV3xLlLRLfFfPekueg1wbvajKcRWDqsAOVrgOkUnL
         jeeiG1mwLi+0dFH5EgyuWeduwkIPRpUS69vgAbXkD5TaR0DR5ih+ymlZP1Zbz9NZaZim
         5aQ4cz6JZN8gQZEqnZmEIBOb1/ot0Y+3PbqUzVP9N2VglEYaauTNfquHR7QyCC81M4Tw
         MORsxof+vDIEozFCZSwlQgpRIfNQ+cIDS2HkBZ19xzE1+p1oSyWDTY2/Cwwtw/Jo4fmM
         4OQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796243551; x=1796848351;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zjWyryaS7kTaHGzfsR+Zm06XtI37IM61CPwA0zA37fE=;
        b=lHTs97XjdIU8DtsDOwf9IOqOy6TbM4nIlZzkPw3PJVbvg4PQCWpUrl+7nGIH1teG5P
         U0xO02+h8e6olAzP8Z0ELQ51MPibMt9DB/YTCjxhx9u0//pg/FzZDCy49+CRU5L/Kqhi
         NnS6lFy/xZMH4Qzp2P9kFp4PNCYpmUBHHv/8XXVjU9ISEEC4fq4JFegZcC/CzTC5miMK
         2O86PiT/d18DyquMgxO239LTczV8yASms9EJ5SdF4K3GOfVBystAvqm4VJbMkoJTM0ui
         Utt/zHf4LxA+kxqMgFe00vEg00MaYBycMyqpHdOiG3ofWEp8gfsNHaGp1aOrDktk7XVH
         Yfig==
X-Gm-Message-State: APuU4Z/yRK9LKBdSQaEsWfwnuFIwPE4BMD4byla03mEYS2bwHFYFyZYy
	cGdHDBR+GHFcEjfq9MJuqy8oSAWJeM1jFaMykx2jF99BKBcPS58ANboz
X-Gm-Gg: AZFdTZcNaAWEpBPTWwSOx0P0XtM8tphGb30ScgOoOPU/77QLeZx3XuRBS0GXgMCdzYd
	S9EBoY161YnKQmVlD2n5DxBN+u1gDjru7QD2YI2VA2Oj6zNrqpkeVuGhVUO6wQl23ZD4krkpTIQ
	twrLsQDYRpsCimd5pnAv0i61QyiqhObO6EaMM2eCUrWhyOFiKpgFslnwQdFF0P6cOOhvsBehFvG
	o0I0VL4XER8GuuuGnGQ/G5aKVS8PXHaCkWyklg4/rcsY7B0m16N6VBg6J1xNj2yoLUuccg3h1aE
	t28ZG8CEzUoUvwYOffq4BI4j1jjd5rlMSAcZuciGGHKi1RBiN3i2HZozpnNW95CL3PKIDnLLRa9
	p4v/jev3xpjPEio+wgFFxmDy/ZCfVHH8SHb+EH1wk18CKyhGDUbzha4+VZ+NzLPhhHYGVX/pp1j
	KKX5f36RmjgNOv+t4to8d68sA+3edIXYuU+UvvLwd/Ueh8VvIQi/Ck1G9bxo8iEZl8OpAEWJ39E
	zYUT6sFIwHEEULMq9ihyRXqqItw+siT68Xy3dTeozNV2PbThpyiI3+9rALmkV3RBGWzosMPs2bv
	bd/yh1+wxLgEKjkMhXt5s3FEqpyawuwtjh1X3kSlYjxPz8XMhZd0OnmNEhW6NYWSZhQtvPJCdN9
	HCMDfARNJIU4pEys=
X-Received: by 2002:a05:600c:4584:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bb8881fbd2mr824550095e9.28.1796243551413;
        Wed, 02 Dec 2026 12:32:31 -0800 (PST)
Received: from [192.168.15.3] (83.8.143.7.ipv4.supernova.orange.pl. [83.8.143.7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm14302805e9.11.2026.12.02.12.32.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 12:32:31 -0800 (PST)
Message-ID: <0d4b60e7-8e75-4419-a790-1c4b7069ffcb@gmail.com>
Date: Wed, 2 Dec 2026 21:32:29 +0100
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
Subject: Re: [PATCH net-next V4] net: dsa: b53: prefer CPU port 8 for
 Northstar devices
To: Florian Fainelli <florian.fainelli@broadcom.com>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, Jonas Gorski <jonas.gorski@gmail.com>
Cc: netdev@vger.kernel.org, Rosen Penev <rosenp@gmail.com>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>
References: <20261202103450.24657-1-zajec5@gmail.com>
 <c7984fbb-fb37-4eb5-818b-14f11a709d3f@broadcom.com>
Content-Language: en-US
From: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
In-Reply-To: <c7984fbb-fb37-4eb5-818b-14f11a709d3f@broadcom.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

W dniu 2.12.2026 o 21:13, Florian Fainelli pisze:
> On 12/2/26 02:34, Rafał Miłecki wrote:
>> From: Rafał Miłecki <rafal@milecki.pl>
>>
>> Port 8 allows using all switch features as in opposite to ports 5 and 7.
>>
>> Signed-off-by: Rafał Miłecki <rafal@milecki.pl>
>> ---
>> V4: Add check for NULL pointer
>>
>>   drivers/net/dsa/b53/b53_common.c | 27 +++++++++++++++++++++++++++
>>   1 file changed, 27 insertions(+)
>>
>> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
>> index ee2d27732c0c..53625090131e 100644
>> --- a/drivers/net/dsa/b53/b53_common.c
>> +++ b/drivers/net/dsa/b53/b53_common.c
>> @@ -758,6 +758,32 @@ void b53_disable_port(struct dsa_switch *ds, int port)
>>   }
>>   EXPORT_SYMBOL(b53_disable_port);
>> +static struct dsa_port *b53_preferred_default_local_cpu_port(struct dsa_switch *ds)
>> +{
>> +    struct b53_device *dev = ds->priv;
>> +    struct dsa_port *cpu_dp;
>> +
>> +    /*
>> +     * Northstar SoCs devices have 3 Ethernet controllers and 3 CPU ports:
>> +     * 5 (IMP1), 7, 8 (IMP0). This design was meant for dual IMP setups when
>> +     * WAN traffic goes to port 5 and LAN traffic goes to port 8.
>> +     *
>> +     * While all 3 ports support Broadcom header, ports 5 and 7 have their
>> +     * limitations. Features that relay on trapping to CPU (e.g. EAP, STP)
>> +     * won't work when using those as CPU ones.
> 
> typo: s/relay/rely/
> 
>> +     *
>> +     * Prefer CPU port 8 if available.
>> +     */
>> +    if (is5301x(dev)) {
> 
> Appreciate you want to be somewhat conservative here but the list is much longer, in fact, we should probably implement this by exception, the norm is to use port 8, and the exception is to use another one.

I'm just not really familiar with other hardware supported by b53.

Are you aware of any devices that this logic shouldn't be applied to?
