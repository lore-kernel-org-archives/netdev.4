Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765519;
	b=Rj/SbfYdJ/IqAMrOlXcIIngCGucQPRf4XnVEHDxljjgF/TSLyybOsF9GUOx9hMZSPfLv
	 CAz2fBS6UtPjvhV8SuHNS37u1R2GrHiCftp94Pu6zK0lJcAzNa3WUnkzq1NrtFj96vTZx
	 tp9SVY+aWx2hiNYaZi1qn9Q8DMEmWzV3kGlSnw3UpPcP4/JGoWFu1/CgFLh6E9a4TX2Gl
	 vjxDtxj+nE0I0ekVhskHkUaqA0ivA388KEkHljAsXW6yVq0QEjSpY96x18Zs21oZd6mbL
	 SUIh83pWhzMirJOguYfGSGXCSAjGiwNlfiKJQ5gnj9Ksd5sMW/R1vWl4NPOdfauZL1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XLOORmkITl7eH+rifgvNGB1Few4hjlURvHmXK8usK1s=;
	b=QV4r7TZ29I2eblfn900jI1d2VSUAnUyS8P4BAvsX1qpStrjUqD//DUssc6SXl0010vjX
	 YhYWKF4kGxcnAouUK8K/22XQV7fJcviz2EwhHkqZ1E0CO4g1Gz3FIhOu7BHZQUjSYbxMX
	 RIkLgGBl4GsPAHELE2DAvknU90Y+21CspNMaEU+qZ5LwqqiE8fPtJXi4CbjCDxZBjSwj2
	 k9Zc6iR/3qwxXgA0u2bkQG4/OGgjGSsFsjLu1o/Q07KLkHEaSO3hzuAltX+WmbO1/U4BY
	 ARnDM15SyELbfNi9sdzxYZ5H23ga/2Z7ChevipgEl05+rJBrMqylyOYmzFHSE8N5Yzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=TAXfMbFq;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF4C606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 21:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF4C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=TAXfMbFq
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so361876c88.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 13:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796765518; x=1797370318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XLOORmkITl7eH+rifgvNGB1Few4hjlURvHmXK8usK1s=;
        b=TAXfMbFqFwn+81y5OKM9VkyiquE3HLPZhB/X2DDwFktL+xxuLaXQOn2MtDrBMNOUoF
         9QvpXp9cHdEO9EfNe6ew5k/4UI6pqrelOFmc+pxFXVn+3njdQ6fLVhkzQNDG5kNSvLly
         BV4HjYVfw91YD+1Q3T73GRfVJvoDCL6eRBYbBbPAmXI6aMNV0hTVvTtrkRaTz1zqeJfZ
         HnsURt8nWCUX3pRS/3tuy3KogZnf1swVzI0XrSNh4N7lf8VkHl4Yx+5rcmfkkpALLmM6
         5ZZ5J7lWEqL5byBlVL9gOVQTTpZXLzd2zS/KcIL7PpZAqi7UhBeawrClB/6MHHsQ1qgE
         yw2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765518; x=1797370318;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XLOORmkITl7eH+rifgvNGB1Few4hjlURvHmXK8usK1s=;
        b=tOtczuO04EMAR/bvjb2xp8uyKsD2Jh3AZpYiu87Xr9/o/YbYks4vU7C3fO5WTlM4uH
         BvhfQ4G04oko4eLtC5f8hpHcLtL1tGLEoEj28gMQj4jR5oo05xdtfTseElFgXccZpF4h
         YoRafhN1BT+UB7Z+2bbyrINIJceJAHXw5t0e8Sdsm6yaXG0Gs0sXKt7F7KLQlJiaaQ6A
         cB+Wduk0AZnkyIx+SqxmkchquxoQRKPj0Tz2ZUiPrBn40Yx0Xq4XdS6QpYA7AUpM0xBo
         G/YP9LHUTRfXELn9Pexl7wB8t7n6kPHv2cvDAcF+/DXgh3HBaV+sTJqrxnrtPXxwdYJi
         3GWw==
X-Forwarded-Encrypted: i=1; AL+hErFCNX66vi5kvQtGx6xWndW41P9KZVg/Zjd0P+PbsU1xeKEsYjKh04CkWQxiGA9cn/gMfzxuCww=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CUc/5iaCBSv7mlICg4NFTvf8Rlmwa3zBPMtvvdHkD+EnTI1ba
	coJOVwQ6vXtMATmavZPa36fUZqaJK05SJlz6956w53ckMjY/XfkA2+zxkY/eHiDN+w2CsFRS6zA
	g/8iIeZ7+wmnXfQ==
