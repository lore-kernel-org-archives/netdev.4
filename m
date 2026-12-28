Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469866;
	b=GBtMTq8Y0j6Kg43KQqBKk6RPJSAqplFURHPCuIzbhTmrEeSDHOU8sLSoL2Zvj7sAtgmh
	 uslPuOf/gvD+S1PY/jSJBWGOkYFxCmTqsZaPsMbLUjAhkHD2RXMlfVhRguqppYJW8t5Ju
	 Tg1XNklbJuKFaqplv8Vb7JGxZ9zRKKATV2ffjyX0Jp8nTMq+ZguZFgW/giIqsXxFTVF+4
	 3dKpGrjiO8zjymo/hV4Xd9YCSK+HYgiaTscI91Z7wKuTXY+d0mRZpgQB7j1Hunf1EV1FN
	 nC4zqMKGEPHfbPP8rXvnE4t2dHQXmNeXEx6FEfhJ10I+Jh5IKo6gcPME+rMqgzBWpxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/Oay718OVC6uoYd7eZLQK+hNl0uoRtOTn9lFcbBzXEY=;
	b=YQYfSLdF+MMb7/AQyonvBodzO2C5x931PUTxv8Zlcpd5oGeJwO0Qfr5dJb+qq+b9SXgX
	 J/Z+oLmUUAjEvjseavhhiT99c0q7gFaH5AfaQfK2ctwinENp/dLFUUodhzIBUanktaG97
	 skGEZsY+cLqm5i0EWULOQOQ+R1PB387pBjnuRbBpO0UtG4ZE2O/s0DgZeRDv9AGGwv/RE
	 PzCMqr1wztUJQlrLHuQjK7yst6W857rbRjyvIQh5A2mkNMhgbzRAIF6H7LqThI85aJGdZ
	 T8ShFG97nH3e9hx5TADI/UVByePtlztJ8owPJtzxSfCIxYKwGwG7wV1Pxi1OhqANn+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9Us5Ihd;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73985606A683
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 14:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73985606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9Us5Ihd
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7470ce351so50215595ad.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 06:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469866; x=1799074666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Oay718OVC6uoYd7eZLQK+hNl0uoRtOTn9lFcbBzXEY=;
        b=O9Us5IhdSxe78jZ4GsluipeKXnes6atZuiN3sthrb2grfw3zzpbblYTXCTnVDBiPN1
         BclDVMErIgr3BzguYWcAkteYdvcZmImbv0dVVO3+glL6Ze82gLgwJ1SInoaxijIn0Bzz
         //UlejE76W9eNvVPfKwd1JEv1IwEkSVDOgm6HoQdMz2YkP4+xvo0hfTQNcyHa8a9OlgX
         aiu05Bn0F/tZ2BES/o9rPF1QUtgdYZoI9o1HymFzUSatypPdMV42rDrCUjzyx9q4C021
         Yx89vT00PWPvFP+oSgdgomJVX1ooqrXBFFl5JVePUMTfMW/RbVB0Za8WwlwD0KGwmRtU
         26dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469866; x=1799074666;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Oay718OVC6uoYd7eZLQK+hNl0uoRtOTn9lFcbBzXEY=;
        b=FVYzQEBX+lzHR30bOaVvkGNN9Cmr5LyJMu63dZu1iflufrjXp4kF7WsOdT3GoF3BRo
         cE8V81P8ZZT5WkSbCrA7IUZvpcRbdgQjYoOQFf/r7VCasTYyt2Q2OQKWP7O95C99CcWG
         YsIF8QeXAFfNOoT2c+IQOYKWSiQ7cpIhNrYLDymJCTwbuEsliRlBb6fb5HB1P3EqYVYR
         n9j3milzE3n8zEGjhZ5s9DsAuKgMHg9BB6dR8u9zKYaBLFE6IJXEU9sRD3mEzS8XltlS
         s8vEumXAY2Y3An8hz3t4RC/wUAYOcutFf5NuP6t6ULdhg/M0l+LoAgyuBTe7nKkI3QBq
         KIPg==
X-Forwarded-Encrypted: i=1; AL+hErHWMax3fVzlf4v/oKTJ49Czy/pJhkQl8y8ZqT0vTN5c7gonr/P5G3kLtrbFoHGpYE6iL+0NXC0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/8IEOUR1NQkwKt7vl+RVAv6MxVuTRwjhG1WAxG3ob5DzBLhmc
	FxE02PsnmtxDKJR1aApAK+xYs8BsQxjCO7JilyFlLfz+KwcOjYP4gwzM
