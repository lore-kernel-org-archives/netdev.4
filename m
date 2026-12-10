Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921298;
	b=cyub3vM856ST7p1/eC0Ez7AHf65UugUWlKPEzojrjQ+1FRn+d7H4pkzrsTMduVvHjsa2
	 3mOpKonorl5MPF7pj1kgpJswJXPj3l1e210jvBwbDm+/uEfmX3d+EMOedfMywNYuo5uAf
	 zFZHvwJHvChBewESwXlHPF/vv+UzvogkdbDArijrrfzd+qk5JMEdS1zFYzCE0Y+MJbL7G
	 jIiCImqfCs3VoRVIceKVxjpxWIbhMl76AKuPcEA/OxArsx8jPJGoepu7p/ndJ/c1jhANl
	 DovrTNZ+gzfYvc1N0GGQxu6O59XmqQa0TOQ1nHMWkvVRMf1HbxQSp4OKKaW0uyBTkKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Try3d/tRcmcvHJhf7zKI2H9L/fJZLx5u0HQ4H/X+Vwo=;
	b=ldwC6X6/Xuyc8XF7ujDuO++ZYYkY+Y920XbJZ5WgnOkfTfLXO7S1+1LcoaY6HighEvel
	 M06QcTrMpjCboJgrnmaNyr8SDVqBE49LHRlQ+IUzNKkpogi7YMlZeXl58SXIvGtKZSK7i
	 FH8ME8EW09Sdltvl5FCWvJebXhyAfDbIQvyZqcDourUmJ2hDQDPaM9haH9sAZU3ehN18h
	 D6VyBQhX1/3X8eAHQ+LKh9PLzVtRcbglK0Zt8uV8Y8+ycWBnMlZCi33OVIBtypBvEtUmz
	 /nrp9YLyR593biPtgTz17ejhzL8pzTcVIB2lx69ECUAxwIxfj1NBx4ow7m0OIVmwsTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=Ltxvq4LB;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E804606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 16:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E804606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=Ltxvq4LB
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso329555e9.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:48:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796921295; x=1797526095; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Try3d/tRcmcvHJhf7zKI2H9L/fJZLx5u0HQ4H/X+Vwo=;
        b=Ltxvq4LBoqGGDTcHTS75osGvS2llGFOO2P1bBEAZ964e13G5PCkU9mnXOAWnKmdzcT
         DbKvuPprh1XAX9283rQDJA4l1GR/MA3bGh+WNbkCpc7+pa4vav/0l4o3yIZ8Qa7PN8eI
         XfH6HYExhh+J5yVvxuAMYmCwl3LrpEoj01fEJ9QJYvp0hea5/3MziYlZgDjntsS0ZVk7
         MhTZb+SGCMNlU8PnTDCK50uMeI40BFdjLP9Cx1+umEC26FV9Mt3U/iFni+uU4YC9JcLp
         GLVMZ/Dw5wPQBSzw6fYrg8cHrRgyPxYgD4ZSoximOiKFGazm6SbmSvvr+RgoHYKgk3tL
         kAiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921295; x=1797526095;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Try3d/tRcmcvHJhf7zKI2H9L/fJZLx5u0HQ4H/X+Vwo=;
        b=O6I2G/EPFkKButAuD1JZoSttj2GpSt42i83GRT7mYbUD5feQcmtcG8wAwL6RkKPY5w
         LfVUBjZnv8g/+19PH+qcyp9MeUcEZjpDO33O7vHPG1OSA6d+ilmqsMqIXvWdsRLN8sap
         ZgXBf6WzoncXXobOh6IpXbzOAOwhix58RlGnyaT1nfGHKZAj3a4Ldu/i/fl4+8jaOBb6
         5LUOtdxmeZqW+h2nwLOrART11VlJNTvOsc824i2FV68yqEWOe7RZnVgErfwhUKrOU53H
         Cz/nSmPr1DTnOTekwJ91nUDSLbM29xFdwz/gjH+Oan46SWoVkrtpdccG81muHx3+WAoE
         Fguw==
X-Forwarded-Encrypted: i=1; AL+hErFej2Gkrqx6WlgAjtjhr7HKl+vWavsE+Fao1vOtgKR1RYrQCZ3N/lFIPEbXx55QGg9K4m+X7YA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9O1rPFngoDWHv4NvyMYBx4tEoTVHIBfxx6aJpv9u1fbnw2YtGW
	8OgCxWSgA0Qlh2pVnghhnNHZ484+ExeHYSY5OEIwpLIg/FZ9DXqzwBpPlUAfxTXnnTY=
