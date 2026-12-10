Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898648;
	b=ksth7a06MWZeixrVU+s42SGR+grf+QC0F42i4FUhJiawmW9BLZL9aVi9CDb0ZZL68vEo
	 y4+AoZM8ykSliulGbL2th2CwXgcp+vQ9JlXNOrCEEtJPuZmrGsSsi+NZTT3L1QGkCxssF
	 tGTIcEscvjJsZk1tMY9kKdCtLIXnWYKz0aPlNYMN6ikpN+OeDchgLhtdK+jAzHF8xLr2J
	 7sezKA7qgf8UKe9B2qZK0JQpSJU+GZ2ZGXM+MxLIfeQEcw+BEUUhW+mI75E4LRCEBPTtn
	 iI6DZWcD+RSW0l84bp2mPcCw8GPumMrdK9CKNjGZYuPDFD4avUGo4CxzaVFscOOVAsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898648;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=bwPikqUmDugrseW0C2yMUTQtAl8DnVrFpspome+Eku0=;
	b=gnwhVIVSp7tN8k8WOKV3mmqpp3ytuLPUduVX18qplG5QKcv84oDQZGZyOWVrw/CoG/mz
	 AbmIBVVKwIL6QhvGqco9SbMskJYPexbpLe7DL8GbkaEMrrDtVdCpNrU6729HABjP5u+kF
	 bpcbXc0P9MV3+sCm7oC/KB1AKXz0JwrxbRT09X+v0Tfqvh02cZq6LPy6Oo86VDNhyNqVz
	 NhtWvqJlbfaBKLA9LoK4IN5qqyE8IyVmWLxAN6IN4fszAee+n9XJablPEALJNn6OCvDPt
	 myCYe7IEmulGsmMf9RzjoRYMFIyBwpZ/TNDU1ipjENbsjxa3FZEWGcqw1lVYjq8EqDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0Y9q+bgo;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A2F606A32E
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A2F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0Y9q+bgo
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B366D1A1A07;
	Thu, 10 Dec 2026 10:30:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 88205604ED;
	Thu, 10 Dec 2026 10:30:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4110411ED274A;
	Thu, 10 Dec 2026 11:30:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796898645; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=bwPikqUmDugrseW0C2yMUTQtAl8DnVrFpspome+Eku0=;
	b=0Y9q+bgoX8jVVIUNFxlS5nyOvCM3OYPwjEbK0OVHZz8krrGkTUjUw2lJfT8Y1BI0nGE3Y/
	odopuqIwYliZVgQBsfiZ/CbGIRrCnre/c0OYFPRQG3a28Pfe+BQHQDxifYF8qZRb4LvuKQ
	rzMC7c3aT4nHo3TtbLg9nW/EJyJNGhXr8e+5o+uf+nliAEgErraanJJGOzNA8tWbAReIgi
	oR//yiBi8kJ4MZxVtyAdM6jqy7Z4DVnC6NjjsOanvg+mKQ45/GuTAUMxqhWN8Y2B+9mwnN
	QubLIcb7vszApCMMpvt+1eR+gPjf636Ihs+7Q408/BXCpaF55Am+lJy519we4g==
Message-ID: <e3dbed9c-5b9b-41ba-8816-793949d6ff4f@bootlin.com>
Date: Thu, 10 Dec 2026 11:30:41 +0100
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
Subject: Re: [PATCH net 2/2] net: stmmac: align BUF_SIZE_8KiB to 16 bytes
 within 13-bit descriptor field
To: Chen-Yu Tsai <wens@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Arun Iyengar <aiyengar1990@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
References: <20261208145335.2357050-1-wens@kernel.org>
 <20261208145335.2357050-3-wens@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261208145335.2357050-3-wens@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/8/26 15:53, Chen-Yu Tsai wrote:
> Commit 8137b6ef0ce4 ("net: stmmac: Fix RX packet size > 8191") changed
> BUF_SIZE_8KiB from 8192 to 8188 so it fits in the 13-bit enhanced RX
> descriptor RBS1/RBS2 field (ERDES1_BUFFER1_SIZE_MASK) and is a multiple
> of 4 bytes.
> 
> However, DesignWare MAC DMA engines require RX buffer sizes to be a
> multiple of the DMA bus width (4, 8, or 16 bytes for 32-, 64-, or
> 128-bit buses) [1]. Because BUF_SIZE_8KiB is used as the RX buffer size
> across DMA descriptors and registers, 8188 (0x1ffc) is only 4-byte
> aligned and violates the alignment requirement on 64- and 128-bit buses
> (where hardware ignores the lower bits).
> 
> Align BUF_SIZE_8KiB to 8176 (8192 - 16), matching the 16-byte alignment
> of BUF_SIZE_16KiB (16368) and BUF_SIZE_2KiB (2032).
> 
> This patch and commit message were drafted with Antigravity (AI coding
> assistant) under the author's direction and review, and compile-tested
> with W=1 C=1 on arm and arm64 (not hardware-tested). I don't have
> hardware that supports enhanced descriptors.
> 
> [1] STMicroelectronics STM32F4 Reference Manual (RM0090 Rev 22),
>     section 33.6.8 (RDES1 RBS1/RBS2);
>     Intel Arria 10 Hard Processor System Technical Reference Manual
>     (683711, 2023.07.23), section 18.5.3.2.2, Table 192
> 
> Fixes: 8137b6ef0ce4 ("net: stmmac: Fix RX packet size > 8191")
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com

Maxime

> ---
>  drivers/net/ethernet/stmicro/stmmac/common.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
> index 947eac0170aa..fe47760058d7 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -533,7 +533,7 @@ struct dma_features {
>  
>  /* RX Buffer size must be multiple of 4/8/16 bytes */
>  #define BUF_SIZE_16KiB 16368
> -#define BUF_SIZE_8KiB 8188
> +#define BUF_SIZE_8KiB 8176
>  #define BUF_SIZE_4KiB 4096
>  #define BUF_SIZE_2KiB 2032
>  

