Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980916;
	b=Mg4Ou7+lG/rv2j+mSkD9YtnHJQTYgxCnqKpvGLHbk+6od/j3SeP6IpDG0kgwtUrV7/lS
	 hZF70md1byfzwgUfTZWTICdAbsXFddgUEWu3elwJq4AtZLX+BMSlqCwKeCQMwTAfNN2kc
	 1Z1zrMIewRtMTRuDzEBjRmdtD0Sx1iueICPsxluQvoOjvi7CkEjO/XNhmiWcG+Na9rr4e
	 SPnBtdwjp1pcc6TQt3kM7+TlH5/H8MSqDZvaxfbbkYaUu7ZhjaMK0P4TfBgZ3JZyUUCzu
	 u864fG1bNL2/VarYR4PEJlByVSP9kLUxh4QeoEW9VCpIkfY/M02P5UEOsUFXYHFzufg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=n04k5CE2vpTyATnFwg3BwSC0KSoygt4zRiC4ZrSNveY=;
	b=M03+r+85+wMG9Q9FG2WTRTbg3hi+y/3XbrcyHuDqoFoVX9kdeXNTUFcGCLYjFX4rQ3kP
	 con4koM4eqD9/awWH8U8bs0NDXfdqu7GEDhrf94NnWaf+A5IfoEhgPYVjudW1B1xt6CuJ
	 E+hGTze1h5/OU/mLp5FRMElrajHwVGHZ0lMASH5SPzlaUnQO9lBX4T8R2GLWiyx/hf6rD
	 7fyRHDq8I4bnTplX7Ukn7DFInqI9s64uiJOySdnSnCGWMDQu1HjmTQkdoeO6Aj2FGzX4j
	 pxEjmiNxyRcUKTJWNSmhf4fXSPWUDDDNNpjqEbSOzrKgsmCKQCZh07V2ootnpxyikpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PZb39m/W";
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19256606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19256606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PZb39m/W
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e62bd929acso283287b3a.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980915; x=1797585715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n04k5CE2vpTyATnFwg3BwSC0KSoygt4zRiC4ZrSNveY=;
        b=PZb39m/WACB8+/NcgdzYmiYbDeJA4nEe97buNNVZ7qz64ut0JmhCaHAkSDnL0ODcbf
         nlYI0NeqKkB/HEFCeTuWLh3vl7HNyo6T9C1BPHidDPozMyquSJ2ZBgAsEiCaBoLdJqZx
         3Z/8DSpmvAs41Q2HjKDaca9o31Hrw2ahQ/n2M6IL8KwOVPsk8/bxPRhRWp/dvDmcLLRd
         6ONEeDEazU2tDPUVdPGXfTCsojlOhoYaCWoMBw7bI1jsy9SjdUryMUMg4hEYbJQMD9R7
         DWHPhsvNvXxrTCs6wp3J/20RL1TtsDZKPAHy8ZxJ/OJq/wwFMzEtwvi4h31/n4R3CLCq
         C8Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980915; x=1797585715;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n04k5CE2vpTyATnFwg3BwSC0KSoygt4zRiC4ZrSNveY=;
        b=z9swwjQiwgMKArkx7BlmrE5WPXoWY2+QmpSugDxrzzjcZHYlvTryLZ/COLaEPg4f3I
         0sUqDEMRwmh+UJkzr8uMGzs8fh6Jo20WGEaDkFxGpI4Xb4LXKIO6w+2YRCuqwQPNPOYb
         DBI1/cMYRLZrVs3ebnTrXFNpBcg73Sm1T3J/uEEXFtm5/rz/HvXn7dqIVLmwbaezeYqu
         +esGcD/Y9BaeoM2buPqer7Bw++R48s3R9e27HSuBDeUvRHw0J8ocgHESzuTayhHdNogy
         BNzzWtBy7Qy2AoGxOPu2NLODHk5ltUTliCRAQhq+03uarbYXdaCW/p6uWL+ytLdrEAG3
         o6rA==
X-Forwarded-Encrypted: i=1; AL+hErE4AshDV4RRuuup5oI9OSy40V6RIiznMocnLi0pX/Q+LKHw1jUZuKImhN1a3PwExx9WaVVhBdg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+KVVeqQFhp+s6iOSOOj0c/JBQO2yvk4eQNPmADE0B16+YUGDn
	Zh9nWI8dmpZ+duGCXzc09O3NS8/gqjB6iWjy0TsJqT8nxHmDrlLYonX5
X-Gm-Gg: AZFdTZekv2L+z1SzUvY99qyUZO1Qn6w6AhOTISKwxvvTOxi2jpbQ6BKBX+S6NhcJ+OK
	XO9G6jddIKnz0R+MiZv9Gmo7S0fZ6vtVEcug3q0sU02K7bMR3CeN2d1buNFkXvRB5weFK7bnLP4
	44kPqCk0bhZtNLSjo7IiBXrKzQTfKmrWOvd81PZGNf2wNyFCB+PhEz5rM1gym4vfpHr4D3sc14K
	MZjMo+pJdAsNkiYrJ+cPdJPxiL3lw8xYBfjXBIpQBKH+QwyKw04fEbVIjAuDnWUb6jrmOTiFN46
	X4GcvxZ9QzyrrRactixwPTe+O339ba5CcEqZjqN8xwwOiBzpZdG89+E1n0ehVq80EIAgZJFwAyd
	814M1NGoyqMh59MmE2NZlYaSB4YCQaTBiQ0UZ9OdsVpteQe7qAlF0248gphBFstecMz37xqXSVu
	Hdqdqvf08JgKsMJ6+GovbYEOaosSwddqIemyV9ADvzt/XQYkvh026B2ITgLYiMa3zDw+jBIZvCQ
	nAgbB/HLVsSSoytN5818262VS6UBONMF5YE3yx5kFR54atYipK9reaEYs8395CS+T3BIC66howF
	K1lIA0hxxsrOxnJlGUP585XYfvDa/M2CClK6
