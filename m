Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657892;
	b=OGQGnnxdHe7dL+xxZrMD/Wk1V05QR9kD7AlAzcWm+K+ZZGTsyZyhdebiIejrKgvOVC9e
	 7wG37RXWXy+Ybke/CC1EjthCpebIYyhcvFGXaKLhkfa+RH0+Gok89PACoyfGSOzY9jfpY
	 amDjBklIFV3uGSF1k1yy8MyZ/+yzf4oWHhMhpWnFd9fvp7Xu71g2fA8SgrbNQZDqXKSOj
	 xq03tRWIoW3Tg99W7YkqjBzKHxbt352mwKGTl2uQbO+uMm5vNFM5JBny6TAXBidXdtIe0
	 mJt8fPxNPtuDTAnb+ygiIJZ26PWDYAA89XR8ElChIt0bS1Yu3SfXiCmAaD/EOrFWs5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657892;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=FMTOvhPMJcVzGs/ii/vp6YA9Eh/sad7oCQhNFJDdwy8=;
	b=xlIQNeoQpmYY7+LcqFK8hE/UwT7vfMLXsbavJ+7gfTriDMbGUIC7EvIM2IF5JneQWZ4m
	 pyk3hr+9Q8g1ngIXasfI/uOv5KGb8QPkozAr5yrDCInPQnUEynf16IA3JgvE6Rd6d3kNn
	 njHKGKW0+jFFSt1eNB/tg8Pk1v8XjHA53cVxPjbPBZgw5Nw8t6pvOnEDXcIYUyhB/ArrT
	 y6na6fS2d6yNCdtefWU1RZg47e8O+Kg9rGJzDQWUUMq9cUDo3paHNAg6K3L+6RQShvJb5
	 rJ2dEUE+sw5o6Ef020UyfOz/3PqYF4x38kvQlmlfO21D8oRfu4c2poLMajcIKatpdAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=skMW5gc5;
	arc=none smtp.remote-ip=95.215.58.105
Received: from out-105.mta1.migadu.com (out-105.mta1.migadu.com [95.215.58.105])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB8D606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 19:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FB8D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=skMW5gc5
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=t7BWQ2UvirSeAtHR3vD+1HhpkaRpUBgEyIENaI8zlmE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798657889; v=1; x=1799262689;
 b=skMW5gc5kCAWudT0CiTjhlUnO1uVbx0tXzGoRrHguzDSMhrRkvAllFPmB5U3vLbd9u7QzLJ8
 kmQqYxWO7BVM9S+lIvwG424KyhuaHI/eTzaBqTTwzu0MCQ8gIyhmWS4Hll408qPsFIkS/HIX/z7
 59eSVPAt/fclxCf7XdlB1J34=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 06e634044433d924;
	Wed, 30 Dec 2026 19:11:28 +0000
X-Mizu-Trace-ID: 06e634044433d924
X-Migadu-Flow: FLOW_OUT
Message-ID: <aaa55439-b7d4-425a-9b61-e599bdae5821@linux.dev>
Date: Wed, 30 Dec 2026 19:11:27 +0000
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
Subject: Re: [PATCH net 1/3] ptp: Initialize sts for each sample in
 ptp_sys_offset_extended()
To: "Bshara, Saeed [C]" <saeedb@amazon.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Cc: Miroslav Lichvar <mlichvar@redhat.com>, Jian Shen
 <shenjian15@huawei.com>, Jijie Shao <shaojijie@huawei.com>,
 Huazhong Tan <tanhuazhong@huawei.com>, Yufeng Mo <moyufeng@huawei.com>,
 Guangbin Huang <huangguangbin2@huawei.com>,
 Andrei Botila <andrei.botila@oss.nxp.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>,
 "Radu Pirea (NXP OSS)" <radu-nicolae.pirea@oss.nxp.com>,
 "Kiyanovski, Arthur" <akiyano@amazon.com>,
 "Bernstein, Amit" <amitbern@amazon.com>
References: <20261226114652.3854815-1-saeedb@amazon.com>
 <20261226114652.3854815-2-saeedb@amazon.com>
 <ef84493b-5449-4280-b693-0410c3293239@linux.dev>
 <DS4PR18MB988372A1214C17A6CD92354334B722A@DS4PR18MB988372.namprd18.prod.outlook.com>
 <0480afb2-7cdb-4cc4-8a24-e5890872c4a4@linux.dev>
 <DS4PR18MB988372C6627C614F64A5A386FCB721A@DS4PR18MB988372.namprd18.prod.outlook.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <DS4PR18MB988372C6627C614F64A5A386FCB721A@DS4PR18MB988372.namprd18.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 29.12.2026 10:30, Bshara, Saeed [C] wrote:
> 
>>
>>
>> On 28.12.2026 09:05, Bshara, Saeed [C] wrote:
>>>>>
>>>>> -     sts.clockid = extoff->clockid;
>>>>>         for (unsigned int i = 0; i < extoff->n_samples; i++) {
>>>>> +             struct ptp_system_timestamp sts = {
>>>>> +                     .clockid = extoff->clockid,
>>>>> +             };
>>>>
>>>> no need re-init it every time. single zero-init in the beginning of
>>>> the function will make it good enough
>>>
>>> Indeed should be enough as long as gettimex calls
>> ptp_read_system_prets/posts unless it returns an error, that will be the case
>> once 2/3 and 3/3 applied.
>>
>> I don't see any dependency on 2/3 and 3/3. These drivers were broken since
>> a6d799608e6a "ptp: Switch to ktime_get_snapshot_id() for pre/post
>> timestamps"
>> have to be fixed. No reason to write defensive code for possible future bugs.
>> There is stable ABI, drivers have to follow it.
>>
> No changes needed in this function if we decide not to add any defensive code, even the single init,  drivers will call ptp_read_system_prets/posts and the  sts.pre_sts.valid/sts.post_sts.valid well be set properly.

That's not fully true. As you said, there is a possibility to expose kernel
stack data to user-space without having anything special in the driver. Let's
keep 0-init to let drivers know that they are not correct if no
ptp_read_system_prets/posts calls are implemented, reducing the possibility
to expose data, but don't add more defensive code here

> Maybe adding comment will help LLMs and code reader to figure why re-init isn't needed.
> 
> saeed

