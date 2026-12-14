Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280990;
	b=rx+C/gKOiTzbzCXSoqKfYwnFqbguRXMFeGQok1/COpbGq59djn4Y3JJcWUzkr5qaNXGu
	 vCHx1Gh2V462+AR6tmCrgKNvuLKHcf9jy51segJqBDqEcCeqGxL+onfDYSF3ZYoLyc6LY
	 XMIFfTLh/Z7RZLX+2bZiL9Vzfi/TQzYJl+5pZKUuxFitISux/pNDvl2h8tbE/5xFgrt24
	 KH6A1x09mg2IvdFF9z7LKD8wL05SfZOJikllDWJttqY+ikq2y36DZ15KK7ZTBfzTb2qbV
	 VTuta8Y2WUTm7hFphoU8ZeUUM4BtWkUsnH1AX+NvcTOYcvAoB4JDeWbSiGN1GJHy8Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280990;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wOya7giNdmNqd7ZdwT9sgDUoFxeIev4rS8SzlGi7q2o=;
	b=KnZy5C5oQIadXb5cCo20gAaa9bhSOnQdnzIkBSZCvGx0SWMqu3y6t+cTNPY0/xENAyA4
	 XhLsOBcnH6cSxPQWTnnaSgVaev0TR+3ZB9AAu8aRY+T9hsq34PPjE/5ZF3Ol0nAwmk4QW
	 I4Djmq7UXRaHL2YPzrZAeoc55Jo2o1kdjiCeFqauy8nrqhYKPp+z8r6rZCgWXn2zPTsjU
	 1yoEUbGA+6vzPU0kQ1GJ80ikJOcJvL7q6YJ1NPyVBXJJcXlGzt5fyiifCz1FC1NgJ+SyQ
	 puITuxFDdAdP+B/tQXm4cKoaUUaDynBo1UHnH32jz6C1c4ohZnlI1KjOkdR581EnaDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PiZgmvvC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E162606A686;
	Mon, 14 Dec 2026 20:43:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PiZgmvvC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4215D1F01567;
	Mon, 14 Dec 2026 20:43:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280990;
	bh=wOya7giNdmNqd7ZdwT9sgDUoFxeIev4rS8SzlGi7q2o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PiZgmvvCuqmS8LuksMJav++OQqjey456OAwWbiBLNmo20Dfm7Yyd7zX3Ih+sWDC1C
	 aDGxN+OaxX+q6UdXkN72vmsaYGt1cjCjvvuqSWdVWYY3WAkCiBJ4VkmfLP+l0NoduT
	 rytFJBKdqjWgB7kn65oq/+uMvSJzROBxGZB8nhk3x9N+5NfKK7oWb9xIUh3UnxbA3r
	 jFO3+d3AK5SEqhpVN6kffmCdiy3ZIbOqMRzdhVcQl0Mv+qjX06tspPKHcLedSpCw4Q
	 BpxG2+F/dYLEN9BHALRtrnWiHEcNOdHZ1vzrpK9HtyMLHBZbViSbZKYKpRyorsPD/U
	 fRk2nQr2Q67AA==
Subject: Re: [PATCH net-next v3 6/8] net: ethernet: qualcomm: ppe: Add IPQ5332
 scheduler resource configuration
From: netdev-bot+sashiko@kernel.org
To: mail@tk154.de
Cc: netdev@vger.kernel.org, jie.luo@oss.qualcomm.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, willemb@google.com,
 horms@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, quic_leiwei@quicinc.com, quic_suruchia@quicinc.com,
 quic_pavir@quicinc.com, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-doc@vger.kernel.org
Date: Mon, 14 Dec 2026 20:43:08 +0000
Message-ID: <179728098882.3136.12078398681577138244@kernel.org>
In-Reply-To: <20261210193823.1419650-7-mail@tk154.de>
References: <20261210193823.1419650-7-mail@tk154.de>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] At this commit, the new ipq5332_ppe_scheduler_res[] table and its
  IPQ5332_PPE case in ppe_port_resource_get()…
- [Low] The IPQ5332 multicast queue split in the new
  ipq5332_ppe_scheduler_res[] conflicts with the IPQ5332 QM table added…

--

net: ethernet: qualcomm: ppe: Add IPQ5332 scheduler resource configuration

This commit adds an IPQ5332 scheduler resource table for the CPU port, the
two Ethernet ports and the reserved pool. It selects the table from
ppe_port_resource_get() for IPQ5332_PPE.

