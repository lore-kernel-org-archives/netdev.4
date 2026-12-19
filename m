Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667657;
	b=qLKf5K574IrBFcOSGsxvlx6lNM9Hm7W1L0t4BHC+s7ah389IWROZepdNENRk0mUfWNXh
	 jSVo4ZbPjYXdb2DyjjXj9nm/WuVWLnXX11pnlLQ56FHLvb/aKioo7as8XFsLQHhL6sS40
	 QWIGrgnGTKRbDKvpIXU1ROCkxhWPA2tPGd+yibIOhzANRXO4JVrzOJzSz/zjdoxdqjc3d
	 xBfvVEOWL2EIf+zeHOihxDTXnoNNsdWvTYsYFJqnCKqy75UtNz2ZWPwzbrCjVTJoVPceg
	 YbkFBTis3mWt5RHDunVEr/OLVtWGhkInVkAoC0WUELLGLfWpUMtsiEMWvwU0Huc3YnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667657;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=r/vwhfKP4r9wbqVRXn0hj7zs7uI5IqKJP1q/WVbWJ7g=;
	b=gvjaJ1w9GvZ8TPRnZHJ+7KJAtvPs/z8kENYrZeUFLn0YuuCr/0fg2dPNZ5Wnyx87pbQU
	 tw05RqWT10MV5fF0bqhKCn2elkXvWfDKAbNiFY5flmXtBsie5j6bwTBpheR+5gnJVVTCb
	 Hg/FbHIWU7GhO+pjxHBJEHxs/x8II3LhhG3BCE8wSjO6X93/pCVrI3bzdBtP7dLq3KkeH
	 ySM1nFQA3QOgPZQ3otg6oLWIybuZ9xFkFY/BiTk2K8QdWKAHkyDzg8zHyuytYqxL3Nby7
	 We/129fKCygQtxiva68jRIoMn7Gx9MQDa9gcpJmmDagzFZKd3O003tFpPvQ2GlWd4fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=c2FhmOyM;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=i6HqhA5r;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9920C606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 08:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9920C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=c2FhmOyM;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=i6HqhA5r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797667655;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r/vwhfKP4r9wbqVRXn0hj7zs7uI5IqKJP1q/WVbWJ7g=;
	b=c2FhmOyMUerCLChzUlLcW8/IGtDSu3F8ytDDR493sppGgAIXL4NnDPVNgRZ2c51OvzDDlZ
	HlbXiO8FdvvCB92AnU+1zkVOAU33bdM68WU7nzGi2EI5OmgHloo2X3roBjcLVdn8bwgNY5
	fIRe8Xgc4T/WsDo6P4B45L65s7F58tk=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-453-c7mVfrniOhGoLpXqCP6T4Q-1; Sat, 19 Dec 2026 08:07:33 +0000
X-MC-Unique: c7mVfrniOhGoLpXqCP6T4Q-1
X-Mimecast-MFC-AGG-ID: c7mVfrniOhGoLpXqCP6T4Q_1797667652
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc2ca01c9dso19491605e9.2
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 00:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797667652; x=1798272452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r/vwhfKP4r9wbqVRXn0hj7zs7uI5IqKJP1q/WVbWJ7g=;
        b=i6HqhA5rzRu9RMmD7k2TYSl5E0WGvu9G1MERSiXYaYAqQbQFs3EoHW4R1rh261fem9
         ak3q+lvuTTaTcx4DpkP7MNN4S1/BkV4czCop+Oqol+F3nN6W/Z9xRTOluxVEogTeSeDY
         0H6D/I9ETxHHX16B1aesun2vj5MfAB7nTzhqScrFuvm2hOVoKxND+QXFkpok4XvND1MD
         VG/tsnYvP6DE7qv5pJVg+ZIcUpW3Pug6ucFS4uUdti+FUMgWQ6dvs+j1AlHASSxA96JF
         jtwC7uspZmPhqsmDryQyY+Z7zUPxRKYGMxhv1mgYRMNpCsNVHxs67JUY7RNKRtfPS/X1
         YRXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797667652; x=1798272452;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/vwhfKP4r9wbqVRXn0hj7zs7uI5IqKJP1q/WVbWJ7g=;
        b=0f2oeNFaOrCyW7RLFa4uc3FnBy6M7fo3XQTN+XkHB7GESBO2hdzTTx6eM7Ef06CCCr
         o5dwS/S86W4Pn1GTY13S1FxDvzaeQ/lIJsBzat+sbE3g3VNS8jhhE9UI2RdiJW20vzCZ
         9C3xO8zASkayhreRqTaS2sBXGuLWs71ECan+9rCU7euNllfKeGO2PZBIG5hU52xzCpFv
         1suwnnnzwBpzEIDUKOpgQzZmp55MrE1P99iVfPYLKmqt6rtYyoqKJLBwdhhi4DO2g6jR
         Ub8MkSw0/KwGH8E1syy6Ys261x32lrrUpKK8ZPZ9kTzzmTsdCf4cY7M0VY2S/TAz0eud
         j7fg==
