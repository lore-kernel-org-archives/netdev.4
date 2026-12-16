Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447389;
	b=Of0rtigfmrqrCbDeKP4yRN/qX6u0gHKrrPf8WgRBVMctWbkSZQYgTeUHW5BLX4xnaJfL
	 m9fR6JDhnsLgA/x1dpt400xtTlvylqM4CFkAlC4+jfCXH7orTywZIAMYjjv30tGt+CoCF
	 eoa6WGrW04SJSNW6Flss4DVYdA+ENb5R6aIeeuxRw4oD2DR5Jpibiwfkymu1BQrZx8WUS
	 OvQHmNjHW5fB8s0YjU2NRYFkdbu5kEjH1nN7/ZJspXfV8ngzFS5FTKHuIQa5+ZB5d0xif
	 vAL21OTcqVTBf2tvzqPo+OqpVvLlP+zSd5PEsy7XGxlbZQMKUYbG7+MiwSc96nJiS2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hzB+eSn6TfqjJVgjq0T0jAp99v2fqrBkO/vBDOiddMw=;
	b=vRHVNxFGhyjpgnpDdvetbNFMeUeS7mqxqMnHxPDYRdGBr4LYpGxnLxOtfup5NR/5+SKS
	 UcgaNO+FnKXWRjz3HPKaYIEWBuyY8qnWK6d53ToU8thrKv6S3lVysm9ovAWrgd7FEy311
	 jZL/+loy23DmeJ/aObr7J87Ok0mvUmu0K6KVLZ5kARFp/N1ykptfZQqxYx40Ubqfz78pG
	 d24UNl33icN/Y9EpXSJ617hSHeRHfA4qMbsJl3JS44DL4jP2oY/D7epbEAB++bSU7EaTV
	 pswa9neldIEjkomhKux1fg3XBxk0AaFeU7vsn39ex1vl6hAQMSh/Aavh9plWQAdK9uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=bxEAloKS;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC5B8606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC5B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=bxEAloKS
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so1097494b3a.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797447387; x=1798052187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hzB+eSn6TfqjJVgjq0T0jAp99v2fqrBkO/vBDOiddMw=;
        b=bxEAloKSs3a1LPavhmN+XS6yogV7X9TyKvHUtdzw2Q/uOLnFYmb3D7Eki1j9QXiuBJ
         YReZ7QuPj1OCveEZFLgJ6aF45DR1HU3eHq5sdu54uMuyrbVYJ0l8kB/hlPpwuBubOl5E
         WGkjbsc/dTqXPh590g1NnTY1yFQYzX39mpcwXtab38tb/rR5fXa8BpEnFGxfsYtBHBM3
         d2H9wLs/5lnnzoioZqt7bsONXHu6NkDURuGpiYYmhPTNGVfMcZNTzTCCdA6lzDrRF9be
         IOm9QiPvrCk24kLKsB7MGag69ruKsSiTafzv4RAd7RDnZ1PBKgMCg5lfDQfcTMVAdj0N
         AJpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447387; x=1798052187;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hzB+eSn6TfqjJVgjq0T0jAp99v2fqrBkO/vBDOiddMw=;
        b=im93VoHaeqKnR4gPQ5g0rz4a5RYelPd4iNAfpCDHpElbFyIug797csjXjX4RwlbfnD
         rMlUjwEKviQc8O4HJNWd/FjDazDc+a4f3MlkkBMHTOnROUFV9nuH4jt29RcaAC6rWpFH
         hWTOJZFZoSs8bwwrWCBDDIogjbQwZwE0cTJIlmw1CTxei7yAUYrnRFucE7sRAyM27/+e
         FYmoSPCcC4N4Tu3E2s+/iUlF3IpiqUYil6a4TY7sbgUkwHaAVMC+V/5TAdYDp02BYQV2
         bp4shFtzcsrqlW7CFVywvQVd7wchtbpyZqddT2TNiG5SjiZ858LCDZWbSJOikvMWU+IK
         USkQ==
X-Forwarded-Encrypted: i=1; AL+hErFu9Yq10p1mMcAG2EAzZo19Iccd3Q5n4JxolspJmoMlnoXGSA1fHBdSm/077kec0IfcZji/uu4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMjhX0oFrXW23Ss1KO/FOAEzeyt0kbp1C5Rygr7gV1fheqzi1k
	Dd/L5/AaLDNbKgxSqAaLmjvuuLPPC/TrEnpCn4gtdhMQLlVKv75EGQGQwRvltrwggqo=
