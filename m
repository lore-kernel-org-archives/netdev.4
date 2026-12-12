Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084665;
	b=TIgE+fK70HNAwFFUExmdu1fUMYpBd5AW5KdhbXz0dGNBY6MvdSnEWTzkjCCwuciP1kUj
	 uRKnKDUKH4nADmYwEL92pnPtGsVHmq+io+6xoJ3KiD0Cm6+QdLn9SsVOWOw+Bpr2h3flX
	 yDYAJg8ifb9+IN/a7hH7Xmle9vyfYzwLc62aTidlBb/1uTRdURPU3K+n8wU6W1MJBV0Mm
	 o4dT+Y9hTPc3969HaICkoJyZUizOUUaZAbfGi2W7axC+pWrhCUqpJZo8MT1P53V5GPETa
	 hI9scWLfVDBKn3dF2L3nRHY19HBHOKcRXkdrE9Lj75fUUioryLREctDjhDO+/jOXV/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084665;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2RuyofVST6UwlGkn+iZSn6XrUqD+3fzC3RLUbrP1P8c=;
	b=SRW9jDGf02r9eYJ9C3Um8o2wh8bjl8CVg8ITzPrAu8XO25olxUEUfPQjXH3cYbRkyKBE
	 yh0KA+4vc7/fxc33F6nC2dxsg6vMX8k31FnWORpR21h64jSfZ6wr/h+wFNII7OjzvTEud
	 ApzKizxZNBAEvL1BN28T2SiXD11/mAOuEo23DPQFrwIvOe5+3gnKsPEKnY8erVEJ/m5JA
	 ToEg/UlCLSmFgSvXMuuPPZXk056Cam/jQKpSUHRIbUL20CtnMknR6E2giucMZYQ2xhCaJ
	 OIXAooM0rSvsbBcB69HdKfYzC5Eqy7v0LbITQebQ/EKvhk2JEIDpxiiL9u7XlVsmhjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PtJ8lU3+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2065B606A330
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 14:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PtJ8lU3+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23E2D1F00936;
	Sat, 12 Dec 2026 14:11:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084664;
	bh=2RuyofVST6UwlGkn+iZSn6XrUqD+3fzC3RLUbrP1P8c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PtJ8lU3+W0iNKT3D1kXp4DTygE2zVxTQn7Iu77zkWnfYO4UY+4hS98aQPJuW0vmNv
	 iW1c14jV3aKDOwhCM2BJEjb8z3XRvDz840D/GH+Ol5u/GM8Ef+V6OnLiSCYG8DynaE
	 YXDiCM6KoeyDzq1qYMc3BKQ9j5Tr+wYzk2cAiss8HaKWTaSr6Szrf493xGkphk8xDC
	 JTNzQWaHZGbYQidyrPxHXSf+jF2YN/jd1QTpJmUUdOa2wkSK6HC7qFuQiD4rIC71i1
	 jleNKxsYmxwbus3AtKHkaq7/EqCY9H1vYN68+hQXLzQU8wvIvfJFHTwco6yjTTzf1C
	 DtiFJjZua4v/g==
Subject: Re: [PATCH v3 02/11] net/xsc: add doorbell and cmdq MMIO accessors
From: netdev-bot+sashiko@kernel.org
To: tianx@yunsilicon.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, leon@kernel.org,
 huangjunxian6@hisilicon.com, weihg@yunsilicon.com, netdev@vger.kernel.org,
 kerneljasonxing@gmail.com
Date: Sat, 12 Dec 2026 14:11:03 +0000
Message-ID: <179708466368.3148.18382797266360644587@kernel.org>
In-Reply-To: <20261208120458.692010-3-tianx@yunsilicon.com>
References: <20261208120458.692010-3-tianx@yunsilicon.com>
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

- [Low] In drivers/net/ethernet/yunsilicon/xsc/pci/doorbell.c, the
  comment and the macro name describe bit 31 of the CQ doorbell word…

--

net/xsc: add doorbell and cmdq MMIO accessors

This commit adds doorbell.c to the xsc PCI driver. It contains helpers
that build and write the TX, RX, CQ and EQ doorbell words, plus helpers
that read and write the cmdq PID/CID, buffer address and error status
registers. The helpers are declared in xsc_core.h.

> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/doorbell.c b/drivers/net/ethernet/yunsilicon/xsc/pci/doorbell.c
> new file mode 100644
> index 0000000000000..25aeb1c8de26e
> --- /dev/null
> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/doorbell.c
> @@ -0,0 +1,134 @@

[ ... ]

> +/* doorbell words */
> +#define XSC_TX_DB_DATA0_NEXT_PID_MASK	GENMASK(15, 0)
> +#define XSC_TX_DB_DATA0_QP_ID_MASK	GENMASK(30, 16)
> +#define XSC_RX_DB_DATA0_NEXT_PID_MASK	GENMASK(12, 0)
> +#define XSC_RX_DB_DATA0_QP_ID_MASK	GENMASK(27, 13)
> +#define XSC_CQ_DB_DATA0_NEXT_CID_MASK	GENMASK(15, 0)
> +#define XSC_CQ_DB_DATA0_CQ_ID_MASK	GENMASK(30, 16)
> +#define XSC_CQ_DB_DATA0_ARM		BIT(31)
> +#define XSC_EQ_DB_DATA0_NEXT_CID_MASK	GENMASK(10, 0)
> +#define XSC_EQ_DB_DATA0_EQ_ID_MASK	GENMASK(21, 11)
> +#define XSC_EQ_DB_DATA0_ARM		BIT(22)

[ ... ]

> +void xsc_arm_cq(struct xsc_core_device *xdev, u32 cqn, u32 next_cid,
> +		u8 solicited)
> +{
> +	/* Writing DB_CQ_FUNC arms the CQ either way; this bit only selects
> +	 * between arm-next (0) and arm-solicited (1).
> +	 */
> +	u32 db = FIELD_PREP(XSC_CQ_DB_DATA0_NEXT_CID_MASK, next_cid) |
> +		 FIELD_PREP(XSC_CQ_DB_DATA0_CQ_ID_MASK, cqn) |
> +		 FIELD_PREP(XSC_CQ_DB_DATA0_ARM, !!solicited);

[Severity: Low]
This isn't a bug, but does the name XSC_CQ_DB_DATA0_ARM describe bit 31
correctly?

The comment above says that writing DB_CQ_FUNC always arms the CQ, and
that bit 31 only chooses arm-next (0) or arm-solicited (1). The bit is
also filled from the solicited argument. Both of those conflict with a
name that reads as an arm-enable bit.

The EQ doorbell next to it uses the same naming pattern for a bit that
really does enable arming:

xsc_update_eq_ci() {
    ...
		 FIELD_PREP(XSC_EQ_DB_DATA0_ARM, !!arm);
    ...
}

A later caller that goes by the macro name and the EQ pattern could set
the bit to 1 to mean "arm" and get solicited-only events instead.

Current callers, for example xsc_cq_notify_hw_rearm(), pass
solicited=0, which matches the comment. If the name is right and the
comment is wrong, then passing 0 on every rearm would leave the CQs
unarmed.

Could the macro be renamed to something like XSC_CQ_DB_DATA0_SOLICITED?
Or could the comment be fixed instead, whichever one matches the
hardware?

> +
> +	writel(db, xdev->bar + DB_CQ_FUNC_MEM_ADDR);
> +}
> +EXPORT_SYMBOL_GPL(xsc_arm_cq);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208120454.692010-1-tianx%40yunsilicon.com
