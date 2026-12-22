Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950974;
	b=1AbIcjTmGSbFldU+qHbhev4Ygl2dOFvFI2bIYEpuMJt6gBJKTPaOX4tPOpJTk3cvvr7s
	 qVr3BZb2fs/B+8R86wicjg6EWXYJ4NSxq7bvSzGYlCHd4FUFLv1XNNK9e/vkwZZChPsLL
	 MCTbzO12h6sOZ/2jOoaeqm7nOwpvOxg1wF0I4PIVJtGIoPu3PckiCXhjtIbn3HUkr7SXs
	 a9Bnl9XUSKd/J55PXIJH3z/j+zZQkroSQAIhH2H1eZ+Q8AOwO09ykesCKeatFMlNGAUDZ
	 BgUjzIWhWmWpr98nVN95mS0FEsbEhggQTW3KX6YmEbEquXr1FmgrQNwZbkehc2MpK9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950974;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=23Wyv9TvzycoIZjavmylUKmPROkaUzd+XdyXv+w+UQ4=;
	b=hhkcUIMMe/q5t6qQk8fkFeLkkuLBxHYmbs5ejVo35aBVkK2zUcZcSRKddDnnWG5L8gnn
	 dBfYOv+8fWPUtEtnd5fhZkRif7FQZDMO7Bqs1AyjssV0a36yl3RfAyiop0sooEuh7ItlX
	 r48ufgu9tcor61kW/wkZiXokk9NkdgT4Jjd4vW/aNvM0wxXRQWpdlw131mvvCdI/pFP+M
	 DulI7GI2k3g0dDNLhQAonAaJuXclG5lgx3A8trFOgpMlT4ngyM1jMgnMC0FCai8YQySJ0
	 WwhfYP15xxfqESmDDoKja9mzK3V2l8+0cXZUPU6VMPP3wWY2cULli8LvIs/YpESREjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ev1kkSVZ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=svBAuyRO;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F365606A336
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 14:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F365606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ev1kkSVZ;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=svBAuyRO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797950972;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=23Wyv9TvzycoIZjavmylUKmPROkaUzd+XdyXv+w+UQ4=;
	b=Ev1kkSVZTqcV1RhE2XbWvPLnrtFSGupnYZb644gZjKCMhqH+7LsPtbUVDrOSkBvVfcVFAP
	3fnuipSJVOOUlKBDbMlmH+EoZWqFQWjJXHfpSzWwPkZPy4784S7Ytgq3gk8YrrRC/WiPJu
	tTjJVr5grkWktyekldVdPqO5s3dyH00=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-447-3eUeaHdaO06Z3E_mcqPwAA-1; Tue, 22 Dec 2026 14:49:30 +0000
X-MC-Unique: 3eUeaHdaO06Z3E_mcqPwAA-1
X-Mimecast-MFC-AGG-ID: 3eUeaHdaO06Z3E_mcqPwAA_1797950969
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4effafc7e82so594775f8f.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 06:49:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797950969; x=1798555769; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=23Wyv9TvzycoIZjavmylUKmPROkaUzd+XdyXv+w+UQ4=;
        b=svBAuyROtLyGDGi47SDlGbYvEoLK+m5L+nCTo6PzEwoeB5O59MWcwVGxEl3vCYOdLn
         7EvlbHuOdt1vD6goCYGXsgcXZyelcqblNji3snxnLFX9vFbBMb+b3O3LrrVGTqr1vot6
         52tVIZv5wTH7crd6S5raCTiJGYC2MZpW01Td9LOZpPUFPRmOIWmVnJcVMPSIzMH17WX+
         AK41HwTy2KAabyjGzzKkAgn4UAqAPM3VEiPRWjz7grJ24C7SmGpyyQhykZ82WqTu4+Fu
         7yBRW6LJcx5d1Ejffq1Y/Vbhf85hVbW90o+L9ONBHqSVbX2zmd8LlRva0+ZTNVM2888W
         3rDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950969; x=1798555769;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=23Wyv9TvzycoIZjavmylUKmPROkaUzd+XdyXv+w+UQ4=;
        b=DyFzLkY2ZX5Yg5ZB0tLhfErY6h6Keq4iQJY78/v2pt5fq7epIRZmUa6O5Voovfz8nC
         guYd279O+w+WL3CgrOEWqWzM6Rxt2C7Mw1XH3D9KQQKgdDjJbQIpWBH8b/TsFHOEmGTN
         00QyuOd475DYmWv86Kg9KVzzEoz0zFmSxlS90wYl57Tfa1OCKarB3QpfFLZP/jvEHn3l
         vQ0/L4v5LVCOGg8Pe6S/zjIVWeBatXqLJK9tNJxTd2ZTBpp97p8ZYNp+hYSGhYxkC+Ti
         opV2vU2M4NHkLkiYEHbCdXUivVTFZqv+kgHetthXVj+hEmIgo11I3uM4UifaKokiqPTn
         3bpQ==
