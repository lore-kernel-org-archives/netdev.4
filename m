Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006962;
	b=U7zcQ+zjX1ClPQRUVx4GYgOe75q8knBu80LAJDtrMd24n2xl5K3u5GWYUBbLSjUH9klU
	 7jn6Dygtp+mhOU7eHk59MR489nflPrAIHgySCJWKVCIZ0dsCNiVZqQtvyc4T/mk1KPrqn
	 fIAGZWmMWl+Nrlz8Z9nS3/ons777B8Oocl/Y9FD+SWaUIMrD2uwjMWujUDdr5TjqI4NM/
	 uwkXzygwb7nxjlLtEweRJpFyilXmOU16UBGFgGoMjvqEE4t4lupQEmeFgwPkbl95zPNSJ
	 NFd8oXAEWsfM7YaYHLYhwlKpaBMkjN0TAZVvK+Jjo7u8C3PNJAh54nX+o4HA9HDlYyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006962;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9VYxSUFHzycqgLETJj4fR/c68cWDHysZ5axKTNO1H/Q=;
	b=wo3TC/TIy6xAtHUW3O7bB76WVFMFarR41JIx4hdXxE2++ceItVWVluUk1YTQt+nNbVqh
	 5IAK9wXXIiAjog51vHC7C/2mzacF0FwGVOtVl/AR0+hAkUgXlG36w7lHCnhu1/dYPj7n/
	 8bjswlfxqYmA9SHTkCn9OjEKlvv+jfL0J0ntLRYOD0ZADs9gWPEeviWS/NupVDsHhRuvU
	 pu/oozmcZnr5mtzXOg+TgZpvh4cTn4hNw40bu8Hny1Kj19ebqH37jjiYqIw2ZcgZllTED
	 +hbNurK2CuNPpTquq0NUFdHaZdcyK2OvhMNoTALLSEamAvzW9AKfF1Oixg6oxC3c5Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IeZT5fwn;
	arc=none smtp.remote-ip=95.215.58.123
Received: from mta1.migadu.com (out-123.mta1.migadu.com [95.215.58.123])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D7FA606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 06:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D7FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IeZT5fwn
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=AbLNd7+ibNvhhKA+PSBXevjXICcY6uAwgCFAyGmVILE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798006958; v=1; x=1798611758;
 b=IeZT5fwnotB+C+lqh6HRIRSwu+2d+cqlhorplUt5TkOzzfe/oM1A4CiRqM2tTw9rcKuFp5pr
 jZJ9ZvXGktb2s+PXDMXle4Z4fewkzv8iTIGXHbrVbqLImj+12XSNmzdwqO9WkGBHWu2sG5ABo04
 Gzv7Oldi8wovZIAaXL45P3xc=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c9e1d8b2b4409da9;
	Wed, 23 Dec 2026 06:22:38 +0000
X-Mizu-Trace-ID: c9e1d8b2b4409da9
X-Migadu-Flow: FLOW_OUT
Message-ID: <ae96acf9-667e-4be4-a75c-5ccf65327023@linux.dev>
Date: Wed, 23 Dec 2026 15:22:26 +0900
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
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 netdev@vger.kernel.org
References: <20261223044948.5912-1-zhiqizhangg@gmail.com>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <20261223044948.5912-1-zhiqizhangg@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/23 at 13:49 Zhiqi Zhang wrote:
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
> matching instance while holding the lock. Keep the initial presence
> check so devices without CBS do not invoke the link-settings callback.
> Use the same rate helper when configuring an individual instance.
> 
> With the fix, both instances deliver about 50 Mbit/s after link-up
> without reapplying their configuration. The same standalone TAP test
> also passes for NETDEV_CHANGE with IFF_UP kept set, and an unrelated
> device retains its own shaping rate. I ran these checks on arm64 QEMU
> with the net tree, without kernel instrumentation. I did not run kernel
> selftests. I found this issue by inspecting the source code. I used
> Codex to implement the fix and run the reproduction and build checks.
> 
> Fixes: e0a7683d30e91 ("net/sched: cbs: fix port_rate miscalculation")

