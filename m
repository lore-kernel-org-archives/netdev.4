Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862947;
	b=dYiRzezYzHJNKeSjd71BpJEFGZmFjaGNrf06Zc9WtCSiImafVMvEb+1as+u+D/55HD1R
	 lifNeQn00YczVw8lt2i7qLcov3MKFiBSYzSklTpQ5ZMpy2LuLf4b+OIBKgDYmnkDmlT2t
	 bOBjGclmu5hJ7lRP/ae0xpwinuG5bTE5ZZjbMsoI5ZkIbmfGlMjfD2fbJ8b8Es0tOVfC/
	 e4RaCzHcKm+zpQAD8I358ZKKaxH6ItH5Dy8wKv2cuiBPXIfmYAxqXgngRDXYdcGi7eYQi
	 tyMX4mF/OV9wOdgYLRbY+fkRz0lkLaTn/y9Ksrx+k+xIgVuGUIEsmJA5BvG3pZke5vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=juMgT/9lnSPjxoyCi9qKGPQbNL+C4SMAbCfmYmSjbBI=;
	b=tULdtk7HTn094uJ3oebdZqZBFTkX0NcZjMa11Le3hNjvcqgn/jdIoUx7LdjHB2EMK/Fs
	 AQhniwspMaq0kNvEQbnf+pQjy+1FnrhZ/B/1n6veov3UGoSCcC61BBsvPcGpUFW98dL2L
	 NIbFsjb2dS3iw6oale2NfSS6OeNsW9t8CE1jvBenC7PSda2u5scX71QWy73jIpQ6pFaDT
	 6fr/ajd1jdmJDfyW0yHVtWuJqkZXfpOPvd9cYykRBQdWRg/shDGNwFWisYO96vRkHx4Vx
	 tobpQK4MR04v3zE3ygrx6RjjHFrVBoGLcmzbdtmEBNEtbxPldz9PUMiAWbSEmGtLy5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="J/8gqjwg";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C5D606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04C5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J/8gqjwg
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f07a960666so13281095ad.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796862946; x=1797467746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=juMgT/9lnSPjxoyCi9qKGPQbNL+C4SMAbCfmYmSjbBI=;
        b=J/8gqjwgEX9aVffjRTOTWNr2VMIYsdelom6R3bPAQHDbJ7UtOLiQ/7BJDh4X6ka1/L
         fzVkMqdHgQ7hcTuRP7vnsE34fellVPWM+iLAPJetjfLOrm8o6sPJMuCtYuoVRZqdVLRd
         A7exuwcGnOEDMDDO+yVfV+bLU/H7hN2dQma2DdX21RaCPr+Ze8TFiv2VkZgX3J/FgXkq
         wIlYZcRi74GvIffuteq5Llv49bLtAyIpf+ZvfTCzdf4u36Hbf7c5nASItv/R6hdE3o9X
         HJWVJ38Kh/aAoxVoVrLGLTrPofPgAWfo3f1KmoWxXVSeLpNcAVyIjPMca5vyMBqzWfgn
         ROCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862946; x=1797467746;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=juMgT/9lnSPjxoyCi9qKGPQbNL+C4SMAbCfmYmSjbBI=;
        b=NxaKtpkTyFM/7FBgHJ8H0kgQxsrv3KNb0BnR/IESsJ1OH000i5ooydqGo/ey7p2VCR
         PNe1x9GheC2HuyDDk4VykEKwPGSwcT6cLGs/ZfpBFWQIfkWsDU4i3YT2f66qCcPQ2ulz
         IztQZSig1WulD2PYtnMLoUQwBHPvA+g1IiG4nRcwm9YgBJfbUx8lN+3fLbe4k0lSQXXf
         ATYp9xnlEzqyQ3z4mK3+mUjoMQuDzmHqsnXDN4RigJCJsZUFkOY0v+GldRcCD+GS6Esi
         GIRh4f1f+dQOa27assXH6nhuUNpcNVw1hZvmwWEPE5nYRbLXSOwR66LA9kCD0vNoEbDY
         G46A==
X-Gm-Message-State: AB4q+uHBx1GsAEVZcW4AwKOFa5b8FmzYqpxuLqUou7kV6hSBbY3kV6AI
	tNLcX84hIpPSEBYR3AlfR2+V/4eiMV0WAljlM3GTNJuI9QCgQBrnfJWX5e6X9+0GY4Ztf6Gkjo6
	lNGDXr9U=