X-Forwarded-Encrypted: i=1; AL+hErGpDXwCkUszQJtjyPFGJMjZ3CO7uNSqhzI0auLheDeYNHNzMorKK/OJWgwMfNBKc1dgIsWR3gw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHdVSqCUlwqbsJZeSYTnHQhibD1iBMMh3J7nnAv5m8QGpFSXMf
	I1lt+KBZj6D31nnyWs0QgPOyVEF+9VEHmz8TOocMdnpedKAOJJLvCOksC4M7JzRRq0gVXUqFu+o
	TK/r2CH6NW/GrqHq0v0I/mdiPdD5QSv5GNXttTcWbuLKn1r19cHhTCA4wTw==
X-Gm-Gg: AZFdTZckF13+1ubwnV5cwxlATTtR9KdPgVcUfW8lDvYGsmwiXLMrevYAHka+cw5fK/O
	oP7hxhhlZXr19eSTOwMpZA4IVbO4kMf8mSf/S2RP33SAu3C8P7jHBVB+0B3y/w4TVI/TU0BKP1+
	A3AVKNixqW9FJIzjr+SULDk/3na7Cve0KlOL0EXEPLtaG7BQ2SjjX8rWDLVO/yt3DsoJc6pkvVM
	RCjuR2ZPdshmLhOjoiyIwVTOQWKPKord+V/xHsWSniFZWSRLq+rvqnKUgYobZVd3atl4r4ZXkaA
	uDd3FTJH7kGZDb/BdSLQwIPCYsBh5iP6Ih9lUHRMtFvNJsz9u6t2Drgwm684jyqnga3ubQgzoqM
	CvBrVzjASGBWgDIEjDEP48+R3QJ/zFJhL4hSbaZMhLB/VWZFa34rIk6iM6x1kmIY/XsNMPn3Ri0
	K5L8mxbgBriVhxHwrEf8V1ePen+BHlvafCqNsVQ9xzKioKOp+5Dppc244=
X-Received: by 2002:a05:6000:4387:b0:4ef:f93c:85e8 with SMTP id ffacd0b85a97d-4effbcc81abmr3883691f8f.26.1797950969323;
        Tue, 22 Dec 2026 06:49:29 -0800 (PST)
X-Received: by 2002:a05:6000:4387:b0:4ef:f93c:85e8 with SMTP id ffacd0b85a97d-4effbcc81abmr3883650f8f.26.1797950968806;
        Tue, 22 Dec 2026 06:49:28 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm24897172f8f.23.2026.12.22.06.49.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 06:49:28 -0800 (PST)
Message-ID: <34e774c2-9807-4922-a569-286858575413@redhat.com>
Date: Tue, 22 Dec 2026 15:49:27 +0100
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
Subject: Re: [PATCH net v2 2/3] vlan: fix MTU propagation over macsec
To: xiaolinkui@126.com, sd@queasysnail.net
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 willemb@google.com, shuah@kernel.org, netdev@vger.kernel.org,
 horms@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, xiaolinkui@kylinos.cn,
 netdev-bot+sashiko@kernel.org
