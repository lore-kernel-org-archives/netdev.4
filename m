Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031098;
	b=fwr/HvQtVMUsSQVn6/6fCZSd3iXhnyBy/x3ukEtXSM/VGbW8nS6qyndTaojEBjYAlbEl
	 3OJoM7AKXNYeBjc4qNIRr2bkmfTMHWDFiddCKXN/UFxBdtwkKZWgzW40v5EbIl5aKuTCr
	 b1CP/rd5/1yIfwVybewlUD+lswu0rrIOvY1/n3HoxPmN1m2P1j6lH4fGeEqITEtmZ5KQh
	 IkkDYLzo6tGXmvMyqOlBXFhEa7AGmQo0HUpoMvmb3TJwzM7KGXfsu+KjAcx+WRd04IpHm
	 /TrVPAGTq0vhKPgIRF0RCbP+nS5bgn3v9SiW3i/VjlZ0VrCoerEH9P0K6xE4ULNrafA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=P5LRWViuPOcZQvSXuBlcXAbxDUQwQo0tZ8TeEXynlbg=;
	b=HwFJQ6wVuWnYV0BHIMXvp1fCokZKTaU5oYCgs1mUr+fUDMG0eN372tjRhGoKyk8DeMDW
	 tgW3LUCNrLunNKqYW6f/8meIXsJC6dtFSulCLrg9lu8mxOmM9QHIAD0Lcja1PJnmES/iB
	 s7JfOUYZA95VeIEKHCQz3wdYdmyHxBpSPiNl5CoIBdDkaApU3jJAS7XEcStg2e1q5m//q
	 DbIh3Fxbmx6Ms0VeBKHhYwiyKYySSS4A67lCNE9Fuoj7oY7cnBwD+uuhfETOlkOOkLHkJ
	 OUjx4R+uyqI+obaX0TlbsNygubn77RISQI5GXbMN9QkkRA/f/rivx8/EmjICPIkbhcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G0oY/DVP";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E389E606A336
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 13:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E389E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0oY/DVP
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso15705675e9.3
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 05:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031096; x=1798635896; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P5LRWViuPOcZQvSXuBlcXAbxDUQwQo0tZ8TeEXynlbg=;
        b=G0oY/DVPbVHRGt/XjmAsi8Jqi/sX1qzSVpkyKeVA+GFaF+E3AjTwa8P/iVE1XNP9dL
         DiyejcEatkE+qrOmW2TaY/XnSu7uJZtW/rlWzOE/8hpyMl2pg3YYxTpwFSKeXJluL/dg
         zMi0z0FVEe316czlb67gdLIfoh3G3/IEez8taD/um7+7ZDpwmC/oY3BQFvF7uOBHDB7T
         9MxXIPTMWrQLMlpdiwHVs/X6hEyCRFXGkec0ArzUa3jKqekyWg4/jLPVEyGIm7VDA/i/
         HSLQV47oX3GzVmx3z/2891GEPH9SfeCbyBTUOv8cT4r8gMlrFyT+PwmjaqID5AGcfShC
         Cxqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031096; x=1798635896;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P5LRWViuPOcZQvSXuBlcXAbxDUQwQo0tZ8TeEXynlbg=;
        b=JPDWX4KW8pteLhoJkwjW7zkucGQGNWgNojHhq83wvROkN6ZFnrSDbQheWTWoDqgOBn
         trhq4LbEF4dw0VX/pinsyVJNyanaQyVJgSXcScvNVCnBGT0YSfsCHZQOXeiGK2s3kF2Z
         2XwHymYy99djDk6L+sc1oAGZX49LQM2wFywUGMnne6qJH6A1jZ6Qds0cdlAAAeTt2Rlx
         BZhCxgCnXpbb9yeLQCGnlqxuXQDBema1z5ddhmqhNUuLoBQp/3CQmUshuno/Ce4Vf8l/
         W+ekVKsd/OA7ITjpLdIOyCBpZlsc4elN4Nj8e8izymtKz6WNcpcrKxoNu/ysgWVW7zkR
         shLA==
X-Gm-Message-State: AB4q+uHwMxXISghmOmV5OvlMLO7iIw9xedMBaE7FtqLVGO9p9dQB+AC6
	3UloTNwmVosVnqyTYV9tmzep7nYn9TAZQUKZjU7UkorFwmbg7fnfKHpl
X-Gm-Gg: AZFdTZflw2NI9H5Tch0wh9FWomHc41YrjahUkikiZ85Da8Em4xBA2IKGs6bRMe95RwH
	iUgFr3Sz3EB1zmAAgsl6ypbtF02dFEUZJN0CB4Hj7LCcOot+tb8iJfH8GDV1s2WyYIce/kIjEe6
	XJQU6Zx3Nh77axwvbfmXEAZjDCnLlq2bPjcsz4SbMB8hhUSLSNT3+8YTd2jwgCNkSVmD+gjr4pu
	RiglyufEDPXVS5+KAzoU0fSoJYvCqK2JL8lBdp/EQbRi2ea9HnAtNv0CRu9wHzMZUcrbZX/68XH
	l1H8uIK2v0ZPhRqvWeyQY1ucVMUsKr+aMepgSvB+WXTHIZUT67BulnsaWx4z4Mjt3lN+FfSr1Lp
	Q7dwV9o0CzBpB1+O6bHT5vlkp94+DnoCZvAr4JRkwAEeGZcSTPMIhqTD2ke5FQ67OOuJ8HT1zn2
	A3jYNFVBpCEnGK5D1dKcF7Gh6s+7JZjz77tiT5UHMFkNEiOKqOThTptBh8QcchYR1lx+JQgdgl5
	qtQ9OlyU7OwFcUWvj9QtHLylTE01ZrUp3DkkUwKrMh5CPCMDZcAu60I9DptEGWsF+oDUHbpW9dP
	2mUohiitNippUbb6iTONeiB2KNWJtPlQqirvEtqQBKPgwR7loC5zcYCPi/UO1kmQ9nG1Un5HJAQ
	gpC1B/QFgPg4=
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bdcf8b07cemr105697955e9.20.1798031096211;
        Wed, 23 Dec 2026 05:04:56 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ef87:d8d0:a09f:89b5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm13885302f8f.48.2026.12.23.05.04.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:04:55 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH v2 0/4] Add Ethernet (GMAC1) support for RZ/T2N
