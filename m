Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318599;
	b=w3riFkaEf8uC2K6lSpi3pzKdOKwjA2X8iQsc+xifWhgkIGML79D+1B4aGCdV1sJ6+1RO
	 C6Se9jbMrjzC22O8yLX9yVAo5j/D6WCjjk3knZaAj0nZ3ZeBn0gwRX9LXEXfazocD2Lia
	 88NmFa+yDc39/4kHa716cW7oMmaBk8zq8m6QvMGRjV+Ro3SyZJgcWqgFUYd9QTHFkXxye
	 I1r6BikQ+S24RXG50UILKgsDXwUJE7Y+oz4OzLtiuODLS1MJQImNZpg+aAbAGaMRafPoG
	 sHHAvBLQpoiCwEspkfn4jA7WTzPniSplDck5exh8taql0F8qtOved6FSxRjhgK5OaOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=HT+oIIXAy/c3NPMFHWl25MZncHR/WL2f1iEaai5RN38=;
	b=oaD1BJtlm8iZVJ7baKgfk3f7GEqZ33GTQ0XW9oygTtQbDXIN22Wdk9QhcQvpZ78DOxhB
	 +8Vu2YpbQzno7WaVMT+jecQmKsRSPAgPiHflQb9kuREw1pzOn5CxcuYgtPp+9bdVfFfrT
	 SdnpUui3HTqZloZ6CFYTLMhnXXtk8+iToNlKbfpEkMnhhLcu6tXWHp0VkOH09sY7OLLI5
	 Dka5lENCiawW+NBFCjugyex8BdUNaCjc9Yo6yb9mSXU8ImDpID2r7iEcUx+yt7xvCSqT4
	 PF2D04QdVuIq4+WMM0WIPxZUB2dvpU1eLgxVa7d9L/C+UkZWBHJRPzRTKq3Ehxik0QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=p4drVKns;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33DA7606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 20:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33DA7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=p4drVKns
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-72fdbc0d8f7so2307955eaf.2
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 12:56:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798318598; x=1798923398; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HT+oIIXAy/c3NPMFHWl25MZncHR/WL2f1iEaai5RN38=;
        b=p4drVKnsSid7pz+gVLz5JGL5sW6hHVfXSvYWkAcMUz5KXlgawdBxUBe1waO0G//EZu
         HDCxuDg3Ttsb23N6qhttJBGja1DqlijAyg1Nu0H+n2Ab68ZAbjyGCf/+s6CkV4h98+A2
         BTe4vZtfvdK/d3YBNDE6w1e5dt/HRVo/BGO2c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318598; x=1798923398;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HT+oIIXAy/c3NPMFHWl25MZncHR/WL2f1iEaai5RN38=;
        b=SXpbZiVZGgNGEikxAYdfMHK5h9Lc+Ye5Pxh+FMYQjDmjHS/rAO3vrGAjgIqlrvszqD
         Vnup2sb4LuAAMozQfv9Fn2xv1oTHvCaPwA3ZEJTw9ikQb0sp3W0WXq8fOcX20wE+Gn1o
         vFsNhkmo1oc/mpzZOg+RF89VRNc1Fi/y0H1n7kjSnMBSjmlFfi9shnoBogPeMhT464A8
         c0YlOvIOid6gtZiHeu6wn4cW6UjAVf0rg+pJaGNHJQ63HBHOz512UaMqMg4pdnDcAruM
         x/IG+EtAUowiwfEaYazMQFjlhUR1QBWMdEHycvFlbP6MMoaTXuyXATcblXimS+4jEINq
         sQ2Q==
X-Gm-Message-State: AB4q+uHjbhGE96PLHu5M7ChEHEdcmWHPEpn++PwPTMG4tKM8gfFR37Jh
	UhikzNS0sr3Rs5913XSd6ZxZW5LyuoJSHqofwzknpnMZTjWGuDckLL/yyCi64DHV0Q==
