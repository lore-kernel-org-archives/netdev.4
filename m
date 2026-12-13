Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797164516;
	b=GXPahdbuxNSf+RnJ9i1CnEK5sZJrniLr/2V9t+wcD8SRlfI9paOAxFxPMPoPwvq6DlOJ
	 vFXj/EBkrSRBLTJ7iMFwjW0TxZk+KKq+empMMfd+NhBYY1IO5CFgBuwRF20VhhUyUw68G
	 ntq9WkMbiHpFSNn6Umz21EtMSDU8nTb5l4a/GpXEqrPu4HEdtQzsCfAHMubeLTMgdTDqX
	 9XLEKjRyagMmbU5KclVwmka1n7NHcnJfvl2a0HBNc5sX7IgNF1FrLUfLTS+5vIQzUwPe0
	 D4q6EPiSCPJ72kJUz+9JTiA2f/FHwbFIvaU6PQW7vpnUYCrBwZynx6ydizEuUynveqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164516;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=edZ08HmRZmaR/PqYYHpYltFDvWUbph3RCdJti68m/fs=;
	b=yOqqfoOOBf606gUPbWLlk8EojI/HUn7sq2vXCfZ1NQ8eVu/4eFT3Ugy17+aaMH+laTVL
	 v7sOuStPC1/fvsM4Ge//zcDrnt58utqCvput2aP3QJ9Gmdk1r9LXzIqPra3v2Ua8hRy1x
	 /PhRNUu+s1KWJUn7cDyppkmdozONEJ1hAkKiXk0xO4ZdvxsZ9cNJwlf4cyQX0K+0skLSX
	 m5yrsOcBV2wvr+P1fAuKlpdHR6X25a5IzhuM0UvXnM9iguCtIzITmjLzOFVRImi/zFG+T
	 4x+DgKnVkdHSQSvN2u+JtudpMHypB+G2x3ipnPjH8kKOR8vQ1qHP5T+wG6AOja5srXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ae3IZSHl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44582606A32E
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 12:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ae3IZSHl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797164516;
	b=L/P239sF1IHVoko2gRwO+04M4ZE7SBWieqN3TSAnOpBbGsvyI/XQMhYzFQdMzgQOhFNh
	 ACIe0ZfvXBBTqMNTSTgQNc4ufTqMT+Kg47XWnNoN9Wr3MwdKc92+H1RkMP2e1Tx6wkkAv
	 mWaX0vqIW2d30Ea3Vtxl6bAyomYrGMb1apTaUP2r6ypKRzX+U1TAKVgAl9MRZ84avnhRz
	 UIviebBdlg+jrWzCLq8r+8F/j7WBaI8UDtyeL+M0W3zP325o81Ejgs6TCk2Ok9zDqlKK0
	 FKqHmzkloYZxtP/NBt0++3uOeXtJ7RFLWyzPvbiWcl5ca5wm3sOjYfixCvzGavTvg0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797164516;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=edZ08HmRZmaR/PqYYHpYltFDvWUbph3RCdJti68m/fs=;
	b=kLGI1kn1IaR7tXY/xh7hGXR8B1HvIYOnLaTlzfjD6HaZuLR5QWqcDBeyAzUHxcXByT2X
	 qwyiHgNOcDxW9XtEMd6aECsqy2LIMYjCWeyjHx4AAwokpl1YGQZY+C6bSYawbJ0mQpIuY
	 OIvLW5Qrj2aQK5v+TqCBgSvapyUCRarXcQhwc1InYBFBJKlnmypGx3lLH2z2ciy2PQNNO
	 1S/Ee+6uYuE7ITics1ZZcTRY6vmXRFkR2u+rqnVBr/DB46OixZUN68mr+OOg/sAVNEnb3
	 IidILTAnlQPtecTeYRem5RPA8cRdO4pf9KkkHJHXVnFfFyI/jCCCB4e/kVqTfRNe4Bw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 89F4C1F01562;
	Sun, 13 Dec 2026 12:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797164516;
	bh=edZ08HmRZmaR/PqYYHpYltFDvWUbph3RCdJti68m/fs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ae3IZSHlR+wa2HlXHm10D145E2XcafWRmE00PE90ZM5vLDKOG1A8UtUBY2WfPOLE6
	 6IFrtstQmEhWEjfcpEv/TD/zQdy5qctXqJCT4JIkhGKf/CrPizfxAXvGyX1OVPNqtG
	 duQ8G5N0j9QOb7Vs7x5kKFCr7lLF1bnZkRUTbULuD0bnrd5Z7hv6MJdwg1Hdn3Fwof
	 fvKi5T0BAeYL+GDYQDWGX2mz56iTm97rXlwYLYh7evKjlOzNW+B0n89CepN0l+R04W
	 gkY9dBr4o1qdsOF4O4pWRboIjIYG645FqDhaGc0iq6d94pn4GpM/alIn/0XyV19ehG
	 +9FkCdrtHcQ4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1D4B2534A4;
	Sun, 13 Dec 2026 12:21:55 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sun, 13 Dec 2026 13:21:53 +0100
Subject: [PATCH net 1/2] net: mctp: test: take mctp_dev references with
 mctp_dev_hold()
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
Message-Id: <20261213-net-mctp-test-fixes-v1-1-7e1c1cc87e23@microsoft.com>
References: <20261213-net-mctp-test-fixes-v1-0-7e1c1cc87e23@microsoft.com>
In-Reply-To: <20261213-net-mctp-test-fixes-v1-0-7e1c1cc87e23@microsoft.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 netdev@vger.kernel.org, Felix Marti <felixmarti@microsoft.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797164514; l=2498;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=AlRvC90TVceTeZKFMg+UijKaBU6v1fvDJxEuojWugik=;
 b=mn3Q7yXAMPE69pGOtDVgC8GTyR8GBa99U9S9sVCgu0ynqVaQhyuHKuD1AsWMlO5Sky/2u9Ja/
 txtQkwwBsIlAZ4DHDAeAB4o9wBVJvCx/RzfoA1VxZQ+57vs9Orqo9wb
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
   mctp_test_dst_setup from mctp_test_fragment+0xb4/0x6a0

Both callers reach the same rcu_dereference() in __mctp_dev_get(). Once
the first caller triggers the warning, that site does not report the
gateway caller separately.

The test fixture already owns a reference to dev->mdev, so no lookup is
needed. Take the destination's reference directly with
mctp_dev_hold(); mctp_dst_release() is unchanged.

Found while running the MCTP KUnit tests with PROVE_LOCKING for an
unrelated series. On net, all 94 MCTP KUnit tests passed without an RCU
warning on ARM with PROVE_LOCKING and on UML with KASAN and
PROVE_LOCKING. Reverting either change alone on ARM restored the
warning at that caller; all 94 tests still passed. GitHub Copilot
helped draft the code and changelog, and I reviewed them.

Fixes: 269936db5eb3 ("net: mctp: separate routing database from routing operations")
Fixes: 48e1736e5dc1 ("net: mctp: test: Add tests for gateway routes")
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 net/mctp/test/route-test.c | 2 +-
 net/mctp/test/utils.c      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/mctp/test/route-test.c b/net/mctp/test/route-test.c
index f05f75bf93e0..105ff847547a 100644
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


