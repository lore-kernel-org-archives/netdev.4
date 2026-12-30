Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622925;
	b=D/29sad9jY7wj/advK0A1VYP15fNO+dsPEH8QAbV/cyDatLqOKU1gt6Puo/GzHLga2JJ
	 pIsVjmjDYiqQdkICx/F/e4TUJ/KGq960gl8B0Qfet3si07vJhRYK3Xkesi/WHDGgVwoey
	 KkLN08TKz476yQ2FW2uDM8opEoNcY245nvQ/uR/0mYObZvc1NhysAi/mhqfKPsUM7j73L
	 p8SXVreE5yMupusHJACi7PFGDoUJRcPsvwtYv3HGNpjvJULCfOFFGoflKlZa/2F0RhTWQ
	 FOv4ftvJw1OlvkRsZlxQ+6Ryy0LWMamLaTmAMUaPhhoivl1fRO0MFcfuHNRKUDhg67A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UNr1aVjkrhZT/M9/z/WFV2bpouNvYnXIL9xP3LEMH/g=;
	b=tAQSnyZ6zm5pTWQwJpbqKKKNdL0DfQjsmpDIcN0EPqi+e2r8nPAlFGZFmcOf62cLslvj
	 O0iucF6hpCUwQkjA+BHTyAgBIM9U2jlRGW9fbilRAKi4xNNjVvIrMLhOaqF7ya+v303WI
	 SuDhFlrqqSIZZH0WbHfuJL8f3vfwmjB4Z5oOuudHqrMYOaYtbSE4PgaJ6rO3wQFNIbry+
	 GJFxR2a+iL9ZXI+FcpsTQFtppCEMOBJVxXspbXb73yl2cUFKp6Cn4jwmzYzdHfFSU/Gy5
	 glxzTST7j9zASKF/2tbiWHwo6E01EuvEZ7H38BdIMxT0/GVvx/rPwmb18CUBsDP1LRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=if7QeSs3;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F021606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F021606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=if7QeSs3
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so2918140a12.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 01:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622925; x=1799227725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UNr1aVjkrhZT/M9/z/WFV2bpouNvYnXIL9xP3LEMH/g=;
        b=if7QeSs3Bd4b2dyYsK6U/sSek7bEinyVjfKPT0Cs0i3nj8qpQ+BmqdDsoVZP+nt5cT
         n+rARHO2KFN4UKOc9aG+KHP0gY63uC6NHBKR/BNCcQo4tmfq8Qd1Udjl+bxCjGdaoOcX
         RvAG3tKI+JTAKj5ojL7OXmapbWfoLkSLStikVhTA4kfcljMy+Q0P6NqN88Nxs1Nbx4OS
         8WSFe0HazM55DLpuINccLhpCtLwUmUta/5+i4AAlTPqmny7eV+ibZp3tkONBZuOGqaxY
         TgnBJBF2QMPOH4dTDrYauTmN9A58f9PAJelTgU7xd+UsllxLQJHqOkkHBnGpj7DE5gTc
         rP0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622925; x=1799227725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UNr1aVjkrhZT/M9/z/WFV2bpouNvYnXIL9xP3LEMH/g=;
        b=qL3aPhLWBqJ1tG3RipXZgcaqAmTyT+7FWp/Nzwo3kou2ED4fWT0gDxXupaF+DI0euz
         pdsx3MlJDsHpwjyqryY/4waip2lKk3FbQVUh83FDZY8cuS9rvvKxRhMjOiM4RiYoby9r
         uDvRYGQHNnzsRvq1R0yQvfvmJI66plZHqWFwC2m242zMHg7EML3bQvaaM/J5+K+DmiC4
         Xz6R6ZfwQmPeUZS/5qmbGBiqSRVOYnqLAw9HYkDP0u0V3gu90zNdquQi2Rp/0BNqT/aX
         BcH4+aiOiQTdrz9idKhWLjt2obOm2EcRN0ZIjRe3syZ+uJOwSt3NsQDHDTo9u4VipwYP
         AKQw==
