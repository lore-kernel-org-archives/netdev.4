Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668429;
	b=Z77shOvwZce+N4QjaKRd+y4UV2NTpjSFeuBXQUD3/wazcOAS/NAX5OTP4k/Gr4F1AViM
	 1t81SZ5XC4maa3C3vkhRPQTB41Gu0xln4aqywpErUmJHYbbEk5E755vWi5rummVJN5102
	 b9oNNmSSnK5Yl51SB+X4mS1CwmeTSjbS+30PVnWHusbKJ12WXUr8HhqaV5RsplHCFnnK9
	 cjF1A9eiGnON6a5K/abtvrPDBlrW7fnQZse9JmAhiMRw6i5AgBaGsbH11r59BkAwMsYcM
	 mDYVBoqb4MonLsIp26GzJQgkH7i05TyNx2FNnUOyeiR0x7Qbv6opW7zWcixkcwa12Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zYNKD0PPd9vD86TSNPUd1gmxHyE0NUk1sieq2ZxNy6s=;
	b=h1Noi8GF7zHAvROM2lmJOlPsWYH4ktLPs9aj4/kSf4ybuzuQ6sPIJ6M2Jf0OEYwBlka6
	 KjL6K5narSTGo2t0db8y98eN6oW/8Hg4W8E6eJVx5qYMmg4ctyFkdc12ahtp+rr9u/4NK
	 4bfmA9vJQRNOfPh96al5eGfBZN/JpZZnNm0l1rI3knMhXFN35/8ooy9fng1hNbQNgaSzS
	 vKV7erPSMpsv/uoyqblCJrawidmiu+vPH+mYl0Sx6z5vVtlHMWs+Cuj9m/0AUb6PXldA3
	 L8pGUfjgN8iY+9BW3gCcd0+S07+kTeMhs0lMuuu9s+TBr7j+8u8eQw2d37j61lJsx4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfY708Gl;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF21606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 08:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF21606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfY708Gl
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387609bc451so1079430eec.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 00:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797668429; x=1798273229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zYNKD0PPd9vD86TSNPUd1gmxHyE0NUk1sieq2ZxNy6s=;
        b=wfY708GlTpcrikFpBK9TFHCi89ENBNQUu4N+WI+9mwSAZP0Uwbo4J938mw2DttLJXF
         +MmGSLfA2E1TSe8jXdhJU0ZwxXxZMih4Q2u4byfVgwwNlgR8crIi21Jup6MV48PX/BhC
         gNaJee2Wg+G67KFSpZH3mJKtCJ9YSGs5LbVcy9JdsuXJ5xeqKgEuH7YdiJKqQO7PYcZ0
         +xlP2iPmFQSH+TzoY5oqXeAqdKWqFbFD8jeTGiXcdlKG8yY3lvfv/sjv4F8qdwwG6lPc
         TioMx5Se00EIhCygCTI2CgEDD4T9yn818hR4hNRnFMlRUSHy3PNA/jhw9WErvr5X8Z79
         qLPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797668429; x=1798273229;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zYNKD0PPd9vD86TSNPUd1gmxHyE0NUk1sieq2ZxNy6s=;
        b=j3Gx6Up63r2tR9K3pYB1hz0rtm/mDUKIEnLLPaCq5iboqdhOm21Zr3N+PXS2+oisLP
         I9L4NjpIWE9BPypeMvjmlNlkDYHFcMNMlNtWqQdrLpaLOYDFE2/GIQFpHqsHIoZf9XMj
         oBpKlrCbFh1ds+BvzuikuamHxsI+3OC2GEvieTLt6KRadDAreh2er7yEWrwZflXRGxOB
         5Kv5purtXH8vaVZZFPNZuj78x66PgWAW5X2fGTUqP3GqpM1dVVQ2cxFpcmhPDpMO1gvX
         Iv0nD1BcwJHU6GpaNc7KAhPe8U3mKb3jTMr/Q/drR8hkLS6Q50L2nFt8brPH8jW94JF5
         mrxA==
X-Gm-Message-State: AB4q+uEGPcisVbHpvWBEwyBfReCNDGOjxtSV/lOO5JeS4PqvWKnWqALF
	q7mrK/GqX5B/SU8iBCyz3rzqGSvN6vNfMLtR348sKKzwT3san/zhwmYfCRuxkAZgZb4=
