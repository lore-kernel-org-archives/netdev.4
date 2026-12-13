Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797164516;
	b=KIOy1QQDutEvqmnlrltxeHCqLdSBHE+82WH8o5Z8GJaxK5mz7IVg+kYziGxL0tHqQk5b
	 qS96wG4TyFp5LxreJZYs0r4aqzbs7VcKOm3vsjU10mEMfDSOHuyEQaYoVlMQ0uIbAD9/c
	 04vivxhXowwpGvUGzGNapsX6JwjruPah2yEQUGpijR8KeHU0OGD7e1FF2rOVHcG0LBE2H
	 FSaKTCGx/4mwSDfDZxhUAyiv4gIlMshCwRlG9C7d34iKpL2oNxWXSfMPBiIDVcgv5WwP/
	 FisqEvGRb7v6AXrPJT8AnWF3RaXRiJR7ekxKJvh9tkrjXwyP6qzQ237U91409AVZouA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164516;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=EJjqFm45EbnJqwcIYhaaMsquzf3Chw7bJKq67WDkT64=;
	b=wI1tyaRMezb2ZSvW0p29eNrGMHSlRPdMzQ2sISXYADpzCVYx+cUDJc7TLqH79YTetfVs
	 OgfOUqxkWPYxRp14+tKFrG8DtpCg39t9TF2e1ufpeI77DWfyV1lxClQkxZ9xiEZy2+kSD
	 o10aCsTP63Pa6GRfgQJNczflct2Ar9xyERUQJpm9vnXghXGgVboRzUXCKlgkDJKxAIuVY
	 Wl0lhwO7E/AKI5dAh8TjAMf57BkFJTdlCwj2P46RDYvIoQI48/MWLp6M/fxDHIX7Ltk0U
	 UnGvD1HMH0+f2PIPJYSv7lrcwBQhkAMLXPLg++n6LV3oXNAwCwTNm3P4hDmVvHJVb+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S/ICU46F";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44523606A32D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 12:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/ICU46F
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797164515;
	b=LR1Ic13mKbZrtnyueQSwKEgrSYeDmevdpYDkNqyfaV+U4+FoLyPWhOsajEBCg77SeFIu
	 gX8B46EFKOCG3X3t0isPRLpzP+C7lD3nLox/440ppLFGVMo6xvGl9uAEHDArcPp4kuuEI
	 mJCIi95eBZG7Ok9nrSqHDpSQF4u5xhgg3R3/qn2Eb8gG3oBha+VgmH9DHqzivjnDjTJNj
	 kzxQ/IeldulqApcurIINsZnstHi4pj8CBQ/YEdtfchxjprfHwIa8P8TrVHwwezwIc/4In
	 D2VLtwKHwR2hJ+7PeJ1UOgdkjNxIeLjmd6WTvhTbeDUch9JmkHYmTiRwZ+FLi9z+/cw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797164515;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=EJjqFm45EbnJqwcIYhaaMsquzf3Chw7bJKq67WDkT64=;
	b=F0+Zu/+Iw9SQ3TdL1F50K5xcUgY8f52iXBGHVVmcXd6hmPxGvVfOiTpiSFCytUVTYod0
	 pHZruEIRT6FwmUJKgLC6y3F7hno+XdlWrHM+vxo4WIIYZyC1RqDmDL09uwSX7CR/8rF5A
	 BA8C+SscK8ORFVvTnY3cFAGR/1Vb0K47EtqUum14WIMszDdETxw4VZJJIyPWMaOvA87Hg
	 RRWtvzfdPzjZqkPpMytWQi65nENRmRgSv+D4QZyQku9Z/N/aoW0ivnHq6kM1XeaJra8OD
	 mKTTcJvXtiFNomY9YKBtbuZuOfL3NT7aQWjtuE2b3s78Nz1YbyWxtFCYi4ddX3D2q+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 58DDA1F00936;
	Sun, 13 Dec 2026 12:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797164515;
	bh=EJjqFm45EbnJqwcIYhaaMsquzf3Chw7bJKq67WDkT64=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=S/ICU46Fc7Yt1UKBR5xbOqiKtNw11sBZtT6/2d8McUVIIQaZFZMywKRSqYQ/alJjB
	 B7OEGp0I0CF77L9RvW5WyZDfruIaB2NYcqW4u8Ma1Y+oHHeOByRd+osRXICdPF5qT3
	 1x9WRvzdPVSwyr80mPOd0SNEolsgKg1oofg8hEzlWQuT9wGm1t9YVY5DvLwF1h5CxE
	 KKLWXwPIyD0fMRPcFuv5VzYV5jtCtMxgEnNN2PgL5LBprabzQ0u8QCqsw2h9YE5HtY
	 SbifD6jAE0lM87Btt38uuj74hP4t//6pczsc3UhVbViK1OnjbCr/XI8uthhzNrWFeG
	 a0mgzco3Yizhg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DF8F553489;
	Sun, 13 Dec 2026 12:21:54 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Subject: [PATCH net 0/2] net: mctp: test: fix RCU usage and gateway test
 teardown
