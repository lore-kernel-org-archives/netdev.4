Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052492;
	b=h7xp+RAPNhIGc0gLHCkaoQBoyZTsWrCg0cJMOdICO6NXq29zXscUEsk3KZJOc6L0AVkL
	 XmrSQt2XJivZGSRnpTLUlgB3ih/T6NFmYymQY7QDnA0HIRa72ISAs879WsFZ/PdvuIqaD
	 H9wVuUe9Aba1OAoN2Rk+Ewln57LljBqKI1/EcDjoOPbbzZ6Aeex7w3X5bO8rloXGEfMP8
	 8VeXQ8qWzqGR7UmgnUWIisridf1AhW/vF+5/oL7prtziS7hwSdahMLx8lEvpNlrYkoTGF
	 khM+rJd5r+xskLFtqm9ldxwACcBtmrhySO/7NO9B21AAJZx8cnee/DFFS+tTSD16RUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qnhxg02SmEa2hlBs5YZTVxDmutzqDBtzBQ1JXO9/zB8=;
	b=iPuUrSV0TWDgVlpaDjt25TeJh7CThWEEf/6GViXmcdgwFidSXAay3aXG0m1WwvEzMOWr
	 6K9R8Im6QCE2pMs3UAyxp4+TRtDjjcHMipidZcS2T62lGVCD4bUYL0koFvcAGAqN0Hlr7
	 l9eT31HTt7UDLLm3zaGV8EFGX41xVdYgNy53+QTpsfTxWQrT6uNI2k6gq5cB/6VSvLNY1
	 kLXvsbxCb2hlOR4CLc5OvzgfrNH9QxuYsjx1mVoMcfJwEu8T33W3S8yw0xpaus3iXcxnn
	 QaLJuyWxE+xUHGIwS0n8Tfm8fPhgnMCYZ80AgWMXbgacFSUD7Kcd+6KazX86a9Ym8MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lMqn2Jp+;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 656CC606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 19:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 656CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lMqn2Jp+
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f23caebb97so1390380b3a.3
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 11:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1798052491; x=1798657291; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qnhxg02SmEa2hlBs5YZTVxDmutzqDBtzBQ1JXO9/zB8=;
        b=lMqn2Jp+87YlSxlMlp4sVtoN6o0bGGIrMwfLzZ8/vaPuTi0IsrJk5jEJihDsxh9Gwx
         st3mH1LNgi6oI+9hEwEXXtIxRlYH89DuBpEF27MNoipw7I2EQGmuaqNYtwKwfMXZsL/l
         3sFsTB8BolH8lY8uc6NrA20XgwlxAXRExMrdehhk7vffR8DvlUColwRkX88d6IQI30ZJ
         esrpZkatzhb9/J2lHG2TVzfX27CzImIGtULA23u2CJ9sRff2PCwF6h4e06cce4kPbfr0
         UJwSvme9scU960mwfO2CHieU0xpibZmOHTdGiOKSETXh5Y8dN9bdLfvXcqrnSGOVQVWB
         QowA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798052491; x=1798657291;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qnhxg02SmEa2hlBs5YZTVxDmutzqDBtzBQ1JXO9/zB8=;
        b=p4KRs+gS44LzRz3gXVVQlpf5kAoteo8gs0dO/X2DMk2rYMQQt4K/4lRCW96pvSuvlk
         zmCBi/JWXQLzkYSysKCYIfOBLjbiapjnhC/KzJzi5ePA8su9DeXZq2fvnhXDq1g6rctV
         hiG62OuV17dOa9fHeVNi9T91UOUFRlgHM4ZhsC9LlO20jJk69l7zYdXbKFrti/zOQHLn
         xRUgAa8mi10Pj3FdvZdptIVv6137dprLrFaRb3rtsEVHICx8S1K+1qzxHBhtoSEE2cm4
         e0JPvaF/XECEm3NXFIddw5++fRnYOuvaTYnJC7bdQySHo/gtOTb9G+sdiaPFaiXhTV6O
         Tx1w==
X-Forwarded-Encrypted: i=1; AL+hErHWa2G3wceEkifbi+ah2ZiT1uvf18kmXs0EJ/nVg16zp18pmAEY2XI359h4wecF+MopMH5hQPc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6Z9Cg0jFaTprZL8RzDsbiBlB/I5EzRkmFuUcFpNQj9gBAiotF
	+qhLlUyz4Jf/UPvgaKixLONXJSyxa1HHkP89xZEkI9TG/3pAiHdKi72+ytJLeZm4vME=