Date: Wed, 23 Dec 2026 13:04:21 +0000
Message-Id: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANXGK2sC/z3M0QrCIBTG8VcZ5zqHurGyq94jRpg75rlIh4oUw
 3fPRsS5+h8+fhskjIQJzt0GEQslCr6FPHRgnPYPZLS0BsnlJCRXDLO7ZenZqI9iWCbezkBbrxE
 tvXbpOrd2lHKI7x0u4vv9GYL/jSIYZ8pahdoOI1eny33tI3pMOvUmPGGutX4APVbIk6MAAAA=
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: netdev@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 Biju Das <biju.das.jz@bp.renesas.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798031095; l=3126;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=6ii5np9wZ/Ko0N3pRYm/iIjMOTxIs9d+ilH8hxEXSCw=;
 b=jUP9EazGBXVkqmaY0LE111uVoWRFBmaDzBErlv4pqijkQZSFBZWk7os54mzQjQbLIU6dzduCz
 oDsc0p1dOSnDrO/nZ41U/aAhijrZvr3GXt5ByUzpAKWeHHv2kl8z1ab
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

Hi All,

This series adds Ethernet support for the Renesas RZ/T2N (R9A07G076) SoC
and enables it on the RZ/T2N EVK.

The RZ/T2N integrates three GMAC instances based on the Synopsys
DesignWare MAC (version 5.20), the same IP as found on the RZ/T2H
(R9A09G077) SoC. Only GMAC1 is added for now, as it is the instance
wired to the PHY on the RZ/T2N EVK. It relies on the MIIC converter
(mode 0x0) and pin control settings configured by the bootloader.

This series is based on the RZ/T2N initial support series (SoC, clock,
serial and EVK DTS patches) [1].

[1] https://lore.kernel.org/all/20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com/

To: Stephen Boyd <sboyd@kernel.org>
To: Brian Masney <bmasney+clk@redhat.com>
To: Jerome Brunet <jbrunet+clk@baylibre.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Geert Uytterhoeven <geert+renesas@glider.be>
To: Magnus Damm <magnus.damm@gmail.com>
Cc: netdev@vger.kernel.org
Cc: linux-clk@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Logs:
root@rzt2n-dev:~# uname -a
Linux rzt2n-dev 7.4.0-next-20261221-gbf474044fe84 #161 SMP PREEMPT_DYNAMIC Wed Dec 23 12:37:46 GMT 2026 aarch64 GNU/Linux
root@rzt2n-dev:~# cat /proc/interrupts
            CPU0       CPU1

11: 37517      41004  GICv3      27 Level     arch_timer
14: 0          0  GICv3     501 Level     80005400.serial:rx err
15: 37          0  GICv3     502 Edge      80005400.serial:rx full
16: 883          0  GICv3     503 Edge      80005400.serial:tx empty
17: 191          0  GICv3     504 Level     80005400.serial:tx end
18: 62654          0  GICv3     419 Level     eth0
19: 0          0  GICv3     421 Level     eth0
IPI0: 2058       3906  Rescheduling interrupts
IPI1: 9788      16604  Function call interrupts
IPI2: 0          0  CPU stop interrupts
IPI3: 0          0  CPU stop NMIs
IPI4: 0          0  Timer broadcast interrupts
IPI5: 998        512  IRQ work interrupts
IPI6: 0          0  CPU backtrace interrupts
IPI7: 0          0  KGDB roundup interrupts
Err: 0
---
Changes in v2:
- Collected tag
- Rebased on RZ/T2N bringup series.
- Link to v1: https://lore.kernel.org/r/20261210-eth_t2n-v1-0-9ff9eaf34098@bp.renesas.com

---
Biju Das (4):
      dt-bindings: clock: renesas,r9a07g076: Add Ethernet clock IDs
      clk: renesas: r9a07g076: Add GMAC1 core and module clocks
      arm64: dts: renesas: r9a07g076: Add GMAC1 node
      arm64: dts: renesas: rzt2n-evk: Enable GMAC1 Ethernet

 arch/arm64/boot/dts/renesas/r9a07g076.dtsi         | 161 +++++++++++++++++++++
 .../boot/dts/renesas/r9a07g076m48-rzt2n-evk.dts    |  14 ++
 drivers/clk/renesas/r9a07g076-cgc-clma.c           |   5 +-
 .../dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h |   5 +
 4 files changed, 184 insertions(+), 1 deletion(-)
---
base-commit: 4469602c322bac8efeaf13c8ddf30fb807121076
change-id: 20261209-eth_t2n-4a713d60606c

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

