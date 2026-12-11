Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953739;
	b=hAU+DpIC9R1+1KfAoAq6WKxO0ljadOsZQ+gK8PxSIAA1WGuFHwjjMUgLnVbdep/KLgWn
	 6bGTjlHNMXARF3R5UezeXHZMzOJl8aZDcfHp3aSC8hxuz8X58K1negNP3Q5ix/0YdeFv8
	 FM+pGTEPfEc/hYuKO6ITQ/BA12iv66w21Z/HYrd0kxSpa6W5kfw4BuH/WwTcIEmLAtx33
	 L2A7GmMQfcZ2wSzWB78wwxOFKYfzGigGAc2S/Jld8rsYk0KjRYygREB2PQVCwfyUSOWR0
	 eVFqxYqutLY8RukKZrkMvo/Gx5t5bLCQZx5DhwXgz2IvStDdADg8pJlKgOGBOfa8ENg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6n+J3wgCyBBiZ19p67a6lLI7MdirTa8MLTbLzcubNn4=;
	b=FKBdFQv7WL3F7rEVbrm2vbRQfToICyej/wGlztWTxQWt8hAmXTTtacjE83d0wsH/NK7l
	 /0TRhzARZ6RCqP3mH7yLcIKokvrOkSIWA45r1IoLN5B41e93/d1EduCNxWts7QVDcIPjg
	 kM7snm9xZKfBgHrV5rIwColx2ZKd9GyoZv2xBB6C8WPdAzB88R0n6SKQ2YaDlmF95IPDF
	 FtS8H2WqlVEdrxGchj3Rt+dJ3GPm7GRIwDo2ReQPk21k46wTwsrV1szeEtmHtJatc1SDC
	 WHQSxL3pca+oICtIXKXB9uKKroUfFoLm0rOoynFXsGsdtrojxpvcrfrKyJ7G4x0u5KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SdRfb0++;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B841A606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B841A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SdRfb0++
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so209301c88.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953738; x=1797558538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6n+J3wgCyBBiZ19p67a6lLI7MdirTa8MLTbLzcubNn4=;
        b=SdRfb0++epS/MgmMr09NoFhL+p+iu6OPuwiaQlFtBdyMBPVeQn6q3DqHGBvPVH9AmB
         yGfVi5HhCmL5GvVquorAnYNlafViJA9RnsGPtU8rCmnKhhQkWz3wnlO8IDyxmNRPg9fI
         i+JQPSLBrj3GCG2dOpn3pxs4lZGU9bKfj/CZyS1zcfIj9PrK3G1HI8kWnN9MAQA+b3oX
         jGBvcN1LEg7A7A3p/f79huPEBXbH25SOSSHu6b2sAuKy4+Y6WrtMiIyqgGohz5Y51+Zh
         gjlqIFyGwiWGN+vwMd3G8m1Rp8cZLZlhY0veps3YabA63NWU74ChOyCH4uTIvnWmrYvo
         WofA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953738; x=1797558538;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6n+J3wgCyBBiZ19p67a6lLI7MdirTa8MLTbLzcubNn4=;
        b=AFdbJR2v1i3TuMgXd8PW1mgxQtOzIT+ucrSCiaHCVnAgQurX8EM7BEGZZaMSF858w4
         WgEaSlSAeJnpC3UknRdgeBXDKCLjL5gbsdJZOphtYWe0fRD+m+xAcaF3gtio/10xLjpO
         jIQoYQfQkDWH9lZR67huPCH6TbxAbczbUUYrDBGQLhiBbSmylaRLCZ0zSIzB22YE23+4
         eLw4eHHSoVZpSXy21yb65xJz0/ME0RgiWWjZjFDiBQGC/DrpJXx3p5Qk8YdLxo6eW6oS
         qsuszvDfLs1pAo5fc7cJi74vhs+iP8VoC6Ro7E+9/vwZvNZ+NYBVwCMCN554VvO6Fc5j
         +OAQ==
