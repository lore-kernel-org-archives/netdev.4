Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280988;
	b=1NtUbsJBuj4Gw/Pc8EFrwnQIv9Aal5CspE9+y/CmFURmHdBJJ2CpzfkNKf7MB7Ki3/6E
	 aEsrBJlPR7AUKFwuNiTMsab8zTdmXIRWdtvnFV77BtSqiODlKr9FOoV+pd7cgMwD1EePq
	 vuaJ/6Ru8TBwU1W1wvR+Fk7OiggqRkjUu0tacjz6chL+TCDwe1qY7UEwa1CNfjXNx6lCu
	 6VR3z+sk3KDbN1aPGvqIIw+QrmDYfonyuLZ/0OSblwDTZptWfuAKwXBAPmrhQmeqANZTH
	 HL6H5Er4FVGSaJ8vDKISFA1EJk6L3AXBhnzP4a7LBGoS3csYK3OXLhWYG3TenbvHhgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280988;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=k6oCPOGdZPCllTOrsETPjK22QrGeexDkUmbYXLbK638=;
	b=RBszcKf0zi3PVOv7BgCoU9orOXkAXC4DpmOn/gqowNlQV56kNXjHAjYd/82U/0YZz3sC
	 /gEXO639SwaMEntfsnUCrmesa5q98ZU00uAlKYXEmVKSQPNxJl6CCsSmQhYd40uYsU/Jt
	 JUC8t6QjL3Ti6/9w0Unc5ag2aHVlqKTIQjeTEttWkWqQDSIDDqr+GdvzhaPBqAnVF+BM6
	 iWeQ7Oj8DbVhdg0PhAVOPmTUNk34+fO1J+lfbdONnWbGx8UuIHogyVAXUd1/B2k0FzoXM
	 K4M18pL/KbfCHc/CzqkLmSQcaYtN7OC5yS1tjZW1wSXEKq3VjJr1I4pXnqbIVJCpuNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXwL1Pp1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54B6606A324;
	Mon, 14 Dec 2026 20:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXwL1Pp1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 905E21F01564;
	Mon, 14 Dec 2026 20:43:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280988;
	bh=k6oCPOGdZPCllTOrsETPjK22QrGeexDkUmbYXLbK638=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XXwL1Pp1xDbVA9Y40gugy1j6ZUxCyRdGRtvzq0sN7GE0gyjYz+NXHWqBpuANXwnMS
	 w91gMUuA0fy7FKVXP9/QTk0SkPGmTWPTLPT3L0kGA9AWqudY6KasfMDvZg/LIpOxsM
	 2Gp960auCZFy1WdpG3YGDZdmpr6VYHxPK52j5Muryq0R7Vs7nEYFpNV1w5A1CBuXNK
	 WcEoj/BvqdBRggcU8IcWKieH3ifJGFd7knn5MIYtFMr8hy8oY7LJtZGBhPY7erFkQK
	 DMoSw0Uifzg3gRFsqFqLiqwx7NztWkb1T4bOF1OXaYr5bty6TTKVAO/GxLjuTJX0oZ
	 QTZYT1WLMzVJA==
Subject: Re: [PATCH net-next v3 5/8] net: ethernet: qualcomm: ppe: Add IPQ5332
 QM configuration
From: netdev-bot+sashiko@kernel.org
To: mail@tk154.de
Cc: netdev@vger.kernel.org, jie.luo@oss.qualcomm.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, willemb@google.com,
 horms@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, quic_leiwei@quicinc.com, quic_suruchia@quicinc.com,
 quic_pavir@quicinc.com, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-doc@vger.kernel.org
Date: Mon, 14 Dec 2026 20:43:07 +0000
Message-ID: <179728098716.3136.5518791277180849108@kernel.org>
In-Reply-To: <20261210193823.1419650-6-mail@tk154.de>
References: <20261210193823.1419650-6-mail@tk154.de>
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

- [Low] The IPQ5332 QM table added by this patch
  (ipq5332_ppe_qm_queue_config[1] in…

--

net: ethernet: qualcomm: ppe: Add IPQ5332 QM configuration

This patch adds IPQ5332 QM settings to ppe_config_qm(). Group0 gets 500
buffers, unicast queues get a ceiling of 300 and multicast queues get a
ceiling of 50, both with a resume offset of 18.

> diff --git a/drivers/net/ethernet/qualcomm/ppe/ppe_config.c b/drivers/net/ethernet/qualcomm/ppe/ppe_config.c
> index 1b69c94e095e9..4bc6eab376fd4 100644
> --- a/drivers/net/ethernet/qualcomm/ppe/ppe_config.c
> +++ b/drivers/net/ethernet/qualcomm/ppe/ppe_config.c
> @@ -376,6 +376,33 @@ static const struct ppe_qm_queue_config ipq5424_ppe_qm_queue_config[] = {

[ ... ]

> +	{
> +		/* QM settings for multicast queues 256 to 299. */
> +		.queue_start	= 256,
> +		.queue_end	= 299,
> +		.prealloc_buf	= 0,
> +		.ceil		= 50,

[Severity: Low]
Should this multicast entry end at 279 instead of 299?

The driver gives each PPE port its own multicast queues. Port 0 gets
PPE_P0_MULTICAST_QUEUE_NUM (16) and every other port gets
PPE_MULTICAST_QUEUE_NUM (4). In ppe.c, IPQ5332 is defined with three
ports:

    /* 2 physical ports and 1 EDMA FIFO. */
    #define IPQ5332_PPE_PORT_MAX		3

That works out to 16 + 2 * 4 = 24 multicast queues, 256 to 279.

The IPQ5424 table just above already follows this rule:

    /* Multicast queues are dedicated per PPE port. IPQ5424 has only 3 physical
     * PPE ports, versus IPQ9574's 6 PPE ports, so multicast queues 284 to 299
     * are not available on IPQ5424, ...

The IPQ5332 scheduler resource table added later in the series ("net:
ethernet: qualcomm: ppe: Add IPQ5332 scheduler resource configuration")
agrees. Its last port ends at 279:

    .ucastq_start	= 160,
    .mcastq_start	= 276,
    .mcastq_end	= 279,

With queue_end = 299, ppe_config_qm() still runs over queue IDs 280 to
299. For each of those queues it enables multicast admission control,
attaches the queue to group0 and clears the enqueue and dequeue disable
bits:

    PPE_AC_MULTICAST_QUEUE_SET_EN(multicast_queue_cfg, true);
    PPE_AC_MULTICAST_QUEUE_SET_GRN_GRP_ID(multicast_queue_cfg, 0);
    ...
    reg = PPE_ENQ_OPR_TBL_ADDR + PPE_ENQ_OPR_TBL_INC * queue_id;
    ret = regmap_clear_bits(ppe_dev->regmap, reg, PPE_ENQ_OPR_TBL_ENQ_DISABLE);

The result is 20 multicast queues programmed for ports 3 to 7, which
IPQ5332 does not have. They are static and have prealloc_buf = 0, so
there may be no visible effect. Is the 500-buffer group0 limit sized on
the assumption that those queues exist?

If IPQ5332 really uses the full 256 to 299 range, could the commit
message explain why it differs from the per-port rule? Otherwise, should
queue_end be 279 and the comment updated to match? The end of the series
still has queue_end = 299.

> +		.weight		= 0,
> +		.resume_offset	= 18,
> +		.dynamic	= false,
> +	},
> +};

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210193823.1419650-1-mail%40tk154.de
