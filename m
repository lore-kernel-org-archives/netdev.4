Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906073;
	b=YmmmlwxUv8r+YE3aq0zCef3ElFoXShgrWRnnIYBrVcVeVgTlNcyN+hqpS47EpmQVr9+c
	 xeyWwF3jwbY8CD+Mi4u5g8kRTCcFxbbTQQhh4Z2WoBUISTtcFluJqLT6ozFw5pIabaQuy
	 1bZLw596RjPorZT3zX5yrrm63agUx9qRf3M/g2jLZatg2oEWPEkLl9Xs77zhYvsHvASok
	 D6cmAiXViiLQTJiRwDRMHaS0hFBtZ4OnLcd6ag9lBLitZnc/kA7Jp6E3A/P+iOnfD/klS
	 JSPYx92sByzpTKwiD/rIZGe2y/L4PWFyjKv1MhIYr9J91itkXkCdqCu6its91yEDn7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SCruSbSLOeDqwpnxGnWFb+L7E/+hfqa7H7BwwLD1vEY=;
	b=tMcAACNilGX/5C8E93BJ+4Vhvfu63TemKRJ+zCAh0SjhpdULZop5P+zDcJv+ClIUuZDk
	 ESHELXepuaHFcA00Kq5sX8Y4XIu/p/vU6rSX2GuPxohoeBBuGfQbiRq8eaMgCfAjewDHI
	 3LNTsxQzRA4RZ8LjFhtVo2Ttk3dg/wfmJYA8Iek46hM1uP8fCaY0hPhDaIs4Ej4Q2G5rN
	 Vnkv/kQYkxk1j9I5PdS/j32uQkCFRRIRi5rZatC1qc6hzLbMgddOFc0qgUAUzljHrwhMF
	 Ih5wibgvYdxBAWm/3ay39T92fg9GNg0OVsbzhzHTbeDYP23spA4bqqMA6KrAsfeNxWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PzC8r9zw;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C69BE606A32D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C69BE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PzC8r9zw
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f3f8e00920so5322525ad.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 04:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906072; x=1797510872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCruSbSLOeDqwpnxGnWFb+L7E/+hfqa7H7BwwLD1vEY=;
        b=PzC8r9zwZOnELl6gWhjqZ5HEds1qzlMVwbkYvbcn92dd+f2IXM0meqCJCTz4a/ZwHv
         z20bycEmipAFfGDKBek/C3r1TxFNXUZ9cwA4FuNtCweeufbELZizV5JUl42/891r6+aj
         pmoJkO/m78LO6FhoCcbeWMf+wwScTYpgW65Jh3eetgoB0+qoT5JQxYFGemrixAx5DL2I
         t5tC0b/Z105VUwylouOsJNuNOhqSeAB8SYvx4TARi8I93d/J9BAQsn0xwbaGNWes1Gaf
         2Ry0pErL4q4wtUHDIX/VXabDFjbEwjt6uuaLBEzKE/13Orjia8RFO3M7U/Pfyz/VhjxR
         E3Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906072; x=1797510872;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCruSbSLOeDqwpnxGnWFb+L7E/+hfqa7H7BwwLD1vEY=;
        b=PalUF5GGaygUnQPVTB+Mcusv1tHu9AexNdnci10snyhEvLIMZ3oHLLhfvIP8QzE9ps
         Xn5m8j3iJ/Qrt2pkbivSsL8andJqiYENRlHvSV4vz6ZOkYay5++QRmLInBvHrbITU522
         npEfo3iYjE6rsqVIlEGBSVkOiOMuV0LmZZfVjHppqIzFBcMxp5C2FuJhtCeuGUUYidKS
         sC4+HHUZcuPKSxCs0Uu23hfRFOVD7ZuVsXTFM+4CX1Ep+PeSS9eQiY6fpwFkFXUxDgcK
         1/UGtnWeOlCoH8QmJ+8RQTQkcJlbWPmW0vTWtAc3vRp1rlFAiXATXWmX4IQFbjdjdhhH
         aG/A==
X-Gm-Message-State: AB4q+uHJlxgYOysAbd88sFks6PO3Z38bIsUl/+JmGbfeYkh2IQXd22MS
	zjqjivEsFDgnyc4cJu0annFOX/oAfiXs5/0XOGFo66FibZINDqgmhisQ
X-Gm-Gg: AZFdTZd5YRk9cxXH1N7iD8v+OZXio+lCrUCbdAFEYwgBOU3hLhaXVrCVlR1LYbiY73n
	gZBFEeftEbWSX7AXvvhPiSdQxw505HoHfxofGvCMz2RlIyByLiXxUMSBa7KfuwJqvzXMUULgZVL
	SH9JFvtoN1p05D3hXSaYh8yDu7PvVuGsuRGwF81YPQ8RXvezXJTgWoPqcXkSkuvDcuVrABKmb6p
	jKSyxR3WOF0XODW2VP+AJ47YcQZTgefjGsYJcoiEzlntm2zjfAhJJI5H1Eo0KAYWWfZ67Vx+1hN
	I3d4H5z1v7hkwpYSH2OtxIPXeFPOfIzvcew2H+cv0E9pYr+/P1amw+tGaKKMk1QNT8vi6owwq2v
	70a5XC23a1wwnX72wIJdj2ymDR5sggIzwG4mjAW5ng0qIwEyrZNtx73CHgHVH1urrEyPMbJ6ySi
	eLkXsMOPusNxkjTwUvQQ8fn7YZTb3ZOnnco8KC+k/PcdXCZJ89FiTkX24njAU1nWuDASI/OFbrG
	a6zZ29LDnYv9dX3w+Qq6miIHsw4MacUfA+MCFFtpZuW9uod5GghnS+aCRHDerLhWTbI/35EEUgq
	OaqzlNs0MLAxpPXz/sfRofuEIsDEMI29tgbxEzoC1tB5hznyKg==
