Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090926;
	b=DjlsbzuL5T3EM39gWh6/uPRNxGHvOh8KzFdSeVeB5+F9/9raedSBSaxcGriEEnkpxd4C
	 MVNEcXrqeax3W54pNocx2IrMKLni9gwnAh6LxyNREWUB3PjnyzKDjMat8+7gvwZwE1qdu
	 IwkNOPcF8SvPBdRp2/AGfMDtAaQCigK9CdAvY2GYMfOpjqOEsB/RqmmU861KmDISPJpHe
	 2XyQ9sN6PbKoP1IXdigijIlAVBWgcHp03qM5sdWyHpCBa6WkfS9uOrvd9YW7oLL4zlt+Y
	 W/yD9HcWkogfoMuoFpiDU/PGrV09CBkIH5zfb3+bgpsEr99mQqkvQrtUuRSX/dccjnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xJgoRsSDciKGTQLqHyRAoRjmVD2oHzXea/TKZpGzJao=;
	b=WWIdmdQActSTEvfltv4qXMq/lXJzTTJQMXpiZfSAOIUDrKKulicGuCsnwiTHsDgHDFQm
	 FL3Kq8qqYLc1+HtRtNYnvjqXV9VWwuCEWbj8lzMfnF0XjoZvmo5Pr1yquagxAZn/sr3OY
	 p+AYsV2kTOvCiaOtLJXWm0jJvg5lEyEbJ99obJy0IVtcM+rXZa0sjobvQFcmbT3OSAzTO
	 w5npiMfVeOpN+IrlxxC0k4OwDIDlYEKoBeEyK7Ihzm1I4fvnx1KFk2NW43dZs+k8pIc4V
	 R6s0IE6khjAp73yQwiRwH6a+3IjcZApIaK4KVjYxh6wTmIWhw4cOP5q29PILgIEFtZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DC3RKLiQ;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED010606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED010606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DC3RKLiQ
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c553eed3da8so262164266b.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 07:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797090924; x=1797695724; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xJgoRsSDciKGTQLqHyRAoRjmVD2oHzXea/TKZpGzJao=;
        b=DC3RKLiQAVFM2qGLlcTw7MU5pIkiBlLxWzc0nT5cu+iolngfOr05BxV8f1g9JEdg0W
         ZX8QJYFg7cJMJhuVg0nr8NtaGYoK08jSLaAKu7rAdN/BCnhDV14eaE8IBwJsQ5RPm9Fr
         6YUwCEVIZAD0XiHDpWtwUIl6V9quQo8ZxaLdjuDUa28JW1RULRwliDnqDicFvGo8StFR
         lOM5+H83izD9/LgpckkCjPjnxNBzMiW6+PY1eLG6ytxgDTclx2aQOe2fF4mcITBITwBj
         qT8/qVZHjY46Xx+U8YUEOKJnxMl5HmfwINrDTKCcG7GkxgLMiNwPIdBm9+59xFHnafXF
         QKOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090924; x=1797695724;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xJgoRsSDciKGTQLqHyRAoRjmVD2oHzXea/TKZpGzJao=;
        b=YU9hVmQktRlslvu6pJz8QMy1X8jaYz6loMkzUxHzHiQUB5ELcKHffZz1kTD6G8aTii
         Ac39a41dr5usUcYtvcIwFf7Z0LV2I00+6f5YrikQp/tZTQhHFsKpPuoGh3UUOQwA6n/7
         Pc52GOxb0NNDBI2Sns9qwOOEusVUhFDxmPG8bbqsq+7yjtAmH/rRhyaEBYhZVqrSlyWP
         ACmKoF/1B/QuVuYylsvO5XAui2qUGT7J9K2DUnRx7WoYcBdGpM/+OyJMicIndC5paVMb
         HbdtAN144R8cKIjYJkCp3tppKhuUcz0halQdlj2Xf8wqC+SyBnEqoVl+mVudk/NqmuPC
         jw/w==
X-Forwarded-Encrypted: i=1; AL+hErHUweyGHPC+LqEqh0qjFuSqxtTd1FgXYb7+CK59y1z5gPhH+FjpBzeSc8C/J3tLXGc/Dc2yslw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIITQ4n4mFvNbnLLqn9GNXiq5e/zdgMXH8qyfuiaUSPVHVc6VO
	IhWQOdvoXPwJqpXjHUfOLoMtlONy6ZWvklfR50vxQ66QF5/VKUK4ODP4QFDJpXSNqA==
