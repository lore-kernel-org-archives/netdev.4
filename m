Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951430;
	b=gCvxiPQtyT39QZPLnY+Td7Hz/PZ2qokw/vOD1AptZoLSXh2tvVngodaurnJR875gPv/l
	 Wb18x+8/5RuKxKqsf0huIxvp4j80buge7GPYqhdOgPniMCsQUMGCaLXfDUpjbQ579grwA
	 4tO9mPkkskqm1nsSbDtLR3j0PyQSvN422fUgotyidtyUeqGI1SMLoA6J2P0ChhacGjPwL
	 bw/HrJpZ4A98UByXXm1KL+oBuXfjgDjw6CaDTbrKEQSdKPih4wJPrSe2rXH9ZG1ST1IS1
	 H+NCs5Z+2zV0h+h7rZMIQoVjeZAfr0F9tL5kHXr308DqZ79y1k1qEc9kCxnjTC13UgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951430;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZH3SFG3jqUHk2XFx5YWO9kQxL3wpcYw6X5CeDULp3mg=;
	b=3EPWP1FqsFrC2yT3b+UBLJOZVxizYHheaM4hTRKgdILKBVAAdK/1m9pxbyLPIkSoRXsh
	 GuKb0AIvUjmaailpyYvs3fkqEd7cXTNySfhAIFx9VkT0AlpY6aNqN+HKaK5dvxVxtHDp1
	 5p9XuppjmzyOfB7KnfNDPOwEtOdBWWapcWyecS0KQ1jF53+B8vGBO/hnFsNaz0UiUUFjB
	 TgDm1YJN0/+RUPTS3FH+XHc1DYTZE59lcMtjQee78gqPAbNcUV7YZaUPx3GB82dMrqr/L
	 GyeRQBGZJ/HXTOfukppbK3HaQTijxdsBzszGBR8tnK4pMEHy5qQ8Op3iyUhX7Z7vBTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7ZbhKPL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E928606A330
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7ZbhKPL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51AB11F0092B;
	Fri, 11 Dec 2026 01:10:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796951429;
	bh=ZH3SFG3jqUHk2XFx5YWO9kQxL3wpcYw6X5CeDULp3mg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=I7ZbhKPLFroSlxt9Iz8Y4knTg4bsXZMil6ZmNdTfUZ6L27YdRTXcuTC29kuGFt/J2
	 AiTT8ctmwaZlRYgVULL9bVAFosA2/bxe6MhtDRM0UtODhyFMrfUYuEKL7KM1yeD5uS
	 hYCrMoAdaZJT0XbQtRmfMqCUJ0n3x7UJCCtTij5DwCw150o4Elix06zKXRQ83gCzKe
	 +3v85oV3vn40ijpiNzrkQiBvfhh2aa1YiCv1Z8peYdDm46ucuxnP9DevB0I7Pe+6I2
	 zCOW8Ke1Nbw2ijCTpEzeGQE9GsQQy3NueEBcIfzBAta22H0N4mz7hDFPJnSk3TqbCq
	 ph4Cb3b1YkpaQ==
Subject: Re: [PATCH net-next v6 02/10] bnxt_en: Clear bp->total_irqs when
 disabling IRQs
From: netdev-bot+sashiko@kernel.org
To: michael.chan@broadcom.com
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
Date: Fri, 11 Dec 2026 01:10:28 +0000
Message-ID: <179695142884.3148.14426064547099019454@kernel.org>
In-Reply-To: <20261210003552.3501459-3-michael.chan@broadcom.com>
References: <20261210003552.3501459-3-michael.chan@broadcom.com>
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

- [Low] This patch rewrote the comment on irq_tbl_lock to list the fields
  it protects: "irq_tbl, the vector number entries, and irq_tbl_size".

--

bnxt_en: Clear bp->total_irqs when disabling IRQs

This patch clears bp->total_irqs when bp->irq_tbl is freed, so that a
later bnxt_reserve_rings() does not call bnxt_change_msix() on a NULL
bp->irq_tbl. It adds bp->irq_tbl_size to prevent out-of-bounds
bp->irq_tbl[] accesses, and sizes the table from bp->max_irqs for
dynamic MSI-X. It also skips a second bnxt_init_int_mode() call in
bnxt_io_resume() when the table is already valid.

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.h b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
> index 3ded1a9e98194..1c84c77bb0836 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.h
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.h
> @@ -2486,8 +2486,9 @@ struct bnxt {
>  	 pci_channel_offline((bp)->pdev))
>  
>  	struct bnxt_irq	*irq_tbl;
> -	/* Protects irq_tbl and the vector number entries.  Writers hold
> -	 * netdev_lock and irq_tbl_lock during run-time.  Readers hold either.
> +	/* Protects irq_tbl, the vector number entries, and irq_tbl_size.
> +	 * Writers hold netdev_lock and irq_tbl_lock during run-time.  Readers
> +	 * hold either.
>  	 */
>  	struct mutex	irq_tbl_lock;

[Severity: Low]

Should bp->total_irqs be listed in this comment as well?

This patch treats total_irqs as protected by irq_tbl_lock in other
places. The new error path in bnxt_init_int_mode() takes the lock only
to clear it:

msix_setup_exit:
	...
	mutex_lock(&bp->irq_tbl_lock);
	bp->total_irqs = 0;
	bp->irq_tbl_size = 0;
	mutex_unlock(&bp->irq_tbl_lock);

bnxt_clear_int_mode() now also clears total_irqs inside the locked
section.

bnxt_change_msix() uses total_irqs as the loop bound and the irq_tbl[]
index while holding irq_tbl_lock. The new "total > bp->irq_tbl_size"
check only works if total_irqs and irq_tbl_size stay consistent.

The success path of bnxt_init_int_mode() still writes total_irqs
without irq_tbl_lock. That write happens before irq_tbl and
irq_tbl_size are published under the lock:

	bp->total_irqs = total_vecs;
	rc = bnxt_adj_rings_to_irqs(bp);
	if (rc)
		goto msix_setup_exit;

	mutex_lock(&bp->irq_tbl_lock);
	bp->irq_tbl = irq_tbl;
	bp->irq_tbl_size = tbl_size;
	mutex_unlock(&bp->irq_tbl_lock);

bnxt_reserve_rings() and bnxt_check_rings() also read total_irqs
without irq_tbl_lock. They do run under netdev_lock.

This doesn't look like a functional problem today. bnxt_change_msix()
bails out while bp->irq_tbl is NULL, so the unlocked write in the
success path cannot race with it.

Could the comment include total_irqs, or could the writes be made
consistent? Either change would make it clear which accesses need
irq_tbl_lock.

>  
> @@ -2500,6 +2501,7 @@ struct bnxt {
>  	 */
>  	unsigned long		*ring_affinity_set;
>  	int			max_irqs;
> +	int			irq_tbl_size;
>  	int			total_irqs;
>  	int			ulp_num_msix_want;
>  	u8			mac_addr[ETH_ALEN];

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210003552.3501459-1-michael.chan%40broadcom.com
