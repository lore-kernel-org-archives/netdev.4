Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797785083;
	b=Wi1ues38OreM7q+nEWjGjp1h3oZjYmovoIPgvJRyg/+tHFgIGyhnIn6P4ig3FZbnFDgG
	 tMbmVJ0ZJcf5wG4mtlKUU4eSZsYxCbXlRxWT7arog1m+/as1czx5D89i5abPcSKkbbbXz
	 PuyryJKA9o7DrXIY+tvbDA4p4v6nKpKBavStR8nRcWdB9cvfksmjbHFiYlg0uK/KrjMDB
	 uC4N3MGS5eaB56PUeS6j9FFoNDtkjToKH+QLQ++kOjSanPkjiacqJZzzjCS3VyJbH7ZkK
	 wyo35W0o9kqLFkbcvpVs4UGVHhppRGov38JP2c9cQfk2zGzHTpX8hW1k0kYqfUzUAiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=M/153GDnBiK3yWgsLIzfK6OmPMHNLOOkI4P2SXy/3KQ=;
	b=z6zvLEScwiVhBmbxIco+8XH+B3KHx7xV2EMfZW1xlUOQZ+UB9gy2jhQmF2BNeJWTrjxD
	 IJSTnEnrSSdnsOAVsPEysca6MwO3zr/rBiPAzfQmjiBuB6yTsV8hNgpEHGpdEGBogZF9i
	 /v0LdE+cHwqnBp57eb98xaDsrB4ZNAjbX7L6p2XKS14JPb5toNeaNnyp0T0zWAIby6zjK
	 +Epem3EkfiM6euPPsIWkTWVpDHO2nFWujScGTAUnqYqRpliE9fkNpsLvYlYy4hiNUxe41
	 U16lMaLYyx0cOgjExLVR6F/JRvmbzzTQoFYhGMJSxe25H9QrfB2lYWI1/L3NZDIU6tQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rSdcFXgt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF10B606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 16:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF10B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rSdcFXgt
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3a3e8548fso2107456e87.2
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:44:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797785081; cv=none;
        d=google.com; s=arc-20260327;
        b=Avzrm0ctzSlZ7v//a1tkwM1o3AYVrFwGE/fQxP1RJC6VVBQny1suD5l1iYVrKMix1M
         u20YRcjCeOsFe05pvUPFyNkutk8FNOp6lekVpUcHp0+vrotyfGvhztmwQjbM8Zraxb6E
         HJay/SC7XgRSeJxUbKiUONksXwgBtzMnic2aMlftv0JA1tfpn3QD/8qFmr5NC2KRPGC1
         mxzKHW8WQKt9zUlioHcbPIFGkNp9aveKSM+G1YSUBhJEuCDhpTxmE7vxxRjn4zFgWwYm
         fG/JWM5aSLFJLj70lCOBPKnt7vfQdQF5nSRCDpuf2pUMjOeH+PcokCVgWcOUn7MnjSdE
         xV/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=M/153GDnBiK3yWgsLIzfK6OmPMHNLOOkI4P2SXy/3KQ=;
        fh=sI/fxRRhrECdiuBr3iE51bRZe8fgqvHcfkteHxL9tC0=;
        b=nlGAlVRYZzjAmK8DDfEJXR5vUcFl9jg0DhiKUtIT9UxmGR0QA1IG0TFt1TpJ+GsCTe
         qKRq+zT/w4hCrgNrEjOe/4FraADhRivIcklBSTXRa/6ljmxbogsmbKnx2LtVla5aDssp
         usWbHzcw+UZ09yploFbta5vu7vnM82fHNXJRWEfe77vcseLiw+QCd296hQmfRk1xGcxt
         sOwEpy0fK3zHCm6MaPIgbqWsJBvNJ8gWjkXmQNJrroGBvXEjjL50fSykjBAUvkli1TRH
         M7ZasKFCcQb1lrj+2pgIPAsjmp0u8DDCi9ON/EhrkUdsecjNL9zKnvEsfBOEm1JKntRb
         puKQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797785081; x=1798389881; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/153GDnBiK3yWgsLIzfK6OmPMHNLOOkI4P2SXy/3KQ=;
        b=rSdcFXgtKBdG4pOQ15zFGk8mz4Z2M+7VHcJXZzV/yDkEnGA9b2KGiMqllM0swQfnFi
         5Z5aF9+YYrtpZeuuyT7uPO5a0RpdI8opygQS+ff0W0Lyf76uwowmAaUs+0FRSnmcAeOX
         SFKrQh9sOTjaQ04gmv45DX/gV1JLUYXm962e9HFU87yB8HY8Nw16wjyAHZw5PM6bdVJe
         ugItHFSDv3Dylir4A3TYtJZY8MBFBfP1749r2wk4vZBQUKjxNoRPTZWgG+4A8czkvP1U
         VGMyGHoDNsriznWjzjj8G5KXT5zYJoYUKaXmfqJi3hDICLe+R3Vjigr4CMYsIVuGa2Bw
         zcww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797785081; x=1798389881;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M/153GDnBiK3yWgsLIzfK6OmPMHNLOOkI4P2SXy/3KQ=;
        b=r7hEk7H8XynS3RpPbcrWycyFUI2no1FSHb685a8gED+D4Kt8GK15x+spwTI9WIy/dV
         G25G9QLF+kWzh1b7WXVAw0rFhSVBQkwZEKE5k99Qnb952/ztc4JhNmN1tGdyDpPANALB
         Bg+Qi0064pNfEHn5bjVNhRTgn3dpwEc+W9J6anbibHvKq3L9ZtdkGyRDQIwOx8hHDHQs
         EyWyKyFccygeBL1dxsEA5d0tnGPP3e9DcXfR7oPY1mE3Hu/lBzZZdcuO+pWIM7UjD/BN
         eUuWWCEOH5DOKnnTvaGLTYIXXxSod27m6Fk03CpiUARgaLAi3xuKFWfCMH9QVk5WV7BH
         g9ig==
