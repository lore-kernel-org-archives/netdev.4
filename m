Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427400;
	b=nPWgP68s1f41qK4OTlvLWbOwxL/te68tr9wXiAUJLMYBDIUqtPdJ7b2GS7FrryJXftbw
	 KqtoTN+0W36vPwHtNuSMQvdMjidYf8nkK7dofDv/tj2ugWLzjNDGo92rr5JEX3MGKdvFI
	 vgnpZG4v09bE6TPIgk5T6xrIZoGGkzKgqYtvzuS3NJ4M7T3rc2jHrlEg+tgcX7PTVFfeP
	 NxLn/UfW4OtKY85GFo6sTieBSLVZSfigTEFtPoREbdQSdj754AU7eyU1Vz2yNVw2ugZfd
	 eee3oDPkKSqXy/bIEuqWMfKkrPbnnEZ0wuJgpmOqOdI46IwH+TmIaDuzA7kUXGE5c5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427400;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=NEWluViCXHENGjHHQdnMaiHEBOyzAhBmDgEk0p2hKpc=;
	b=elJZ6Hmh4XvuMkyb7RBFS9Cp9yJ+qV/Mzdj01i/3fVYvq+Nn06iRXna5558U/3OUedCE
	 jY431b/BFaAj2H2SHmJJRdb9JSkKh0rl+yd/5GKPnAVGsyrSVpRDd49u/gBnLFdyXxKm0
	 MtwqBD6xnN4ESRkAzSQdzoRKaNpjwXzNZylC05eZuYek57XFnd51zmkABwDYohZNrJkT5
	 FPJi+hHUtR+i2ckGa6ZYtmx8ZkJ7vKYgQHS0pLT19SlN4yw5MWhuKOfmZ+w/A74t3jref
	 wSOX8YWXMOdwRb/4uw2pORSr9yl+vqssavhSwuBKF+yyelM7dXhezJDuYEJbLXuRdwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TFE9looj;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF4A606A680
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 23:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EF4A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TFE9looj
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so709604a91.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 15:36:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427399; x=1797032199;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NEWluViCXHENGjHHQdnMaiHEBOyzAhBmDgEk0p2hKpc=;
        b=GhTS+E7IDNWCIb6YbufAr64yWOdHXKxwyLgh/yVoeN0TKD4BrC/zFFx92ebJFEsPfd
         TAv3vqi9VUc6aauckjJvc5TOb/imnl2xHy3UAdtvffRcx66Z9rsE0+Ztaza53fYzmwVd
         ML4Nta4ccEsxAqXuQfH0azRUBLgQbttazS0TLDteSoDMi8QaA1yaHfuHSxTu4IU/yZOx
         6F52fLlLJxcLV3+PUZ3+aG5t9jEjs/BGmLtsalOvMqtbHVsvkvP/Fxj4VpshGK8WeKab
         dIX8ffRIGtkk3rZn2sg8LKCE0ClC6TosYnr5jVomam7moadjTOLE9PpHHVzvcZv2VGCH
         tzFg==
X-Gm-Message-State: AB4q+uGrPowWb/nkCh3ml+ySgFGzwV4A35p9vMV31/JzKaSGCqFJsGtI
	V2pfCHnR2qdfL4q+KQcdqmpztOi4qlSm/1/SdDif1YuInwD5YBOyoDiVSbv3q8uuaBM9MZFSS1Q
	N1SP78bsrih3QC13Ed3v/pNTRgLFsYgd/9KUBBN82XvaRHz3lnIT6FooedlKHL30UbxN4sQXZvj
	a6V6k9c2eIWmZu8CPhwsfdLVsYzGBNIEvHHRRHPdEQT8w06qcC89M1OMV/pvXh24m2dF01XjjM1
	hbDM2yqE/DAzArL
