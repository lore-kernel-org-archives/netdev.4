Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457206;
	b=TPPJnfrir7f6QZXgxDDiS4nxQrDRakRUJzPE8ctz11/zTgQAhW+jHMx3p2t3M2BCNSC8
	 qNhkR3sC7wDeMg+fefU49HUKs1J5bm7aSMQt6YUeXus5MRwEPJqm514+aEFlVC5i9q3Om
	 oRXwCZ00cXIOM8al26jOL1TBwEEel+SKIeCzqFQEEA7tn7ZuT/s8+lIlStHzEvXrLXgQ9
	 nKZC+ClGLF/dOpxbau9JnMnFjM+Gs8sATXXH8H1d9f7Qk6XrEKH/3xnJ9ZygQrIWHxay3
	 K7sVFQw7D9gEh7mZN4dYZ/gwJ8E7PmBFu+AuCKUEFwShll5reLj98Qi93D0zvKyKoIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=nA8uW1Zyc2EWHaWGxPWzMBn2vc/ytRYF3EeX4Gr6aM0=;
	b=LQxCj5m009m9kLsvauPWhFiEQTAcU/ykstQMoGJMqWOVGbgx1wpZyWz0FAhM1M+7i9nZ
	 Seun98u/cR8ZfrdMqrA+msgPErc7SdtI11aMFTNrUhcaoM+2Z0xUnIHQejQIWW6XIhaWH
	 q21WGv0ah2bwHTlt9CRhw/x9dAehGFKMxiVIJtFH/xmI55g6eh8rXTU405bqdVtnIqGlm
	 e/2enWggTybCUNlLJwVgT2IP0Faj/EFot/In0w1doDLJsmufCskxaaYECGWBb3W0P4btn
	 CDGR9MtYRV/J7UmCkDvz4P6C6+9oW+ET2ULU5XokPIMr1YGO4lQugqP1runTw1PweVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsdT9wcU;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F38DE606A681
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 21:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F38DE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsdT9wcU
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c525b413cceso23221766b.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457204; x=1798062004; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nA8uW1Zyc2EWHaWGxPWzMBn2vc/ytRYF3EeX4Gr6aM0=;
        b=jsdT9wcUNQH47AeLCdIY0tokKdXT81kfsT6kCU7vPkB7t1//gQ2kX+dEkXh2w40blO
         L0Vqd1Ks0UdFZzlgKJQDLJM+Nl/MCbP1FBIp2vquifkHdUvdohJsJYa6xdqMMlkDI+07
         9CD7muo9QCVJE2KRXEdMfjZ/BojEV0f0COVsDSQieEQeMxsCFTYJfCTZNhUD94JWlfM9
         Y7uswIBAqT7nPP5PUKnNw3Pym68Z/Jhj/Bkk9Y/j6TXRpbHmTq6PXG4VqslfIvnmdsVz
         W3J42+XOhcLXGn7Pna59t1+zJ8aD+/96QZ2CDUDShCrqxRFQJA/2vrxsub8da+MNaKJJ
         g+jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457204; x=1798062004;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nA8uW1Zyc2EWHaWGxPWzMBn2vc/ytRYF3EeX4Gr6aM0=;
        b=bt+5QTt2IHwtQT1RR9eox7Fpt63qCDx/3eEAEAfZA5snaIIyXKF9rk8OzbtCzPY8rM
         txmIl+bSSUgi/ggxPnfaOBTCDfAQuFWjLvFQhlZUXSClMH9GbdMqnceqZ6b7U7EeC8f3
         m+kBQZ4oFhKXN68RmBjxy45FhWWUPxnNdEnVITb261ucMZpYPidLHAeXshPniZMHW2VZ
         eAqq3iiFdsRSB7rvU0FIwA4cNreoF683CHnyyRe6Sizvf0EZfy/YaOz7Al+C75tDhtHE
         Ydqs+qxn3skR0fABrqn95vcfigVrNZy8ZRCX8Ez10zCHJ467QbDL+GlzVdZoDDkAQFR4
         ZusQ==
