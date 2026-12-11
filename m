Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963537;
	b=XeISHjUBooZU1DgFHd4Gt9NxbdQg0e3fGS6xpIpHxxYndhzQT7Jdw2SQqfm+7WjHLxU4
	 Y+6oASoUjKDoYoEylPhB3P1P5EOXpJcBcExs8STEqzpEq7BBJe/m2626O/iqtmqXYg9z9
	 nMiQalXS21NeP+Oep7/VhHl0oG0mPK5H8NTwpqN+HHWASjOVPawxJQjP7Zl5H/4baDMLk
	 lWMvR3DRPFejKK+apT/n0Dafb+LsgFqGzrlu+2a9QjqF3ajjf34KuabQffEZNk4/x+A6F
	 8X4Ba53Wcgk02mQ6vnj73UsIHyxFAAY5Ak/v83+ToTGzOOQYp+AqocV3eqv1E0f4Jyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963537;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=PEHqU4uePKJNAmRwNFwz6f1aa99ZYgyiKpXhd6CjDNA=;
	b=PJMvCAMZGpBSx7jEAFOQVy4/38h9x/PwlCoJUo3hHVoxErSgNDagaOBTzz+qb/23wqnd
	 IW6t/jYTWRqieyY//MAoHnpH/yIAowhlpAjJ/ZYjqGjz030WDTyeqIPpdZi2rnL3nAkob
	 wtLDWrZlXi66JBelaUvADTDzkAoK9UM4B3CuoFKKtfWKUolfH6DUWc2NI0J5uH9+WauCr
	 ahODGOEf5tAICZhCNIFHHnSErFWoNdVeaBcKSpDXUfI/zxCHTBgwzH6XB4a2mOv3UsQ5C
	 ZZwAf5jLaW4CqLSxIBn2TmjcqwiWWKj+FNUs0EhEu7GRMgUskSbwfmkFT77S3r3rblw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=P5kZi50W;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D06606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6D06606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=P5kZi50W
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso256876a91.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:32:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796963536; x=1797568336;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PEHqU4uePKJNAmRwNFwz6f1aa99ZYgyiKpXhd6CjDNA=;
        b=y9uMRNRLvZe45RgEknkaiWNTnCSoKx4ZnC4pOdGPQZoGkqBq3/H70SrmdT9n2aEF81
         7emz6bhU6CdKH9RUdSrTlwtGvmIYJO7xjkQroL4Ybo97s3OOiLrs0PyILYVPFt518cFw
         jiZZo6AsQynHqRlg9YHRRiTc76HSiS9muMm6MzgCGcuee+/LlgV9BaiJ1NYGRC6SrVUC
         wMwt0zpnVQAWSKMWzSi/prOixUc9VeFlZcbWqh0jSG/4NDnZpGZQBiHMnxOYcgtwFsg5
         OSXIxCi9qe7arjZX27NKZtDjHabALa7gFrrf4+E4GrKyLo7x/joqhfNqjbbGtdIe7t/C
         i/qg==
X-Gm-Message-State: AB4q+uE4JyVdjKyF29nZwbCOTkK3SrQWPIbfMWr9pSiNY7UwJa3knKvz
	D01MJRYqi60s0WRNUoDzAAielZAs6iM0IDFv7qXRi7oAB7g36Uw1UZxx6nDb2LMD/1zdQFhNwc2
	6vCiHO3fUGiC7OxV4YbeDJ6dVNr3r6LYl/s6NwAZ5/yEKBYyxIOZAf0frrkR0THWJ35sA61lYTF
	FqLFQck46uMiqP5pLHhUpU0Lqg23KFQnP3tyrKFfx2qJwP7FWmovLi+YwEm4FLz5yzP575lBF7K
	s6ha1/k8VrMZq/JUCdtSg==
X-Gm-Gg: AZFdTZdHfXxWr7cLEM57w1pSOn+LiqhWY99nABAeskP4LXOtzTZqJKr0r1/mp/zu1V0
	fWHjbpN/nLaPAXhOlcyHqaOlvna4MPzJEcY/3VfTqMjfE+vtJUY7yE/zBgKg1urF4tuOOObn6mZ
	OtbToZUz6zl8pUapgc/C1QVDLB5w3FHA3RhsUJ2RQ/Fs/qDShc4MD7zx9JB3zrZZzLCuffJnTtF
	7XVCdBw4mFsr+ZZVGAFXl3s9pTol4vapr7d9NzUWtHc7Uk6eCLOCWwSj0vfdmxEn4v+NaK6dyU5
	xvURK9vsTrAJsKeROHTIBjMd0FIlWTIsUA+9abU2r2Ry+xQdwGhPKPDv+eCSI62d2pWK5hEWWiM
	RYFII9K+tYc/1XSP9F1MUQOVot/3txZG+bRJqGaSDtwS0JmiAIwvhcnPjQ6J+z+KGCkI=
