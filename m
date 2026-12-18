Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583061;
	b=uPsQnHtxaLdXmWS8iQfu8dOK8dtGh/OUh5ekHeD/dz/BOUx0zGkd2BA90BDNt88BjTeR
	 CQnX9if6sBex9jPsaeGN/9xE5p8KNyYy8py0ymLWQ8Dslt4gdiDbu9qfbx1pPMey7ogsN
	 493kLiy6aH56TGEzOEXKsI1upYspQq8jOXJ4mKfTp/Lf3rrPMGlzOGPIU/6eMcAVBUywW
	 xZFIPQ1DxfjYIk4zyc+iqyL4Ep8V8dhn68q0Aw3QKMUlR8mX1dLy2t/sYj7MXs3SbCFBF
	 iITT9PBVXDdB3hUUHDMSovbUxgrDFBAyCB7ppYv0FqJDQe9Mn4WhHXvHuDukcBcDM8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583061;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=VzwkMQgveAbm/Om5KwfvmHXFMWDadncrTodDL7YBKS4=;
	b=hn5TppoYKUHH5U9Epykds27EJXywNt6hk1K82aKHfBUgCS0QoMoqSJN91ewGLisINwEt
	 3MKu1+JA9g6bUKVZYrpuN72/ADlXRExG7k17Mi4+K2vmJ2IjqpmBG7FAU9VX1qv+xuJcp
	 GFdv6yzddvOnliDlcZW/etUUNXIPl2hpwohAL7mD8vndmZyV7Dyk1NXeFs3gLuKmTLMGC
	 GvhmWLcb8ZGJISZikTShCD31muyc5ksDD5wDI5vP8Ve+zUJaPkVILF/6BNAR3/byZR781
	 Yc6eDugeaj/8v3/JdzGc4X8d5zhKPZTkIRGWK5kpHV1kJB3Le2IIRBHDnrhsH1YjHMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=relSqjTz;
	arc=none smtp.remote-ip=95.215.58.139
Received: from mta1.migadu.com (out-139.mta1.migadu.com [95.215.58.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE54606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFE54606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=relSqjTz
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=y54G8JQF5cgOIVmCuuMUvR48SZuxXKHHVX2HYK6A93k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797583059; v=1; x=1798187859;
 b=relSqjTzaSE9hR4W8t0RMx9zrtpwyNlpQZTvzS5gT9XhPkIlDNSUYCphzfRguLcsVEC3C72c
 NzmAMwHfQ70ofaxrouKdbh/YmkwovVD1d9ebZK4AoHGiAt8srvL5R5WoNzKgOCEpZ0JwhkVnbFG
 pLoWRvsNHYP3mSx/qzdh/eOM=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 068d1f83f6319366;
	Fri, 18 Dec 2026 08:37:39 +0000
X-Mizu-Trace-ID: 068d1f83f6319366
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Fri, 18 Dec 2026 03:37:32 -0500
Subject: [PATCH net-next] bonding: use synchronize_net() when unlinking a
 slave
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
Message-Id: <20261218-feat-bond-release-sync-net-v1-1-408d14d4ab7c@linux.dev>
X-B4-Tracking: v=1; b=H4sIAMvwJGsC/x3MQQrCMBBG4auUWTtgBoziVcRFmvzVAZlKJkhL6
 d2NLj94vI0cVeF0HTaq+KjrbB3hMFB+JnuAtXSTHCUGCReekBqPsxWueCE52FfLbGhc4knOJQv
 GKNQH74pJl//8Rr/AsDS67/sXTUCZ0XYAAAA=
To: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

__bond_release_one() and the error path of bond_enslave() run under
RTNL and wait for an RCU grace period after taking the slave off the
bond, so that no reader still sees it as primary_slave or
curr_active_slave before it is closed and restored.

They use synchronize_rcu(), which takes a full normal grace period
while RTNL is held. Each slave release stalls every other RTNL user
for several milliseconds, and deleting a bond pays this once per
slave.

Use synchronize_net(), which takes an expedited grace period when
RTNL is held, as netdev_rx_handler_unregister() already does earlier
in the same release path.

Releasing eight dummy slaves from an active-backup bond one by one
with "ip -batch", and deleting such a bond with its eight slaves
still attached, on a 32-vCPU VM (median of three rounds of ten runs
each, range of the round medians in parentheses):

  operation       before (ms)          after (ms)           change
  release slaves  86.50 (85.44-87.58)  23.43 (22.07-23.60)  -73%
  delete bond     98.65 (95.57-98.93)  31.75 (30.84-33.94)  -68%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 drivers/net/bonding/bond_main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 649741a9d8b31..e1af509c7e621 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -2452,7 +2452,7 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
 		unblock_netpoll_tx();
 	}
 	/* either primary_slave or curr_active_slave might've changed */
-	synchronize_rcu();
+	synchronize_net();
 	slave_disable_netpoll(new_slave);
 
 err_close:
@@ -2616,7 +2616,7 @@ static int __bond_release_one(struct net_device *bond_dev,
 		eth_hw_addr_random(bond_dev);
 
 	unblock_netpoll_tx();
-	synchronize_rcu();
+	synchronize_net();
 	WRITE_ONCE(bond->slave_cnt, bond->slave_cnt - 1);
 
 	if (!bond_has_slaves(bond)) {

---
base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
change-id: 20261218-feat-bond-release-sync-net-d6527dc2eb62

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