X-Gm-Gg: AZFdTZdBf646D/b+o6r5/7/MEkn6Dv9khsUCZn2puIfQ5OeZBcpo4YJY6LJxO3V3Isy
	9yrt3laHLkBTuNZDk0eR2axldSdE6p8yh0o3TCRiLlWTlqWNRPsHeqlcCROgJ0hd+Ukh1ogYESN
	FH2ZcQdloULNMUZOcoQ29VplVEqKVzzvV40/wKAfvjYKqOwrWkMzAKLBCnf1dh9V0Y7fwI8TKZt
	chg51s1O6S4fOPzCLhyCt6S9L90nMGsAmEKf41bnUQFiYEXx0CU7heoYHl/FcZlt08zJktj/bqO
	AU05kRlqZ2Y1KoW2/g7fndAPOYlpoeCzKmmOgzm2XbZXFjEOIBR954hoA7qpO/Va46NJLCyqwcp
	F9nO8szXhJwxE9tf5HXNSAGAn1p+SpjcNBDMQM5ZyKOpQS/sG9RU8Jgsxmm9JpX/xlSV1z4MdE5
	ghUXFNmRwuI0hhC3JQ7uKu9SxdbxiRy4z157PKQm/TgM4W49aPkpgyooXbAvvYHM0cXkEjKExbf
	tj0IYcIPYaqHN7B1cC72wzrICpHNTOARt8KuWnbnq7LEtiNQJKgYJjd6WoG/xpe0vKlhTnLv9QX
	kSHqcpgJbofK2GDNTdo/S5BwybFs/O/O8Gjm7keSM08w1+WlRRxIPjpqwTeUL86tP2+jW9Dtmwu
	Z5snsSEWcySAoRB3CQs/7ICBDJ4Iv59+3wZHBDt9w4S0NeUWvOddodVUi3Apnv3vuC6Arwm3hUG
	Vs21dxWh3nwAJpZopoxQ==
X-Received: by 2002:a05:701b:4510:10b0:1b3:aa92:b183 with SMTP id a92af1059eb24-1b5fe82f598mr361871c88.15.1796765517398;
        Tue, 08 Dec 2026 13:31:57 -0800 (PST)
Received: from gx81.tail3ecf1.ts.net ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm1483147c88.10.2026.12.08.13.31.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:31:57 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: sgarzare@redhat.com
Cc: bobbyeshleman@meta.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	arseny.krasnov@kaspersky.com,
	yudai@ikotaslabs.com,
	satoki@ikotaslabs.com
Subject: [PATCH net 0/2] vsock: clamp SIOCINQ count to INT_MAX and add regression test
Date: Wed,  9 Dec 2026 06:31:51 +0900
Message-ID: <cover.1796693971.git.ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.0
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

This two-patch follow-up adds an SIOCINQ ioctl fix and a default
vsock_test regression test for large SOCK_STREAM receive queues.

Patch 1 clamps the SIOCINQ output count to INT_MAX. It does not depend
on the earlier patch.

Patch 2 adds a default SOCK_STREAM loopback test that queues INT_MAX + 2
bytes on one connection to exercise both receive readiness (MSG_PEEK)
and SIOCINQ. Passing requires both Patch 1 and the previously posted
SOCK_STREAM receive readiness fix:

https://lore.kernel.org/netdev/CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com/

The test checks MemAvailable and visible memory-cgroup headroom and
skips cleanly if at least 3 GiB of headroom cannot be confirmed or if
vsock_loopback is unavailable.

Tested in QEMU/KVM on x86-64 on top of net (8c702ac3974b), loopback only
(not remote transports). In a 6 GiB VM, the test failed with neither
fix, caught each bug independently with only the earlier STREAM fix or
only Patch 1 applied, and passed with both. It skipped cleanly in a
512 MiB VM, and both peers skipped cleanly in a 6 GiB VM with
vsock_loopback disabled.

Codex assisted with implementation and VM testing, and Gemini helped
draft this cover letter.

Thanks,
Ryosuke

Ryosuke Iwahashi (2):
  vsock: clamp SIOCINQ count to INT_MAX
  vsock/test: add test for SOCK_STREAM queues over INT_MAX

 net/vmw_vsock/af_vsock.c                     |   4 +-
 tools/testing/vsock/Makefile                 |   2 +-
 tools/testing/vsock/util.c                   |   5 +
 tools/testing/vsock/util.h                   |   2 +
 tools/testing/vsock/vsock_test.c             |   5 +
 tools/testing/vsock/vsock_test_large_queue.c | 375 +++++++++++++++++++
 tools/testing/vsock/vsock_test_large_queue.h |  11 +
 7 files changed, 401 insertions(+), 3 deletions(-)
 create mode 100644 tools/testing/vsock/vsock_test_large_queue.c
 create mode 100644 tools/testing/vsock/vsock_test_large_queue.h


base-commit: 8c702ac3974bb6a9e92af393f0e087324631c12e
prerequisite-patch-id: bbe4ffad918fcf0a821cac323ae74ce7ab884442
