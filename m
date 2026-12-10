Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928533;
	b=OcuIiFiog7VSJHgODuoIv/wL1SJMF+TNDVMOZbCkWy/YX6tgzWYy0mawgXj/yyK+MC4n
	 2fjh5J8TDFjDD5z563O5iEPB6ME4RhmYhCJTda2tKF5vZ3wKe06Lzw553a5EdGLOgV+nG
	 UBoLVsoZoucmh0LJVCn64cKNpUAhzJcapFzcvk/ieXO7nwYNeHlBwQr6oX8/UE/9AuaOK
	 x6BNgqzpLM1f87XH3XVuG9+SSE04nXgaHn6VtOcuc/OHe+NMJzDOA10oVhdtEGEt55VrA
	 IaA8/KBZXhYiOwItwhYS2FzaXL01l1kGiLv1ez9AmynvD6cAHZhfHIMJ7THPgCpaAWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=T4y+mMtdHW12iZssk5zOUrPb4MyfQjErG22zAadVANs=;
	b=uA77PIBleBFxJor+DR7oX4s832El59iYoEXMTUOxQzd8R/6HaYEzixpl7/EWj+4BNxp0
	 5K3xCERhoTax6yrL7vGK0Ug2KXxqXW3loIahh61aYLmHuqGDP4v1FjKKhtPCY5yusJRmb
	 u8v5A+RMGc2f5diRwJ692rQct09rh9n6x3z8MoaECaH2Rj9liYmmLlXfNedX/LzUgym68
	 2bGdvdHYEW+CwxwzppY+9DO+tPu56BUIktA5Y7HGRBJrX+0VqLFEXtcvVXmhoG2MCdsTy
	 /YI7z8n9KSXTuQ2JmT2NrEO6paIUrHFknhvY7gCGv+kcFt5TNbBuqg75BePV8Yp3qmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=fcZLptnh;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382EA606A680
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 382EA606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=fcZLptnh
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so58361a91.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:48:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796928532; x=1797533332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T4y+mMtdHW12iZssk5zOUrPb4MyfQjErG22zAadVANs=;
        b=fcZLptnhgf8Pp56g1+arFI4IQ5zS5NgiY0s0JSvaT4OuP3xZRctJn5GEC7pfnTYbgQ
         +U8RTvSOoNG70TgVWmo7WrngFTbUXlrHJMmaNnubQZL9ovI4FW2bIRV0Sy+B3HQ9EL53
         ucI1r5805yrfpaVeYYuWAEDMfqtsNpo97VsNbATKEc2Kl9kjkO72igYFGJM/LjROAlLs
         sqwh0mOpEmg7MRdmuEpQxTr9THWGY47ERAlB/bOA4mgMRFdTc1IWkcnK6bZIQG36roOu
         gCgmVUdms9NpVoxie34gjtbQT9kKAI5cKDNofAMmCV8eX5ooWBXCBDDz2x8HwO5EBo20
         xTXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928532; x=1797533332;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T4y+mMtdHW12iZssk5zOUrPb4MyfQjErG22zAadVANs=;
        b=NWxLb5wiZ9YxandMtxjma2gcNp3vkMBFix8Ew+h0eyPFHA3b+CIp3ElbCNmf6ED3d0
         YJHe8i1i9xgPGAzsUWjV0OL3KftRXt4BItbXdtJNUfIrK+sHDgoZY2jHXVBBc6CeCtGu
         bUJQW9C7FiVa8K2WgZpnzsfvrmGgBMc9W2uJs+8fIvIO/gGxYD6OaqwxtAneE4Bnaej+
         +yKSn1/dUYnh2dL16IK9gM40wWcseon3YYhLGznMC176e0ajUaBra6lQsp51/T8mDcOX
         ehuWuujcY41EJyAS0mmatqp8Nm8SI40fBWEm0ixP4a3JW247GuAcTgUgBWAGwzxFfLAp
         hsaw==
