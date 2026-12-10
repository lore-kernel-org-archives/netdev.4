Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911389;
	b=ERcUDazWzF5K5NyGocQLIGm/LGDHyTdwU2vbqQ5me0xw/qHUnruMScMRjVA2aoLfHyPG
	 Z6j+UpZHpo/mv/7wnx5vyIRMHoFjlr9fWIsw7I15fgTzZjOD+kjeZmVidO/TPlhugxg82
	 ubmHpeRssH/8BLz4q3nzQ/dyANZhf68HWRhl95uqdnOVY47iJ98/grRzbKBzkeKue/s9B
	 ufZWNSD5qLHo9VmQvHj9hurMiXfBBCM8s0SHlwVLKMuvb/pT3QRtCcvW7F08UoTLMv9KM
	 46qthuAxOUz59mwce6ZoBQ93GPg+rIIXGqokRzBCsc/aM/hyjSJ6/JwKeDI0TPbvrBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/T6L6PAmrdOKv4MHr/01qs2pasSCw0raU+CVQp8K5XA=;
	b=wcbb1gfpbSo/7kEr+FWmUPkTMwQQ7CDUPnfjE1hEgI/09sbqEhoRtgmddlQXvoF2ACMW
	 spRM41LhHLwDPQImA4i4o4S4nBIYXDUw9RG/XGHB2IG+GU9TPA62E1fltYrdX9MWSpSFK
	 jYFF+yaJEIkEaiuQOTMAoPH7rNzOEk/LuyD5/+6IuPxEABYsfSgiH3hu5oVanHhubQVDU
	 QdiBoqLs2EPEzWnXTYcHtj+oMUAZvimL3nzE/TmkVkLvrQmhmCGQGDTReSX7uqEVBJY32
	 JxUJ21Wtt+/BeMarhNhRpIu1jXgcR6XZ7fgDTSsdp21uCFi1mepZXEjv57BxP0a+ZXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=JvK4k1kl;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0061606A327
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0061606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=JvK4k1kl
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so18966315e9.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796911387; x=1797516187; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/T6L6PAmrdOKv4MHr/01qs2pasSCw0raU+CVQp8K5XA=;
        b=JvK4k1klqPGZJurxjsuIr1X4DVYXfx/gKqdpyydTnkK0Uv26KhjYc/DpCbmxzktJ3y
         FIKUMq6TGzY0L9NbYSDkxvOj1YMozlnZ+Ul8xnbIt1U9GJim9vg8plyBRkr0KSYmiMLs
         8eaw4kTWqWm55dgJBIP1wymS+894ZGiNbeMSdpBWDZHLlJMjn/NifU9Vqbc3zJbIxWRm
         Ri2EqJGp9QyTYERd0Sn+He0irsK2On0ZkRmTkQdKHquBpI7dh+SkEySeUKeHJSUjLC4R
         3otNON6asbfz3Vd5dtUXdGTf/9+2R02m7brDVDnT5yCJH1fO51zmZ32aYm+Z0eLy0aWR
         zb9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911387; x=1797516187;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/T6L6PAmrdOKv4MHr/01qs2pasSCw0raU+CVQp8K5XA=;
        b=DflGhIhOsVDQu+YbghAr9nRC6CYgmx41qiocOtCZIGEYyEH5i8OkSKaGcWGFk3tTSU
         41YFSfGBYu0LpV8BRHDOPdVJo6BCbVnDYZSLVq1iBYdopp5/3tzY/MK33NiTVLYvBvwA
         hDz9RCWYCwH+N3hy61Cln48gLoZ1f5HRzC3NaF+aev37MuzXWgSylsI50BgsWEvWvNqe
         Juv4LEgiWTlBrMuAmtsOvDp4EcCie4h+pRtF16q/SUxEnm9GaPFFmVCA40IV2i0PnGrt
         GlIKdkTAFTNLFSIs4U/L6Z/nEV/XuUJIufBqvFGX2qG+1iAr07n/TAYq/kWCTuO/JJLI
         NZSQ==