X-Forwarded-Encrypted: i=1; AL+hErFgFxEwlMgfrAyZFuDsOD2oQ6skUS3u/v01w5nN3uxc8nbueGlg4M5iAuOUVhm8Tqs7jZKTUn0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+D2JI1hH9MZimAJRbgLPsV9vZysBlf1ZJNR8xA+0LqkwCS/q2
	zmXN24e8Dyu2DlWY8nciNCO/FGfGceIby8lqNc/x2ko8CkyUBJ1ccwMtEw5ySC75DCTI6+T8KoW
	Jq5l57qrPuxi0fq/jcwgYnpa3Ye0aVkMA7CRpAcvfQU4lj0g54hfGACC90g==
X-Gm-Gg: AZFdTZdlIu3gHGFkexhjPCilcjHa+l0JRL5Noi1aD/zAf5vraPjXt93o5079nvc8hkD
	cEGTOPCD9XURtxGRZgKLaCyC1dwtzCZmZnp6ESkPumBbl0ocQJ/FphDwTWhEMvM7aOSof2AUenf
	TaubRYFHOa0pZ1I2/1BdLQfmQKPH10sGlRP6wPuyBBXmfX88ykpRDHhq+rn4tSkj6eFQLQXiMAR
	ISoOq5/uLrs2mjcNYNHsEF7fd7zPOCGp1zFV3C+w/4zZEUfeCk3IXh3QU0kvU53A7dB1CK9AEs0
	oJH/ujixwPSBg7/wKrHDYWEi++fnnVTCEU9bLFTzgpcD7FqgoS32qAfysbGEqUEgkZ+O0vEw12O
	MvMT/n5zHciQkh+dOGJnxKmejfzaKDHRsJq5hRldDOTtgpVc81/g5eO+KZxK1lxtcUQg3UEtFNM
	FMWjzWDM9XGqZuuXXgpBTwF2WD2plpkVJV9Y6ZfAZu/x3k/p31mUtlVQk=
X-Received: by 2002:a05:600c:4686:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bdb28ac8abmr11425545e9.24.1797667651979;
        Sat, 19 Dec 2026 00:07:31 -0800 (PST)
X-Received: by 2002:a05:600c:4686:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bdb28ac8abmr11424885e9.24.1797667651493;
        Sat, 19 Dec 2026 00:07:31 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460ecsm2320768f8f.14.2026.12.19.00.07.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 00:07:31 -0800 (PST)
Message-ID: <300be07a-e797-4279-86c4-7da9be09bb8b@redhat.com>
Date: Sat, 19 Dec 2026 09:07:29 +0100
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
Subject: Re: [PATCH net] net/sched: pie: clear qdelay and prob in pie_reset()
 and fq_pie_reset()
To: Jamal Hadi Salim <jhs@mojatatu.com>, Eric Dumazet <edumazet@kernel.org>
Cc: "David S . Miller" <davem@davemloft.net>, Jakub Kicinski
 <kuba@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 Aaron Conole <aconole@redhat.com>
References: <20261217085804.800738-1-edumazet@kernel.org>
 <CAM0EoMk+5R63rxfHR+pni+mtt5QW-qQGYVhvioB7HGmWHwW7MA@mail.gmail.com>
 <CAL4WiirAYYQESeZPXS2FdrqU34X7yDS_kaFySLMF3umayuN2iA@mail.gmail.com>
 <CAM0EoMmGjpzM+apGz_7orPBAym6Wsw_duXawLFA25LPNot_LHg@mail.gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CAM0EoMmGjpzM+apGz_7orPBAym6Wsw_duXawLFA25LPNot_LHg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 19:12, Jamal Hadi Salim wrote:
