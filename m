Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798077510;
	b=o9im4RaLZtMoKTx8Ixa4jGUYrwitFuocT9KbeSs1BcyP5ubdafcifOi1WoWXcORDT3/r
	 kfr+PXBzEiboMcC/RKFOGrBLh2q7LKZloFMhMrH/cjldPRRAwtD9d4xyJ+YagvdGvylmH
	 9EGXcIDtWr7Z7EG1ANOcfigSeOJhz+SUBRMqp5lnKTIF/e+SCvOS1HSy5OvfvYJacvXr1
	 iHYMqJdrJmG8iy1psOJwlUyFR6A1FJlNX5zLVLyte0MP2c0+o0W8ItJUbbXPOtDYGFrp3
	 KcvcYd8ZjBdlWtlxO61X5IRFOMe34RyWo++JIg0QoVuUXK3h3aNNi6704LCjidePlZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077510;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=VLyMP0f2mBben0OcY2y9FT1I5p6VFgsCDo1Dt8RlmAQ=;
	b=y//Gw5sArvO9uMmMaskN8DwC90ekyayrAKz9mIp8agSQg+49Pm23L3T2ZKrnJRhsN2W/
	 XxrdyYEghJkRb9XWtpJhDbuqLO9KeGpMacCXaCYw3H7JdLe2oKW8nJwWUjiDQoqQM8QLi
	 EoiLI9U/5zSwJofCYq61ewgw0qXnfClQL9VY3mGHBUILNF/IMPg+NwyxsFE0wuLwRkH47
	 H6qMgwcb9p3ud5EMXPT0VVYQ2BZkXUUB4ypHsGzUWQUHFmNZtm7ItJPhblcmEX2DA4Sj5
	 Ji/tRQZWpyOP7wieycgCzwSPAW4PngwRhPZIgkFYmb08sZShYvGBC70MiCkT/Jk0CbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjGzpS85;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07D3606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 01:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjGzpS85
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798077510;
	b=2PCJiPHUzwSkHiBQcFUNTGmiJwNJTyiQq68VVaH2HP5NiyVQYXrEg3mnvQSlO+X0Iuh0
	 VNPynJNUKq5/Pm29XJ7L+uOgpvaPfE2NwtOiRb+uUd6I1Zw0zbcP2/4AfKyYC3p69xlPk
	 MxHPfg106pVIyNw8gEeTPWg839fHZ8i5nkWKXT/i4gTpUJpM4hspxUvLBS28A+iTXXdbA
	 Vu176eubW8W88z8nPhEIM5oKaHVoc/mMvc6JagkHGV5iMZ02OPXdilwPDb6+cZYxXSXPC
	 wy4Nr7VNvw8PnOUHVdh3ue/xjwzmIPs3D2vfvDUr/YQUdufSGS9635Kfs1/hjk1acpA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798077510;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=VLyMP0f2mBben0OcY2y9FT1I5p6VFgsCDo1Dt8RlmAQ=;
	b=p2u8otwVldg3CQ03dwcZbhPqcV62bzO23UGzrUxSPt/9YgZxt9u0eEpqza/mZ5C5qqky
	 uawxIIq0tXC34vl7wmLT0f+IE23iu9CzwGZ25y9u69Jy9esVhFVMvC9S1IO9d/3XkcjQ/
	 Ay3MNdn3MHoznDfmXASTxz4Tl70MYalILUO5ecPXd/iOnDpEsLM9ml4dMnEs2YaWv8riC
	 S5Yvo6KWHGJ7UL84aXNiTaaPAp9hM9Mu3F813IGw9RVXhjcqMoU7Y1Zbk3eh11PPT2xnT
	 85OWDEjVSnFejHlKkjVqMT7mcbLIyhI0imtINvNtveL9BdTKTdPj6AjbvmNT9/+ATbA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 979541F000D9;
	Thu, 24 Dec 2026 01:58:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798077510;
	bh=VLyMP0f2mBben0OcY2y9FT1I5p6VFgsCDo1Dt8RlmAQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=JjGzpS85Qi9EgRhulaHjgHCJck5TtK2JrFrfxaeRH0N4bTgE+q/kstOtdLCCJejes
	 /4NUbgJf9ErEWxYo5zOl+azGVXwySxgK7wwgBuaU9wbtK9qQeArjj4HZkDgkPYwMf7
	 efkEARtQ8dvtINBa2kJkXm1Nbxz5Ns12fsqwjkHFhYgEJHxAUyM85+WhvCRjzZ8Cte
	 KkyQlnS2cUBddvZfr+aZzZDGV5cykuvEqpbj5QEqmLm2VqcBqF6Z/tJbt7WtXVYzlh
	 lWRgU3Wfp5vF9bRADwUjvSAWVkB8dk1E2g2bzxp7ztQrm85PVy6aK0MyF16SD8XqxH
	 gF0TTGmXhB1/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E3023572A0;
	Thu, 24 Dec 2026 01:58:28 +0000 (UTC)
