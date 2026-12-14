Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797267202;
	b=pHrPAJ+r3hHkUxK0Mpm2pezK1ce429olQNS8It73ip46ZV+DZNUKZ9n9PT+EVxDDROix
	 cIaetRr0SZ7jS6eU59GPa/LuC9OVajKxer0jEzzkDaQg3ScHVtjV2DTbZxxednKG7RiuS
	 hc4cBrAUH6TEaDpiilIWNkJIAwBCF6LxGxgUBcG9vD5/Twt8DSrNkiDy8eXiY2tvzMVPQ
	 dppsU1X1J5iuZLI04rJU8QOMIrco3gwXpV06SOj5A8MSyGG0swfcMqAHqoPl9gwo3nKqR
	 y2Ep6ShAyjym1uKkdReNZh/yE8M2fVtSaW1PHokXR8yVKcLvWyxwMTDE62lChy9r8dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267202;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UdZF4oPE9lA/pPD8bTfmHxHI95a5A7o0HujlIaajimI=;
	b=3WrwtvRKYxlwp+lcBw9xe9d9ueY5HBBfe7alP7pyFXZdYduaajWH5N9PWe8l5COc2L1s
	 JVE9nZUmtG1B4VFg0adM9bz2EjZUW4P0Q7u1I3bcWlUk9aknnCxr0THz38dLFBhsPO/NL
	 xIj8z+EGByaLLpal3tNkDPZlogRGnA+lHJU1Mf2nIJ2X3ubc2O/WFh6mt7MMnSjgsUsXQ
	 LO6Ar0d5q02e8ZW46a+yk9tm5YZLHaPi3BzXlujEeZXQNstum9d7v+doFkQpzgNtfWUyB
	 NOvjlM8rxND4LuJOT2JvqQrVxrgQyzmX5LEYVYJB1O/7Iy3QzWCZqypa0dJ+FPwnfmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHVZQ32W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F95B606A32D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHVZQ32W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797267201;
	b=XyLAUVzzLHQA90JP55/msfYScjb8RTrJJndMPIge9T+t0pxlojn0Ood2SkD6cPSCztkL
	 lPffBPK7C/esOs7Qa2Q83A674xYYWuo7b5gQXrTo8GiXxhLM/3jsVero8ShrPz2DWHFBg
	 f3IhBFDyzl7m+TXQaocxcsLaGzlbYJb4k/mE/wnoGmTbtsY1XAcdQQxs7HHjyV64Ajdz3
	 2V6l4lRnfY6UjnANbe6Z6XoRtkif3tvwMYRETdaIZnYjACjaTmLoxx326dXuoTxmtFY/F
	 CDh57alBIwA3Z6bA3+1v5jgvAAOawpmiVtcUnc80hngwTmGdDSr6H5kqDE32JX7OUOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797267201;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UdZF4oPE9lA/pPD8bTfmHxHI95a5A7o0HujlIaajimI=;
	b=j11ZNDvx6owzpyLQx4lWTfa7S7Fmen4caxQp4EKvBtBh/XjbwU8OBRs/ahnz2Zk5hjFu
	 QhJdkDeRY9gY/pMYU8l/+oKcXEoJpP4zjrXaGs0Q6VwHIlVW1hYaXoh3+1comzqpVxady
	 uZRqU8S5mEdX6Sv96mtd3m+BRmPKMaY0n4Yq67eejDlxY2jmr99I6Ge1TzkUDPw5yu/t0
	 RM2HpoC3IvVej+6V1YxUGn54CWIFXZlvLKF1ZhqIBOe94OjUMZ/HdCIYLGCnZvKBjhKTp
	 Qo231VgBOvDA6UPW4ojq9hVHZhgVV1r/Dd40ef7r1qTOy8C9Ph0T1sgJLlq2Y+7bkdQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 615C51F01568;
	Mon, 14 Dec 2026 16:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267201;
	bh=UdZF4oPE9lA/pPD8bTfmHxHI95a5A7o0HujlIaajimI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hHVZQ32W/1wvQuW/cEYrXvN/QQZsaXJYMtwQfGREeP4zI/GKLQgCUy3JUmbYx7Pdi
	 rCAtkPYdBYRYfqTOBzNECRp54aaqvPMs7LU4c0NhO1MmA2RRVvbW/m6tdptOrNu/wM
	 6wzxhZGzzKyFmQZLg4ZEa5WtNpbtgp47UN8qwiOAyyr315F2Yr4d4NytdI6YWp1K3A
	 vbaihr+eaDZUI4bVCTLhYScZqfeqyZV9lhZHFWKnY3huVTfj9N92aBK7VHMZkROn6e
	 IY2gcqtFklgnLUEXAkSnAZAeM1oCqZmogBSPgBNbZq+bfjioJLBQ7jdR95oPUmw35n
	 gMJRucaM1ZPSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EAA2753C5A;
	Mon, 14 Dec 2026 16:53:20 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Mon, 14 Dec 2026 17:53:18 +0100