Date: Sun, 13 Dec 2026 13:21:52 +0100
Message-Id: <20261213-net-mctp-test-fixes-v1-0-7e1c1cc87e23@microsoft.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMQQ6CQAxFr0K6tgkzggavYlho6WBNHMm0EBPC3
 am6fO/n/RWUi7DCpVqh8CIq7+wQDhXQ45ZHRhmcIdbxFGI4YmbDF9mExmqY5MOKIRF1Q1Onc9u
 Bl1Ph3+DhFTyA/i91vj+Z7PsH27YDHSokvXwAAAA=
X-Change-ID: 20261213-net-mctp-test-fixes-1fcc9d40f759
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 netdev@vger.kernel.org, Felix Marti <felixmarti@microsoft.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797164514; l=2073;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=JHOJh7ZBlUYOwcuiYEcgftpFA0cwHxeRk6ThFcuAizA=;
 b=KsHB8/NOir5u75D4CGNyUc3XksHBccAs5Df8ncRJynIRqFGJl1xBYlU0HvgDZzRM3vHFxMFms
 iGvKG6XZib2C3ktKG9+bPn2FtKJidiOR11WZ7Sh2u3/qOPrf07mp26P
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
the global list without neigh_lock, where a concurrent neighbour
removal could free it, and did not wait for an RCU grace period before
returning.

The test helpers that insert routes, mctp_test_create_route_direct()
and mctp_test_create_route_gw(), also add to the route list without
RTNL. This series does not change them.

Testing, on net (035e85510185):
- MCTP KUnit: 94/94 on ARM with PROVE_LOCKING and on UML with KASAN and
  PROVE_LOCKING, both with NET_DEV_REFCNT_TRACKER. Neither run reported
  an RCU warning, lockdep splat or KASAN error.
- Without the series, the ARM run reports the RCU warning from
  mctp_test_dst_setup(). Reverting either half of patch 1 alone brings
  the warning back at that caller.
- A temporary probe at the end of the gateway test counted the
  registered mctptest netdevs: 1 without patch 2, 0 with it.
- GCC and Clang W=1 builds of net/mctp after each patch, and sparse
  (C=2) on net/mctp: no diagnostics.

GitHub Copilot helped draft both patches and this cover letter, and I
reviewed them.

---
Felix Marti (2):
      net: mctp: test: take mctp_dev references with mctp_dev_hold()
      net: mctp: test: fix gateway output test teardown

 net/mctp/test/route-test.c | 58 ++++++++++++++++++++++++++++++++--------------
 net/mctp/test/utils.c      |  2 +-
 2 files changed, 42 insertions(+), 18 deletions(-)
---
base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
change-id: 20261213-net-mctp-test-fixes-1fcc9d40f759

Best regards,
--  
Felix Marti <felixmarti@microsoft.com>


