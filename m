Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795942590;
	b=MXkfeN2txPsTYAwB6vl2QLkoKj3y1ocTTvOXsWgmq7RGAlYSPP+oW3H5n6B+2Qs41rbE
	 OFp3fQRFEq/QeGFdpPLNNfUWuohCAyfdg1b2MM2tZz8v4BxFjWjrodY2vYJ255tg5k+aA
	 Zb0+s6RV6cpWASRVpBhTZzjo4K0ZuccY6BX8q1fP+NNO++ITOsHXw/q40nHINwWhaeU6A
	 jg+Ja0TK1GZpvJT1rAPpcjDiqXmfmWhIBsiVm+UFzsYVYMcd2AF0yiLBE9VnXnOLmLfWj
	 U4rstyzBMlulFUnjq7ilxBSdLYwNrHn4pFj4h0WQpMlyBBjQrVfzZAEZGRPYZJeihCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nQOUOJrHqF0g/nQBtE9Zszixd53GFW85GTOtEczYuco=;
	b=gBG1foLWgUk3jP80dksedKPn5vuJqo/VDU8E2OJU7zX5n6JeZaNfmPlgpeZ4rQF1sxtt
	 T5zt0TuNe8BlE5NUpeAeNFiJbk5JRpMePJJw3WC9Vvpr5kkdAeARyZZ0kOkam10e19bhV
	 aETVqgA9xmWvPxnpYBuTFKYDD3qsDdhzPuiPTqsIHoo+XI5JKNFoELTXczyDeZ4U/KK6y
	 5VNYjaw+QqIr86KSKY/nR65E5RBBE1GGRi1lvtZg9Hn7JXFWHEWlH3GOvnvqInc0tUiAV
	 8K+BpZEckOLmq/fwj3X/s2aeBZseGdc7tvGt/QfKfHGK1W30vuVP3Pxblo7EEWUHWOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JLPN/nWP";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B92606A325
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 08:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B92606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLPN/nWP
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f037bc348dso74439805ad.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 00:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795942589; x=1796547389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nQOUOJrHqF0g/nQBtE9Zszixd53GFW85GTOtEczYuco=;
        b=JLPN/nWPXdWDWsPWKzjyrue9UzLSwl27HltDSu7lqSS0sgLpg56VT7oXEuW2vjrR+C
         r+iwwSNJM9LHJLHlaNH5bqnBECPexzvJBxnDoHyqblFIuWggPgx4FrnanLjsM7lcvnFG
         6aDEG9YzGCSC3UfJtIznfeBbi4sC3rcD1OfLnuKC4vhMngaK8T3D+KFiY+LUpsKYi3CW
         K3MxAZVkRJTC+lt5yAVHWNNhjYfAb4sO9mrsZ75vCDmhRcnP5Lse2jVPHX2BE8nXQ2i3
         F7n97WRHqLh5Zl/Ba2Jto4Lu3hANsf1Rde0PujxZxk/PBV+RIpG5s9+Z/7L6iWXVNIuh
         +YYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942589; x=1796547389;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nQOUOJrHqF0g/nQBtE9Zszixd53GFW85GTOtEczYuco=;
        b=iLPnrpPe2gj7Viwgh0NoN/8Uj9zE2ukR55bshX3nUdmukoMCrpBqm+f+M8l0ptWoHU
         C2lT0QMTjQQvZSZGxqVELte18KNDFuZCXOTV9tUALICsk4t7Uzc0mUs63d4sB3ePpM0B
         J17/BOu2tHnurQyDibuKUmmDCAA8cmIsYtvxehAzdmtOObnWtuo1AoS1evA1KNY6tZde
         YI5nsPbZZ+oic+W7fwqXENkIEv2jeJpAcdeDGOVsz2ll+y4ddNjRZFnhHa8dWBK7Y5aS
         yy94QGkFaz404BHyO6iVliOgviFY10Km8al1GcXPRuCejTiezQy7SE389B+4xW8ZuIUZ
         aWaA==
X-Forwarded-Encrypted: i=1; AL+hErHNt2sFavCDkdHP425G7cWA3+DSRytNztmiqRqDW39IQow7xL3+7qjWf9H2ah5tW/v1S3uFTUs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zUbR8n8NLDmv0iHw9q3+/Z1E21/UkdsEwfmTKpDU/6OJJpuS9
	v9gDvnJS2CLhtoL59btE+5Ss5FCSgsQKzeO4bG4XDQi54cz5mLwdb5mzxilcgkEW1iY=
