Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564527;
	b=k/30FJZGb65vZ0JjnvI+Fi2ZtsoS4eNPiCZ0cml2P307IKK3v5mJZgtnjqLdugLsRxc9
	 EyZlF5ohi6XvZpMx1Azaj9V7lN7oHw7LSClNF/xneFVjMS0edBgGClb9VatBZr0oIts/e
	 mMg39S25mcOIJJrDyPoZjWyM8BJZ+mhWLGLEnzjoa4/kGMMQXjroBxVcUlhgNtfFCisjV
	 X9OOJ8YoCqBn6GVYEqps76pDmqVCX3DBG4aOUnivK+U2tEwxq9kX4xK+lHHoJmRg34CGW
	 y3YhQQF8yYcq3DIO8LTRTg2KMKzhWlSJ4buNR3645pYvXcDNweIVCpYabiqvMbGev1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kAm12bZbFOnD5VAeXgch0G7T1RnnCWEsNDSzc4u030Q=;
	b=ktJYbKOXxk6tDTCQy5uM+ykfbMEHcmeOc0dYdUtDXf/4Mz4aXeiRq6wgMTYnH7kcQiCp
	 ectwc1lJSEz+gAtVMoRRFwGFOcXPTQXJ3796J/4vo2KikrSLSwiRxQOzfXsxtjeotuHVW
	 pIPU7ECqX7jhlkQJSLRsmjPiy5ZoX1S72zgQ3/unCaYiwmWo6Fsc1yGzgMMqMWm/u3IJs
	 3VT8XjjKVJRwZdYbOm946Av52xeZ6tr9cNGPvN74LJvz0CRvnAjCMn04RZKW0xtrFnSho
	 HR54YNkmw4Uz9f0OxlMl/F+Wis904KkmOgbhgRhBNeGF3YIkU0cIWrf+VKeAKiuacKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEBI0xiz;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9150606A32C
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9150606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEBI0xiz
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55e785b41fso223890166b.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:28:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564525; x=1798169325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kAm12bZbFOnD5VAeXgch0G7T1RnnCWEsNDSzc4u030Q=;
        b=qEBI0xizMLApLdmYuklA/IxfaO8pBhNPagF8w9O6ShvwyYYNp+WrEZk2i0MwLM5+3W
         iFJkbhUzx2tYz6YXtS2EwmWuri2FGsKrVLbIEBdlfc56HCoMRfhCOFOGHtSQogXOtX2L
         veEL6cuYpQnfrtBfqazeHJ2buc5Eo2ku0nVHLvl3fBnVmL8Sodg44hvajGPiNU/yUwp3
         edI0rRUoXraSpZa7sLDrBg47fUysXYmpdwMSPsGen4ECLahocUlX43xM8lpLSDT35zwS
         jJwOfRlm7ez9HlovwENq2c315sRAS84uQwtJiyavWAXfMntKsTQ4R62VBYpfFd6Q6tdg
         nltw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564525; x=1798169325;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kAm12bZbFOnD5VAeXgch0G7T1RnnCWEsNDSzc4u030Q=;
        b=WscZKPGUyGbTIkf4n9FYvmLiaHpRhD6OnWet31s74pGVPKEbZjhNL0mlVVcwxrpBjo
         RG4DpblkbLgM31dkaLLMYFwkKrIOpyragc3o5EEJpOKFhA5b1jEBeFNKfaAOoi/SRXhA
         JuzBrdRR9sB8Jney8iqECv/pyMx22nKDvth6PmP7kepcvTjFV+i/fmSzxa1goQlKheKf
         ZjshJokIfoMRcJ/34hoWRddwhz2h2k9UXaPfWuk5HeasjN99DXT8Bx1x1/+UFk7YKZts
         QuU+udX3u2O4jIl9+nUMDaXJiHzRffrL9sJWQXugwUN2dPwP+2ZecLViK4eExIZj2sk0
         KyGw==
X-Gm-Message-State: AB4q+uEwU1pNTSGBoQIkp38YbM1icGytlj1waIfsuWY9Af0twx2WVWXM
	jwlx/J/OJY+jFZRNK/0DRNilE/1bGidDKk8LX3uJsv68XrB1h1UtkpcHisLLMGWKotk=