X-Received: by 2002:a17:90b:4a92:b0:3ab:3437:554f with SMTP id 98e67ed59e1d1-3b8ba8383a2mr1102074a91.29.1796963536000;
        Thu, 10 Dec 2026 20:32:16 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bf08d760sm467475a91.7.2026.12.10.20.32.15
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 20:32:15 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so1239203eec.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796963534; x=1797568334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PEHqU4uePKJNAmRwNFwz6f1aa99ZYgyiKpXhd6CjDNA=;
        b=P5kZi50Ww2P68Fw5kZ6Fnbuyu4q5i1JcVE5Ws0JBnp6LnHmYI0cPFSL4UW9hu2+Rq0
         0/kkapl24gGFH2nNYFz2NAhZeVm4hzoQTtn+kNdYcCmkFmABTL1q1uJMgl6+PPjvhska
         EWT7yZ/BEQBt0L4OTLdThxNTnzTbq4HyPv2fE=
X-Received: by 2002:a05:7300:72d1:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-389e344f4d2mr1427095eec.3.1796963534087;
        Thu, 10 Dec 2026 20:32:14 -0800 (PST)
X-Received: by 2002:a05:7300:72d1:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-389e344f4d2mr1427076eec.3.1796963533448;
        Thu, 10 Dec 2026 20:32:13 -0800 (PST)
Received: from H10-S2 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7767b2esm1549941eec.11.2026.12.10.20.32.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:32:12 -0800 (PST)
From: Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vsrama-krishna.nemani@broadcom.com,
	vikas.gupta@broadcom.com,
	bhargava.marreddy@broadcom.com,
	ajit.khaparde@broadcom.com,
	mkubecek@suse.cz,
	Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>
Subject: [PATCH net-next v2 0/3] bnge: Add ethtool register dump support
Date: Thu, 10 Dec 2026 22:31:58 -0600
Message-ID: <20261211043201.170957-1-ramakrishna.koduri@broadcom.com>
X-Mailer: git-send-email 2.52.0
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

Hi,

This patch series adds ethtool register dump support (`ethtool -d`) for
the Broadcom BNGE Ethernet driver by implementing the `.get_regs` and
`.get_regs_len` ethtool callbacks.

Patch 1 adds the HSI definitions. Patch 2 dumps the PXP registers and
the extended PCIe statistics. Patch 3 adds the adaptive QoS RX/TX MBUF
counters.

The dump buffer is laid out as follows:

  Dump offset         Size   Content
  0x0000 - 0x310f   0x3110   PXP registers
  0x3110 - 0x3347    0x238   PCIe statistics
  0x3800 - 0x3877     0x78   Adaptive QoS RX MBUF info
  0x3878 - 0x38db     0x64   reserved, not written
  0x38dc - 0x392b     0x50   Adaptive QoS TX MBUF info

ethtool_regs.version tells userspace which data is present, and each
version includes the data of the previous one: 0 is PXP registers only,
1 to 3 add the PCIe statistics (96 bytes, up to 567 bytes, and the full
568 bytes), and 4 adds the MBUF blocks.

A decoder for the bnge driver is being added to ethtool community separately.

v2:
   Addressed comments from Sashiko
   https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261124100751.179270-1-ramakrishna.koduri%40broadcom.com
   - Split the register dump patches into three: HSI definitions,
     PXP and PCIe statistics, and the MBUF counters.
   - Report version 4 only when the complete PCIe statistics (version 3)
     were collected, so a version 4 dump always carries valid PCIe data.
   - Copy the PCIe equalization time as one 64-bit little endian value,
     as it is defined in the firmware interface.
   - Describe the dump layout, the version rules and the reserved gap in
     the commit messages.

v1: 
   https://lore.kernel.org/netdev/20261124100751.179270-1-ramakrishna.koduri@broadcom.com/

Ramakrishna Koduri (3):
  bnge: Add HSI definitions for register dump
  bnge: Register dump support for extended PCIe statistics
  bnge: Register dump support for adaptive QoS TX/RX MBUF counters

 drivers/net/ethernet/broadcom/bnge/bnge.h     |   9 +
 .../net/ethernet/broadcom/bnge/bnge_core.c    |   4 +
 .../net/ethernet/broadcom/bnge/bnge_ethtool.c | 180 ++++++++++++++++++
 .../net/ethernet/broadcom/bnge/bnge_ethtool.h |  22 +++
 .../ethernet/broadcom/bnge/bnge_hwrm_lib.c    | 177 ++++++++++++++++-
 .../ethernet/broadcom/bnge/bnge_hwrm_lib.h    |   5 +
 include/linux/bnge/hsi.h                      | 149 +++++++++++++++
 7 files changed, 545 insertions(+), 1 deletion(-)

-- 
2.52.0