> diff --git a/drivers/net/ethernet/qualcomm/ppe/ppe_config.c b/drivers/net/ethernet/qualcomm/ppe/ppe_config.c
> index 4bc6eab376fd4..4fe129e51a473 100644
> --- a/drivers/net/ethernet/qualcomm/ppe/ppe_config.c
> +++ b/drivers/net/ethernet/qualcomm/ppe/ppe_config.c
> @@ -1231,6 +1231,53 @@ static const struct ppe_port_schedule_resource ipq5424_ppe_scheduler_res[] = {
>  	},
>  };
>  
> +static const struct ppe_port_schedule_resource ipq5332_ppe_scheduler_res[] = {
> +	{	.ucastq_start	= 0,
> +		.ucastq_end	= 63,
> +		.mcastq_start	= 256,
> +		.mcastq_end	= 271,

[ ... ]

> +	{	.ucastq_start	= 160,
> +		.ucastq_end	= 175,
> +		.mcastq_start	= 276,
> +		.mcastq_end	= 279,

[Severity: Low]
In this table the last multicast queue owned by an IPQ5332 port is 279:
CPU has 256-271, port 1 has 272-275 and port 2 has 276-279. Does that
match ipq5332_ppe_qm_queue_config[], which an earlier patch in this series
added?

	{
		/* QM settings for multicast queues 256 to 299. */
		.queue_start	= 256,
		.queue_end	= 299,
		...
	},

For every queue up to queue_end, ppe_config_qm() programs AC thresholds
and clears the enqueue/dequeue disable bits. That enables multicast queues
280-299 even though no port in this table owns them.

These queues also get no L0 scheduler mapping. The ppe_port_sch_config[]
loop in ppe_config_scheduler() stops at num_ports, which is 3 on IPQ5332:

	for (i = 0; i < count; i++) {
		if (port_cfg[i].port >= ppe_dev->num_ports)
			break;

The IPQ5424 code trims its multicast range for this reason:

/* Multicast queues are dedicated per PPE port. IPQ5424 has only 3 physical
 * PPE ports, versus IPQ9574's 6 PPE ports, so multicast queues 284 to 299
 * are not available on IPQ5424, ...

It ends ipq5424_ppe_qm_queue_config[] at 283, which matches
ipq5424_ppe_scheduler_res[].

Should the IPQ5332 multicast QM entry end at 279? If queues 280-299 are
valid on IPQ5332 hardware, could that be documented next to the table?

[ ... ]

> @@ -1481,6 +1528,10 @@ int ppe_port_resource_get(struct ppe_device *ppe_dev, int port,
>  		scheduler_res = ipq5424_ppe_scheduler_res;
>  		scheduler_res_len = ARRAY_SIZE(ipq5424_ppe_scheduler_res);
>  		break;
> +	case IPQ5332_PPE:
> +		scheduler_res = ipq5332_ppe_scheduler_res;
> +		scheduler_res_len = ARRAY_SIZE(ipq5332_ppe_scheduler_res);
> +		break;

[Severity: Low]
Can probe reach this new case at this commit?

ppe_hw_config() calls ppe_config_scheduler() before ppe_queue_dest_init()
and ppe_queues_to_ring_init(), the probe-time users of this table. At this
commit ppe_config_scheduler() only handles IPQ9574_PPE and IPQ5424_PPE:

	switch (ppe_dev->type) {
	case IPQ9574_PPE:
		...
	case IPQ5424_PPE:
		...
	default:
		dev_err(ppe_dev->dev, "Invalid PPE type %d\n", ppe_dev->type);
		return -EINVAL;
	}

On a qcom,ipq5332-ppe device, probe fails there with -EINVAL. By that
point the BM and QM settings have already been written:

ppe_hw_config()
    ppe_config_bm()
    ppe_config_qm()
    ppe_config_scheduler()   <- returns -EINVAL for IPQ5332_PPE

The next patch in the series, "net: ethernet: qualcomm: ppe: Add IPQ5332
scheduler configuration", adds the IPQ5332_PPE case to
ppe_config_scheduler() and fixes this. IPQ5332 probe already failed at
the same point before this patch, so only bisection is affected.

Would it be simpler to order the scheduler configuration patch before this
one?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210193823.1419650-1-mail%40tk154.de