X-Gm-Gg: AZFdTZeZ5AhOLOB5eZZUN+Y0hbO1NU0SkTeOin6vF8zGvXTuJI3ilFYKmsgtB4a16hT
	hHX72Kh1j+h1ydcEhoC3fL+YzO1mXuc5lw/vU0SpWYQaBF4ATtdteA+u7WanwUN7p5hrLm024TW
	TowdOTsSzAT9ttdi/RpsXGij8cA/Ks5SEX7WyNeIIHbyPjX3NSgwYZGN8g+bZlivI0P+BBMhhTW
	FLpHEBgqYW1h6O21ZEGENJNbKhaWUSK90/X91QkhUDnal0SQWyLBMYOh1g99jnYIBPnjf3l/XZC
	gRKvxN155fG8BClRGLeAoMLGOqQEmQv7KRVzqAjN5EBG/fnShFW7/3W6/4RMps3CxSPC0tZ+8GT
	leuVDcx7M9DDA2E2+o90+ZzzpoImjzJ1s1IuoVpR90eXts3My6OC4pCQ8iOKSqlH7crWf03qNbD
	S5xskp4wRtVz7s5AemnUbK0ONqwzF8bikCvOScKGwM/9+YbsB/QNayaHQvTnV4XIz6fYMJlbeaN
	mWCCAgtbdvC3GKt20Bql7NpLF1Kvm3Tz79dpNpJdoQhJ3Y6XQ/HQWbJZTrrWeYfyUhmrCL6ybsO
	Bjgy4Ed79AxcDdHUAlgB4mRBi05ddkDxcro1q1OQDvqwPahE0R/knPoCQLyqjrXDNRfFOGyuipv
	YR5BD5HV4tQpaNcPYDDmrYMTVIRTHl6GSa9zXkTHdf4QqWow0++EIVONMFqghHA==
X-Received: by 2002:a17:907:944d:b0:c55:5de2:9e3f with SMTP id a640c23a62f3a-c56a35a260bmr268960766b.17.1797564525040;
        Thu, 17 Dec 2026 19:28:45 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm2281186a12.23.2026.12.17.19.28.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:28:44 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: netdev@vger.kernel.org,
	manishc@marvell.com,
	rahulv@marvell.com,
	GR-Linux-NIC-Dev@marvell.com
Cc: willemb@google.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-kernel@vger.kernel.org,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH net-next v2 0/6] netxen_nic: performance optimizations for NX3031 (HP NC375T)
Date: Fri, 18 Dec 2026 06:29:10 +0300
Message-ID: <20261218032916.44339-1-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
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

This independent series optimizes TX/RX datapath CPU overhead, lock
contention, and NUMA/cache locality on QLogic/NetXen NX3031 adapters
(tested on a quad-port PCIe HP NC375T, PCI IDs 81:00.0-81:00.3,
firmware 4.0.596).

Note: This series is independent of and orthogonal to the earlier
netxen_nic series (PW #1235074); it does not supersede PW #1235074.

Changes in v2 (addressing Sashiko bot code review):
- Patch 1: Restrict netxen_nic_rx_poll() to P3+ adapters (P2 keeps
  netxen_nic_poll() on all rings), check napi_complete_done() return
  value before rearming IRQs, and clarify commit message.
- Patch 2: Clear recv_ctx->rds_rings = NULL after kfree() in
  netxen_free_sw_resources() to prevent double-free on failed re-attach,
  and document the dual-socket NUMA topology.
- Patch 3: Clarify that NXRDIO() inlining is a consistency cleanup.
- Patch 4: Replace lockless list_empty_careful() with a single
  list_empty() hint inside netxen_post_rx_buffers_nodb().
- Patch 5: Document the cmd_buf->skb ownership invariant in code and
  commit message, and remove series-positional labels.
- Patch 6: Rename netxen_post_rx_buffers_locked() to
  __netxen_post_rx_buffers(), detach partial RX refills directly via
  WRITE_ONCE(head->next, &buffer->list) without a stack-local list
  head, and frame as a cleanup with micro-optimizations.

Live testbed (eth2 192.168.5.244, 1000Mb/s Full -> OpenWrt 24.10.5
MIR3G MT7621 at 192.168.5.1):

  Test (eth2 -> 192.168.5.1)    Stock      Final (v2)
  ------------------------------ ---------- -------------
  iperf3 TX 4 streams -P 4 (10s) 904 Mbps   934 Mbps
  TX4 TCP retransmits (10s)      391        2
  ping -c 40 -i 0.1 mdev jitter  0.041 ms   0.037 ms

Herman Semenoff (6):
  netxen_nic: use RX-only NAPI poll for secondary MSI-X rings
  netxen_nic: allocate ring structures and buffer arrays on device NUMA
    node
  netxen_nic: inline P3 MMIO doorbell and status register accesses
  netxen_nic: coalesce RDS ring locking and skip idle ring cleanups
  netxen_nic: fuse TX DMA mapping and descriptor fill into a single pass
  netxen_nic: batch RX free-list removal under rds_ring lock

 .../net/ethernet/qlogic/netxen/netxen_nic.h   |  19 +-
 .../ethernet/qlogic/netxen/netxen_nic_init.c  | 174 ++++++++----------
 .../ethernet/qlogic/netxen/netxen_nic_main.c  | 153 ++++++++-------
 3 files changed, 171 insertions(+), 175 deletions(-)

-- 
2.55.0

