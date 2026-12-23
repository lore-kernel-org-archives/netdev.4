Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066160;
	b=2ZDVtgDkWJKfJx0XrW1wGm0ypB5IikXJ3PtnE//MaHu0fJ9l3rFFIwAJDSZNaebjNg8j
	 KUmqOJmFTpM60IcqJFMTaQg60jrwBmZLnvKS5D/0CYEzhlyMtk8hAECgkXd6AxRjqMiTo
	 NjVxByYZWdRB+F8+MZFlKsw6R0SqSa/7XKCEdYHzWH8fA+KBh7YJ2qkNtiJpp97Hnfdx5
	 9si3X5W7BF7odL+8QUCJsBjkdLXdc1buX5lPkYDtB4z+nkW+qespfuAxj+u+Ttb5TzDFa
	 CZBILeSiOAczIBnGisA4iB1CmUOSpLIOYeaOSp/AArrPav47DSFZR5R/weeVbCXDcow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=gUKQY6U5zKgq2iOhzJn9xQ2Ls/IaoLPNQIiFgrMGZWk=;
	b=hHWeVlfjd8rhEkx2TBdnI+rN1r3x/3hbWcvOsBhJu4lkCRUh5uW/7hoiFQr6Iy0/KDcC
	 xBR5IVpFPkuOVubnvaK41uHGewI20eByGBlfP3ASJL/v8Cvh5Ts70SRPH5CviOkdLAXyH
	 mvjmNbl1tq0Pt21hmLKJqETJVHT/epJRaGG5SNsshW2pDCyW5lD7KsJ/YdC5UHq4VnGpg
	 dP6bDP2CP+NN4JkcHCt5l95aB2al5caoCbVKtUdfHXPS0oQuutvaiPiA6Gs0KTam02RPj
	 z7hsnz7Z0vtVwV5WusNNhqNueiRa5JneyQ60JC35O51JSGDrkdygQ1OP10ET6oWJbMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=h2SGaVDP;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D366606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 22:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D366606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=h2SGaVDP
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so1239722eec.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 14:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798066159; x=1798670959; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gUKQY6U5zKgq2iOhzJn9xQ2Ls/IaoLPNQIiFgrMGZWk=;
        b=h2SGaVDPriX5cE+AVf9bpeiHppIGm1gV2PuZlSjV7YmAe7VpJGGrrUZ81faDd8yWxJ
         9gGy5AZlhkP3ZB0akLmDChletMntADxSEGDsKjMuOZL4oCRxgkAzfyezabzZybWCZFPr
         2gYFtv7PuznLAxVA6/K54LuRTod7+6xcnt/Eg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066159; x=1798670959;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gUKQY6U5zKgq2iOhzJn9xQ2Ls/IaoLPNQIiFgrMGZWk=;
        b=YWqw18M2sKj5tJdbiWpZaGc8Q2pYF11f2F2bt4HubWmF6deR6eYtbmgRBwNQ8ioGzL
         ub53606+b3Ouq0bSI4JMmBjdAlNkeU/BLoaUFcLEgykz+hrtFdKhuU9W6v3hp/qrzlP3
         sobfqAWxpgU87vz4wQhyld8PoY22ZJ/3hwU3mNwMk3M683lpLqMn2hHuoxIv+nykMTWg
         R5T3oUqH+gyPT6GhrEKFBPDFTDTMwqCTyu/ZP+RondxybWLtLo0UbofvTUTTSan7jDHc
         aYxKMPGuHZJmwigOnV94gH2QoDvg2mZmt2H1ofXQMOgu4uWX3GQq/EA82mBrpxy10B1T
         ywZg==
X-Forwarded-Encrypted: i=1; AL+hErHu5zeG7TKqCoa9cOjPCXcKnNU9Kz9Klxx4zfMRLhGdrRstxSuOubnZp6zVnxNUj8CWQzUjvi4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEP/ToxWo42zYs72Qm7XaK/m90xFkll+9gdwD/HA1m3v4ttw12x
	sVFEh2IxiRIcUaEisM+fVubZ26tU67XMhGEBF5O9c31z7qlxbUQmO35tcSGZhrWb7Q==
X-Gm-Gg: AZFdTZevlmHGQD4pipwCM1KrFKbR2BGHFVR1D5ar6fcj1EwDhpn1nqbTcAElttHrve7
	RLRXrgD/7ooALxi5mCNO8EX262Bb1k+ogKx51H37MMQ7PkLysEvf9DtTGZmg9OIbHV8ef8Uks1J
	k0/m94QD8VMmwKgzL09TJcYQJGVHlE3zqbpMNpWEAyWX44LqSe6863zjyR9SdYP+VdzqMVBk88u
	cGugYG3EIjiJRgB6DMXKeMxL/v9SYJ4uA0jM6pC5m+svShYy867FXhVwPMBudmtp9RgTgoVNP5i
	X71EKIkbY2bhZjiUaJANm/uSmIkdY9NjkZGDKPeUI/9WeYivJaRK8Mz+sWuWRs33DmQtJbJ7/FB
	cIpLAIaTLdwqbyoh0lhUEM4ddO/9jxJXEm6I0KmTcDqhPh6kKi5Bdsj/tcf2gyOmXlHrmP3LSr/
	qpObTqRHS2s1MNgvNjoa14MzRKqrjOIt4ooQhpOI5mXjxhaMXTS0k4ww+ZciCjphSfELhb/5s8L
	f5eQDdj8Vepe7hQzu92rmGZJK861AGh1wXMwqgAifqx7/LdN2f2FG45K5dK7Ma+KMAejN99fgk0
	3dbtGyNo+kvi4BiOoiSRwIbiZkuPJG/8BjZ3l6QqxfzhQoYf3PIIZUMIQJT2