X-Received: by 2002:a05:6a00:4b4a:b0:8e0:6d07:f113 with SMTP id d2e1a72fcca58-8e7c8862644mr2505607b3a.56.1796980915094;
        Fri, 11 Dec 2026 01:21:55 -0800 (PST)
Received: from [192.168.33.222] ([2001:19f0:ac01:8bd:5400:4ff:fe0f:a5ed])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e8be0859casm124240b3a.27.2026.12.11.01.21.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:21:54 -0800 (PST)
Message-ID: <9faf4fea-acce-4fb0-b8d7-03f11c6901c3@gmail.com>
Date: Fri, 11 Dec 2026 17:21:50 +0800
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
Subject: Re: [PATCH net 3/3] net: airoha: npu: release PPE statistics mapping
 on deinit
To: Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, netdev@vger.kernel.org
References: <20261211014852.2956651-1-yyh94306@gmail.com>
 <20261211014852.2956651-4-yyh94306@gmail.com> <axu5cMW6a1Hm2N8n@lore-desk>
From: yyh94306@gmail.com
In-Reply-To: <axu5cMW6a1Hm2N8n@lore-desk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Lorenzo,

That ordering holds when unbinding the NPU supplier itself (since the
device link unbinds airoha-eth first, and then npu->dev releases its
devres).

However, airoha-eth and airoha-npu are separate platform drivers/modules
and airoha-eth implements .remove = airoha_remove(). If only airoha-eth
is unbound/rebound (or rmmod/modprobe'd) while airoha-npu remains bound
(for example, when NPU is built-in or still loaded/shared with WLAN):

1. airoha_remove() -> airoha_ppe_deinit() -> airoha_npu_ppe_deinit()
    runs and drops the NPU reference via airoha_npu_put(), but npu->dev
    stays bound, so devres_release_all(npu->dev) does not run.
2. On the next airoha-eth bind + TC flowtable offload setup (on EN7581
    with CONFIG_NET_AIROHA_FLOW_STATS), airoha_npu_ppe_stats_setup()
    calls devm_ioremap(npu->dev, ...) again and overwrites npu->stats,
    leaking the previous mapping and devres entry on npu->dev until the
    NPU device eventually detaches.

Calling devm_iounmap(npu->dev, npu->stats) and clearing npu->stats in
airoha_npu_ppe_deinit() balances the mapping lifetime for consumer-only
unbind/rebind as well, while remaining safe on supplier unbind because
devm_iounmap() removes the devres entry before devres_release_all() runs
on npu->dev.

Best regards,
Yanghan Ye

在 2026/12/11 16:50, Lorenzo Bianconi 写道:
>> airoha_npu_ppe_stats_setup() maps the NPU PPE flow-statistics region
>> with devm_ioremap() on npu->dev and stores the pointer in npu->stats,
>> but airoha_npu_ppe_deinit() never unmaps it. Because the mapping is
>> tied to npu->dev, tearing down and reprobing Ethernet while the NPU
>> supplier stays bound leaves the old mapping behind.
>>
>> In airoha_ppe_deinit(), callers already clear eth->npu and wait for RCU
>> readers before invoking airoha_npu_ppe_deinit(). Release npu->stats
>> with devm_iounmap() and clear the pointer at the start of
>> airoha_npu_ppe_deinit() before mailbox allocation can fail.
>>
>> Fixes: b81e0f2b58be ("net: airoha: Add FLOW_CLS_STATS callback support")
>> Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
> I guess this is not necessary since the mapping will be released during npu
> device unloading and airoha_npu_ppe_deinit() runs just before it, right?
>
> Regards,
> Lorenzo
>
>> ---
>>   drivers/net/ethernet/airoha/airoha_npu.c | 5 +++++
>>   1 file changed, 5 insertions(+)
>>
>> diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
>> index 2aea420bc..c3dd252b8 100644
>> --- a/drivers/net/ethernet/airoha/airoha_npu.c
>> +++ b/drivers/net/ethernet/airoha/airoha_npu.c
>> @@ -357,6 +357,11 @@ static int airoha_npu_ppe_deinit(struct airoha_npu *npu)
>>   	struct ppe_mbox_data *ppe_data;
>>   	int err;
>>   
>> +	if (npu->stats) {
>> +		devm_iounmap(npu->dev, npu->stats);
>> +		npu->stats = NULL;
>> +	}
>> +
>>   	ppe_data = kzalloc_obj(*ppe_data);
>>   	if (!ppe_data)
>>   		return -ENOMEM;
>> -- 
>> 2.43.0
>>
