Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135322;
	b=mnKcDiVRwvJqXqf4ICOLuMe1HDnjauI5Cv+XVeU9P1KOi66YQ/2OdwSE2cyja3ztqyIf
	 Eve5H4Mr/0faSL0u1nH46mRw2BkFdY3bI4JJz2ImIem1lGE8Heh/wcZQ2Bdc7QajMJUs4
	 7QYEeHVTvT6ApNOg7PtyNEkDTWEwCQtsP7Ywys0YgwKV3VZwtTfcVIF16qumCAEtGjfLx
	 5/1U78gBOGeT+OETLb6KOGO15LZxZCR8cO5Epxskh3+9qI7CgIpGShgK+gZyu8i9N/qR6
	 cmzTkq25DAlujLBOpfEDvtPQzJoyaWsKLQMQ3VKAXqw0K8AETSOgPN7O9APylQmbPFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=W2S1tniYJcNwcELuYW+V2H+Rqy8+UsUNHQVMcl/KgOE=;
	b=Ua0NgaUPAUAK5RTVxAZ9NSBkFORRRNEBIw6V2/B6be3ezYjXZKSH8HLe4xqJ33VBVuaC
	 4Zwu+OpQYXQiYvl1VsQSm0VBepyXrmPxgFFUNeLU2cZ7M0ez8E6rKgGvJzThRC6ivM/st
	 rYuN9LE9ocb4FqVLlsQvHhHrdZaIKfbj391u4l85T8iEw8Nn/u00nGNRYJpQxl6s8EpWf
	 Q0Np7idC8Cj+6aWRpEXkdW+SAuka1MmCHV1MHkwOnvizccxmSTtZHGA/mw7UK2ME+Iwvn
	 rJbybcNhwZrFwILYWO/XPswUsXZXDjESfwgopREU7eWxhX8PndZN+0687M5R5RGvj8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vgr8ZLfI;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8FB9606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 04:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8FB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vgr8ZLfI
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921286add9fso46927466d6.3
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 20:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797135321; x=1797740121; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2S1tniYJcNwcELuYW+V2H+Rqy8+UsUNHQVMcl/KgOE=;
        b=Vgr8ZLfI+jnKnNg/7wxay/4Nn+ssz1UQnoMtN07VH/GD6j58UEsro0j1wuu1C239+B
         6veoA7CMc7ej1OT32SXF9A1g8x/RYrCwc6ajZb816pkiwFPLImi24SlTrz2aeKnhukQO
         YQPfZ/sVnkyVO2KGpAPvh6QwnCRItzYWguD19NziMwLEBcLqf5QQ++R30MJ+9sPhhuZy
         D+MFYsL4YzpcNNJRZFQtxK5RUxxuX91ajK/6kCne+X/gsHH+C+bG0kp3Ex3cPda7BTTD
         2/66tFczfqSQVGJmEeA8BnAK3LizT3iOKS/f8W/Yo2uGQHTuD9Upyy95RwENPKJc8JvJ
         C+mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797135321; x=1797740121;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2S1tniYJcNwcELuYW+V2H+Rqy8+UsUNHQVMcl/KgOE=;
        b=LREVRQOK96YMiJrdDmRVc/6imvmQn3Fff/dBPU37ewHAuwqQrzAn2pl5tqPtcoarWn
         IT2KeCQ2iYHIN7uUliTj+4pR/wOcRJ16YTIPkmKMNoO4Qn8G5KpRgBvG+hCen/CpYqje
         s6bGmHy6lqvMpTpAOzSoI5o3EgQq2yD+aEP4Araub+rdkjAFCo7XsPusmUYEjCijjwpz
         geQJ+Ra0Nqb5ujnS0dWRb7TogWgOdyk8Z3W0KS4Lxz++TB+1nt+8nNF4zeK/zsZ7ktco
         0Mzm3+eLEV+UAB3bg6c5vjnp+cQjXTqg/msJxhX2YSCAX2hCqf/+wp5aLMIcSh4k7iRG
         O6dg==