X-Forwarded-Encrypted: i=1; AL+hErH74928PfNksnbItKQXM3EKDI/UgUEI4num41j+VrL5aYDZk/mmH+rHTJwj656XG7Jaf0D3AD8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cDPvD8MSNdfkM6xQs/40sigmUGls+lbfyKGEqx8eMwqN+xkY1
	K6KDjEkdUw1c25AXOAqPlWbzguG3KIIN/qiG9PVcISQHciBtYGNXXPEuu+ynbCXGdOc=
X-Gm-Gg: AZFdTZcUC3d6cAkdugJWjQLBBw+2wy6VhSy4gbBBwngqhKiTzky1HrIRdauSq8g03cf
	codFNckr5BFrDUyPBRZnwtxZAmf/or53pa/tLf62gCBrTohlfkdpVN06l1FC+aMlRDvbP4Q74mR
	IH4QAYqwnKWs4jXre6yWVDs7WhniR956pjk21GpgB1Cd3trKufkuJ0saWW2Ya80x7ntcRegRHIg
	jrbWkiOD++CjwvNhZImZJguOghPCkfjckPInT7K/VX54iff6cEygHX0TvIwiSn2kszFxJ1b4vRS
	twMh2R52FHMrn9eSVIDqkNoZ+a2c3xnEuceUWOe2w1+3GD9Xn2gHab1BCyhpRgPcvQvZCmBtxgh
	CPm0N2gORCiL9Yi5IVt4UoKsMmsexb+FwBrEmERexkjY5DNa64ABjpBkKYUcpByhTXx5qyGZqpN
	XX3Z411CMVqAJrESTgr2Lb0WQ/XBPwapnlrjFboxHPNR3tn6LyGU3TeZrUbFYk+ifRGkaeYhzdU
	SmITsP9E3Y8861j9a2hC93BbymxpZI4n3/X+RP8dyvmYBd2LDX/vLnqDKTLKlgStA/19g6rgvva
	kmmq7WFMHkmjD+FRFbttu12dg23ORgygW617GdhgCxfP+a1Q
X-Received: by 2002:a05:600c:5486:b0:4a2:1050:aff with SMTP id 5b1f17b1804b1-4bc0ed0cd3amr109561295e9.6.1796911387015;
        Thu, 10 Dec 2026 06:03:07 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:ebe::178:127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5af2sm10730402f8f.18.2026.12.10.06.03.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 06:03:06 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: syzbot <syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com>
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	syzkaller-bugs@googlegroups.com,
	Naman Gulati <namangulati@google.com>,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev
Subject: Re: [syzbot] [net?] general protection fault in napi_disable
Date: Thu, 10 Dec 2026 14:03:03 +0000
Message-ID: <20261210140303.90833-1-tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <6b19f674.032c4f57.1554a0.0007.GAE@google.com>
References: <6b19f674.032c4f57.1554a0.0007.GAE@google.com>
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

Hi,

On Wed, Dec 09, 2026 at 04:46:44PM -0800, syzbot wrote:
> The issue was bisected by AI to candidate commits (most relevant first):
>
> commit 774a5a756d204000fb574f6b3c6064cad8ad787c
> Author: Tianyi Gao <tianyi@cloudflare.com>
> Date:   Sun Nov 15 19:35:27 2026 +0000
>
>     veth: refactor NAPI enable paths

774a5a756d20 turned a hang in napi_disable() into this oops. I will
review Naman Gulati's fix [1] now. With GRO on, veth_disable_xdp() has
another problem: an XDP program that is still running can see a NULL
rxq->dev. I will post a fix for that too [2][3].

[1] https://lore.kernel.org/all/20261210010619.2951903-1-namangulati@google.com/
[2] https://lore.kernel.org/all/sashiko-outbox-206173@kernel.org/
[3] https://lore.kernel.org/all/20260917185814.0f944e78@kernel.org/