References: <20261214100406.2291385-3-xiaolinkui@126.com>
 <179752346228.3147.2240246137327129296@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179752346228.3147.2240246137327129296@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 17:04, netdev-bot+sashiko@kernel.org wrote:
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
> - [Medium] The new guard in vlan_dev_work()
>    (net/8021q/vlan_dev.c:1099-1101), `if (vlandev->mtu > max_mtu &&…
> - [Low] The updated VLAN_WORK_MTU comment in net/8021q/vlan.h:139 reads
>    "clamp mtu to vlan_max_mtu(real_dev)".
> 
> --
> 
> vlan: fix MTU propagation over macsec
> 
> This patch makes vlan_device_event() (NETDEV_CHANGEMTU) and vlan_dev_work()
> (VLAN_WORK_MTU) use vlan_max_mtu(). As a result, a VLAN over macsec is
> clamped to real_dev->mtu - VLAN_HLEN when the lower device shrinks. The
> clamp is skipped when the lower device is macsec and the saturated limit
> is 0.
> 
>> diff --git a/net/8021q/vlan.h b/net/8021q/vlan.h
>> index c23704e2a04b9..a8eae98e11078 100644
>> --- a/net/8021q/vlan.h
>> +++ b/net/8021q/vlan.h
>> @@ -136,7 +136,7 @@ void vlan_filter_drop_vids(struct vlan_info *vlan_info, __be16 proto);
>>   /* netdev_work events propagated from the real device, see vlan_dev_work(). */
>>   enum {
>>   	VLAN_WORK_LINK_STATE	= BIT(0), /* sync up/down with real_dev */
>> -	VLAN_WORK_MTU		= BIT(1), /* clamp mtu to real_dev's */
>> +	VLAN_WORK_MTU		= BIT(1), /* clamp mtu to vlan_max_mtu(real_dev) */
> 
> [Severity: Low]
> This isn't a bug, but the commit message says the comment was updated "to
> match the new behavior". The new comment describes a clamp that always
> happens.
> 
> vlan_dev_work() skips the clamp when vlan_max_mtu(real_dev) is 0 and
> real_dev is a netif_reduces_vlan_mtu() device:
> 
>      (max_mtu || !netif_reduces_vlan_mtu(real_dev))
> 
> Should the comment mention that exception?
> 
>>   	VLAN_WORK_FEATURES	= BIT(2), /* re-inherit real_dev features */
>>   };
>>   
>> diff --git a/net/8021q/vlan_dev.c b/net/8021q/vlan_dev.c
>> index c51a6b9b12560..369aa3cf84e69 100644
>> --- a/net/8021q/vlan_dev.c
>> +++ b/net/8021q/vlan_dev.c
>> @@ -1093,8 +1093,13 @@ static void vlan_dev_work(struct net_device *vlandev, unsigned long events)
>>   		}
>>   	}
>>   
>> -	if ((events & VLAN_WORK_MTU) && vlandev->mtu > real_dev->mtu)
>> -		netif_set_mtu(vlandev, real_dev->mtu);
>> +	if (events & VLAN_WORK_MTU) {
>> +		unsigned int max_mtu = vlan_max_mtu(real_dev);
>> +
>> +		if (vlandev->mtu > max_mtu &&
>> +		    (max_mtu || !netif_reduces_vlan_mtu(real_dev)))
>> +			netif_set_mtu(vlandev, max_mtu);
> 
> [Severity: Medium]
> Does this still leave the state the commit message says it fixes, "the
> VLAN device keeps an MTU that the lower device can no longer carry", when
> the macsec lower device is set to an MTU between 0 and VLAN_HLEN?
> 
> macsec_setup() sets min_mtu = 0, so something like
> "ip link set macsec0 mtu 2" is accepted. vlan_max_mtu() then saturates to
> 0 and netif_reduces_vlan_mtu() returns true. netif_set_mtu() is skipped,
> so a VLAN at 1464 stays at 1464.
> 
> The commit message says there is "no meaningful clamp target" in this
> case. But 0 looks like a valid target. vlan_setup() sets min_mtu = 0, and
> vlan_dev_change_mtu() accepts new_mtu == 0 when vlan_max_mtu() is 0:
> 
> net/8021q/vlan_dev.c:vlan_dev_change_mtu() {
>      ...
> 	if (vlan_max_mtu(real_dev) < new_mtu)
> 		return -ERANGE;
>      ...
> }
> 
> vlan_newlink() already uses 0 for a VLAN created over the same macsec
> device:
> 
> net/8021q/vlan_netlink.c:vlan_newlink() {
>      ...
> 	max_mtu = vlan_max_mtu(real_dev);
> 	if (!tb[IFLA_MTU])
> 		dev->mtu = max_mtu;
>      ...
> }
> 
> The mtu_limit_no_wrap selftest that goes with "vlan: saturate VLAN_HLEN
> subtraction in the MTU limit" expects that.
> 
> So a VLAN created over macsec at MTU 2 gets MTU 0. An existing VLAN whose
> macsec lower device shrinks to MTU 2 keeps 1464, and
> vlan_dev_change_mtu() would reject that value with -ERANGE. Is this
> difference intended?
> 
> Does this also change behavior when the macsec MTU is exactly 0? Before
> this patch, vlan_dev_work() called netif_set_mtu(vlandev, 0) and
> vlan_dev_change_mtu() accepted it, so the VLAN went to 0. With this patch
> the VLAN keeps its old MTU.
> 
> The VLAN MTU never drops below the IPv4/IPv6 minimum, so the IP
> configuration on the VLAN is not torn down. Routes keep pointing at a link
> that silently drops full-size frames.
> 
> vlan_device_event() also has no matching exemption. Every
> NETDEV_CHANGEMTU on the macsec device still schedules VLAN_WORK_MTU, and
> vlan_dev_work() then does nothing with it.
> 
> The later patch "selftests: net: add VLAN over macsec MTU test" does not
> change this. Its mtu_shrink_below_vlan_hlen case asserts that the VLAN MTU
> stays unchanged.
> 
> Would it be simpler to drop the max_mtu/netif_reduces_vlan_mtu() guard and
> always clamp to vlan_max_mtu(real_dev)?
I think the above suggestion makes sense, even just to simplify the code.

Also I'm wondering if it would be simpler/cleaner just raise macvlan min_mtu?!?

/P