X-Gm-Gg: AZFdTZf+cuF5E6bplbbJIihWMMeKXCkybQXn3gTp4S8zL6cew3L3CDMnSxgh6Vl2kHd
	VGr57Oyr5bHD9IiC0gwt3zwC5V/gJYvYNP9yEvp7yJJMISJjgqLlXrjasqJ4onHqJWgKA/aQ5VV
	ihp7/VC0KplknmSv2ieddJfrs5YbcLqRWnm4gLvx1Y12Hk1D8gRQOl6NNe6n+wLxwYBkYVvVN/E
	H3AxSRxwQVRnGyg1CuyYmSE8hqDXm3PYn3Atwpvh2XKBCYGMAEOuVtorU5w98KtqVEGsxthQvf5
	Zt8GLT0NYtrR1TGwVNT4pX4S2j5y8t+cOW8kiwb3ZZ3RlpdgNIiA3PEYKKSfTbXzpDnkIXkMsu9
	OfF53wgGgy/WN24Ro0xPFyhz22NNAyuCj+shEMvCRF1SxV8MHHnoBma9iJrAaUrk0XS5+T8vK+v
	XxxUtCjVJtVbZ4dz7H4DTu/2B+n7Y+w/QDeGpRb9UYk/C1NP0tYV7MLdv85SDVRsUC83AVewXZF
	9RmsTlJySDlz/MycNBeDGo2HFZSAz5uFi5SKGadStV+t4X4k50JMc/CqeNuIpKxSmiDRIUKJHXP
	PWXXTV4TKxDhUA39Lk9dDm1FTD23mTD2xyHnZ+9fcVKR
X-Received: by 2002:a17:903:985:b0:2ed:f9c:3e5b with SMTP id d9443c01a7336-2f42c53a0c7mr43347355ad.52.1796862946226;
        Wed, 09 Dec 2026 16:35:46 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:43::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3dde73sm27075845ad.46.2026.12.09.16.35.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:35:45 -0800 (PST)
From: Joe Damato <joe@dama.to>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Breno Leitao <leitao@debian.org>,
	Matthieu Baerts <matttbe@kernel.org>,
	Mohsin Bashir <hmohsin@meta.com>,
	linux-kselftest@vger.kernel.org,
	Joe Damato <joe@dama.to>
Subject: [PATCH net-next v2 0/2] selftests: drv-net: netpoll_basic: check the device after netpoll
Date: Wed,  9 Dec 2026 16:35:35 -0800
Message-ID: <20261210003539.3106602-1-joe@dama.to>
X-Mailer: git-send-email 2.53.1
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

Extend netpoll_basic.py to check that the device still receives traffic and
does not have a TX queue time out.

The current test drives the netpoll poll path, but only checks that
netpoll_poll_dev was called.

After a recent discussion about a netpoll issue related to a series of bnxt
patches [1][2], I thought it might be a good idea to try to extend the netpoll
test a bit.

The issue addressed in bnxt seems quite hard to trigger, but I imagine there
might be other drivers that mask the IRQ when budget=0 and then never re-arm
it and extending this test should help detect these cases.

Tested v2 on a Broadcom BCM57504 (FW 238.1.138.6) and the test passes.

Thanks,
Joe

[1] https://lore.kernel.org/netdev/20261207223627.1713589-1-joe@dama.to/
[2] https://lore.kernel.org/netdev/CACKFLi=kCau+yvw9aSoEwyCYbbDG9bgCKSWRnJPSEAujg-ZxHA@mail.gmail.com/

v2:
  - Use cfg.wait_hw_stats_settle() so the RX check covers the
    device's stats refresh period (Sashiko)
  - Update the module docstring (Sashiko)
  - Since I made changes to patch 2, I didn't add Mohsin's Reviewed-by
    to that patch.

v1: https://lore.kernel.org/netdev/20261208192840.2808568-1-joe@dama.to/

Joe Damato (2):
  selftests: drv-net: netpoll_basic: report the number of polls
  selftests: drv-net: netpoll_basic: check traffic still flows after
    netpoll

 .../selftests/drivers/net/netpoll_basic.py    | 48 +++++++++++++++++--
 1 file changed, 45 insertions(+), 3 deletions(-)


base-commit: cad3772a681669b72212b4d14f4c1ea8b9436917
-- 
2.53.1-Meta