nit: please use 12 chars here (e0a7683d30e9).

> Cc: stable@vger.kernel.org
> Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
> ---
> I also built the CBS object without warnings using the original arm64
> allyesconfig and allmodconfig W=1 settings. The strict full builds stop
> on existing override-init diagnostics in arch/arm64/kernel/sys.c;
> suppressing only that error then stops on format-truncation in the
> unchanged kernel/locking/lockdep_proc.c. Full diagnostic builds of both
> configs completed with W=1 KCFLAGS=-Wno-error, keeping warnings visible.
> These full-config images were built but not boot-tested; the runtime
> checks above used a smaller arm64 configuration.
> 
>  net/sched/sch_cbs.c | 24 +++++++++++++++++-------
>  1 file changed, 17 insertions(+), 7 deletions(-)
> 
> diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
> index 9ef31ecdaa..3dc4c1b4b6 100644
> --- a/net/sched/sch_cbs.c
> +++ b/net/sched/sch_cbs.c
> @@ -320,7 +320,7 @@ static int cbs_enable_offload(struct net_device *dev, struct cbs_sched_data *q,
>  	return 0;
>  }
>  
> -static void cbs_set_port_rate(struct net_device *dev, struct cbs_sched_data *q)
> +static s64 cbs_get_port_rate(struct net_device *dev)
>  {
>  	struct ethtool_link_ksettings ecmd;
>  	int speed = SPEED_10;
> @@ -337,10 +337,10 @@ static void cbs_set_port_rate(struct net_device *dev, struct cbs_sched_data *q)
>  skip:
>  	port_rate = (s64)speed * 1000 * BYTES_PER_KBIT;
>  
> -	atomic64_set(&q->port_rate, port_rate);
>  	netdev_dbg(dev, "cbs: set %s's port_rate to: %lld, linkspeed: %d\n",
> -		   dev->name, (long long)atomic64_read(&q->port_rate),
> -		   speed);
> +		   dev->name, (long long)port_rate, speed);

nit: port_rate is s64, no need for the (long long) cast.

> +
> +	return port_rate;
>  }
>  
>  static int cbs_dev_notifier(struct notifier_block *nb, unsigned long event,
> @@ -350,6 +350,7 @@ static int cbs_dev_notifier(struct notifier_block *nb, unsigned long event,
>  	struct cbs_sched_data *q;
>  	struct net_device *qdev;
>  	bool found = false;
> +	s64 port_rate;
>  
>  	ASSERT_RTNL();
>  
> @@ -366,8 +367,17 @@ static int cbs_dev_notifier(struct notifier_block *nb, unsigned long event,
>  	}
>  	spin_unlock(&cbs_list_lock);
>  
> -	if (found)
> -		cbs_set_port_rate(dev, q);
> +	if (!found)
> +		return NOTIFY_DONE;
> +
> +	port_rate = cbs_get_port_rate(dev);
> +
> +	spin_lock(&cbs_list_lock);
> +	list_for_each_entry(q, &cbs_list, cbs_list) {
> +		if (qdisc_dev(q->qdisc) == dev)
> +			atomic64_set(&q->port_rate, port_rate);
> +	}
> +	spin_unlock(&cbs_list_lock);

Why do we even keep cbs_list_lock ?

cbs_init(), cbs_destroy(), and cbs_dev_notifier() all run under RTNL,
just like taprio_list before commit a2c2a4ddc27d ("net/sched: taprio:
remove unnecessary taprio_list_lock"). Dropping cbs_list_lock avoids
the lock/unlock dance and lets cbs_dev_notifier() do a single pass
(querying the port rate lazily on the first match).

Also, since you already have a standalone TAP reproducer, could you
consider adding it as a selftest in a second patch?

Thanks!