X-Gm-Gg: AZFdTZf7ggeIQBdtWKA96sgfZNx54ieHnLuQuMsa8XqGm8ehWNDsmxFjyRC1t8hQ/4h
	Itn4QUHzBIEIWVISwCBrrJAFLexo0qdlrPWG/QkgvDHxyBvgTipSxJ3KHVSN3igDp/qEqz9UJXL
	R38QX1FxPdkXBalguPYDjI1TDlNHUns2ahGq5b1gF1REwgUKl/fBknBSCg5o03FhcRj5szQUbSe
	trFC2We5Nblct4G9gNH1B/ZBHl1HYZSWU9e9db8212jJW9s3TYLiip1XEMX/63rAvkAhjqkXhxV
	atq8Gi8mnbykpKDJ7j0SZ+3WzasGMWlvu+tRuaYZIIKzzYBfWJLEaqyA2uaP5kodkn2rOeTG9D5
	Vjn3cPRCmiRl2wygc4j3pDADrCHH4Dpoe3ekc4zkhpHGIsHFZvxbOzXIU7nZQiQaKLQ1Asb0vFz
	Gu4n2PSw12QJNWkEV426mTyVRWcBGnz8TreE193TJiQZSjltjJICElM53I04FOCpnSnbVUb3gYx
	0uiHeoCSkL4wBoKUIrJ3nfcnUqnDMpasZEzE//DCTTl7o73U4JyTR53Mi4EFSKIMpcEQyZSykFu
	zz7JPV7kRrNTGzCJxORpHlLMKuAGUMTx4qCAK7FMvXQZJUPpA7XBHPjmjrJkjHD2/aHYK0D6Pu1
	OIYEfh4ivaNo8nPERZ3CpJwgwQh03hbsG/yOXcmycTUAXhgqHMXAViX5mFMPU+zvPFJybWZqp+D
	Su+0UL
X-Received: by 2002:a17:902:e88e:b0:2f0:4f8d:377a with SMTP id d9443c01a7336-2f04f8d38d3mr290354535ad.34.1795942588601;
        Sun, 29 Nov 2026 00:56:28 -0800 (PST)