X-Forwarded-Encrypted: i=1; AL+hErFPxaNqd7cAaOaGtHdtaKlZjz/U5AIJCQ9q0vjbIQbWMVw9cd8Jy9dJ77DCNLBmauiI6kz5wCE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNKpn48a5t4Ybz+rYsdF9Go3BjLBVvnJYcKoxxzSjGkjP5wdA7
	4Ynm164IXXnYcZOv20quAO2E8zgb8qqdCJ5FzfITOMA5SN0kzt5SWydnX30Yle+LI9M=
X-Gm-Gg: AZFdTZeexzF2CKtO+u8Bltm8SwSfBzmU+jdq/gLfUHrC9Y6PBmD36OJaZZSHUHSgKWY
	PgqlCtePWMDMYEvTkb25AqT+kDIpNe6DT9ilsLFYbmO20jXlNoVgYS/FAyp+Dc097OFkwZIIqUl
	NJdmou6IH9b1NvKEwMi5u0DNwsOteHY38CA5qMkbXQbU3JoRPD/7U51tbhPlVmvT++XZEAhB2eV
	O5lKlXm7OA7Ix2uk+TnygaMhjhQgH31ogCNx13ruqlD/icI46uGZIFXRA6h4Cr/rHxUXmfMapt0
	Qdq2XlMTuMIJtRtXlyOfApPJKpQjAzzs05TKsnL/v9/XfWIH8I/c8hVvmzOq/eUXShUeKxBFd6l
	zPYm1r764fYecoZbcjvxD0FdTwFqDuEAv1KLbsOblX7K/d0Ine9iFIkhR87njLaek6krbK3tuyj
	TFXkqm499NgwvIGnzNMPpKhRxnGdBJXam0jNI//B5bKTHRmAond2Vw6Syj5ahhItB2ELmnlMbNC
	bd2iqVYFJ9Dl5EHmszhvi32CmTabU7yh4zWbXbjE8CJWR4gMLpmklwGem1wLFD5tDVBcurt7UXt
	tb0v4iPFbt7w1UxtaYVy+Jt/ROSpnvr9uIQ=
X-Received: by 2002:a17:90b:1f8f:b0:3b9:ba89:f94b with SMTP id 98e67ed59e1d1-3bbbaed360bmr19817069a91.2.1798622924774;
        Wed, 30 Dec 2026 01:28:44 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm30685247a91.15.2026.12.30.01.28.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:28:44 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2 2/3] wan: wanxl: fix off-by-one port check in wanxl_rx_intr()
Date: Wed, 30 Dec 2026 17:28:38 +0800
Message-ID: <20261230092838.1505679-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179861456927.2435140.12219767048634121689@kernel.org>
References: <20261228070635.1922244-3-0xbeac@gmail.com> <179861456927.2435140.12219767048634121689@kernel.org>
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

Hi,

Thanks for the review. All three new findings on patch 2/3 are valid:

> - [High] The corrected bounds check in wanxl_rx_intr() can be bypassed by
>   a double fetch.

Agreed. Because desc->stat is declared volatile in DMA-coherent memory,
loading it separately for the bounds check and for indexing card->ports[]
allows a second load to observe a different port index. In v3 I read
desc->stat once via READ_ONCE() into a local variable and reuse it for the
empty check, bounds check, and array index.

> - [Medium] With the stricter check, wanxl_rx_intr() drops valid packets
>   for a port that is registered and open but not yet counted in
>   card->n_ports.

Agreed. register_hdlc_device() (register_netdev()) drops RTNL before
returning, leaving a window where userspace can attach a protocol and open
port i before card->n_ports++ runs. In v3 I hold rtnl_lock() across
register_netdevice() and update card->n_ports with smp_store_release()
(paired with smp_load_acquire() in wanxl_intr() and wanxl_rx_intr())
before releasing RTNL, so userspace cannot open the port before
card->n_ports includes it while error unwind still sees only registered
ports.

> - [Low] The commit message describes an out-of-bounds read and a use-
>   after-free in wanxl_rx_intr(), and tags the patch for stable, without
>   noting the precondition.

Agreed. I have updated the v3 commit message to note that desc->stat is
written by the card in coherent memory and that an out-of-range index
requires faulty or malicious hardware or firmware.

I will send v3 addressing these points (and the valid findings on patch
3/3), keeping the unrelated pre-existing driver issues out of this series.

Thanks,
Yuansheng

pw-bot: cr