X-Gm-Message-State: AB4q+uGOw4ojIMgmpUefA7dIrAb+hRScPLMbHGMUtaYjma6e2FOMWjj8
	yDfqoocOilonnQ7ffgq0WFiK/Vn7RAdm7FMyImgmMB4H5TWwaxorJaM80Up2IaJuF1AIu42SgQI
	PvhFO4Mzj5/WrNgnRGXbDyiyty+nvCRg=
X-Gm-Gg: AZFdTZc5wJiEMOh5jPPEwmI4SHlTSScZvEZjaN9/78zdtyE0sICPJ9+LnXJbX11kMTp
	jeqxN03SbynxZTt9MdvvnZIQZODrZG3abgs/Ehwf7LGV0pzRCUY0IiNMDU6HOrLVfGvC272GMg+
	nKDM3V46jrhyJ6zDBJUxUFJtJ2w9IyISfo3blR45VyI7NKP5r7HI3R7cj1niI1O84kk6p63K6Qy
	+CEFSNV9NGEcUssNq00YrX1JPUNkaCtYJrT3kbioxChvD+lcPUfzTUg+aw96seAWi214OkNjDNS
	QQTexOu/3RG119U/v5jpuISL/jUciEwZboaYuwi8SmENYd4B6GFcSjHKCUJlXXH2tZv09xWtWht
	tA/Rwb13z44F9EhW3UaWkPX+S2JdkubQjFDHxzSR8+vLnaEDfSfT6e6LUFKr3T5RGfGGO/OJwA/
	85pakhTPkgCw8NDxPNxc9+nM82lWfaWHxsYAuCT3ODajPsBvqGw5K+7IrQ8QVBgkPq1y3MaJdLq
	SBxGIgwjfrt/vcCyPOdyQ==
X-Received: by 2002:a05:6512:4042:b0:5c5:80b8:cf1d with SMTP id
 2adb3069b0e04-5c580b8d115mr681375e87.37.1797785080807; Sun, 20 Dec 2026
 08:44:40 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <timecard-ptp-core-v7-resend-0-6bad78c9-ahmadexp@gmail.com>
 <timecard-ptp-core-v7-resend-2-6bad78c9-ahmadexp@gmail.com> <20261220103619.2151320-1-jjc@jclark.com>
In-Reply-To: <20261220103619.2151320-1-jjc@jclark.com>
From: Ahmad Byagowi <ahmadexp@gmail.com>
Date: Sun, 20 Dec 2026 08:44:29 -0800
X-Gm-Features: Aa3M54r9uincGNAoKZmEs2bLx1lh8Ru3hYeWQT2xx894dSUNj4YGbn4oc5sGQeY
Message-ID: <CAOQiBWN-D5FjUAgz-iovCLenF8QvsWJRQB=NAVwn8r6xuhSEaA@mail.gmail.com>
Subject: Re: [PATCH net v7 RESEND 2/2] ptp: shut down enabled unassigned EXTTS
 channels on unregister
To: James Clark <jjc@jclark.com>
Cc: netdev@vger.kernel.org, willemb@google.com, horms@kernel.org, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com, 
	rmk+kernel@armlinux.org.uk, vadim.fedorenko@linux.dev, 
	vladimir.oltean@nxp.com
Content-Type: text/plain; charset="UTF-8"

> With this series, every call succeeds.

Thanks for reviewing both patches and testing on the DE25-Nano, James.
The before-and-after ifdown/ifup result makes the teardown problem and
the fix clear. I'll retain your Reviewed-by on both patches and your
Tested-by on patch 2 if the series needs another revision.

Thanks,
Ahmad
