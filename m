Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785401;
	b=hPubBXg4mjvN3dyao7Pu7J+3sO7hIzoUqU9LXxJ1ZA+IE4x/bHpTbETxezdK8XsAebDt
	 ttalDftf10uh+DUmIukLVmwT0MpkJLKvCbi3Mhny0uWIKsDj7uOATnKE6TebYv43Tc1iL
	 hQNnZJha1d/TwmrgpCG5sLIPsjdyoWcoYipT2nITkD0EA9a+kjjyyAcsOrdFBpBIiUPYL
	 X3Neg9QFU9s1u3ticw1SbhhPDLMFFMCZMywa+NXK77TSuy/xAQDurj8NDp0wQnG6wPyjr
	 Ed5APSeTF/A2Gd++vTLCuu1Zdh/p/JtobwfI6XSuYVr1QajBtCCy7pQRtMM9Y1vzY9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=66pNkpc9lZPedCamc0HGYR3Wiu7CLY3vRPFd2LzfjZk=;
	b=bVUVfSrfZYekN7Vb0xgWgnilv5C/ZvM+YHObUeQwTePDKYVFwJRv5IidPVUOQLdeuZZX
	 YLU/HTTqoK4yR4Om8wNtqeoVwFld35s0moGjaenMAXkLLhJmb+S6OJng/2RXt5neB/6/0
	 KGXucC2y6LhVhfWWJRmzIHhUGkUy7UykLdBVG+KcZR2UQyRACOSkp8XYGIaXoOZ3IXWLi
	 k4GA0LAmU9cp9zO0cgzlo4+jvs1LMSH3Ja/Ek9iG8flVfpCOiIoIyNaVHNdYUt2bINrTt
	 GB2UhQ+pLvKAuSoFYy7EiQCgfKvwADVsYPLIXWn7pIHHXKSVaMA3t79Zp32IYAqOwMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=IADh8D0g;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BD5606A6AA
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6BD5606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=IADh8D0g
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so238234a91.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:03:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796785400; x=1797390200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=66pNkpc9lZPedCamc0HGYR3Wiu7CLY3vRPFd2LzfjZk=;
        b=IADh8D0gdj2WThI0J2PFykZ1uDl76M4+98bfPs05lbsfhxKBCT2wV5Oz5EMxx01xh+
         4YJaz4NmfE+oOklXYiEl6pg3FTjUZGWzdU0zJCMKWF1xSx2v4lEF/jZX0K/nVmkIKocE
         26nPbLFQhVrHr7R0ZKSPvlDyh1ChPYT1VPaS4z/ls/x5AF0EhrKOYf6mCz203jchnxFT
         EoLhvG5j+I7zuhORMd1yg/HvI2MZgcPBGyomVGAau5cbuR6ieA/LzM8ya/viJq4K+Wut
         nqkdSwCivemGH5J4mC23x9tuzQECKQe3yJ1cGp3rMoOZXGKCHD6gu9UASnuUV5/cj95m
         qO+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785400; x=1797390200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=66pNkpc9lZPedCamc0HGYR3Wiu7CLY3vRPFd2LzfjZk=;
        b=siilUxgXzpo7Y8F9YR8SWzbt4tOU4vBG8N4fGmNZN9kkAUTNxvFqpWqh7UMm1ojyqQ
         bqVnrZo3yomkhVDWrFWsoMne6tVUGh0njLQOfv224Yy9FF3Ca1Tjs8/HesUEcWq/CfIU
         e7AVrje3fPT+3WX4rqk8bP1rwxt145HbMK7O8GlGrfiDgenel+L3j5jetpBQFEXch37T
         3/v8W4gyHC9gfk94lS0QXagcIZjhYfiHFsHUnMJf8JiVf//U/ThEAOF4qYdHBKHvzagh
         3LmVXvF6hDZcuIf9KicrHSxskxJSml+jSgXMRxGQt198ovKmuHpC4Iebx6UoZNGB2YNw
         z1yg==
X-Gm-Message-State: AB4q+uGXtBll72bwZW+ew8jGwkNXtg+VnNJjnaq59H6rhuBAmOV7j7/s
	RMRH26GWogp8+HFbjp0J+EbyEFhK+vUCBQEj6yXw+N7g9bo5TksvzLHIIVajP2SYVslS0YsKPAM
	jm26X8lBoojnian8n+G7BnWrCOh03Lfd9pYpi
X-Gm-Gg: AZFdTZesjT/9AMrJBnr7u9vaf351XFkoFjn8cMSt5d5KAr8dW7d/5X0LzToK8LRvqdx
	h4pKFu0oe5+S07pdAC/DkpnJaA8UHuLhyosYUdprYkxEAeDYGfdxLgetLHLp07RXqL0te+wH+ee
	itN597wcRxk7X2E1PSJxSQ3exc8DqpdV1uDlAJJ6HoI2MOtC4wGQvsSslcOgdNDW87JFZEFXGlk
	AMnZmiicNCUufKjPVAWE6UgpIM3kb2IC4uG+H2lGTUO9lojeLdlabcrEqyxpGGmxurJnzHlsphn
	EgbIbaVo1gkQUD7aoHx0ePnR7nvDHQEqGjYHkaJTPEY+NtRaUQPJZFq2nCyj4KYJ6EuCAN+8p+s
	0Ytvl4jn8BG7wLOccjHS324JeBU7g6ogdmV0=
X-Received: by 2002:a17:90b:1812:b0:3a0:b312:1fbe with SMTP id 98e67ed59e1d1-3b86f6ce77amr1660326a91.23.1796785400242;
        Tue, 08 Dec 2026 19:03:20 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([208.88.159.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b87321e140sm295778a91.5.2026.12.08.19.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:03:20 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [10.17.2.234])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 784FF4012F;
	Tue,  8 Dec 2026 20:03:19 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 75916DCE148; Tue,  8 Dec 2026 20:03:19 -0700 (MST)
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
Subject: [PATCH net v4 5/7] selftests: net: py: add a timeout argument to bkg()
Date: Tue,  8 Dec 2026 20:01:15 -0700
Message-ID: <20261209030310.1207320-6-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209030310.1207320-1-rjethwani@purestorage.com>
References: <20261209030310.1207320-1-rjethwani@purestorage.com>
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
 tools/testing/selftests/net/lib/py/utils.py | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/lib/py/utils.py b/tools/testing/selftests/net/lib/py/utils.py
index fde640bb903d..ecdd10df3e00 100644
--- a/tools/testing/selftests/net/lib/py/utils.py
+++ b/tools/testing/selftests/net/lib/py/utils.py
@@ -239,11 +239,12 @@ class bkg(cmd):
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
@@ -263,7 +264,8 @@ class bkg(cmd):
         if self.proc.poll() is None:
             terminate = terminate or (self._exit_wait and ex_type is not None)
         return self.process(terminate=terminate, fail=self.check_fail,
-                            expect_fail=self.expect_fail)
+                            expect_fail=self.expect_fail,
+                            timeout=self.timeout)
 
 
 GLOBAL_DEFER_QUEUE = []
-- 
2.50.1

