Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797326579;
	b=KtxxglBwwTX0s8vlWHYd/TNzKEwhcjQGKr4sJ/VkDwkJH37nnLHNPUVgdTBzBP0ck8Sa
	 67cR3TvCXvrYmV0KfQRyHpraZxGobJJmpEEeiPPsi+VmRtMleKqb1MrztTJnq6zbsd57F
	 5eMsu3x1WetWqUM8WDW6AEkeVNFvRpTIFfefaSydCGTSFe2OkuIB4OHjwrBx2sBpZR22L
	 W/yy30PosC51dYybTfv4Fp9jkoTusJ1FMXTOlm3XOyJwkcgTUSDLtbWOoQJ+f8QQBG2+U
	 reKDYa5YQXyBHPkNWdbWAZIykaQdqnuBeBtCEmeBhZJ0aFOTpnYSkrEU8ZSLElj33eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=/UPrpfBlgWcQ+f4lGVmW0Je9Yq8iaKddLKR9XZhJTtQ=;
	b=dX6aYGDPUN7ht3I5bk1+SlWGqYgiSWfPcQjpuY9SQ+HEM02YhiX2FBELeqg3nEvzaA5R
	 fYNLnZX5kKtmgWrtb8p2DOsTK4xwsc5V+LY8RhckycM3Sk/Jhzq2yilPrmSUyeLFRrtDl
	 CG/x21z7ArHzkcOUitPC9nHHrkrd3jJpK8Ra3Cx2wZsckUglvh7+KwIHisf2dNkcf7ElK
	 m2MMrXIqOy5Tc3s4MadyD76mwQvUj+dPIeIys09zx4sZWHn2TdiX8IWoqlzWQ/K2W+lpR
	 tK3YrKGMG+jLQrlCG9PCVWipeQTjJuJCFvqXshNqMPsaGtJ7EF3o+yiuftwEIcRmScQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R6r62ejX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90410606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90410606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R6r62ejX
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f47a869962so2727805ad.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 01:22:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797326579; cv=none;
        d=google.com; s=arc-20260327;
        b=dxJylSmOJceFUiOxXOQaf9odoA7NLo1j/Ax2YUfgum1s3w4PjUf3BvySujilGrgMZ2
         rto6r+3QoU7FxvfbuEekq6dKZTUmdYEvVYk7HWlWKg2JZvZfQpAuCsZt2jxYOmtIM2jz
         +K5wJLl882BQPHBn68BJaOWyoFn98xsSzisZiwNHwV045LRA73zHP/bKSYsNSDw1V8gH
         4+Q/8c9j3JoAn/kPQAddzAGfpZvjhBaSliXhFYlhm5zYuZLTi6FBocpRdoz/fCQFeVpZ
         Z919CN5QKI3Svllr1UU92zNWc5J0iHt+EP94+I9qBoiF4qI1cLTpfXGof1mjJtq9Xxh4
         V0cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:reply-to:mime-version
         :dkim-signature;
        bh=/UPrpfBlgWcQ+f4lGVmW0Je9Yq8iaKddLKR9XZhJTtQ=;
        fh=TxOKCQ7iZinJ+ntCSfVLOf0+p3hOojEjC0iW5JM/0hI=;
        b=X/qQuv2LDeR9VM7KpvjrVocfkbecXMyjlVWSRoPeuyt/ZGiwgxeXOq2owMKLgfU8Q/
         2bsMG/8ggMNTxkxKsSdfG1MKOTVnAklw7Dcb8Dr3uOcLPWvvuuIb5EbZ9myQAcFFcKMD
         rzxj+c/H9kQtQd0Dkpwh9Z0YdkPOKzWDhXF/r4mUSEDWq9+VCBhsuAaaaFO2hN5M6cKz
         2WLkszOIoZ/EW5eXkPsiDuuHpKHJ+8tYTvYIL9CUvN9YWRdrtvVkU1fGuKI7o3kPCY0O
         qE41j8wUr/78AxseWtTm5MMClMhqU4n/vfVJwcKcBe4YJWS+iXgby+Exbb3HAOuznqAI
         5JoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797326579; x=1797931379; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:reply-to
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/UPrpfBlgWcQ+f4lGVmW0Je9Yq8iaKddLKR9XZhJTtQ=;
        b=R6r62ejXPtCCMmzJxf/1CHWjOv3nYKitss51ldSGKjbn9kNH49cX0e083LryKglXYx
         k0BXDw7nje/mUc5sEBuvGtTvD8t66PBqUmXKrBjB1ogRdSHqeC+TpybWv6B+ZOYzm5uc
         4JUs5510S5IIJSjsMFN1t7V3q1ScytgR2I6h1NnRhLQyIhFb1Rxugg4nCRlFWMK9ArKY
         KgiFVpsKiTnjUEfOvZ7ZRTO9EzhxiwQuF4LPcEcQm9dghTN/nvQ9idQDfCy/12NixP3N
         vs29AZ44NUli3lUCgyQG5ns0Ynp1k+OZEZQuEtiXhO/TNXcGhmBVIA5gYTJmE9+OAdJd
         hQvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326579; x=1797931379;
        h=content-type:cc:to:subject:message-id:date:from:reply-to
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/UPrpfBlgWcQ+f4lGVmW0Je9Yq8iaKddLKR9XZhJTtQ=;
        b=peDNX4eehC/Ro4dvwQvgoW52x4nhbm9rh5vOc2iwPdrRozFL6G2BE4W0zacUtvsUlQ
         CCgggl+d04ElnUNk+L5Jkys6r9Z3cuPjoXrwHA94Sq79730aRbaBmfRvlMUuoFyBZ+/p
         3bPhfSCFbT1n6vWzKz+Toe+3AMvRLYxsK5hk8Pnz0z0OrZVveBdiRX5BophXjilvEXXy
         8gfrNMd4myQbpT/8xk7/nmsBZ5QGxMhBiCKdKc03XRDGuGncd7ttbWGWMCIOlYSXo2Tb
         zLcTn3FC1udewvcuHoMxK1MMGUjTc+fv0C5lzNPU4DwDHEpeUXHjZmsEn+K8QfYIpK34
         mPdg==