Subject: [PATCH net-next v2 1/2] net: mctp: test: take mctp_dev references
 with mctp_dev_hold()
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
Message-Id: <20261214-net-mctp-test-fixes-v2-1-68d602869395@microsoft.com>
References: <20261214-net-mctp-test-fixes-v2-0-68d602869395@microsoft.com>
In-Reply-To: <20261214-net-mctp-test-fixes-v2-0-68d602869395@microsoft.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 netdev@vger.kernel.org, Felix Marti <felixmarti@microsoft.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797267199; l=2559;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=AMPU94QnEcgK9gIpxzVA/Vw9uasxourI+JHMYnRXCIk=;
 b=be4anzrbYWvAphfyHxHAscebpBlZtxln5LWGZHllsiRYCPi5A4uafH7e1UhSxx+0pQUJ2nMuL
 7lHxFZrnDU6BqgBouETl9UnmT2byKSbi9BuBOwG7KlwOZSRUg9IzTjo
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com
Content-Transfer-Encoding: 7bit

From: Felix Marti <felixmarti@microsoft.com>

mctp_test_dst_setup() and mctp_test_route_gw_output() take a reference
on a test device's mctp_dev by calling __mctp_dev_get(). They do this
without holding rcu_read_lock(), which __mctp_dev_get() requires. With
CONFIG_PROVE_LOCKING, the first test that uses the helper triggers:

  WARNING: suspicious RCU usage
  net/mctp/device.c:32 suspicious rcu_dereference_check() usage!
  ...
   __mctp_dev_get from mctp_test_dst_setup+0x64/0x110
   mctp_test_dst_setup from __mctp_route_test_init+0xbc/0x240

Both callers reach the same rcu_dereference() in __mctp_dev_get(). Once
the first caller triggers the warning, that site does not report the
gateway caller separately.

The test fixture already owns a reference to dev->mdev, so no lookup is
needed. Take the destination's reference directly with
mctp_dev_hold(); mctp_dst_release() is unchanged.

Found while running the MCTP KUnit tests with PROVE_LOCKING for an
unrelated series. On net-next, all 95 MCTP KUnit tests passed without
an RCU warning on ARM with PROVE_LOCKING and on UML with KASAN and
PROVE_LOCKING. Reverting either change alone on ARM restored the
warning at that caller; all 95 tests still passed. GitHub Copilot
helped draft the code and changelog, and I reviewed them.

Fixes: 269936db5eb3 ("net: mctp: separate routing database from routing operations")
Fixes: 48e1736e5dc1 ("net: mctp: test: Add tests for gateway routes")
Reviewed-by: Jeremy Kerr <jk@codeconstruct.com.au>
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 net/mctp/test/route-test.c | 2 +-
 net/mctp/test/utils.c      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/mctp/test/route-test.c b/net/mctp/test/route-test.c
index 6864dc732671..d0bd5247e543 100644
--- a/net/mctp/test/route-test.c
+++ b/net/mctp/test/route-test.c
@@ -1372,7 +1372,7 @@ static void mctp_test_route_gw_output(struct kunit *test)
 	dev->ndev->header_ops = &ops;
 
 	dst.dev = dev->mdev;
-	__mctp_dev_get(dst.dev->dev);
+	mctp_dev_hold(dst.dev);
 	dst.mtu = 68;
 	dst.nexthop = 9;
 
diff --git a/net/mctp/test/utils.c b/net/mctp/test/utils.c
index 6b131084a249..9c05660646d4 100644
--- a/net/mctp/test/utils.c
+++ b/net/mctp/test/utils.c
@@ -198,7 +198,7 @@ void mctp_test_dst_setup(struct kunit *test, struct mctp_dst *dst,
 	memset(dst, 0, sizeof(*dst));
 
 	dst->dev = dev->mdev;
-	__mctp_dev_get(dst->dev->dev);
+	mctp_dev_hold(dst->dev);
 	dst->mtu = mtu;
 	dst->output = mctp_test_dst_output;
 	dst->saddr = MCTP_ADDR_NULL;

-- 
Git-157)