X-Received: by 2002:a05:693c:a79e:20b0:38a:a045:c45f with SMTP id 5a478bee46e88-38b27967f3dmr7043797eec.22.1798066158886;
        Wed, 23 Dec 2026 14:49:18 -0800 (PST)
Received: from ?IPV6:2804:14d:5c54:4d67::1c9d? ([2804:14d:5c54:4d67::1c9d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm15040680eec.0.2026.12.23.14.49.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 14:49:18 -0800 (PST)
Message-ID: <f05bfebd-ebe7-43e0-bdaf-e41e939e476f@mojatatu.com>
Date: Wed, 23 Dec 2026 19:49:14 -0300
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
Subject: Re: [PATCH net] net/sched: cbs: update all instances on link changes
To: Zhiqi Zhang <zhiqizhangg@gmail.com>,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>, netdev@vger.kernel.org
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org
References: <20261223044948.5912-1-zhiqizhangg@gmail.com>
Content-Language: en-US
From: Victor Nogueira <victor@mojatatu.com>
In-Reply-To: <20261223044948.5912-1-zhiqizhangg@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 23/12/2026 01:49, Zhiqi Zhang wrote:
> cbs_dev_notifier() stops at the first CBS instance attached to the
> notified device. Since new instances are added at the head of cbs_list,
> only the most recently created instance refreshes its port_rate on
> NETDEV_UP or NETDEV_CHANGE. Older instances continue to calculate
> credits and packet transmission times using the previous link speed.
> 
> I reproduced this with two software CBS qdiscs below PRIO on a TAP
> device. Both were configured for 50 Mbit/s on a 100 Mbit/s link while
> the device reported 10 Mbit/s. After setting the link speed to
> 100 Mbit/s and bringing the device up, the older instance delivered
> about 8.6 Mbit/s while the newer one delivered 50 Mbit/s. Reapplying
> the same CBS parameters restored both to 50 Mbit/s.
> 
> Read the port rate once outside cbs_list_lock, then update every
> matching instance while holding the lock. [...]

I agree with Xuanqiang here, I don't think you need the lock at all.
If you drop it in v2, please update this paragraph accordingly.

> [...]
>   net/sched/sch_cbs.c | 24 +++++++++++++++++-------
>   1 file changed, 17 insertions(+), 7 deletions(-)
> 
> diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
> index 9ef31ecdaa..3dc4c1b4b6 100644
> --- a/net/sched/sch_cbs.c
> +++ b/net/sched/sch_cbs.c
> @@ -320,7 +320,7 @@ static int cbs_enable_offload(struct net_device *dev, struct cbs_sched_data *q,
>   	return 0;
>   }
>   
> -static void cbs_set_port_rate(struct net_device *dev, struct cbs_sched_data *q)
> +static s64 cbs_get_port_rate(struct net_device *dev)
>   {
>   	struct ethtool_link_ksettings ecmd;
>   	int speed = SPEED_10;
> @@ -337,10 +337,10 @@ static void cbs_set_port_rate(struct net_device *dev, struct cbs_sched_data *q)
>   skip:
>   	port_rate = (s64)speed * 1000 * BYTES_PER_KBIT;
>   
> -	atomic64_set(&q->port_rate, port_rate);
>   	netdev_dbg(dev, "cbs: set %s's port_rate to: %lld, linkspeed: %d\n",
> -		   dev->name, (long long)atomic64_read(&q->port_rate),
> -		   speed);
> +		   dev->name, (long long)port_rate, speed);

The function no longer sets anything, but the debug message still says 

"set". Could you keep cbs_set_port_rate() as it is and add a getter it 

calls? That way cbs_change() doesn't need to change, and the message still
prints where the rate is actually stored, along with the link speed.
Something like:

static s64 cbs_get_port_rate(struct net_device *dev, int *speed)
{
         struct ethtool_link_ksettings ecmd;
         int err;

         *speed = SPEED_10;

         err = netif_get_link_ksettings(dev, &ecmd);
         if (err < 0)
                 goto skip;

         if (ecmd.base.speed && ecmd.base.speed != SPEED_UNKNOWN)
                 *speed = ecmd.base.speed;

skip:
         return (s64)*speed * 1000 * BYTES_PER_KBIT;
}

static void cbs_set_port_rate(struct net_device *dev, struct 
cbs_sched_data *q)
{
         s64 port_rate;
         int speed;

         port_rate = cbs_get_port_rate(dev, &speed);

         atomic64_set(&q->port_rate, port_rate);
         netdev_dbg(dev, "cbs: set %s's port_rate to: %lld, linkspeed: 
%d\n",
                    dev->name, port_rate, speed);
}

The notifier can then call cbs_get_port_rate() once, on the first
matching instance, and atomic64_set() the result on every match.

> [...]
> @@ -394,7 +404,7 @@ static int cbs_change(struct Qdisc *sch, struct nlattr *opt,
>   	qopt = nla_data(tb[TCA_CBS_PARMS]);
>   
>   	if (!qopt->offload) {
> -		cbs_set_port_rate(dev, q);
> +		atomic64_set(&q->port_rate, cbs_get_port_rate(dev));

By keeping cbs_set_port_rate, this hunk goes away.

cheers,
Victor