X-Gm-Message-State: AB4q+uFQnosydch/CqlGCcSHvHmTYL+x2xzkvwNjDlpAmmjyz6TxkX6b
	3jWbKWDBzaR9jD2z3vty+LOq7Bq/vJsrqKcPWwFmoEoodEaIA8U+nmzvFV3GYwRWbuqSBSd1HXy
	N2pvcGibc91Xp5SqWkE6dVQsEeQCnzpA=
X-Gm-Gg: AZFdTZcv3wx0F2gj+yW4EYGQl8Hel6yswalu78TiiVj+fE8f8pNKGEqHKpqt+FuyKb7
	ySUmDyUCFzZLVtFQuRZK06fkiZVnAK+ssE54usf8NJ4oneCn+A2RLmIA4Smnz8orDUklwQI+Kmi
	QGBAWJU43H1paOKVLtd/Qu4vJeCGumqnqqHVkajRkSUPwX9ts1v4k5kl0am8o/GQ9Dj0EDraM/U
	AAdOlGrLhhqXS00y0DMNicD9hwzpYYDLXcJ59Bxgbq7XgT8tRAYUBzrDJcYWg84WJ9ebjXKJhGb
	r/cUfiYo6QOy9wOsT33VVq0nYaRzcuv6bwOb7+xd5M3ISy/DwF+eIu8scm9/LdgKh39hHH40O21
	IKpugKdt9ZewP3bEicKn82VDS67NPU9KBcSca+sivdQCwc0tA4vVqHMAXwiBDiNi/FVS6DryxhH
	SPKJDhS8QIiTAdnu+0/7dodYWaTrATOTiA/o2RXyI=
X-Received: by 2002:a17:902:ecc5:b0:2eb:1bba:abbd with SMTP id
 d9443c01a7336-2f4a94f7ecdmr77636915ad.60.1797326578606; Tue, 15 Dec 2026
 01:22:58 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Reply-To: polreichmartin@gmail.com
From: Martin Polreich <polreichmartin@gmail.com>
Date: Tue, 15 Dec 2026 10:22:46 +0100
X-Gm-Features: Aa3M54rTDom53bavMsbnSyhI-o_s7UKt62x9s87__YOa-peWSfOPiHDu_CCBSy0
Message-ID: <CADi+_VonNac9mFPH8i-1=7G05tfu_eS=GtOmMJM2FnZkWxHd-A@mail.gmail.com>
Subject: r8169: RTL8125D link flaps every few seconds at 100Mbps/Full, stable
 at 1Gbps
To: hkallweit1@gmail.com, nic_swsd@realtek.com
Cc: netdev@vger.kernel.org, 1111011@bugs.debian.org
Content-Type: text/plain; charset="UTF-8"

Hi,

we see the link of RTL8125D going down every few seconds when it runs at
100Mbps/Full with r8169. At 1Gbps the same machine is stable. This looks
like Debian bug #1111011 (Cc'd), which I could not find reported upstream.

Hardware:  ASUS NUC 14 Essential (NUC14MNK-B1, Intel N97)
NIC:           10ec:8125 rev 0c, RTL8125D, XID 688
Firmware:  rtl8125d-1_0.0.7 10/15/24
Kernels:     Ubuntu 26.04, 7.0.0-44-generic and 7.0.0-48-generic
           (current mainline not tested)

Symptom, for hours on end, day and night:

19:52:33 r8169 0000:01:00.0 enp1s0: Link is Down
19:52:35 r8169 0000:01:00.0 enp1s0: Link is Up - 100Mbps/Full - flow
control rx/tx
19:52:37 r8169 0000:01:00.0 enp1s0: Link is Down
19:52:38 r8169 0000:01:00.0 enp1s0: Link is Up - 100Mbps/Full - flow
control rx/tx
19:52:41 r8169 0000:01:00.0 enp1s0: Link is Down
19:52:43 r8169 0000:01:00.0 enp1s0: Link is Up - 100Mbps/Full - flow
control rx/tx

Tests on one affected unit:

  link partner
                                      speed     link drops
  10/100 router (TP-Link TL-MR6400),   two ports, two cables
       100         6-14 per minute
  gigabit switch (TP-Link LS105GP)
                      1000       0 in 1 hour
  same switch, "ethtool -s enp1s0 advertise 0x008" on the NUC
     100         6 per minute

A laptop with a Realtek GbE NIC (Windows) on the same router had no drops
in 3 minutes. So it seems to depend on the speed, not on the link partner.

Four units are affected, at about 230 to 900 drops per hour. Another unit
of the same model, with the same BIOS, kernel and NIC firmware, is stable
at 100Mbps with the same router model. We do not know what differs.

Other observations:
- On one unit the error counters (ethtool -S) did not change during a
  minute in which the link dropped several times.
- ASPM is disabled for the device, runtime PM is "on".
- On the router, EEE is "enabled - inactive" and the link partner does
  not advertise it. We have not tested with EEE disabled.
- In the Debian report the vendor driver r8125 is said to be stable. We
  could not verify that.

Is this a known problem? I can provide more logs and run further tests on
an affected machine. Secure Boot is enabled, so signed kernels are easier
for us to test.

Thanks,
Martin Polreich