Received: from localhost.localdomain ([2601:1c2:4100:453:29cf:2f71:51d4:4a57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c2091sm144767735ad.20.2026.11.29.00.56.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 00:56:27 -0800 (PST)
From: Jack Wallner <jackwallner@gmail.com>
To: Kees Cook <kees@kernel.org>
Cc: linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	Srujana Challa <schalla@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Kishon Vijay Abraham I <kishon@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-pci@vger.kernel.org,
	Ajit Khaparde <ajit.khaparde@broadcom.com>,
	Sriharsha Basavapatna <sriharsha.basavapatna@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Sunil Goutham <sgoutham@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Ratheesh Kannoth <rkannoth@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>,
	Ketan Mukadam <ketan.mukadam@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	Andy Lutomirski <luto@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>
Subject: [PATCH 0/8] Preserve object size through PTR_ALIGN()
Date: Sun, 29 Nov 2026 00:56:02 -0800
Message-ID: <20261129085612.22266-1-jackwallner@gmail.com>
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

PTR_ALIGN() rounds a pointer up by casting it to unsigned long and back,
which makes the compiler lose track of the object the pointer belongs
to. __builtin_object_size() and __builtin_dynamic_object_size() then
return "unknown" for the result and FORTIFY_SOURCE cannot bound accesses
made through it. This is KSPP issue 191:

  https://github.com/KSPP/linux/issues/191

Patch 7 changes PTR_ALIGN() to add the padding to the original pointer
instead, which is the approach the October triage note on that issue
suggests. Patch 8 adds a KUnit test. Patches 1 to 6 prepare callers.

Patch 1 changes two crypto templates that compute an address starting
one past the end of a struct member. That only escaped a FORTIFY warning
because of the integer cast in PTR_ALIGN().

Patches 2 to 6 convert the ten callers that pass a dma_addr_t to
PTR_ALIGN() over to ALIGN(), one patch per subsystem. Patches 3, 4 and 6
are needed before patch 7: without them it adds cast warnings on 32-bit
kernels with a 64-bit dma_addr_t. Patches 2 and 5 are
for drivers that depend on 64BIT, where nothing would warn, and are only
there so that no caller passes an integer to a macro meant for pointers.

PTR_ALIGN_DOWN() is not changed. Its result is often meant to point
before the object its argument points into (the start of a page or of a
block of page table entries), so it needs its own look at the 25 users.
Patch 7 has the details.

I do not know which tree this should go through. The driver patches are
independent of each other and can be picked up by their maintainers. If
it is easier, the whole series could go through the hardening tree with
acks.

Testing, on mainline at 946d9ed1aa02 (v7.4-rc4 plus a few merges), all
with the full series applied unless noted:

- lib/tests/fortify_kunit and the crypto self-tests
  (CRYPTO_SELFTESTS_FULL) under QEMU on x86-64, built with GCC 13.3 and
  with Clang 18, with and without KASAN: 26 of 26 fortify cases pass and
  there is no FORTIFY or KASAN report. With the old macro the new test
  case fails on both compilers and the other 25 pass. Without patch 1
  the GCC boot prints the warning quoted in patch 1.
- The same boot with Clang 18, UBSAN_BOUNDS and UBSAN_TRAP, which turns
  on -fsanitize=local-bounds, with and without the series: no trap.
- allmodconfig builds with W=1 of the C files that use PTR_ALIGN(),
  before and after: x86-64 and i386 with GCC, and x86-64, arm64, arm,
  riscv and powerpc with Clang. No new diagnostics in any file that
  builds. arch/x86/kernel/unwind_frame.c is not part of that
  configuration and fails to compile with and without the series. 125
  of the 136 files build in at least one of these. Six more build with
  the series applied on s390, loongarch and mips with Clang, without a
  diagnostic from the macro. The other five did not build in any
  configuration I tried.
- sparse (built from git) on the callers that align __user and __iomem
  pointers on x86-64: no new warnings, also with -Wcast-to-as.
- The compile-time scan described in patch 7, which is how I looked for
  callers that would get a new FORTIFY report.

Not tested: any of the drivers on real hardware, GCC other than 13.3,
Clang other than 18, LTO builds, and sparse on the arm64 __user caller.
linux-next has four new PTR_ALIGN() users in lib/crypto/tests/ that the
scan did not cover. They align pointers into buffers allocated with
room for the padding.

Use of AI tools, as Documentation/process/generated-content.rst asks:
the code, the test and the changelogs in this series were written by an
AI coding assistant (Anthropic's Claude, run in Claude Code). I asked it
to pick one open KSPP issue and produce a fix that could be merged, and
then had separate Claude sessions review the result with the instruction
to find reasons to reject it. Those reviews are where the caller changes
in patches 1 to 6, the compile-time scan and the UBSAN boot came from.
The assistant also ran every build, boot and scan listed above, on my
machines. I have read the series and the test results, and I am
responsible for it.

Jack Wallner (8):
  crypto: gcm, ccm - Derive the rfc4106/rfc4309 IV from the request
    context
  crypto: nitrox, octeontx, octeontx2 - Use ALIGN() on DMA addresses
  misc: pci_endpoint_test: Use ALIGN() on DMA addresses
  be2net: Use ALIGN() on a DMA address
  octeontx2-pf: Use ALIGN() on a DMA address
  scsi: be2iscsi: Use ALIGN() on a DMA address
  vdso/align: Preserve object size through PTR_ALIGN()
  kunit/fortify: Add PTR_ALIGN() object size test

 crypto/ccm.c                                  |  2 +-
 crypto/gcm.c                                  |  2 +-
 drivers/crypto/cavium/nitrox/nitrox_lib.c     |  2 +-
 .../crypto/marvell/octeontx/otx_cptpf_ucode.c |  2 +-
 drivers/crypto/marvell/octeontx2/otx2_cptlf.h |  3 +-
 drivers/misc/pci_endpoint_test.c              |  8 +--
 drivers/net/ethernet/emulex/benet/be_main.c   |  2 +-
 .../marvell/octeontx2/nic/cn10k_ipsec.c       |  2 +-
 drivers/scsi/be2iscsi/be_main.c               |  2 +-
 include/vdso/align.h                          | 23 ++++++-
 lib/tests/fortify_kunit.c                     | 63 +++++++++++++++++++
 11 files changed, 97 insertions(+), 14 deletions(-)


base-commit: 946d9ed1aa021d572467a1cdcdc2991f89b788a1
-- 
2.43.0

