Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797267202;
	b=yFACXZxK/tDbG8Qxdaw6AJOrDN2z9Z2Z8nuxuLBrr7B9Ptzkva9I/kjuZfYPOj57Wxpj
	 UD60Rw3eLfPtZl1ZGDXv/0uYqYeNgz9Th208vaIEMplpiCYCXGrMojByQ4iaJ83iISK/d
	 aT1ZVvhkKEn7YiiquuwPNBRHmQozHylo6Jj3M0dlatppZ104UrdS3wqv96u4Rk7onutsF
	 tl2z0hplRBohfJ7EBV3P54fSx6G0ybETa1zUYuYcR9uC+KiHlwFDHjJhJ6oRsWsTYPqZK
	 eWyq3TUiELiyrznc6kwYfA0uGrDKVILcpqNEAQeL5Abgzb0YuTGN8o3cAct/pgPlA0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267202;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ej2/yDrOK2dzXc7NI4+Y1a/6g7FehQIwifel+vqvb0g=;
	b=T1+A4s6r+YnGtGvpdqSrm2bdHLaVbfQ+A/LZnc90NG9Vkxke5cDFo+AG9kPOJX5PFG6/
	 5ChnOqqILqJ1/6JkKNDbuRgis0+AcJddS1TrdMl2r4KcsfCwcnw/hmQyA0k+6cu4HkCQn
	 wCBi22AHxzeJMWMr1feDEzstFSljzXNgQl03L7UvzK2wEgAe5jhZZ2lQkpuO2bJ9SD7M0
	 Ln8KzdiZXm6e58cneDoFTXUDH3OJTTwusHvhBI/U+ngGTJTg04rQXGnl5nqLdxboPcC5b
	 aBFxe1APBafmuSYeTyXDOk7zNG5F9QYSrwtHbA05jxowOFRP+4R3eku2Dj8nmeHOgsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ah8sxZdA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F624606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ah8sxZdA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797267201;
	b=Xh7tBXsWm3xuo0ylegsOQ4hCu8SQM8BGwbMy4x9tW9p8em/b0n2FKg9UpuVikBjGq6n1
	 iQKbVr9gptmQXAedaYqmSpMG5AgZLduY6hEN0vMZqsu0x7z2n4Hnaq7it4dHCDGK6uMS4
	 JBbZFNp9Vm+dQob7z4EtNagDlogqio8sKiBwZNftk72NiXD+3P91gO0oUy7HTrv9QTgan
	 UUf119SkPM0CsSJzkf3ZASlTamNV2BKGMyWSTClwD1g/Wv3Acjd/EtpKUOuj2q9++qx9I
	 H7a5VCAaVuwfU1VjYLjFZO9M7klu8WIXqYfsVAPX06dT+EOCubLw5DIKXW6XYCP2MeA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797267201;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ej2/yDrOK2dzXc7NI4+Y1a/6g7FehQIwifel+vqvb0g=;
	b=URDh+caGR46eVaME0wjJklCzdzQOHPibzYXPp32Wb7TNvefE1X+TGmJaoZY+3mhvMIs0
	 33WmToYPAWm9/AUP/aNLaO/o9CxuIrUx7Ojc16lz5lwMawHm7xR3D1rmtH+7txGwU4PCu
	 rfFppYfK2qW1Y/oyWaYTKcH/yvj1PeIYpyOYVceJU9E0jPXw9t8XiBXP+mxBW3UoELo1z
	 iuy9ya7bA4kP+4Sdt42UZTybZuHVYzSuo4vvUCv7WwR7JkoB3bn+0YPG4FdlYYVriXqbu
	 2sb4FV60yJv1oU1PEXHPVcEB55pZpTy2p2LadUazWTC+YLKVTutZC+g5LmGwNOSVZFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2B89C1F01566;
	Mon, 14 Dec 2026 16:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267201;
	bh=ej2/yDrOK2dzXc7NI4+Y1a/6g7FehQIwifel+vqvb0g=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ah8sxZdABtQQpRV4T7Youp0Pai0AWDOjcFHcQq7dX6vBeYuojCnURSVfG93wd3fiK
	 LHI3ok0eR2vqa/mxmdPDyjylTfgtXiy/ojwwZ9HVDss0O0TEL7i2WM/xJ9+eatKJLF
	 kgpGxSIaUKxMJpPjbLuGTsdLQ63LqYPEwZH9gOT/x9WhZmealyFq55K6DD8AUKXEoO
	 748x+KPvFlBHXi2YsxJ0srspR12NwD+H52OD+drX6HSWrhtMV9qNfbsASnWg45VMRy
	 NO7Bc3BInGjPw11Y97ccQoDmNIn5/OkhWRuKUzzuuVJXkTR0OD7IGRJUFlONb581j8
	 2zd3v7pmda4QA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B654953C2B;
	Mon, 14 Dec 2026 16:53:20 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Subject: [PATCH net-next v2 0/2] net: mctp: test: fix RCU usage and gateway
 test teardown