X-Gm-Gg: AZFdTZerqa2FKUvc05u3wdJI0/ySjnhJJqSJ/d9kYh+0WTLNVtSgs1yv+4LW0V0+p9G
	O6oIZtjURYp+6Duyci9OpQA+QT5QQmOx/c8wnWy3EUB+rqH/6U9Ce54Kh8OwUdIs9IIPlijfx2l
	s+i/tHUxngGygDkVH0sBqJfWeA6aiVKcQpGpoA8LrBLpEuy/QOKWfwI0WsXtbRELOYUKAhLgWYP
	bZ7qIcjdWGX0Q1bQU2pspJGW+HebuFvfFw+Dqe6zRvFx3BOH0HJ4j+DTPEBSPqOSrksDGQ8/Xrw
	hv1Na9jkltuBE/EQGqa4VHB2TJoqd3RMIZZdBJEaMGU3BFt057x8v5OjTnBgNnMrvFnMHZaDTpk
	u+PJmoPKNX3+FcSqcw1E/f/AE+mAjDcySZ7B9Sj2H0YNueCRNrwHtu5Z3Uj2rVtzAUWvR7RApWl
	CbobwL5xaKBwif25qo5PJt38oia/a35EZiH8m9XrQeOOz3RZZ/dd9t2sDtJ0nGO5VZT7IHkYvPl
	WkqNlWu5tSy2ugwXOiuqKKupw6emgu4v1WQ0LW2CMQkbwgGDvefUsV2XaCUkWiP62eTsr9pMBLC
	hlTnrWuJ0UFVuRPTiGYPhmEPmH/pouRWRHlboAAcE2tUKcnpGPViV8szStrQwd+uK49RbK9ktwe
	SN9HX6nWHLbuskw==
X-Received: by 2002:a17:90b:4c86:b0:3b9:579d:40bc with SMTP id 98e67ed59e1d1-3b9579d4306mr1977956a91.53.1797447387078;
        Wed, 16 Dec 2026 10:56:27 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm53914515ad.39.2026.12.16.10.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:56:26 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: gsmecher@t0.technology,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH bpf 0/9] xdp: fix truncation and leaks when copying XSK zero-copy buffs
Date: Wed, 16 Dec 2026 10:56:13 -0800
Message-ID: <20261216185622.5655-1-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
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

xdp_convert_buff_to_frame() copies AF_XDP zero-copy buffs into new pages.
The copy drops any frags, truncating multi-buffer packets (patch 9), and
is leaked if it can't be queued (patches 1, 2 and 4-8).

The i40e patches (2 and 3) should not land after patch 9. i40e is the only
one of these drivers with zero-copy multi-buffer Rx, so patch 9 makes its
XDP_TX send multi-buffer frames, which its AF_XDP Tx cleanup doesn't
handle (patch 3). The other driver patches are independent. Any of them
can go through other trees if preferred.

The truncation and the leaks in patches 1 and 4 were reproduced on
unmodified 7.3.4 and are gone with this series applied, on E810,
ConnectX-5 and X520. The other driver patches are compile-tested only.
The kernel selftests have not been run. I can share the reproducers.

icssg has the same XDP_TX leak, but is not fixed here. Its zero-copy
XDP_TX also looks broken: emac_xmit_xdp_frame() calls
page_pool_get_dma_addr() on the copy, which is not a page_pool page.

AI assisted (Opus 5.5).

Graeme Smecher (9):
  xdp: free the frame copy when redirecting an XSK zero-copy buff fails
  i40e: free the frame copy when XSK zero-copy XDP_TX fails
  i40e: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings
  ixgbe: free the frame copy when XSK zero-copy XDP_TX fails
  igb: free the frame copy when XSK zero-copy XDP_TX fails
  igc: free the frame copy when XSK zero-copy XDP_TX fails
  gve: free the frame copy when XSK zero-copy XDP_TX fails
  tsnep: free the frame copy when XSK zero-copy XDP_TX fails
  xdp: copy frags when converting an XSK zero-copy buff to an xdp_frame

 drivers/net/ethernet/engleder/tsnep_main.c   |  4 ++
 drivers/net/ethernet/google/gve/gve_rx_dqo.c |  4 ++
 drivers/net/ethernet/intel/i40e/i40e_txrx.c  | 15 ++++-
 drivers/net/ethernet/intel/i40e/i40e_xsk.c   | 71 ++++++++++++--------
 drivers/net/ethernet/intel/igb/igb_main.c    | 12 +++-
 drivers/net/ethernet/intel/igc/igc_main.c    |  6 ++
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c |  5 +-
 net/core/filter.c                            | 17 ++++-
 net/core/xdp.c                               | 39 +++++++++++
 9 files changed, 138 insertions(+), 35 deletions(-)


base-commit: cbea40d5e08a7bd64f5527af71782f965f4f40b2
-- 
2.47.3