X-Gm-Gg: AZFdTZd6ZXg2wsrFkliFt1mrznfat2ZP4E294d63hEtXpgApzQBOAMmaQiloJkByY2T
	uTqsDPJPHaW1vZCAYCrLso373uruoLlyEf2RHfE0wWX+DCzbcQ3xcXO0k9lCsV3Q3SyRcPI0dD8
	Q10VufNUGeYKuCOVk34D2ZQSXOqkrRLw4qRqvFPIdZ+2vkkj2dhi2hxCko3Gqjg8ScqEU/vyfrj
	5Gn9h1l5dI7179kKoBR2fJ9YiFLMepGAGXTxI5N9EX2Ghp/1k50R+NNwlIxj7OoiLx4zbEfLa8u
	BHczICaiXs0J94gtkDvbGHRhZta2HF+GtMZ/uzZCahkMCW6Q7/8x5t4p4Bl4VSDU80TrFZIbuRX
	do0fp8yywocOV4RfOfEDtYxik4OMVR2L/ED+wbxj3CS6BW5tsX7Ee2kD4eUrmfTqfCDvPsU/7a6
	heqUVAhtoBaPMJKfn/4FWMLHbX/bXguvESSWGI9rHhYD07NE4P+SfsQxAN0Qyb4N5KQkPq5cH7C
	25x3SlA7aYBgHkcOFaqNJRrrIx1Lu9MUjQGD9mtzQdIVlejzUIHYCj76F3WqUp+KdhTeXx2hWS7
	J0hRDV91qRT0/hUhCU4IobvRTTi8VcjlyH3reQtbvKbshaaURFaY/8/u3djJE6ew+pBkRNLlwha
	UPV1IdaI8MoCLnjPrDA+CNONnN+7IfYbzasZngzHXSBd2xp27ey2QZS+KfomWlXvkmB6wBgfiXr
	foz1QLa/ZQZ/JSeBmzEAHXN373dYR1HH0ZyfqU0G3z3gNBHrgJIXmTDUTna+WD/nkl8yAa5p4X6
	Y6tCYmtbS3010bctcCrHUIQ5PitiKCc7777h7n/U4va3vwiVmAZFSuZ/yOHSB5ynmCiuh+HRZuf
	d5rd
X-Received: by 2002:a17:902:fdae:b0:2f7:294a:5f9 with SMTP id d9443c01a7336-2f77233b372mr174023795ad.27.1798469865725;
        Mon, 28 Dec 2026 06:57:45 -0800 (PST)
Received: from tokyo ([2001:569:7cd6:8100:ae4d:655:60c0:d094])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f73c617507sm156708485ad.76.2026.12.28.06.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:57:45 -0800 (PST)
From: Atharva Vartak <atharva.a.vartak@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Atharva Vartak <atharva.a.vartak@gmail.com>
Subject: [PATCH ipsec v2 0/2] xfrm: fix UAF in xfrm_dev_resume() during async ESP crypto
Date: Mon, 28 Dec 2026 09:57:35 -0500
Message-ID: <20261228145737.204161-1-atharva.a.vartak@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series fixes a use-after-free of a net_device in xfrm_dev_resume()
when software ESP encryption completes asynchronously (cryptd) after the
egress device has been unregistered.  No reference is held on the device
while the packet waits in the crypto layer.  It is reachable from an
unprivileged user+net namespace, with no offload hardware involved, and
was confirmed with a KASAN proof-of-concept that produces a
slab-use-after-free in netdev_core_pick_tx() <- xfrm_dev_resume().

v1 was a single patch that pinned the device in validate_xmit_xfrm().
Review raised three problems, which v2 addresses:

 - a reference leak on the espintcp synchronous-consume path, where
   ->xmit() returns -EINPROGRESS without a completion ever running;
 - a remaining use-after-free of driver-private state when the crypto
   completion runs after ndo_stop()/ndo_uninit() (the dev_hold() only
   keeps the allocation, not the driver state);
 - skbs parked on the per-CPU xfrm_backlog never releasing their device
   reference, blocking unregistration in netdev_wait_allrefs_any().

Patch 1 takes the device reference in esp_output_tail()/esp6_output_tail()
around crypto_aead_encrypt() (so it is held exactly when a completion
will run), guards xfrm_dev_resume() with netif_running()/IFF_UP, and
drains xfrm_backlog for unregistering devices in flush_backlog().
Patch 2 migrates xfrm_backlog when a CPU goes offline.

v1: https://lore.kernel.org/all/20261210081220.971668-1-atharva.a.vartak@gmail.com/

Atharva Vartak (2):
  xfrm: fix UAF in xfrm_dev_resume() during async ESP crypto
  net: migrate xfrm_backlog when a CPU goes offline

 net/core/dev.c         | 31 +++++++++++++++++++++++++++++++
 net/ipv4/esp4.c        | 16 ++++++++++++++++
 net/ipv6/esp6.c        | 16 ++++++++++++++++
 net/xfrm/xfrm_device.c | 21 +++++++++++++++++++++
 4 files changed, 84 insertions(+)

-- 
2.56.1