X-Gm-Gg: AZFdTZfGl+f2XdrCwfmoP+mW9aPxyhmFTqodeWFKKQ6ibZcH6m8kkMItHoO56TSvETD
	ZWvIWyKy60ZAzPlnDeZylNHjSnDuX4ST5EaecRTgSHluzhVL3DuwJKhRrPuMN6Vt2PPXWycNRo8
	jwYBKo6x4uprh/apMX20lALvU9RrQ6y3ULkMAX1IP4Mgbo9nudKQWuNLOIInUceTQiBMUcgmXFK
	LS1WLuMaE/N0Px0mC5wsvaHXbyJCcv3ZkiJCuoJNnvcmlV53fBblxzNseazESNtW18n591PKKqY
	AnKK4oVrBXYyfGP/3hSlWTNuBIPkxOANu+BgSWfrhHQhyvy+lDSbU3ZFMBxQwc9sFBp0Cv8RO5A
	nEaLWvXxaysioEryxZJTf1+bjnz2RyZj/+Sqc0Tk4wPm6CodOSDH2ZaWQ04ru22sg0r0dGTnnuA
	hV933v3PHsCdQwh9crbAwSLk0WQvqnWxZjj2MprCfJBO/z3tizsSHSi/qr0W/yTF/mt0Ve4cZ0j
	YCZPjE20gLmvKbR8wWzmgQUKpKBxwd6FXb13go/cfub696/fxrksGp5Hhv3yUehhCq5uqO38ASe
	mLYWjsL7G2egOzTIYckBA5ILudlWvJureE9IHxiNTdMhBc15DYInwXOtzG7p/AKT
X-Received: by 2002:a17:90b:39cf:b0:3b9:b4a2:3cb4 with SMTP id 98e67ed59e1d1-3bbbb6b5678mr5702926a91.27.1798052490363;
        Wed, 23 Dec 2026 11:01:30 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:74::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b23d1esm23965906a91.9.2026.12.23.11.01.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 11:01:29 -0800 (PST)
Date: Wed, 23 Dec 2026 11:01:28 -0800
From: Joe Damato <joe@dama.to>
To: Pavan Chebbi <pavan.chebbi@broadcom.com>
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
	andrew.gospodarek@broadcom.com, davem@davemloft.net,
	edumazet@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com
Subject: Re: [PATCH net v3 3/4] bnxt_en: Propagate MRU update errors in queue
 stop and start
Message-ID: <aywaiDvG3CNFRVt8@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>, michael.chan@broadcom.com,
	kuba@kernel.org, andrew+netdev@lunn.ch,
	andrew.gospodarek@broadcom.com, davem@davemloft.net,
	edumazet@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com
References: <20261222081921.2190218-1-pavan.chebbi@broadcom.com>
 <20261222081921.2190218-4-pavan.chebbi@broadcom.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222081921.2190218-4-pavan.chebbi@broadcom.com>

On Tue, Dec 22, 2026 at 01:49:20PM +0530, Pavan Chebbi wrote:
> bnxt_set_vnic_mru_p5() discards the firmware status from VNIC_UPDATE.
> A failed clamp during queue stop therefore goes unnoticed and the queue
> is released while firmware may still steer packets to it. A failed
> restore during queue start brings the queue up with a stale MRU. Both
> were found by code inspection.
> 
> Return the VNIC_UPDATE error and restore the cached MRU if an update
> fails. Skip VNICs that have no firmware VNIC, and replace
> bnxt_set_rss_ctx_vnic_mru() with bnxt_set_queue_vnics_mru(), which also
> covers the driver's VNIC array.
> 
> Queue stop still releases the queue when clamping fails, because a
> caller that is tearing down a memory provider unmaps its buffers as
> soon as ndo_queue_stop() returns and does not check the result. Log the
> failure and schedule a reset, which recovers the steering that firmware
> still has for the released ring.
> 
> If an MRU update fails during queue start, use the unwind added by the
> previous patch.
> 
> The cached MRU of the first VNIC can stay non-zero, either because its
> clamp failed or because the queue is not in its RSS table and the clamp
> skips it. NAPI then still sees the VNIC as active and may schedule the
> DIM work after queue stop has cancelled it. Cancel the work again once
> NAPI is disabled, and mark the accesses to the cached MRU, which NAPI
> reads without a lock, including the store in bnxt_hwrm_vnic_cfg().

i feel like it would be helpful (for me at least) for the commit message to
explain what's up the data race annotations included in the patch. seems like
an important piece of this patch and (unless i missed something) i don't feel
like it's mentioned in the commit message.

