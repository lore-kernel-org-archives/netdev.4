Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796555051;
	b=dtaxgZVwWbRgMsnUzQUvyD7ke8QhdaF7DGXQyGI8Xskk4Eoo/IxFTd5He9U8L8Tr649I
	 +q4mCO5LLpqI0z0sjeiyHJ/4nGaClG21KM70T4/mjIVoLQS3iVa7gIRLdAPU/vxlmFaG0
	 eQq2dz+CViHZgAAeLwPYU8SUypVvPTa5CHBGF+Bqkr60TyxME14IE/9Cre3g+mF7vQwkP
	 QvTPzqV1OriQplCUNfcTOhMx1tckKYNyjH7kjebI4q79lRwEPA+ON+s163UiWRpCuE8Jr
	 3w0y2C8Xgi/9YS8/8s7KvBNNmJMYzb1eo66gUxD8IX2GExZdWCYpPR199Bsm7fSLb3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6v0HiJ4qPdRZ8CkMdZDWb1lqkYdQd1XiU5kzLSL7ssM=;
	b=Zk8Gy8LPfpcNR6Bj/0th5WThNqBu6HKus32PvmseN6e3hVf/78DwmykGHRe82RyNmRMC
	 X6EpveA1a4715QsqBXDW0VegFTfyFRhSI+RHkqwBQ29C8yI1ATwbiiEmnV/5CVMmmNFGl
	 OQQFU5qjMtBYjLYF2P1LIZ9A/q7e6c6P9P7jSFg8m1NrWmh1b1HfaST+vVZZOzV/yeKfS
	 pqPtRpONoeukgALazv4+QtV96v5JazooviEeZr17m23HcJWx5r/qOuQJZKsnqWs7ob3vQ
	 f1UI34amS+eCsHglhdDouKG3tJ5TvlkwfzesfYcEQmphiRAQO1t8muaj+snFS2ABRug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xHCKK/wE";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8789606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 11:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8789606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHCKK/wE
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b00dbb47d0so12050611fa.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 03:04:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796555049; cv=none;
        d=google.com; s=arc-20260327;
        b=Vod5TUGfpF3R2nzcbV7OMU9V5MJ/Jmtkos+AG/Mmj66Bi+aRPis0TDJU2GeVsvnrcw
         NmCcVKHq3pJtnjNcWknRC5+OI3yzPXNOPw73GddgBuewLlhPgakVqz/H7WCrWVctU4iP
         QKW7jwzykK3gIS0bheRsigGtmhRAQxplJ2QCCrhRkiDdXT13WwnCufa6+DNKtY3CUJo6
         JTdiZamjLm4UvdN/cb6jqJpZ6fwBtuCYYfUOiooPwX7yAWCs/cSRk1XxCHCuCkc3C54E
         gcMntb6EpjQIxz5zIoXUYtxZXTZ4nKRTMI2jNVty3xLMQA7Oa8PqyYUlGMRGC0AfC2+R
         To0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=6v0HiJ4qPdRZ8CkMdZDWb1lqkYdQd1XiU5kzLSL7ssM=;
        fh=32ETRhyurWXYe7ulEm3OdeAKLuXVN78w0CE8mV0mPUs=;
        b=slaEG5AV4KhOpG4vuV8wqOsG91eH/GkcPJ66800X/vBbIc2D6+y/tbalp0qhl9pEua
         BJRBtzh832skr4n3mWrrnXGKXcGXSmRxGs/M+QGf5QUsKVw61BA0xYcEnJwvw/nG1Avh
         Jbv0BgYzvfjT3F4ZRNWB5K519YhTidyVFPW+xnq2IisSWaTjbptiqprEXB1GH4pfJYQ7
         tnbtmSXgxvqx25JdWTyxAFb2D68eMcpRqlkX/BaqIo/1eyDzl2rf29tNAXbNdpEc9LTg
         DZN0omBTNkk8c7S3OZqZTxZPKC7/6kwwNaD43lz7jdjMuBHe1ZfKWikOqEjvrADia2Ak
         PeEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796555049; x=1797159849; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6v0HiJ4qPdRZ8CkMdZDWb1lqkYdQd1XiU5kzLSL7ssM=;
        b=xHCKK/wEWoUCQ305Y/gefgdYrV5FjmsA7a9K4bpdD4bKSudviuHUfu+rXIfnKDW6jv
         JNU4eCdkaPfShAGePaxLWp1265oR1cHeR92uSsu3aa6gpJidk7qCdAPq3RX5uHDQCdvJ
         pntYLbHKSMpuzCPkz9kyycjfrHfkxBw6eP5mKn3Dvyy014JrVmv6iQludqoY0IlV6QWJ
         14wNdsnrG5ocREHjMN9Wt8ItCExu2O/bAMyqmNQmjQWY6KW8fRxlELkjF7Jw2PORuArl
         ee8imznO4Vxx2ALIGOBqQIW6hVdyjBKawzK2s5l72kWllr7aL0iN3anwSPzDGErcW+pw
         SeJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796555049; x=1797159849;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6v0HiJ4qPdRZ8CkMdZDWb1lqkYdQd1XiU5kzLSL7ssM=;
        b=dB7w8ikl61er0BxQrzfzT8K9nOf2sw1Sq6QRvLPvd9D9EEPOuOtFSlsNv8NJ5gVzIs
         PLSMBw7YLwGP+BJFvharoQ8TXMOVipeHZTHr9SkfBTtZuZBZuhht7J3+nFhuCZUjEs+X
         y3Ubb16LohHx50BRS6eoX1qab+ZL84BXwXrZBa9OVan7KpgdiRvyppGgEmZ2Ewl7BasD
         WuP6k3IVnqhHpeyONyUor97rZ4jLibe4eq4EHa40JHBQGYAv6kq7+u31IHSDbk5Nfg77
         leG2DY6xgN62gqHryH0kevce9Wh/nmnkusdrJ2MpnmCwq0I8cr5hieeIluAyZ1+6EQ0j
         wsUw==