X-Gm-Message-State: AB4q+uE1SEMPmKKQjZEUsD296f/l27Rk7yO2+SCuDBJq0E1W9n9zkT5k
	b64XHNatKu95bFdpATFIYtHBr118CGUYG/sxrJ0+JOni1vy8NEB2HbcUaOwqNjNK4VPD+UBdn/K
	+d528CGRFNE3NxlKPrVbU1w63nMGVIETSbcTEy2iLdYqopCPNzuNz
X-Gm-Gg: AZFdTZfmv4LNAKKIaEVUj2nrfUPm1QBTm9NNHwGzjZeEJWcUXLMc1ShGjZEGHSFFzPl
	KIZi8x4JVteqAThC7JwyrqKQWgxI/kMGrKvJFMFKd9yl6ZanTIn7kvnmfi7Yrr46aJf2h6Xyx7A
	xf93wwTPYcJJWWmUM+RcfT/wIfg7xBZz1Wnb/avb3s/4P1Nf7Hg7WdOb2FD9YuBpsv3WV4o7fO1
	h1DnkiqfVD7wzrFjTk56yvlO9Se7Cdx6UoNKTxxx7/WHBsQ0TQrhKhksdczGy3dQRMwA4Ezgipd
	EcG5KALQDwfUqBeoEYrVDwcxIaNjwqYo+1Agdwlet8aPFXUC6TjzK3PC5ePoeNuFIIH6zTo1Jp+
	DIVw4JoO0ROVIiNfBvHs=
X-Received: by 2002:a17:90b:2d07:b0:3b0:a970:caad with SMTP id 98e67ed59e1d1-3b8ba6acd53mr523a91.28.1796928532367;
        Thu, 10 Dec 2026 10:48:52 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8ba18383asm12975a91.1.2026.12.10.10.48.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:48:52 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id AB88A400B7;
	Thu, 10 Dec 2026 11:48:51 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id A8F81DCE176; Thu, 10 Dec 2026 11:48:51 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	Shuah Khan <shuah@kernel.org>
Subject: [PATCH net v5 5/8] selftests: net: py: add a timeout argument to bkg()
Date: Thu, 10 Dec 2026 11:46:54 -0700
Message-ID: <20261210184843.1791918-6-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210184843.1791918-1-rjethwani@purestorage.com>
References: <20261210184843.1791918-1-rjethwani@purestorage.com>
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

Let callers override the 20-second context-exit timeout for
long-running commands.

Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 tools/testing/selftests/net/lib/py/utils.py | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/lib/py/utils.py b/tools/testing/selftests/net/lib/py/utils.py
index 6863535c24f9..180d26f598c9 100644
--- a/tools/testing/selftests/net/lib/py/utils.py
+++ b/tools/testing/selftests/net/lib/py/utils.py
@@ -224,11 +224,12 @@ class bkg(cmd):
     """
     def __init__(self, comm, shell=None, fail=None, expect_fail=None,
                  ns=None, host=None, exit_wait=False, ksft_ready=None,
-                 ksft_wait=None):
+                 ksft_wait=None, timeout=20):
         super().__init__(comm, background=True,
                          shell=shell, fail=fail, expect_fail=expect_fail,
                          ns=ns, host=host, ksft_ready=ksft_ready,
                          ksft_wait=ksft_wait)
+        self.timeout = timeout
         self.terminate = not exit_wait and not ksft_wait
         self._exit_wait = exit_wait
         self.check_fail = fail
@@ -244,11 +245,12 @@ class bkg(cmd):
     def __exit__(self, ex_type, ex_value, ex_tb):
         # If the command already exited, process() still reports its failure.
         if ex_type is not None and self.proc.poll() is None:
-            self._reap(kill=False, timeout=20)
+            self._reap(kill=False, timeout=self.timeout)
             return
         try:
             return self.process(terminate=self.terminate, fail=self.check_fail,
-                                expect_fail=self.expect_fail)
+                                expect_fail=self.expect_fail,
+                                timeout=self.timeout)
         except subprocess.TimeoutExpired:
             self._reap(kill=True, timeout=1)
             raise
-- 
2.50.1

