Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798754838;
	b=KcB1JkffVNMx/tkamJ5C1fjfBlhws9STV9pcSrNtHDiwpeakbJxzQ/L7TJ1ccf6aYusm
	 WrYq3sncDU97wSu7WdWPTLc+Qcexpa6pwrQJfb3madXPcGAnHp7dJ1jTlV/VLUP9RkMzY
	 2TQ2Q4wlqYyEHMSw7NSniZse0Y4EogKvrQwlV1u875/38gaFgiy+gRM7cJ3dONquCz3B7
	 yMfeBGeWDKOUvQnzU3gvq5JTWvagJ7J/HP9/IBDtWlfL7lkhFyzyBz/o0Jo6syDQNq1Mm
	 TO5fqi+00KyxIv3bxVUmhGmi9srTg/EBtxBvbgf/Bmxr8YotGuG/Cas6LvYM3EzEafw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798754838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9mMW9kJDJsdB8HVgQx0Je1dU6yn60l3NC3uxambt6N4=;
	b=qJTwfLr4PKv3nZaXc1/UYnnO0hHk8ioQLfLaZp6G0QNqi0xs8R9XyFtBa7t8zz2VBcav
	 k4AAGT6UI5ZPdcKyF4cFiXYYxQLLSXXMnIARQoCCAEjmauX96+n+ddMVnX3rAsUn/+58d
	 OTRZTShhaViVxotQFDAt1SLnlMVCGAgttU+1anZzGYf/LJCRbODTdRnyj0U1+Oh1trNv0
	 3ra1S/Na5S/qF2C/6tAY53kwvCr0OIVgZo3XBmr9DZ27WvJ28+9qy8vaTm86rr7DRVkMY
	 46KWNsID+0S5U3+2XE3+FnQvM0ry3LFQZGl8IsgwDxrE8XcT5xQj5bOV/tuqCi5EFqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=KjqZ0ghM;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D68B606A68E
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 22:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D68B606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=KjqZ0ghM
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3bca4bb8f23so1729986a91.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 14:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798754837; x=1799359637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9mMW9kJDJsdB8HVgQx0Je1dU6yn60l3NC3uxambt6N4=;
        b=KjqZ0ghMx2ZynbkFYdBenGH+TWUxaCnnfm/3nBXSyKxO/kklJ1kBo6BQrnysm6hQYX
         8ywRyalkP/skfh+B0vp3AvppZvbhrGhGj7JmyrkznHJVzu6LKex/UhVGkv6sAjYrOrRL
         AbaxNhdB3Mw57f+RK+1XDGiop0qnHxGVBMKmpZAKhXI8MM914qDO7geHz7ELxQC21cGC
         kJx8fgBIhdmypwYXajxdqsq+IjcG7dQbe99VoItz9t4vJjBCk2XZtzTwPHt4XIUzKsIR
         Zrymzb7/A2zITDjN5OvC398xfj+d1nYZUInStlUidZZpznmdbIWL6cbn701IXti0BHlB
         MktA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798754837; x=1799359637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9mMW9kJDJsdB8HVgQx0Je1dU6yn60l3NC3uxambt6N4=;
        b=PffyHAkzHxa4VEieLDqGHzcpbOL6muGLRd6imF00uhhjxXl2xU54nftGk8eEaAxzHS
         Kyd0BNAJFEm8WeN60pydOjgwN2SsCTu71q1vL1KCGvRN3zz6BNCRw46kNfU3ddpgR4wK
         x5X/JQRCituBUIUD3Wl690e3xZ/w7htPa3/l3GZo+iULIhjDTK1iMQJ9MaxA9xIMV8CO
         h4FhCEom6eyOblHGDD1+9Ye4yuucIHpLVf5gmD2ltQgqqZxq4kewJ7153fi8tXlqnJ4Y
         KJiDBDXD64m6rSV2PUcVpaaOZdTHPc4pW7d5XzZBeUyw/CHpJJWiWI9FyXKGkx9ElSUY
         T6cQ==
X-Gm-Message-State: AB4q+uGe8EmhZaTxys1rVLgA5reGc3cff03z1PFGVJlb9FDX+GRyBEN8
	KArCc6ddjUgYT4EONM4Ku+e/ATZTCWVxb7GkIBuN+ckyPOHWQuh0j8Zr5yrFfaDzRT0pyajYzDK
	nxmMSEUAF0xTS2oswmhmOeJKlWyrTdLEpmTsQD0pixoN9Q2WjVGIa
X-Gm-Gg: AZFdTZfX0KHhPOi9LED8mCEGYsOSDxSXH6Adw2E8VsM7SlRDFe+dhy3kEzk7N8+rWB5
	KXuZx0wGjBiUSYN+IiQASX1QOGhvKNhHB0sA9KTfUNDKhek1RfGf73MxyIU3xkPltBXiexZcT/x
	CebTTLiTBWH8/b4w/5nIpTd8SZ8S/2UTnsbXlm0Ib2KJfYEl61ln+k8vXNgSlzugzF2/odLquvq
	G2Zl0nQ+5vY9ch3JVtoiOPoerNXvd4rhQ7x2NFHyLiC1NbC/J+6H4wF3wM6Bnwwshr4g57zcKM/
	eDC8apQEyRl46YIhTK/q7LuGNKXdo5xKLOSFaP7HpFmVid2VJ33DfrNMGDez8yWGTDIlaSbtdA/
	JZxYnp6AeP6pFMt75uBYa7NahMjn7IQ==
X-Received: by 2002:a17:90b:48c7:b0:3b8:adaf:3cbd with SMTP id 98e67ed59e1d1-3bbbb7d40cbmr16612708a91.37.1798754837407;
        Thu, 31 Dec 2026 14:07:17 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bbab8b4abcsm21841082a91.6.2026.12.31.14.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:07:17 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 89A7240576;
	Thu, 31 Dec 2026 15:07:16 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 86C70DC08EA; Thu, 31 Dec 2026 15:07:16 -0700 (MST)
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
Subject: [PATCH net v6 05/10] selftests: net: py: make the bkg() exit timeout configurable
Date: Thu, 31 Dec 2026 15:03:42 -0700
Message-ID: <20261231220634.2990932-6-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231220634.2990932-1-rjethwani@purestorage.com>
References: <20261231220634.2990932-1-rjethwani@purestorage.com>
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

Link recovery can exceed the 20-second default.

Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 tools/testing/selftests/net/lib/py/utils.py | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/lib/py/utils.py b/tools/testing/selftests/net/lib/py/utils.py
index b022a53cd26d..5cd798d569d7 100644
--- a/tools/testing/selftests/net/lib/py/utils.py
+++ b/tools/testing/selftests/net/lib/py/utils.py
@@ -240,11 +240,12 @@ class bkg(cmd):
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
         self.check_fail = fail
         self.expect_fail = expect_fail
@@ -260,10 +261,11 @@ class bkg(cmd):
         try:
             # Preserve the exception unless the command already exited.
             if ex_type is not None and self.proc.poll() is None:
-                self._reap(kill=False, timeout=20)
+                self._reap(kill=False, timeout=self.timeout)
                 return
             return self.process(terminate=self.terminate, fail=self.check_fail,
-                                expect_fail=self.expect_fail)
+                                expect_fail=self.expect_fail,
+                                timeout=self.timeout)
         except (subprocess.TimeoutExpired, KeyboardInterrupt, SystemExit):
             self._reap(kill=True, timeout=1)
             raise
-- 
2.50.1