X-Gm-Gg: AZFdTZdql17xXVBJghXGhOa1fSUVEzMa3HQfL8lioSXiVPUBOtU2SqmwIj1UIn15RNW
	xrUPwTOaG8aY2Z8W5q0Rc/UJCR3ss31mk8CYVDdoiW18HLE/j7at77CaC7wWG4Voo9t6jatTsEA
	2b7sQF70b4atxlR8511h7AWGIS3RNra9VofDMavC3cMXJd0XppadryuGZwjgz/7nWBlAZi8v+6V
	lTa4SSs1TrnxO7UfJBWREN8dkAq51eo9WzDOy3PHOuWxebqVM4Wds4fy3EfuaFNy3byp5HUsY2R
	ILhntvq/Y4hshTsul4Ro9YmvIwTRl0Roacou2mViCgi/cpd5xJeXPjHMjKdPKZFQ+kHrDtINKik
	qQXeZTBMHD+lnWN+05vpNyfhx4mDYNcWQeGE1kLl2oqTdg78b6qB5+5YJdOD7B2ZBcVOs193RZs
	7AhUNXK3QKSjP/le7zzN1PW2aCExfKITCsyANo79MX0OtHtgTQ0fKmKnPS8edpHXJAYmn5tmeIP
	/Jj7z6DGiahVoBH4kHD696/Bfp1+qHkpi5AAxkRGs62GDZlX5eOnbeGYfsSiaVgfi2waYO4Qq9l
	Ee4njLZBgyde+5yQPNXjo2CydXDTphAqHTRAJPR8jgdIMAvpc0PeO5jIjBKoCy/gSFZlnuOWjuK
	xmRrxZVZSNRfCfOYmz7XbNPPZWCj5NMphNKqyuAtTfFJ8yYrGVc42iOZIPmIaIRPYEsBXKITfTL
	tgH8f+mwVZzkljXBk7ngaIoXUtDMZtaIpZ4qRIdLZUlrzz3EeiifHSi82Ljcw3
X-Received: by 2002:a05:7300:6c9f:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-38a9a07c7bbmr2040374eec.4.1797668428526;
        Sat, 19 Dec 2026 00:20:28 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30051csm3842760eec.5.2026.12.19.00.20.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 00:20:27 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	richardcochran@gmail.com,
	rmk+kernel@armlinux.org.uk,
	vadim.fedorenko@linux.dev,
	vladimir.oltean@nxp.com
Subject: [PATCH net v7 RESEND 0/2] ptp: serialize requests and stop active EXTTS
Date: Sat, 19 Dec 2026 00:20:24 -0800
Message-ID: <timecard-ptp-core-v7-resend-0-6bad78c9-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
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

This series is limited to the PTP/PHC core. No driver change is needed
to apply it.

The sysfs enable callbacks take pincfg_mux, as the ioctl callbacks
already do. The core tracks successfully enabled timestamp channels
under that mutex, including requests without a pin assignment. On
unregister, after the user interfaces have been removed, it disables
tracked channels and preserves existing cleanup for assigned pins.
The tracked channel indices go directly to EXTTS requests, without
changing pin assignments. PPS is disabled last, before source release.

Changes since v6:
  - Use the commit establishing the enable callback locking contract
    for the sysfs Fixes tag. Clarify unchanged error handling.
  - Replace the blanket disable loop with tracked channel cleanup.
    Do not call into drivers for idle, unassigned channels.
  - Keep the existing OCP detach and shared-PPS logic untouched.
  - Align the author name and coalesce the commit trailers.

Validation (local fixtures, not included in the patches): strict PTP
object builds on x86_64 and i386, allmodconfig and allyesconfig.
Source-derived tests model teardown, last-subscriber IRQ draining,
idle, failed and already-disabled requests, and unassigned channels.
The host fixture uses stubbed register and interrupt operations.
Nine local KUnit cases pass in QEMU with KASAN, lockdep and
DEBUG_ATOMIC_SLEEP, using real PTP unregister and sysfs callbacks
with a test clock.
No physical card or switch test was performed.

Coding-assistant support was used to review callback and teardown
paths, develop fixes and local test cases, and prepare changelogs.

v6: https://lore.kernel.org/r/20261126-timecard-core-v6-0-ahmadexp@gmail.com/
Review: https://lore.kernel.org/r/5d6416ea-d927-40ac-9424-dade40191373@linux.dev

Ahmad Byagowi (2):
  ptp: serialize sysfs enable requests with ioctl paths
  ptp: shut down enabled unassigned EXTTS channels on unregister