X-Forwarded-Encrypted: i=1; AL+hErEwvGdVvEWyWGOotTweLGlpKxsmeM4cYEwfk/tr0Adpb2uA0WoZGK/C7XHmcwPe4exLGQtw4jU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFySMu8ql96uW1J2b5U5X8APRsed7YiTasJxMXmvMCK/Fzcv11s
	Tygu+BLwt6Id0v4l6M+sin3g5THbzpna+sqpvN3cckPVYhSy7zDkWMZ3FVyPiOF/kXZ+yqofSk+
	vM5PpFpDRmw8gxn74/1j1vyXmbANAvrs=
X-Gm-Gg: AZFdTZeepOhLPWR4L+1Y2TBK+zNbxmmK0ZoOZVsAi2wn1V3ofCOXulklFbhwduGVOIw
	eA46y7JBLXsBdMyLvgMtGZDzTOiaIgMtV1niJuZPAzIWR0Oy27rOQv4U87GWzfca4GRdeKnjBet
	uHSY7SxSF8ynjx0jUoaP5VurI5gTY7pJ5SR1B7c6DuCYixtcjQefmYkIiI9BIQsZr4bs0+dfRN8
	H1xoBxZEk+6UW8kPxEZKl84BteCKfdstwhNrEOw7vh7Azz7KSpelnMMtZAm1mNnd7G4+Fh5ARes
	8f2h05KUQYDU9oNitPP/W44N8XDA6lQL2WGXltoNXNY9CeNmey4UNgr4WUln5aY2vj2rLe2k7xx
	gZl46UbXTDbkdkO64F16diQWe1JC+SWFZx3HCd0T4laFgq9v/v2SGCIJSFHKSGqFEuRMERvrosF
	mA9dLiNdyWkf0raNo1jl0V5BtLM6dNfsyLjUqMPKeUu2gQI11cSHYbO+c/ierhvUopevE76X62h
	SB3G7UCOjq8RVgPu+xYsw==
X-Received: by 2002:a05:651c:a142:b0:3af:ef91:e010 with SMTP id
 38308e7fff4ca-3b004444262mr19066601fa.14.1796555048770; Sun, 06 Dec 2026
 03:04:08 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 06:04:06 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:59:43 -0500
In-Reply-To: <179655463739.3307.8964647663655164670@kernel.org>
References: <20261206105211.379-1-luob87709@gmail.com> <179655463739.3307.8964647663655164670@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Sun, 6 Dec 2026 06:04:06 -0500
X-Gm-Features: Aa3M54pjCMNW0pFz23kcxaGATOWxYC5rzi5q4ttmmfd2dfqsrD_Kun2097Swk5c
Message-ID: <CALa7h7EQzextfmm9=ja0V6D2g72s0XTfKnovHAu4kdOBaF6Odw@mail.gmail.com>
Subject: Re: [PATCH net v3 0/2] nfc: rawsock: fix teardown races and
 destruct-time deactivation deadlock
To: netdev-bot+sinfo@kernel.org, Bin Luo <luob87709@gmail.com>
Cc: David Heidelberg <david@ixit.cz>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Here is the discovery and reproduction summary for this series:

- Patch 1/2 ("nfc: rawsock: serialize SEND_SHUTDOWN and write queue
  teardown"):
  * Discovery: static analysis and AI-assisted code review.
  * Reproduction: the race window between cancel_work_sync() and
    rawsock_write_queue_purge() was confirmed via ftrace on an
    unmodified kernel; the crash itself was not triggered standalone
    without delay injection.  Regression-tested in QEMU KVM (KASAN,
    LOCKDEP, DEBUG_OBJECTS) with tools/testing/selftests/nci/nci_dev
    (8/8 passed) and 600 virtual_ncidev teardown race iterations.

- Patch 2/2 ("nfc: rawsock: avoid synchronous target deactivation in
  rawsock_destruct()"):
  * Discovery: static analysis and AI-assisted code review.
  * Reproduction: triggered live in QEMU KVM on an unmodified kernel
    using /dev/virtual_nci without delay injection (an AF_NFC
    SOCK_SEQPACKET socket sends one frame and closes concurrently with
    the NCI data response), producing the 30-second ndev->rx_wq stall:

      nci: __nci_request: wait_for_completion_interruptible_timeout failed 0

    Verified fixed in QEMU KVM (KASAN, LOCKDEP, DEBUG_OBJECTS) across
    600 virtual_ncidev teardown race iterations (600/600 deactivations,
    0 timeouts), 35 targeted deferred/synchronous deactivation invariant
    tests, and tools/testing/selftests/nci/nci_dev (8/8 passed).

Best regards,
Bin Luo