> Fixes: b9d2956e869c ("bnxt_en: stop packet flow during bnxt_queue_stop/start")
> Fixes: 5dacc94c6fe6 ("bnxt_en: Update MRU and RSS table of RSS contexts on queue reset")
> Signed-off-by: Pavan Chebbi <pavan.chebbi@broadcom.com>
> ---
>  drivers/net/ethernet/broadcom/bnxt/bnxt.c | 88 ++++++++++++++---------
>  1 file changed, 55 insertions(+), 33 deletions(-)
> 
> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index 239db05c169c..33622c924fa7 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -3058,7 +3058,8 @@ static bool bnxt_vnic_is_active(struct bnxt *bp)
>  {
>  	struct bnxt_vnic_info *vnic = &bp->vnic_info[0];
>  
> -	return vnic->fw_vnic_id != INVALID_HW_RING_ID && vnic->mru > 0;
> +	return vnic->fw_vnic_id != INVALID_HW_RING_ID &&
> +	       READ_ONCE(vnic->mru) > 0;
>  }
>  
>  static irqreturn_t bnxt_msix(int irq, void *dev_instance)
> @@ -7076,7 +7077,7 @@ int bnxt_hwrm_vnic_cfg(struct bnxt *bp, struct bnxt_vnic_info *vnic)
>  	req->dflt_ring_grp = cpu_to_le16(bp->grp_info[grp_idx].fw_grp_id);
>  	req->lb_rule = cpu_to_le16(0xffff);
>  vnic_mru:
> -	vnic->mru = bp->dev->mtu + VLAN_ETH_HLEN;
> +	WRITE_ONCE(vnic->mru, bp->dev->mtu + VLAN_ETH_HLEN);
>  	req->mru = cpu_to_le16(vnic->mru);
>  
>  	req->vnic_id = cpu_to_le16(vnic->fw_vnic_id);
> @@ -11260,9 +11261,11 @@ static bool bnxt_vnic_has_rx_ring(struct bnxt *bp, struct bnxt_vnic_info *vnic,
>  static int bnxt_set_vnic_mru_p5(struct bnxt *bp, struct bnxt_vnic_info *vnic,
>  				u16 mru, int rxr_id)
>  {
> +	u16 old_mru = vnic->mru;
>  	int rc;
>  
> -	if (!bnxt_vnic_has_rx_ring(bp, vnic, rxr_id))
> +	if (vnic->fw_vnic_id == INVALID_HW_RING_ID ||
> +	    !bnxt_vnic_has_rx_ring(bp, vnic, rxr_id))
>  		return 0;
>  
>  	if (mru) {
> @@ -11274,33 +11277,53 @@ static int bnxt_set_vnic_mru_p5(struct bnxt *bp, struct bnxt_vnic_info *vnic,
>  		}
>  		if (rxr_id == vnic->default_rx_ring) {
>  			rc = bnxt_hwrm_vnic_cfg(bp, vnic);
> -			if (rc)
> -				return rc;
> +			if (rc) {
> +				netdev_err(bp->dev, "hwrm vnic %u cfg failure rc: %d\n",
> +					   vnic->vnic_id, rc);
> +				goto err_mru;
> +			}
>  		}
>  	}
> -	vnic->mru = mru;
> -	bnxt_hwrm_vnic_update(bp, vnic,
> -			      VNIC_UPDATE_REQ_ENABLES_MRU_VALID);
> +	WRITE_ONCE(vnic->mru, mru);
> +	rc = bnxt_hwrm_vnic_update(bp, vnic, VNIC_UPDATE_REQ_ENABLES_MRU_VALID);
> +	if (!rc)
> +		return 0;
>  
> -	return 0;
> +	netdev_err(bp->dev, "hwrm vnic %u set mru failure rc: %d\n",
> +		   vnic->vnic_id, rc);
> +err_mru:
> +	WRITE_ONCE(vnic->mru, old_mru);
> +	return rc;
>  }
>  
> -static int bnxt_set_rss_ctx_vnic_mru(struct bnxt *bp, u16 mru, int rxr_id)
> +static int bnxt_set_queue_vnics_mru(struct bnxt *bp, u16 mru, int rxr_id)
>  {
>  	struct ethtool_rxfh_context *ctx;
>  	unsigned long context;
> -	int rc;
> +	int i, rc, err = 0;
> +
> +	for (i = 0; i < bp->nr_vnics; i++) {
> +		rc = bnxt_set_vnic_mru_p5(bp, &bp->vnic_info[i], mru, rxr_id);
> +		err = err ?: rc;
> +		/* Stop at the first error when programming, as the caller
> +		 * unwinds the queue. Keep clamping after an error, as the
> +		 * queue is released either way.
> +		 */

if the fw times out (idk if the timeout is propagated up through
bnxt_set_vnic_mru_p5's return?) does it make sense to keep attempting to
clamp?

i guess the case i am asking about is: if the FW is hung and a clamp times
out, then all of the following clamps will each hang one by one.

not sure if the logic should check for the specific error codes (if they are
even available?) before continuing to clamp.
