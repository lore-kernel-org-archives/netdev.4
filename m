Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953596;
	b=CzTF+NDrSCsEntuRcnU/UD+tmKkn6boqxQl7S8Nmf1+olJXR6uL8U/ORfwGH1N7yyXFu
	 7OyQwgGfJDjpAjCz2zo6ms7ZJ7NOqjW8Uoo3X9U9yC0EMsYkWYLMXc7W6DtP+ymEUhmf5
	 0MIY8ZZZNUo2ywL/lHqSl1frj5kW/jdSy9QdNtBzrEVe1HrTixtlQeljrlhW4gIw4yKF6
	 VwfwToxJsiiWGMj8TlatHjWGe7M5TXrIXZ7q5WzmxqcGVH0wA5+UT5JOi4WgqbCkecnO8
	 Xv9RTSoG45M3XoXC+Ph6PRtNYeb8ilPlZ8/MrYsioo7grrU6u49lLNfUO0Acq7caE5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GqJ0m6M3sE8csE7lAo7VDeKwQLyZrNqwQoeqMrcFiiM=;
	b=hJpsgAZzK1X7y7cOahJks/vdBMBrZR4QNuYEc9gFyjuYArQ7TGdyw/b83pYFWvi5TSXc
	 TNUXpSoymJvjpHqE8Ta8La/K0OQn0z8HEw37ieGhEUh6wssWP7HNDGehtKkOfw2yeXnht
	 oAywe/mqfg2/dAqXFf5NM1o1bBwsvvdDaASqQEVVEi+k57TwV+35LtfB927F8w2zBNnm3
	 9W5dq1TdoAC6MjWWpERC4gSlADBhHG+DIkL2W/83TMyjk8DWNSNBuPiQAZg/gA1p0ecBJ
	 ODSGTf+uKwXJlQ45MkzDLH1zwUVobzOsu7gAB6RWnvrU4414ihnTR9O3ztGLVeT2ZpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hwVFy5Mt;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AF8606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 15:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87AF8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hwVFy5Mt
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f738ca2b60so5108625ad.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 07:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1797953595; x=1798558395; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GqJ0m6M3sE8csE7lAo7VDeKwQLyZrNqwQoeqMrcFiiM=;
        b=hwVFy5Mt2lp976uXIH09dSG6WI2O2rkv1l++JE0aaefWtZd3z8JV6pdfD5k5P4BbcU
         Dq3lUtaO5f2vojZGti5p6fG/bLm88DI73vLrIDlxUgLQ9xH3HcxTFlrKD7TdUrSoQlGb
         CwqyJ5kpQ/RrSvWDWRZ42MKTQHlcC98iL4GQqsINEPydKbXKAmez63dd67PEyml3V979
         gO1dQBGD+1C4FYViU1aPQG+v5PfwHqFM5EDlSuOFXTlQdw20NJCzpjsWlaWXKpq+jJyf
         qwrJeTnTvmV6gnNK7Ax09I0P9+i6rtvRXfQuGcpiZ2idy5sw7qeDDR3Wd0G9SopedIMe
         mV4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953595; x=1798558395;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GqJ0m6M3sE8csE7lAo7VDeKwQLyZrNqwQoeqMrcFiiM=;
        b=PxilkdXNm4wVRgVu3Y9d2wpOa4uCNKzNn+Oug2/FjHbHjGoL41utkYetv21+0cShO0
         +g8k+Jq26ukJL+r9mbuysYqPwZoePfTbNJNo9NO2Zv8ppyuIRxld4GJYCWw67nZwkW/t
         Vpi+kUJ2c9Oc3kynTmdYu3aSM6u+IxLxc7WqKZlrstOkRjzS4UhaLpkQGJs6FKymRcj7
         70I4RbRKAndOz2qG4RSM6uQfVK0oBUQ/XumokcuCHEADgdXR/icPeWD44le51slHrmIv
         mWfFZPYyvDCigLoH04N80jDkvMZMTCC6ywJeeY9lh+cxbvkZG5uMacWY46zXNKwG92P8
         +b7Q==
X-Forwarded-Encrypted: i=1; AL+hErHQcckzptFLdwGPtU7UefV10XFru6kNh4hCkLQbHhju2KgtFGJ34jN31kKG4ZF/KySgs5QPDX0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpH1fGr5U7IkKZzZbey3Iz3ZolbB9xayZkI+rFRzGd+m3uAP1k
	MQ5hzRTe4lOkeXHJuaKKXy/963iIup5RtwYKJFWPObc6GZIBetsgND5s4uBrbb4+Cbs=
