Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168686;
	b=uNWLe4xlIaRKAAdCyzhsFB/Ui/7uNeDgFJrZ2MxVCGDGpH0bz+YiUFR4A9oYEGwf7G68
	 opyyc2GzMYojFOdZOsIJvYbf3LmVpyANjhVE/zioIpa6S/UbylEd0Yhzvgx5qyAPoEnNl
	 obbyEGJAxBxCtMeaU87bssYF+Gsebbx/jx6m6B339Syi4osDbXfT7SZ5E14Q80ONz2L+Y
	 PdIfjUjTpH8vEvdUin3xWSVHmiRAfsX0953U3a2wHrj2L5UaqewJ6ApyN9aY1Wx0p0HPI
	 5s3+w0LMErxDU5cXEpTNIRxJHl4+wUsgoxNT11/XFaM08kX2ow6DblGHJZqjTYOAcbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168686;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mZehah6k+M9sKIZNKAbuveSOInXf5+P77XivfSJJo7Q=;
	b=Kkqo64R301XruOoIJxh48GYc4IvLotj1Pbni0jb6PZaS7LdFJsp2SbmguGEJofEqB+jO
	 vyqxBisuz8xmoywVrWk3zbOTPtyvYXvk+shznfHAqiPfEZ2Iv7jgJ2/13A9hjCaAZVEb1
	 DpGjyCiCfQQiPMepzeCt6g1/nBSgVAmGQBUeQKCzLDChyIUcYMDCB/cxQMrHnUe+nYotu
	 1o9MXNiqVcwSJLiZAA5xsE6s9eUD3L5s/eWFVNLuFEBzfRDBxfHnPC3wuxrOb6kzWnfrY
	 Eg60zf/yUAMyVPylfPTQa+frXxGsF6ynvZ9OpDVW5+RIg09ixDdMnvIXcWXil0oCLeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEs4Mg9X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A27606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEs4Mg9X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FE871F000D9;
	Fri, 25 Dec 2026 03:18:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798168686;
	bh=mZehah6k+M9sKIZNKAbuveSOInXf5+P77XivfSJJo7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UEs4Mg9XwQwSl0Tyof+kaGgHhRzC7FE/8oyQyCEYUGVw+8avYNWh6uukqV5ItJ9fh
	 +a6FLvhSz7KvBwy0dqXkzdO5810qsVJqDVJpslmYFaQ9prI/tLC5QE+iXl47umoY7Q
	 jUlmYNnuNNdqbZ5Gx9+28GKIekGhyl5uKT9NCKKLTLyYCeST1bf8UUJuY4xluvb5wz
	 NjkciizniUDPWgkK+9AX8D9qyb7eufmK8whHMa1ZOExJJapz9PyV3SMBU0i39jVD80
	 kIk3e3PfOvH3PzLeYxpRLjrDw3Sp71gAp8sgYvRbEeQtU6UmqdeCRb2uDxREuCR+cR
	 G8rTU+YVJW+tA==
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
Subject: [PATCH net 3/6] bonding: use an exact test for a nested bond in bond_ipsec_add_sa()
Date: Thu, 24 Dec 2026 22:17:55 -0500
Message-ID: <20261225031758.2043429-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225031758.2043429-1-sashal@kernel.org>
References: <20261225031758.2043429-1-sashal@kernel.org>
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

An SA can be offloaded to a slave that is a bond itself, although
bond_ipsec_add_sa() refuses that: it tests IFF_MASTER without RTNL, and
bond_ether_setup() clears the flag for a moment. The nested bond has no
slave then, so its own add normally fails with -ENODEV. If it gets an
active port just before that add, the SA goes to the port and stays
there when it is deleted, since bond_ipsec_del_sa() skips a bond.

Compare the xfrmdev_ops of the slave with those of the bonding driver
instead. They do not change while the device exists.

Found with slockdep, a static lock-order checker, while analysing its
report on ipsec_lock. On an unmodified kernel, in a VM with netdevsim,
the flag was seen cleared 24 times in 42 million adds: the add reached
the nested bond, which had no active slave, and failed with -ENODEV.
With this series that did not happen in 31 million adds. An SA left in
the port, together with a lockdep report about both ipsec_lock
instances, needed a kernel modified to sleep in bond_ether_setup() and
before the driver's add. With this series and the same sleeps no add
reaches the nested bond. The selftests bond_ipsec_offload.sh and
bond-eth-type-change.sh pass.

Fixes: 43eca05b6a3b ("xfrm: Add explicit dev to .xdo_dev_state_{add,delete,free}")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/bonding/bond_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 2ec6bdde04273..4904e6cf6bbf9 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -498,7 +498,7 @@ static int bond_ipsec_add_sa(struct net_device *bond_dev,
 
 	if (!real_dev->xfrmdev_ops ||
 	    !real_dev->xfrmdev_ops->xdo_dev_state_add ||
-	    netif_is_bond_master(real_dev)) {
+	    real_dev->xfrmdev_ops == &bond_xfrmdev_ops) {
 		NL_SET_ERR_MSG_MOD(extack, "Slave does not support ipsec offload");
 		err = -EOPNOTSUPP;
 		goto out;
-- 
2.53.0