X-Forwarded-Encrypted: i=1; AL+hErHSwQUQuDuMj/qY1rxtsk/XZ7W9nmTvGRorxTzYbK4/6Rk4c/ViAmem4EAElvHK78HfLXXTrb8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Cqh36WGR+brGu/WyWoEN/vtBgXYLGlTrg9uiU1yTAkuKMList
	xGo2zwxTl5EucQJtnmXUkuy8MNwnZVX4oP0ATdKtpJdzPBNswlrB/sFV
X-Gm-Gg: AZFdTZcGQWnc1TWs6Ehuq0uGZRAP0T39g0GAGc+/8j/aX7FdrjTd5SzICSh/Yel5zwX
	VujWA5Tl7auLzMe6eE/P8bF6YosKAl7pHuoCM5cKD4KB2giILa3QLdhJ/58u+Q1ZaoZvsmtg5iF
	Zg4swZwuKhfMwItTHwhftsVYEt6Dz7JTML2DEAg5Q/d+ye133YeJMH8SgxQp52QYph/PpBMxy3l
	t6eLpEGA/fp2JzGobJ1P6DP7xyHudaexQgSQ9grK28yZfsFthuR32eoLr3HreRy+leNzgEDVY7u
	qtYwEDhX4kVEc/dPqosdII6Res7RZ0xcDjJ/H6XHT9VsAxUYZLmbp9aivhvXKJYLBk6jq8nHVO5
	qgYvrxMdaXI13S6Nn0T+QyDHkFt+aaQrUZzThHqebnS0eu4COMz5TX/NiyyjemIRArYcksJ4jch
	0Y7+OMyouckzqoU0ko4WcCQaEMvI20FRCR2dWyJhqtYHi+FlYyWXtQU6nyTY/UKVrqxrPYw1eBJ
	KfS4RYHO7uFcew551MsBLaMxHyEXL2MWuU1DH1Mq6YNYdHNaLbZBv015o1C/lHSHnwjYF5mvvHC
	KNgdD9vg/E8Mqifrs/lAO3q+qOEFPUlp/SmZ
X-Received: by 2002:a05:701a:ccc6:20b0:1b5:9d8b:fc85 with SMTP id a92af1059eb24-1b614e62eeemr988325c88.30.1796953737830;
        Thu, 10 Dec 2026 17:48:57 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c27e80sm393283c88.10.2026.12.10.17.48.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:48:57 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	netdev@vger.kernel.org
Subject: [PATCH net 0/3] net: airoha: NPU/PPE IRQ, device-link, and stats lifetime fixes
Date: Thu, 10 Dec 2026 17:48:49 -0800
Message-ID: <20261211014852.2956651-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This 3-patch series fixes three bugs in the Airoha EN7581/AN7583 NPU
and PPE offload path:

1. Mask REG_IRQ_STATUS with NPU_IRQ_RX_MASK(q) in
   airoha_npu_wlan_irq_status_get() so one WLAN RX ring handler does not
   acknowledge the other ring's pending interrupt bit.
2. Switch offload consumer device links in airoha_npu_get() and
   airoha_ppe_get_dev() to DL_FLAG_AUTOREMOVE_CONSUMER so consumer unbind
   or probe failure tears down the managed dependency.
3. Release npu->stats with devm_iounmap() at the start of
   airoha_npu_ppe_deinit() so Ethernet teardown/reprobe does not leave
   orphaned mappings on npu->dev.

Patches verified cleanly against torvalds/linux 07aa4b02b; backports
compile-tested and runtime-tested on Linux 6.18.66 / Airoha AN7581.

Yanghan Ye (3):
  net: airoha: npu: acknowledge only the requested WLAN RX IRQ
  net: airoha: autoremove offload provider device links on consumer
    unbind
  net: airoha: npu: release PPE statistics mapping on deinit

 drivers/net/ethernet/airoha/airoha_npu.c | 9 +++++++--
 drivers/net/ethernet/airoha/airoha_ppe.c | 2 +-
 2 files changed, 8 insertions(+), 3 deletions(-)

-- 
2.43.0