> On Thu, Dec 17, 2026 at 10:56 AM Eric Dumazet <edumazet@kernel.org> wrote:
>>
>> Le jeu. 17 déc. 2026 à 10:56, Jamal Hadi Salim <jhs@mojatatu.com> a écrit :
>>>
>>> On Thu, Dec 17, 2026 at 3:58 AM Eric Dumazet <edumazet@kernel.org> wrote:
>>>>
>>>> pie_vars_init() does not clear vars->qdelay, vars->qdelay_old,
>>>> vars->prob and vars->backlog_old.
>>>>
>>>> With the default dq_rate_estimator=0, vars->qdelay is only refreshed
>>>> from pie_process_dequeue(), which is not called for packets purged by
>>>> a qdisc reset.
>>>>
>>>> If the queue was congested at reset time, pie_calculate_probability()
>>>> keeps using the stale delay, and increases vars->prob at every tupdate
>>>> for as long as the qdisc is idle. When traffic is back, packets are
>>>> dropped until vars->prob decays, which can take several seconds.
>>>>
>>>> Add pie_vars_reset() and use it from pie_reset() and fq_pie_reset().
>>>>
>>>> pie_vars_init() is not changed, because pie_calculate_probability()
>>>> also calls it for active queues, where vars->qdelay is valid.
>>>>
>>>> Note that vars->prob can also exceed MAX_PROB, because the overflow
>>>> check in pie_calculate_probability() only triggers on a u64 wrap since
>>>> commit 105e808c1da2 ("pie: remove pie_vars->accu_prob_overflows").
>>>> This will be fixed in a separate patch.
>>>>
>>>> Discovered by an AI code review agent (Sashiko).
>>>>
>>>> Reproduced on an unmodified kernel, with pie or fq_pie under a 10mbit
>>>> tbf on a dummy device: build a backlog, set the link down for 20
>>>> seconds, then up, and send 3.6 Mbit of traffic in 12 packet bursts.
>>>> About 20% (pie) or 14% (fq_pie) of the packets were dropped for
>>>> 5 seconds. There are no drops with this patch. tc-testing pie and
>>>> fq_pie tests pass.
>>>>
>>>> Fixes: cec2975f2b70 ("net: sched: pie: enable timestamp based delay calculation")
>>>> Fixes: ec97ecf1ebe4 ("net: sched: add Flow Queue PIE packet scheduler")
>>>> Link: https://lore.kernel.org/netdev/willemb.4900d4289b26@google.com/
>>>> Cc: Jamal Hadi Salim <jhs@mojatatu.com>
>>>> Signed-off-by: Eric Dumazet <edumazet@kernel.org>
>>>
>>> Reviewed-by: Jamal Hadi Salim <jhs@mojatatu.com>
>>> I don't see an issue in the code although i am sure Sashiko will find
>>> more than one way to nitpick the commit log and claim the sky is
>>> falling.
>>>
>>> Regarding the Fixes tag, since this is essentially a message to
>>> backporters, I'm still confused about the value of putting more than
>>> one Fixes tag...
>>> This patch is generated against today's tree which has both tags....
>>> And looking at the diffs in betwee the two changes, a tree that has
>>> only cec2975f2b70:
>>>       - does not even have include/net/pie.h in that form - PIE was
>>> still self-contained in sch_pie.c;
>>>       - may not have the later field names/layout (backlog_old etc.)
>>> used by the patch;
>>>       - has no net/sched/sch_fq_pie.c, so that hunk cannot apply at all.
>>> Therefore the exact combined diff cannot be applied to a kernel that
>>> only has the older
>>> Otoh, ec97ecf1ebe4 added net/sched/sch_fq_pie.c etc and already had
>>> cec2975f2b70 - i can see no problem applying this (potentially with
>>> hunk offsets etc).
>>>
>>> So the question is: What is the point of adding the Fixes for cec2975f2b70?
>>
>> Because this is the commit that added the bug in sch_pie.
>>
>> Before cec2975f2b70, pie_reset() was clearing avg_dq_rate, so qdelay
>> was 0 at the next calculate_probability(), and prob was decaying.
>>
>> After it, the default mode uses vars->qdelay, which is not cleared by
>> pie_reset().
>>
>> ec97ecf1ebe4 then added fq_pie, which had the same issue from day one.
>>
>> Documentation/process/submitting-patches.rst says the Fixes: tag is used
>> to determine where an issue originated. I do not think it implies that
>> the patch can be applied as is on top of the blamed commit, backports
>> often need some adjustments.
>>
> 
> Like i said i am always confused by this and i always keep coming back
> to the priority is to help backportes.
> +Cc Aaron who corrected me last time (but honestly dont remember where
> he was leaning to;->).
FWIW, my take: the 'Fixes:' tag should point to the commit introducing the
issue. The patch does not need to apply on top of such commit. A comment
on the side of the stable tag could be used to restrict the backporting
scope to later versions.

/P