X-Gm-Gg: AZFdTZfWQc91u1x+7vJtBgUdMytI78u9dj5D/EBLdLdetkKmvgvdyZwESU0o3hZM2m9
	ZIzvwTmwpj5gj7ZxfBJJAcKx6J3QOJshnIGHzs1HdGa3Znp4Bm96KHzMTHxXLTm28CzxMoN2p/x
	jVs+7Vf0sReaofNIiczRCyxz10wq9tIRdPFuSj9kmda7MaAXjDa4Ioc74hjhSUMPuPB35LPCI5L
	lXV1iIna7Qa1Wu8QT40Q3IVmPcd3CtUEk6Z0OHGtPJNROyXpM/asB4oube1zlRSvtTopsldoXi1
	gE8y8IF5lqu346Cj2Hl1EK2herPlZJs9C63BHSVzq6e6CYcdx6iZO4m1kAfRJGtVvHIlLcf8AUm
	1bSCUb99NTXsZWPxN8Mwb4ya1dS2TvUlfwP10k2BnueuFm2ohn3JNE0uUo7WTdFKZAeeurvjPlv
	j1qK/H2jhn3ipOVx4sCA1kNtVGNJswICr+1mS+H6AFaf2ARalNBLVk5V5aESHXpruRfpCUACJdO
	VGmaGa0A3TirfRdcHzQDlbL/mEWymjFz/s2KDeQ8ybjOo5XtlCzLhhGUAgzw/uLhrr3K9ruaM1t
	tNa5ATH1xBdOlQW+3r/upSGS4nR5NnIudhBzpgQgABh4bhIggs6PRGjp3PVGOoNpNlxLE9GjWmI
	xt1HCOZWPBVoxZjaLpnjf8N8mPdH/lgVukPnR93DmNVrYL6bJHp9k+DOJaTzrjY2GoLwIfXZAU/
	fo480Odw/M3b2LrV4ZPU8ZeS+YuZb1YiqkGFzP3WVPIaNMyQMADcTVm5vGE9Gq33BN7FGsoQFsU
	xB5ipyXb74KrRDfhLdqppExLDffnBOWX4mKcf2jop44X3PA4pfFrY1+aXCz54/RH/9NZwXhhqYe
	usRosco9lPw=
X-Received: by 2002:a17:907:394d:b0:c55:9a54:405a with SMTP id a640c23a62f3a-c55f39d70e3mr79973566b.40.1797090924235;
        Sat, 12 Dec 2026 07:55:24 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc93f2sm200308866b.81.2026.12.12.07.55.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:55:23 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 0/2] net: dsa: tag_8021q: undo failed VLAN adds and a failed register
Date: Sat, 12 Dec 2026 16:55:21 +0100
Message-ID: <20261212155523.2509590-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

dsa_tag_8021q_register() leaves ds->tag_8021q_ctx pointing at a freed
context when setting up a port fails, and keeps the VLANs of the ports
set up before that one. Patch 2 fixes this.

dsa_switch_tag_8021q_vlan_add() returns on the first error without
undoing the ports of the switch it already programmed, also when a
bridge join fails. Patch 1 adds the VLAN to the CPU and DSA ports
before the user port and undoes them on an error, for every caller;
patch 2 relies on it.

The register bug was found by an LLM review (Claude), the rest by the
reviews of v1 and v2. They were reproduced in QEMU (x86_64, KASAN) with
dsa_loop given the tag_8021q ops and test-only error injection, so this
version goes to net-next. On net-next 82560a7ce5dd with the series, 3
runs per case, all pass:

- setup of port 2 fails: the write to dsa/tagging fails and rmmod is
  clean (without the series, on net 6902a2bb708, an oops in
  dsa_switch_tag_8021q_vlan_del());
- register fails at the CPU-port add for user port 1: every VLAN the
  driver added is deleted again;
- a bridge join fails at the CPU-port add of the bridge VLAN: no VLAN
  is left behind, and the user port is not touched, so its PVID stays
  its standalone VLAN.

Changes in v3:
- Patch 1: CPU and DSA ports first, user port last, so that a failure
  never deletes the VLAN from the user port, whose earlier PVID sja1105
  and vsc73xx do not restore (Sashiko).
- Patch 2: message says the failing port leaves nothing behind on its
  own switch.
- net-next instead of net, without Fixes tags.
- v2: https://lore.kernel.org/netdev/20261206083139.1730290-1-julius@bairaktaris.de/

Changes in v2:
- New patch 1: undo the partial add in dsa_switch_tag_8021q_vlan_add()
  (Sashiko, Willem de Bruijn).
- Patch 2: err_free comment corrected, mt7628 named (Sashiko).
- v1: https://lore.kernel.org/netdev/20261128185520.852955-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (2):
  net: dsa: tag_8021q: undo a partial VLAN add on the ports of a switch
  net: dsa: tag_8021q: clear the context when dsa_tag_8021q_register()
    fails

 net/dsa/tag_8021q.c | 68 ++++++++++++++++++++++++++++++++-------------
 1 file changed, 49 insertions(+), 19 deletions(-)


base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
-- 
2.53.0