From: Dawid Czaja via B4 Relay <devnull+czaja52.gmail.com@kernel.org>
Subject: [PATCH net v3 0/2] net: phy: air_en8811h: fix CKO gating
Date: Thu, 24 Dec 2026 02:58:16 +0100
Message-Id: <20261224-en8811h-cko-v3-0-59f82241dd1b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/22NSw6CMBRFt0I6tqY/oThyH8YB/UFVWtNioyHs3
 VInmJg3ujf3nDeDqIPVERyrGQSdbLTe5UB3FZBD53oNrcoZEERqTFANteMc4wHKm4dSNuZAFBa
 GUpCJR9DGvortDJyewOVbxqe4ajmtnnU22Dj58C4/Ey7jv/qEYT5BZaM4k6gVp37s7H0v/VjMi
 WxY3P6yJLPIMKrahimm+JZdluUDbPx92vkAAAA=
X-Change-ID: 20261206-en8811h-cko-cc7f52d1bf33
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Lucien Jheng <lucienzx159@gmail.com>, 
 =?utf-8?q?Bj=C3=B8rn_Mork?= <bjorn@mork.no>, 
 Lucien Jheng <lucienx123@gmail.com>, Dawid Czaja <czaja52@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798077508; l=2572;
 i=czaja52@gmail.com; s=20261206; h=from:subject:message-id;
 bh=RIjtXKt/2jpq8OQYVGW6DNem46n02XXHVjdQraaidwo=;
 b=+rVLKf1qmWoKwNnJkbVpFfVa9bm3AHS0mkKDTBrgi2+WO9F/j9sw7xsobP8NLh0a3jKSCaOh5
 V88Nrib2MXfCE5YRBwzfneYdoB9FiDSNRPb/DYjBPTa/dF6MeOfm2SE
X-Developer-Key: i=czaja52@gmail.com; a=ed25519;
 pk=qSPf+kCeNzGA4u2826SQnm52MisXwixIIYOVeW2J54w=
X-Endpoint-Received: by B4 Relay for czaja52@gmail.com/20261206 with
 auth_id=1763
X-Original-From: Dawid Czaja <czaja52@gmail.com>
Reply-To: czaja52@gmail.com

The CKO clock provider of the EN8811H and the AN8811HB has two
problems. Its gate ops reach the MDIO bus mutex but are called with
enable_lock held, and the clk_save_context()/clk_restore_context()
calls in the PHY resume and suspend paths gate CKO on the first PHY
attach. Patch 1 moves the gate to .prepare and .unprepare. Patch 2
keeps the CKO state per PHY across the MCU restart instead of saving
and restoring every clock in the system.

I reviewed the AI-assisted analysis and changes and ran the tests
below on my unit.

Tested with this series backported to an OpenWrt 6.18 kernel on a
Zyxel EE3301-00 (Airoha AN7581, two EN8811H): CKO of both PHYs
reads as enabled when the clock is registered, after the ports are
attached and after two link down/up cycles of each port.
On this tree the series is compile-tested (arm64, W=1, with and
without COMMON_CLK). AN8811HB is compile-tested only.

---
Changes in v3:
- New patch 1: move the CKO gate from .enable/.disable/.is_enabled to
  .prepare/.unprepare/.is_prepared. The ops take the MDIO bus mutex
  and must not run under enable_lock (Sashiko review of v2).
- Patch 2: serialise the ops and the check in .config_init() with a
  per-PHY mutex, so a concurrent clk_prepare() is not lost (Sashiko).
- Patch 2: return errors from reading CKO when the clock is registered
  and from gating it in .config_init() (Sashiko).
- Patch 2: fix the comment and the changelog. The initial state is
  read after the firmware load, not left by the bootloader (Sashiko,
  OpenWrt AI review).
- Link to v2: https://patch.msgid.link/20261219-en8811h-cko-v2-1-0f43d974d4d8@gmail.com

Changes in v2:
- Drop the system-wide clk_save_context()/clk_restore_context() calls
  and the save_context/restore_context ops. Track the CKO state in the
  .enable/.disable ops and gate CKO again in .config_init() after the
  MCU restart, so the state cannot go stale (Sashiko review).
- New subject, since the patch now changes more than the first attach.
- Link to v1: https://patch.msgid.link/20261206-en8811h-cko-v1-1-1b3c7d84c09b@gmail.com

---
Dawid Czaja (2):
      net: phy: air_en8811h: gate CKO in .prepare and .unprepare
      net: phy: air_en8811h: keep CKO state per PHY across MCU restart

 drivers/net/phy/air_en8811h.c | 190 +++++++++++++++++++++++-------------------
 1 file changed, 106 insertions(+), 84 deletions(-)
---
base-commit: eb71efcafb3c9422025a4c79fcb55afabd859e15
change-id: 20261206-en8811h-cko-cc7f52d1bf33

Best regards,
--  
Dawid Czaja <czaja52@gmail.com>