X-Gm-Gg: AZFdTZdIyrZV1VzDtpajNhIEd9w2Caijmn3IByGQjpRiNbOkQLEHCIXcDZ+0XE8PvLY
	MdKsM+8bGD8MLKyf8NBMnNNa8+m1T3Jr/le7+sW+zX1VidBjrqFvVpwfy3iyPmSVGTz1NNfGNr7
	ueR7wRypU8ge7VfCYc1201M+Tt1rebafblq6ADPovv62NKgWD0LrCBJa9qeE2FFi0vhfMwRDzDY
	RCHC2rjv3PfrozBknviIEer8Szycxl2aVTuO1Ue8k/I/hbAk5mlr+J4tmtq4vjnSHjtj5XRg7Bu
	TYm7MWK6S5DTwD6Kr2xKxVeW9EKaDhcuuOZNDtsN7vy5OBSIOBBYnTA956157pXXGPq3cP5rGN2
	zmzPQBbRyzKX8wUm4bAxL5JO2SL/0f8ymrA2/hZ4gvB214YSGRboeSSomlHKeMqZf1dQtRx7uci
	E+Iv6Xr66s9VTkObQDhUu2L+AibyXdmhH8P8TMIwjit4r14p6iRY30hTA+ATHQ6QiptwPAQIj74
	s40KgQPDF5ANZ6Ulr9lMu2ukzbYwf5nfigF5icCXYxM2gjZE4wacvRSlP/IomujEHO31FriRN94
	xhTtxme/Kh5YIR5Fyu+YNRf0Kn4ndmQn/L+g/sd+PSq5XPzJ1VlHIuvXk/sCB7p5EGDARw==
X-Received: by 2002:a05:600c:3b18:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bc0ed14a7emr132997715e9.9.1796921295367;
        Thu, 10 Dec 2026 08:48:15 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:ebe::178:127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc273244a2sm688345e9.15.2026.12.10.08.48.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 08:48:14 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: Naman Gulati <namangulati@google.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev
Subject: Re: [PATCH net] veth: check NETIF_F_GRO in dev->features instead of wanted_features
Date: Thu, 10 Dec 2026 16:48:12 +0000
Message-ID: <20261210164812.3232-1-tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210010619.2951903-1-namangulati@google.com>
References: <20261210010619.2951903-1-namangulati@google.com>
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
Content-Transfer-Encoding: 8bit

On Thu, Dec 10, 2026 at 01:06:19AM +0000, Naman Gulati wrote:
> Fixes: d3256efd8e8b ("veth: allow enabling NAPI even without XDP")

This does not apply to stable trees before v6.9. They lack d7db7775ea2e
("net: veth: do not manipulate GRO when using XDP") and need a different
fix.

[ ... ]

> @@ -1268,7 +1268,7 @@ static void veth_disable_range_safe(struct net_device *dev, int start, int end)
>  	if (priv->_xdp_prog) {
>  		veth_napi_del_range(dev, start, end);
>  		veth_disable_xdp_range(dev, start, end, false);
> -	} else if (veth_gro_requested(dev)) {
> +	} else if (veth_gro_enabled(dev)) {
>  		veth_napi_del_range(dev, start, end);
>  	}
>  }

In net-next, 774a5a756d20 removed the last argument of
veth_disable_xdp_range(). So this change conflicts when net is merged
into net-next. The merged code should be:

	if (priv->_xdp_prog) {
		veth_napi_del_range(dev, start, end);
		veth_disable_xdp_range(dev, start, end);
	} else if (veth_gro_enabled(dev)) {
		veth_napi_del_range(dev, start, end);
	}

I will also send a fix for another race in veth_disable_xdp(). It has
been on my list since Sashiko reported it [1]. The fix adds an else
branch to the same veth_gro_requested() check that your patch changes.

I tested this patch on net at 08d0d57c8b4e with the syzbot reproducer,
on a copy of veth.c built as a module under another name. I removed the
reproducer's global fault injection settings (probability 100, times
set to -1), so only the allocation selected through fail-nth fails.
Without the patch, bringing veth0 down hangs in napi_disable_locked().
With it, the reproducer hit the failed GRO enable in 3 of its 30
iterations and finished without a warning.

Reviewed-by: Tianyi Gao <tianyi@cloudflare.com>
Tested-by: Tianyi Gao <tianyi@cloudflare.com>

[1] https://lore.kernel.org/all/sashiko-outbox-206173@kernel.org/
