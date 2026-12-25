Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168682;
	b=HYVAtfb4u02ghVy+JzHASAVr47+j1QVU1kip50hUGSllfIJKmpO48Cjl9KPmsHG1wV3g
	 GnahxtTCdsSdPLomo40Id1EeKD2vwvN+0awqYm7bJ7EUz8I9f/lfpfMNwcusBJ5gCLM0R
	 IO0DTO0aDG2IQ5xx/sDYSw6vfGowT5dqpYDu89LvtVx8eCIIZCrWYItI7i+a9ULfDoazo
	 SS5eciR9HsqhtJ59ojpDH60VBlr/wHLTVY6ccHktnbhjAZ3kYsHEEFfJrAr4PZh9QvR+1
	 YyBlcdw9Ujztmd3/iI8Gm23kYAtEXWFJ+xQGZfRqHlZDwlu/LfXqfK170/z+qxSaAXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168682;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9c2OM3AWb4UWyFHx8bJX1MzLqQH3GG72SdT1TLoXi9s=;
	b=RfNZS3BwaDiLll33x9OG+2aJCWthTT/4TdNc197rXKT45KfZjstVGw5KoNUqppwDxjC1
	 /Indff85dGnvuRFYuYV9uq4Mmp9x75YCYbejdaHICoTxicxDd53PtZmyg8LaGF7N/2UBM
	 rpw6gVXsZ6EhmyYrd45z2VmWXfD7T6Nfgww1kmZWErCwZpBuiYQ3b71I9FvZAupih/TG7
	 aJroN3bqPoxH9d/BaIb9E4y67VZwyY9bjIRpE37DyFBN6o4xKC9ZDHIzlkpyecleAPtxp
	 Uu8Ssvwiuw3BnnlMxDoj5DfBtmi+TpErD97tv6aRoMMC5HQFd98mDz89hlPQPBXxT9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCq8lS+3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AAEA606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCq8lS+3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA0031F000D9;
	Fri, 25 Dec 2026 03:17:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798168681;
	bh=9c2OM3AWb4UWyFHx8bJX1MzLqQH3GG72SdT1TLoXi9s=;
	h=From:To:Cc:Subject:Date;
	b=oCq8lS+3iDbLZquDizEBSktGReQE7Ygr/hu9Q5QV1xIOCHvAsIOT2rosUQPzCrjMa
	 VR+tAmoZJ5sgf7so6bdAYNtIieQMwz2ftMhYkPRE3pd621vcK0RYz4gnNiwl/w4xkg
	 PIHbMzAtOhZP7+It5TPyN0u7TdeUuS4LNuoqLzwml7tnlMiA3gIvisRI934gRr1Ipw
	 2PPNR22JOsGzZ8HG+MKoc5JltM8kky1spjxfzyrQyxyiXhdoJKNlzeflB65SIUAuNS
	 8+rrV+GDQFNz1jZxozgYPTWruAxOQsHzuf3ARqRA8TN6L8wOUwV96LTiEweL/zS5lU
	 JNcL/R74M3V6A==
From: Sasha Levin <sashal@kernel.org>
To: Jay Vosburgh <jv@jvosburgh.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Leon Romanovsky <leon@kernel.org>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Jarod Wilson <jarod@redhat.com>,
	Alexandre Cassen <acassen@corp.free.fr>,
	Eren Chou <manbing3@gmail.com>,
	Zizhen Liu <pointerliu@126.com>,
	netdev@vger.kernel.org
Subject: [PATCH net 1/6] bonding: restore the NULL check of xso.dev in bond_ipsec_dev()
Date: Thu, 24 Dec 2026 22:17:53 -0500
Message-ID: <20261225031758.2043429-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

Sending a packet over an offloaded SA while the bond goes down can crash
the machine. xfrm_dev_offload_ok() reads xs->xso.dev and calls the bond
if it is set. bond_ipsec_dev() reads it again and dereferences it, but
xfrm_dev_state_free() can clear it in between: a packet that still uses
the old route holds the SA after it was flushed.

The check was removed as always true. That holds for the read in xfrm,
not for the second one. Read the pointer once and test it.

The problem came up in the review of commit fee0b300b693 ("xfrm:
Serialize device state teardown"). It was reproduced in a VM with
netdevsim and KASAN, on a kernel modified to wait 300 ms before the
second read: a corked UDP socket sends its packet while the bond is set
down, and bond_ipsec_dev() takes a general protection fault. With this
series and the same delay the pointer was gone 369 times without a
fault. The selftests bond_ipsec_offload.sh and rtnetlink.sh (IPsec part)
pass.

Fixes: 546d98393abc ("bonding: delete always true device check")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/bonding/bond_main.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 649741a9d8b31..ad0c0ffaa9afc 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -433,10 +433,14 @@ static int bond_vlan_rx_kill_vid(struct net_device *bond_dev,
  **/
 static struct net_device *bond_ipsec_dev(struct xfrm_state *xs)
 {
-	struct net_device *bond_dev = xs->xso.dev;
+	struct net_device *bond_dev = READ_ONCE(xs->xso.dev);
 	struct bonding *bond;
 	struct slave *slave;
 
+	/* xfrm_dev_state_free() can clear it while packets still use the SA */
+	if (!bond_dev)
+		return NULL;
+
 	bond = netdev_priv(bond_dev);
 	if (BOND_MODE(bond) != BOND_MODE_ACTIVEBACKUP)
 		return NULL;
-- 
2.53.0