X-Gm-Message-State: AB4q+uFX14kirkfnjCfMqX2koii97F5YS+mbgQ3fLnHOX0ArG9VProhd
	VlKgBcTkt8XvZZCSXoPegcsBCu5sSm4XEXRMNQWJDizTvgVP1oSuvr++AsAM1EyRqjC0m1q+CQ2
	1M78Umw/yzQ==
X-Received: from qvbqz23.prod.google.com ([2002:a05:6214:4077:b0:921:e165:46bb])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:2508:b0:921:32c6:912b
 with SMTP id 6a1803df08f44-923fc001487mr51857906d6.12.1797135320631; Sat, 12
 Dec 2026 20:15:20 -0800 (PST)
Date: Sat, 12 Dec 2026 23:15:20 -0500
In-Reply-To: <20261206-ptp-v2-0-2b0785e3c0e1@birger-koblitz.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206-ptp-v2-0-2b0785e3c0e1@birger-koblitz.de>
Message-ID: <willemb.3179fd2de9f7@google.com>
Subject: Re: [PATCH net-next v2 0/3] net: usb: ax88179: Add support for PTP
From: Willem de Bruijn <willemb@google.com>
To: Birger Koblitz <mail@birger-koblitz.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Richard Cochran <richardcochran@gmail.com>, Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Birger Koblitz <mail@birger-koblitz.de>, 
	Manuel Ebner <manuelebnerli@mailbox.org>
Content-Type: text/plain; charset="utf-8"

Birger Koblitz wrote:
> The latest versions of the AX88179A (AX88179A_HW_EC_VERSION >= 3),
> the AX88772D, which shares the same MAC as the AX88179A and merely
> has a different 100MBit PHY and all versions of the AX88279 support PTP.
> 
> This adds a complete implementation of PTP for these devices. It was
> tested on the AX88179A/B, the AX88279 and the AX88772E as a latest
> version of the AX88772D. It was cross-verified with an older version
> of the AX88179A.
> 
> Signed-off-by: Birger Koblitz <mail@birger-koblitz.de>
> ---
> Changes in v2:
> - Move all length manipulations of the ptp_info SKB queue with TX
>   timestamps into producer context to prevent races, age out stale
>   SKBs and cap maximum queue length
> - Use index i to access ptp_info buffer instead of reading 0 element
> - Fix error paths and resource cleanup in register()/unregister()
>   of PTP data structures
> - Kill work before suspend and make sure URBs are also killed,
>   re-enable work only when link is up
> - Use SPEED_* instead of ETHER_LINK_* on AX88179A timing
>   calculations
> - Fix endian converion of 32 bit writes for the PBUS
> - Use BIT_U64 for AX179A_RX_PD_PTP
> - Fix off-by-one nanosecond carry in ax88179a_ptp_adjtime()
> - Link to v1: https://lore.kernel.org/r/20261129-ptp-v1-0-8148c402beaf@birger-koblitz.de
> 
> ---
> Birger Koblitz (3):
>       net: usb: ax88179: Add PTP data structures and definitions
>       net: usb: ax88179: Add PTP Implementation
>       net: usb: ax88179: Enable PTP
> 
>  drivers/net/usb/Kconfig            |   1 +
>  drivers/net/usb/Makefile           |   2 +-
>  drivers/net/usb/ax88179_lib.c      |  20 +-
>  drivers/net/usb/ax88179_lib.h      |  10 +-
>  drivers/net/usb/ax88179a_devices.c | 173 +++++++-
>  drivers/net/usb/ax88179a_ptp.c     | 883 +++++++++++++++++++++++++++++++++++++
>  drivers/net/usb/ax88179a_ptp.h     | 244 ++++++++++
>  7 files changed, 1318 insertions(+), 15 deletions(-)
> ---
> base-commit: eb6d6c80d35449c27471b1874f13066c09a8964d
> change-id: 20261129-ptp-5cc2670802f5
> 
> Best regards,
> -- 
> Birger Koblitz <mail@birger-koblitz.de>
> 

Patch 3/3 fails build_allmodconfig_warn with two new sparse errors in
drivers/net/usb/ax88179a_devices.c (lines 1188 and 1202, restricted
__le64 * vs unsigned long long * comparison), which also blocked further
nipa checks. Please fix those sparse errors in v3.

pw-bot: cr