X-Gm-Message-State: AB4q+uEk8VZUvQi2Sgqk1NqZbvMzNMo2xSDf5ghrcf+GcCjXo1BeMO1m
	oxhVZyHqVP7s1x37+63BOmxQo2cxQ5x5ovcOhy/8E6j5XpqBnixXYz5J+8KIKauc
X-Gm-Gg: AZFdTZcNG5lrToj11jioT9Zk/x6SJ/Ig4sx01G60XOB89SFz9fMQABv4+PVNe7DtdPF
	ItthnA2SKsxbUUSREXb2oFIJHL+7v2YfY0y55xyJtFWZx6gYK+S77onK43BP2MO5rr6QWfMQFaI
	yLCEbuPeB3Fnj67NImmO4QfV0Iruk0oFmYdGcCOExJwWBSoPtEJkWakwO9l2MBKdhpSq7uqrBU4
	0V3sVWIcOAJSKYboHhzUT84wv/9LOIM/K1DwUPVFtT+SEUwVi8ctstXqj1nq8ACQie1MZN5mY9O
	Sr4ngmRMrH9AYOdAn7BKW5DTuJFUHnxx1WKVVw8X2RfBB1fQbWBEuCbpJa9Qmb/LXLJiHZqgDI9
	smjXEf0asb2sLp06/O0yBlBqpPUk6RU8ZTj4o7ro2SJrxAh/Elzxr40pDtNbdnKk2V7kqudD9hB
	5gVl1vdCQ1acPzTpE79N//JaOOPH+V4y86X6fiYCFJjXUyEpeNR7HftQydp4cAdpA1HUyNfqGla
	7imkDrsNvGEE+qO+dhKjSMTGaCRomEfI2NttbUsaOi29NAWKwr0pQe0AtYGMpkn9QSio35UldBY
	q3xHAntv2QJA78QW/hrEcAutTpDJtJtRpw5aa6RwbRQD9HpOSAPZMfkCyPs1fdobSmxx
X-Received: by 2002:a17:907:86a5:b0:c56:6eb3:e06b with SMTP id a640c23a62f3a-c569fba06f9mr2241166b.13.1797457204283;
        Wed, 16 Dec 2026 13:40:04 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb4d93sm113915566b.48.2026.12.16.13.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:40:03 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org
Cc: sashiko-reviews@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH net-next v4 2/2] net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver
Date: Wed, 16 Dec 2026 22:40:03 +0100
Message-ID: <20261216214003.273100-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179744672143.3136.16042228815257545875@kernel.org>
References: <20261213104515.2030408-1-wafgo01@gmail.com> <20261213104515.2030408-3-wafgo01@gmail.com> <179744672143.3136.16042228815257545875@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review. Fixed in v5 unless noted below (same points as
the sashiko-bot review of 2026-12-14):

- [High] .shutdown: added, it closes the netdev, so the DMA is stopped.
  Tested with reboot while the interfaces are up.
- [Medium] open leaks the new rings: the DMA is stopped now before the
  rings are allocated.
- [Medium] leaked TX skbs pin the sockets: skb_orphan() them before the
  rings are leaked.
- [Medium] RDMA_PKTBUF_SIZE: on this SoC the register reads as 0 and
  ignores writes (checked with devmem), so I can not program it, and
  the "reset value" comment was wrong. The bound is UMAC_MAX_FRAME_LEN,
  which follows the MTU, and max_mtu keeps RSB, pad and frame inside
  the 2048 byte buffer. Frames that hit the limit are truncated by
  UniMAC, not split.
- [Medium] IP header at 2 mod 4: RBUF_4B_ALGN is bit 2 here (the RSB
  mode field is only bits 1:0). Enabled, the RX path skips the 2 byte
  pad. Tested with TCP/ICMP.
- [Medium] relaxed read-backs: now readl().
- [Low] EEE/PM bits: no longer set.
- [Low] RXCHK_SKIP_FCS: no longer set, UniMAC strips the FCS.

pw-bot: cr