X-Gm-Gg: AZFdTZcAZ1TyfInfhCqWOwxQt1ePA74QUFikRYklsOOPbAq+bOk+y85RNauliPPDpQG
	4pkAlfeDhNYvpiyBnYfS2h4A2XSFuctEZ2lZmLZmWXWCCnhScAI/JIlE4M7tYJ+pSArNo4P8C3I
	8ic4+QMtgRLzic+noo49+XrE8NbFLPlkndWwYMbI1X5oGaGGmRAfZEGspMgi5v9RDkDE1YwK5bR
	hABGR6NEVGmtwVtkiUgoWtttNm0GLd4iAgHzxhoneoRlX/qOPpIZWZDJafSX3W1uKA/gbKH5lXZ
	h6wU+h6XCyntT0BUkbrC75Mp0+N8vwrCv2FjlzwHDIG9PgE8Ary7y+5H35oYOECv0yATIJqUUCW
	ahP/pa1rHbE64CYtcicVnLBKK479V1bRg+qBz6x2j2mifIJX39OQJtD5AMbuMkJgu2wkmMc+Pw0
	+9W5BjbQPlrenE9d/qxvMC0rt4+Wcladx208bSKdeLNdtqYd209RtPDwXiL5RlGt+BQOq2uJLXh
	ldJc+9W6Njzn1Mp6H7iH1fLuUnQ7LfTrAJKGxmmMKwiVnjOT2dpZnan7PayiRtftBpC9mqyFstC
	jt7zxAV0exf5TKKpP4gfuq/UHP3PqZoxGxLwTqgjmKMfN0bHBHEUOp0nBD37
X-Received: by 2002:a17:903:9cc:b0:2f5:323b:cb50 with SMTP id d9443c01a7336-2f7723a4f45mr21737045ad.42.1797953594696;
        Tue, 22 Dec 2026 07:33:14 -0800 (PST)
Received: from localhost ([2a03:2880:2ff::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f776db4c6bsm16429245ad.44.2026.12.22.07.33.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:33:14 -0800 (PST)
Date: Tue, 22 Dec 2026 07:33:13 -0800
From: Joe Damato <joe@dama.to>
To: Pavan Chebbi <pavan.chebbi@broadcom.com>
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch,
	andrew.gospodarek@broadcom.com, davem@davemloft.net,
	edumazet@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com
Subject: Re: [PATCH net v3 1/4] bnxt_en: Stop DMA if a ring free times out in
 queue stop
Message-ID: <ayqYOQlJvqvBmWA4@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>, michael.chan@broadcom.com,
	kuba@kernel.org, andrew+netdev@lunn.ch,
	andrew.gospodarek@broadcom.com, davem@davemloft.net,
	edumazet@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com
References: <20261222081921.2190218-1-pavan.chebbi@broadcom.com>
 <20261222081921.2190218-2-pavan.chebbi@broadcom.com>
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
In-Reply-To: <20261222081921.2190218-2-pavan.chebbi@broadcom.com>

On Tue, Dec 22, 2026 at 01:49:18PM +0530, Pavan Chebbi wrote:
> bnxt_queue_stop() frees the RX and AGG rings, and with TPH the TX ring,
> but ignores the result. When HWRM_RING_FREE gets no response, the
> helpers return -EBUSY and the firmware may still own the ring. The core
> then releases the queue's ring memory and buffers, and with TPH
> bnxt_tx_queue_stop() unmaps the TX buffers right away.
> 
> Stop DMA in that case before the memory is released, as
> bnxt_hwrm_ring_free() does on close. Queue stop still returns 0, as the
> core would otherwise skip restarting the queue. The device stays
> unusable until the driver is rebound.
> 
> Fixes: 2d694c27d32e ("bnxt_en: implement netdev_queue_mgmt_ops")
> Fixes: fe96d717d38e ("bnxt_en: Extend queue stop/start for TX rings")
> Signed-off-by: Pavan Chebbi <pavan.chebbi@broadcom.com>
> ---
>  drivers/net/ethernet/broadcom/bnxt/bnxt.c | 13 +++++++++----
>  1 file changed, 9 insertions(+), 4 deletions(-)
>

Reviewed-by: Joe Damato <joe@dama.to>