Date: Mon, 14 Dec 2026 17:53:17 +0100
Message-Id: <20261214-net-mctp-test-fixes-v2-0-68d602869395@microsoft.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/32OwQ6CMBBEf4Xs2TW0qIgn/8Nw0GUrNYGS7kowh
 H+34N3jZObNzAzC0bPAJZsh8ujFhz4Ju8uA2nv/ZPRN0mBzezLWFNizYkc6oLIoOj+xoHFEVXP
 IXXmsIJFD5M1I4A1WoOdJof458n68mHQtXbOtFw3xsx0YzUb83RoN5liyIUN0LtkW185TDBKc7
 il0UC/L8gXlYk5C1gAAAA==
X-Change-ID: 20261213-net-mctp-test-fixes-1fcc9d40f759
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 netdev@vger.kernel.org, Felix Marti <felixmarti@microsoft.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797267199; l=2529;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=CVVHSdl7ld6tV4Q0ZoKCObSTpHUuWwebVW+xRMcwWhc=;
 b=s3XQsc+K6U0HX9NaqrWMZ154kXvTptlcj8Lvh5pK+iXm94dM2IVByDU+s1mva0WT425cP1Qku
 owTRranCEQfBroKk+vhJiX5G++5hoG/j19IVv+T6T122pS1AHXwhY81
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com

Two fixes for the MCTP KUnit tests.

Patch 1 fixes a "suspicious RCU usage" warning seen when the route
tests first run with PROVE_LOCKING. Two test paths call
__mctp_dev_get() without rcu_read_lock(), only to take a reference on an
mctp_dev that the test already owns; they now use mctp_dev_hold().

Patch 2 fixes teardown of the gateway output test. The test never
destroyed its device, which kept header_ops pointing at the test's
stack after it returned. It also listed a stack-allocated neighbour on
the global list without neigh_lock.

Testing, on net-next:
- MCTP KUnit: 95/95 on ARM with PROVE_LOCKING and on UML with KASAN and
  PROVE_LOCKING, both with NET_DEV_REFCNT_TRACKER. Neither run reported
  an RCU warning, lockdep splat or KASAN error.
- Without the series, the ARM run reports the RCU warning from
  mctp_test_dst_setup(). Reverting either half of patch 1 alone brings
  the warning back at that caller.
- A temporary KUnit case run after the gateway test counted the
  registered mctptest netdevs: 1 without patch 2, 0 with it.
- GCC and Clang W=1 builds of net/mctp after each patch, and sparse
  (C=2) on net/mctp: no diagnostics.

GitHub Copilot helped draft both patches and this cover letter, and I
reviewed them.

---
Changes in v2:
- Retargeted to net-next (Jeremy).
- Added Jeremy's Reviewed-by to patch 1.
- Patch 2, reworked following Jeremy's review:
  - Destroy the device through a KUnit action, so the skb allocation
    check is a plain KUNIT_ASSERT_NOT_NULL().
  - Allocate the neighbour from the heap and add it under neigh_lock;
    device unregister removes and frees it. neigh_lock is no longer
    held across mctp_dst_output().
  - Keep KUNIT_EXPECT_EQ() next to the mctp_dst_output() call it checks.
  - Keep the skb_push() assertion in the header_ops callback.
  - Make the header_ops static, and drop the comment about the stack
    header_ops.
- v1: https://lore.kernel.org/r/20261213-net-mctp-test-fixes-v1-0-7e1c1cc87e23@microsoft.com

---
Felix Marti (2):
      net: mctp: test: take mctp_dev references with mctp_dev_hold()
      net: mctp: test: fix gateway output test teardown

 net/mctp/test/route-test.c | 65 ++++++++++++++++++++++++++++++----------------
 net/mctp/test/utils.c      |  2 +-
 2 files changed, 44 insertions(+), 23 deletions(-)
---
base-commit: 5522001ea087422dccd05018e1b7ec9dc1060cd7
change-id: 20261213-net-mctp-test-fixes-1fcc9d40f759

Best regards,
--  
Felix Marti <felixmarti@microsoft.com>