X-Gm-Gg: AZFdTZeqVfK5X0HtbsMrNMmbdrcDIPazCQH9fvdUEXQi2QD7zzoOdlTCA9TzzsftSYF
	XzxEcG5uo5fJsl4mTx4Tux/G2anrovYgKI9pl1YNTQu+9ymBocPV4PQ/2J6r7Vij2pjMHUV6LIN
	JkBm2f1VDz8quKSS7fDY5XOY6BHMQPm/UyIjhhYaCHny2JAdXPtdhJncAr6bV5PfDwSL2TyfflU
	1DxkCiEq+J1rQXOvStNydCG1e4fKSOCeGKwU8vyh4F32H8UJuaC1o5QTMLVbDScRb0GD9VyL1nJ
	iXz/5NtoOVvsn91xNsXw9nqUCgj/xbIR4w+KezNySQ8RvismkWujEsskFNyeGV4Y6qhft9jELQH
	A0KTa6NjssTxn+6f9rf18qTsBdFXmh7doXgBKvFtJDYL0hZ4IZINC+reDZ0PIpFq1HCpd3qnSlZ
	3Gbq34TfyQ9+eepeningFU8i5bfwYMkKhFTJnClw9Bd8U=
X-Received: by 2002:a17:90b:3c06:b0:3a4:ba6e:65c9 with SMTP id 98e67ed59e1d1-3b5e066b1femr2644506a91.59.1796427399436;
        Fri, 04 Dec 2026 15:36:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b616610855sm215073a91.1.2026.12.04.15.36.38
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 15:36:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92179251e32so28585836d6.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 15:36:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796427398; x=1797032198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NEWluViCXHENGjHHQdnMaiHEBOyzAhBmDgEk0p2hKpc=;
        b=TFE9loojnl8vmPORnSitLMAD413rDRhwiJ3eseWiTFy1WyDbeKxTI+8NgAl+Q3vUMb
         ecHjXQdgqrPjcKMRgiOU+LAmjTT4fZKe3eTbMRpIzg2VJdcqeTKcnx7CXZUPc4Jt4VIn
         xyHO2TXk0IgaAfiXopfUJrSn4hNFAXi5yF2As=
X-Received: by 2002:a05:620a:2906:b0:949:7781:6a31 with SMTP id af79cd13be357-94a82e1b9edmr627040185a.76.1796427397567;
        Fri, 04 Dec 2026 15:36:37 -0800 (PST)
X-Received: by 2002:a05:620a:2906:b0:949:7781:6a31 with SMTP id af79cd13be357-94a82e1b9edmr627036585a.76.1796427397132;
        Fri, 04 Dec 2026 15:36:37 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f04c7sm341803785a.31.2026.12.04.15.36.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:36:36 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v2 0/4] net: phy: Cable tests for BCM54210E
Date: Fri,  4 Dec 2026 15:36:29 -0800
Message-ID: <20261204233633.3790143-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This patch series adds support for Cable tests and wires it up to the
BCM54210E PHY entry which is used on the Raspberry Pi 4 Model B and CM4
boards.

Nicolas helped me with cleaning up the code and as a second person
testing on his own systems.

Changes in v2:

- introduced separate commit changing the failed ECD pairs
- limited the ECD init to the 54210E where this was tested, leaving
  BCM54140 unchanged
- make sure that a failed/aborted cable test is properly restoring all
  of the registers, including those that are not part of .config_init()
  like WoL
- corrected the Signed-off-by/Co-developped-by chain
- clarified in the commit message which platforms this was tested on

Florian Fainelli (2):
  net: phy: broadcom: Implement cable test initialization for BCM54210E
  net: phy: broadcom: Wire-up cable tests for BCM54210E

Nicolai Buchwitz (2):
  net: phy: broadcom: Report failed ECD pairs as unspecified
  net: phy: broadcom: Recover BCM54210E from aborted cable tests

 drivers/net/phy/bcm-phy-lib.c | 202 +++++++++++++++++++++++++++++-----
 drivers/net/phy/broadcom.c    | 117 +++++++++++++++++++-
 include/linux/brcmphy.h       |   1 +
 3 files changed, 292 insertions(+), 28 deletions(-)

-- 
2.56.1