X-Gm-Gg: AZFdTZeZ+HhKOXqYx7lBOhdeT/w/tYlkYMNqWWGit6o8B57y6rHYLUZPtIzIqD2UWIl
	qQ+iV0vW05tiyeD26h7sDGl9vxUT64RfaJZEKN6NsRmBBEqRnDENXXTUxeO7vVM3XaJmZSdP3G/
	RK8aYtg0NnH2F8t+9h1rs1nvqqkhEW3fO1uzUWiGwLoiAKKRtsZXzQIqtFj59IwtFLATsDDzQsS
	NKosIvadUD56OaqZEo8mG+/GzMEUdIZ/ZYLjm/hbkrefgjeh7IA/6Dp+0Eu2O6Ft9B5d/3UgB/P
	MEs5VFcS2V7G10gLb9OZh9OeYKmsKX6rzwNg7Z5svbdr9NcYEwuSAAuo5v8klu1zKpIrKr+Wt6M
	KTIZFu6xXju90DQk21cUh33Q7fdh3f8u2mee5tUoq/vm6a0uJzf2hnH6Zt3vZaq639xMf3/5WC6
	8aTB0qOA+pS12VGAudqJRC7JTNCvaA8FEUgjC06MyEx1SSjmKPlestEtnAajfO+SpFHqvRPmkch
	T1KOyyRvzS7Ekm/mBtjiuwEdMf9y7AqJf2jlwVUzEpQ9u97JWk6THRPeQWC0PIFDg3CsTABgr/w
	6fl1P+0uCqo5sGCn8dVteGTLh2C9FxcQdnoUp748mlSAY7y9rsTJb81kNSvS
X-Received: by 2002:a05:6820:3388:20b0:6cd:3ffc:acf7 with SMTP id 006d021491bc7-73ac79c22d9mr8621604eaf.71.1798318597918;
        Sat, 26 Dec 2026 12:56:37 -0800 (PST)
Received: from ?IPV6:2804:14d:5c54:4d67::1c9d? ([2804:14d:5c54:4d67::1c9d])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86853f0e304sm317415a34.13.2026.12.26.12.56.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 12:56:37 -0800 (PST)
Message-ID: <905bc172-18ad-4b29-a91e-2a10dd706962@mojatatu.com>
Date: Sat, 26 Dec 2026 17:56:32 -0300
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
From: Victor Nogueira <victor@mojatatu.com>
Subject: Re: [PATCH net v2 1/2] net/sched: pie: stop the timer before the
 final reset
To: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Mythili Prabhu <mysuryan@cisco.com>, Vijay Subramanian <vijaynsu@cisco.com>
Cc: Linux Kernel Network Developers <netdev@vger.kernel.org>
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 24/12/2026 18:09, Ãmer Mete Kaya wrote:
> __qdisc_destroy() calls ->reset() without the root lock, while the
> adaptation timer is only stopped later in ->destroy(). The timer can run
> during the reset and, for example, divide by avg_dq_rate while it is being
> cleared.
>
> Shut the timer down first when the last reference is gone.
>
> Fixes: d4b36210c2e6 ("net: pkt_sched: PIE AQM scheme")
> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
> ---
> v2: split into one patch per qdisc
>
>   net/sched/sch_pie.c | 3 +++
>   1 file changed, 3 insertions(+)
>
> diff --git a/net/sched/sch_pie.c b/net/sched/sch_pie.c
> index 6b1ac5c543f8..4206dd0af442 100644
> --- a/net/sched/sch_pie.c
> +++ b/net/sched/sch_pie.c
> @@ -536,6 +536,9 @@ static void pie_reset(struct Qdisc *sch)
>   {
>       struct pie_sched_data *q = qdisc_priv(sch);
>  
> +     if (!refcount_read(&sch->refcnt))
> +             timer_shutdown_sync(&q->adapt_timer);
> +

This doesn't fix the bug when pie is a child and its parent is
destroyed. If, for example, you have a prio parent and a pie child
and delete the prio, prio_reset resets pie while pie's refcnt is
still 1, so the timer isn't stopped and the race is still there.
This goes for both this patch and your fq_pie one. An alternative is
to create a small private lock, instead of the refcnt check:

/* timer, inside root_lock */
spin_lock(&q->reset_lock);
...calculate probability...
spin_unlock(&q->reset_lock);

/* reset */
spin_lock_bh(&q->reset_lock);
...reset...
spin_unlock_bh(&q->reset_lock);

If you go for this route, please test it with CONFIG_PROVE_LOCKING. Also
please respect the 24h period when posting new patch versions:
https://docs.kernel.org/process/maintainer-netdev.html

Note: In pie you'll need to read sch->qstats.backlog with READ_ONCE:

pie_calculate_probability(&q->params, &q->vars, 
READ_ONCE(sch->qstats.backlog));

Since qdisc_reset clears it after ->reset returns, so outside the
private lock.

cheers,
Victor