X-Received: by 2002:a17:902:d984:b0:2f3:fcc0:24e2 with SMTP id d9443c01a7336-2f45738fd7fmr20254735ad.9.1796906071135;
        Thu, 10 Dec 2026 04:34:31 -0800 (PST)
Received: from server227.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b585bsm39257835ad.22.2026.12.10.04.34.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:34:30 -0800 (PST)
From: Zxyan Zhu <zxyan0222@gmail.com>
To: Richard Cochran <richardcochran@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>,
	John Stultz <jstultz@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Russell King <rmk+kernel@armlinux.org.uk>,
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	Zxyan Zhu <zxyan0222@gmail.com>
Subject: [RFC net-next 0/3] ptp: zero-syscall PHC time read via shared-memory mmap
Date: Thu, 10 Dec 2026 20:34:18 +0800
Message-Id: <20261210123421.2340826-1-zxyan0222@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Reading a physical PTP hardware clock (PHC) today needs a system call:
the PTP_SYS_OFFSET_PRECISE ioctl.  For code that timestamps every
packet, that syscall dominates the cost; on an arm64 board we measure
~576 ns per read, ~1.68M reads/s.

This series adds a generic PTP-core facility that publishes the PHC
time on a read-only shared page.  A process maps /dev/ptp_mmapN once
and reads the time with no system call, interpolating the last
kernel-refreshed counter/time pair via the system counter (cntvct_el0
on arm64, TSC on x86) under the same seqlock scheme the in-kernel
vmclock device already uses for virtual clocks.  Measured ~21 ns per
read, ~47.5M reads/s, i.e. ~27x lower latency.

The kernel keeps the page fresh with an hrtimer (default 10 ms,
tunable via the ptp_mmap_period_ms module parameter).  The trade-off is
a small interpolation error bounded by the refresh period and the drift
between the CPU counter and the PHC.  A driver opts in by setting
ptp_clock_info.has_mmap and providing a cross-timestamp callback
(getcrosststamp); the PTP core only exposes the page when the system
counter can back it.

Layout:

 1. PTP core facility: a new UAPI struct phc_mmap_abi, a per-PHC
    miscdevice and the refresh timer in drivers/ptp/ptp_mmap.c.  It
    needs the cycle-to-ns factors of the monotonic clocksource, so this
    patch also adds mult/shift to struct system_time_snapshot (a core
    timekeeping change, Cc tglx/jstultz).

 2. A generic cross-timestamp fallback for stmmac, so a PHC can drive
    the shared page on any architecture (stmmac currently only has an
    x86 ART cross-timestamp).

 3. Documentation and a kselftest.

Measurements (arm64, dwxgmac2):

  method                latency     throughput
  ioctl syscall          576 ns      1.68M reads/s
  shared page (this)      21 ns     47.5M reads/s

The 10 ms hrtimer refresh costs ~960 ns/tick, ~0.01% of one core.
Break-even: beyond ~173 reads/s the saved syscall time already exceeds
the timer's CPU share.

Open questions:

- Should the page be a separate /dev/ptp_mmapN, or an mmap() on the
  existing /dev/ptpN?
- Is a new phc_mmap_abi acceptable, or should we reuse vmclock_abi?
- Is the fixed 10 ms default refresh period sensible, or should it be
  derived from the PHC/counter drift?
- Is adding mult/shift to struct system_time_snapshot the right way to
  expose the counter frequency, or is there an existing helper?

This series was drafted with the assistance of Claude Code. I reviewed
all generated code and performed the hardware measurements.

Zxyan Zhu (3):
  ptp: add shared-memory mmap for physical PHC
  net: stmmac: add a generic cross-timestamp fallback for PHC mmap
  ptp: document PHC mmap and add a selftest

 Documentation/driver-api/ptp.rst              |  21 ++
 .../net/ethernet/stmicro/stmmac/stmmac_ptp.c  |  74 +++-
 drivers/ptp/Makefile                          |   2 +-
 drivers/ptp/ptp_clock.c                       |   9 +
 drivers/ptp/ptp_mmap.c                        | 317 ++++++++++++++++++
 drivers/ptp/ptp_mmap.h                        |  18 +
 drivers/ptp/ptp_private.h                     |   3 +
 include/linux/ptp_clock_kernel.h              |   5 +
 include/linux/stmmac.h                        |   1 +
 include/linux/timekeeping.h                   |  17 +
 include/uapi/linux/phc_mmap.h                 |  32 ++
 kernel/time/timekeeping.c                     |   2 +
 tools/testing/selftests/ptp/Makefile          |   2 +-
 tools/testing/selftests/ptp/phc_mmap_test.c   | 148 ++++++++
 14 files changed, 646 insertions(+), 5 deletions(-)
 create mode 100644 drivers/ptp/ptp_mmap.c
 create mode 100644 drivers/ptp/ptp_mmap.h
 create mode 100644 include/uapi/linux/phc_mmap.h
 create mode 100644 tools/testing/selftests/ptp/phc_mmap_test.c

-- 
2.34.1

