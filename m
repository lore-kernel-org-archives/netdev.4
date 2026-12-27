Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348445;
	b=s9yvrGpZHkQUYVgRZGPxuwfdm2eJ8i6XP6sMb0YE0YiTO5bxj5Nx7Lvr3L0uLxVyFuBK
	 HtuMnnM/8Y2zKZqRzmy+IBUgTuXP2WlHBYFhW6NgHSBiGjmaUPKcq9CehnTO+qUTbr6yy
	 3h5fYNOFFr3sZAi2ZADVkMHLUa0d7AuUU7Lmn3dou7u1mu9vb/Z/WH4jyPgHYCb1no04v
	 hqQcTGfqHNAPGyaJHnDCyTejrI3YP3GzmbErTUV8jr7GlWOZO94Tb51qLm27L/7TijMr4
	 kOlfGmEV5mhPH0IQ6FdhObTVz6xVjvExJjWtyuiWsY3vKWSci03CZdKBdWnf2Pm0POA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b2EnYXt2KPIwlJt+46aZMoOoQeB5HFBUTYokxJhYDp8=;
	b=CzFHVuMvetAQ+m86cGU+VFtOcmMkuMLHL/qkN7IYw32DpXQdhnR78zdLcY4IFTI+POro
	 EmxsTtVodeaOL5PVkuFSu1PpoKIq7va5FbQytqpKftOBbtMLIWljQkcuptka4h83tpOMc
	 G02kiKhjZGbg6ZA9QND8Azi00PMUNIGunrqQUNsXJPY8D0dwMAC7HjXXMLqbwGKDIPcyi
	 0O3eS7fxcqI2MwcY4qD7WyxPM5HhZfBvYxa84BMnRvnTyIjF26aHUazePf4EzjkJYwrVW
	 4guyHEq+VYMe6Jauk5zIydzJEFQ5m/IdGVsagWLKehsD+w14Yf41MNqCGYwv5W9qp3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXlfFWVl;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A72606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 05:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5A72606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXlfFWVl
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so1817757b3a.1
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 21:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798348444; x=1798953244; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b2EnYXt2KPIwlJt+46aZMoOoQeB5HFBUTYokxJhYDp8=;
        b=PXlfFWVlmBdm6H6FtAB7WByLAX26+JXUSI5Cu0svMXM2YSf+gXUwEVlz5rwpCiYh93
         3lbQXugiM6z+be3GTItyBlUvy/AEnkJoE/HI/2zIaVAIiGvv6bl5R4VOOyWDRmgJ8GQB
         NxNJWu89BzcfaUPYNcAjzfZ/GZAKyL7tApPkIQOftpzgFFbIfnAZrITck0Oibqp0cosH
         v8rklSPHPaircgRrDjJkqiIEx3WcRqsvPLKcmUv7Q42kblcDJFUZa7AhrAuyCXqhm6a9
         oyVVL2/QdkaV2Z+TGh3VE69ItPYdFYDFxbzrYBufuO7Pw+A9/8ekVG6VUHIef08AHYfg
         BDPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348444; x=1798953244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b2EnYXt2KPIwlJt+46aZMoOoQeB5HFBUTYokxJhYDp8=;
        b=iArjRmH8UNtYyvfFGIBte0iMar+oYePeJvA1IXgKLbGaIqQuDIm5/71eUz/fXUUxTT
         hsuYIM5YkJOMj/pIYRXNK2jx4pGxlNNzWDrZAQHF6pKHJ7wdBCq7twA6XSEW/VTwieaM
         wS+XhLJc7lE6KIRkP23MjDYAzaLdCRZyws+PidsUGvzpYQQTE7jbGAjdfku+rLDuFToA
         8dgd9A6Z2TR5ETgXoMXJ6ImoLGNCQ91KnJ4bQxAjC5QxgqGKps9gvyhxOGZb8ZM0R1ba
         N2hqy5W4Oph0D5YCeE3WVfT7mUPi/cnGUFHuDTpgb+LFwFwa6zcK59f2iMe80ZFz9gdd
         Z2Nw==
X-Gm-Message-State: AB4q+uEad/K4lN1iPUFU2Dr4UddJVHcELrAa8Yyj0eUlu5w5SHD5FPQr
	nBwbmQk+n6VfiHP7gSH1L5gjIXcZJdN+yEGKYNxEjOKa3BQv+7TGb+Pb
X-Gm-Gg: AZFdTZenpIxfKrqqkv67zZuuEQDYSXaGSBZedAJuuFAa3qZgTKSZt37vdcIWdbjEkYR
	3iJLdSrDTg7xDTWWbWS+Qq2FsE6viPGVLo08zr5wcVBOQNDvNfwBGucd+rh8dZOBySRQZdpCbcl
	bQ5YzX0oetfsXlFGl+joSvob6FIRdz40GGVTrN/Ptxt6Aily4mKeVrZirr5+AV6jYQeN/rONRnT
	jmKCigX7Kh+JGt0eRnECIst3vY5go+xKpM6nrxM3n7R0gdPoWcCnzk8LIp6XDfLfZYy1WVasnx4
	M2Nvgw+DIxSK9ZRlpRFJi3an4j38ewgwzTzcYPfo+3k6J46JBgyd//aEjzP72IHSRrNl8mtJxOD
	1Mbd8+dQ9QMf32XeWjQEtc+xl5lm+7yB2vEmKST/btzB+GrQ/5BXF1Y/wXG2kpSxJEFMfACmXcn
	JTkepsalTxD2XLoKohFANAu4xkdrT+URTnDtN7Oadyf9Pkxpz2PZ1//Olbw+KfDaGN1XleTp2ks
	VOSmz/SF7oSwxyaXn/3JGV1KNCH9bvxCxYD38nSC1oV3bQ4eliQTcPBdjN2FOkAKX/MLamubEyN
	2IuiUjiSqKOvKv+KmWT5829eLH/+kqxHNLr2JZH0sDekycyaA94Q+WakDfJdHf4avl8mSOT/b0p
	2UBoSNg64a/MC+uNLUH1hmAcOeX1qS7eKtw==
X-Received: by 2002:a05:6a00:2293:b0:8e3:873e:ccae with SMTP id d2e1a72fcca58-8f274d8730amr11981379b3a.33.1798348443660;
        Sat, 26 Dec 2026 21:14:03 -0800 (PST)
Received: from Mac.turtle-clownfish.ts.net ([223.119.20.251])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626ff9dsm17322654b3a.40.2026.12.26.21.13.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 21:14:03 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kuniyu@google.com,
	mschiffer@universe-factory.net,
	nicolas.dichtel@6wind.com,
	willemb@google.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	idosch@nvidia.com,
	wangliang.w@bytedance.com
Subject: Re: [PATCH net v9 1/2] vxlan: reset the remote's dst cache when snooping moves a MAC
Date: Sun, 27 Dec 2026 13:13:48 +0800
Message-ID: <20261227051348.67098-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179834534255.179043.1543741093118618101@kernel.org>
References: <20261223040634.68930-2-ilskdw@gmail.com> <179834534255.179043.1543741093118618101@kernel.org>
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

> [Severity: High]
> Can a concurrent transmit refill this cache with a route to the old remote
> after vxlan_snoop_move() has reset it?

Yes, and the mixed read of remote_ip and remote_ifindex is part of the
same window. vxlan_fdb_replace() has it too. Wang Liang plans to close
both in net-next by replacing the remote through RCU:

https://lore.kernel.org/netdev/20261224091848.37556-1-wangliang.w@bytedance.com/

This series fixes the case where every move keeps the stale route.

> [Severity: Medium]
> Does this lose the "via" device of a dynamic entry when its MAC moves between
> two IPv4 or global IPv6 remotes?

Yes. v10 changes remote_ifindex only if the old or the new remote is
link-local. The selftest has a case for it.

> [Severity: Medium]
> Can clearing offloaded here leave a stale unicast tunnel record in the
> Spectrum FDB?

> [Severity: Medium]
> Could the driver be asked about the new remote before it is written to the
> live vxlan_rdst?

> [Severity: Medium]
> Can this rollback keep an entry for the old remote alive indefinitely?

These three come from clearing offloaded and from the rollback, which I
added in v2 and v9. v10 drops both, so a move handles offloaded and the
notifier result as it did before this series: the entry follows the MAC,
and a later delete still reaches the driver.

The issues marked as pre-existing are not addressed in this series.

pw-bot: cr
