Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798533567;
	b=P5bzsyvFtkejt7y5Y2xwt3QqAokqKEPRh+tfSmiFU5HoxnZUY8L4Iaj3bhPajPFNSWGs
	 uV8mT592kGWrxOrBwXM/hpXpPkaBu0+5P6/IfRgX+hkgE21rJIi/7KwomG8mvJbHQfqif
	 tgYZAsEm8MLyYJ9JZ6qDYpDEZXR4rxqGqQ3iXjAAvnU6nWbvx6yLnnqtdMboRz71tQWrb
	 5p/GlmyksJunMcrLT3juaMKYAOPATeLk2I3P0Vztg/eTH2E3SVLDaRQVKRIIG5dHsClHb
	 8BoqjuLFQZ4njzkoOnOXu2Zcvrruw/mZENU7b4y2eCsBHeYV9vSEYO48pVlIH8Y0HlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533567;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=86TldcRbGDoN4yTNIGlXSATgalWx1Sa8zz69y4TPCEk=;
	b=cAlXT+/HqMHU8YzIEve2GdFjwdZPqbiaOd5yJ8cQUajQ9zqV/lgWjelZaPvyK+sXEKps
	 4CBsm0s+JpWNj+HeAIQBzV1WM7o38ONDCSSmS70blctNJ3SfHLH3/29+c0J8NTM0qDjwX
	 3bXEiDzAOvaBJ3FH/0uxMBt5v789HjiQwNtMeB2ZH6eK5hoevSMhnFhW4D2YLcOxJSoS0
	 KrF2FsFY6uVGza5QbTI6w6lk0pKqo3ZS+twMIlTwgzD54KTAwirZE+KLUmRfIoYlmrAmf
	 RIx6gSzFAaQkwn7KdROf7awrCKq7DxhD+RYwGmuQWfcBsNnZqlAlvvQTn5ZVCu73T7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXMgfnEk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B105606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 08:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXMgfnEk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798533567;
	b=N70opeRGsbwaidldJNwqPjxsPOvOSNsrmYkcwKizhmsQU3fjkITWFhusDlLdid0DtrLY
	 vpHg7lbvtC84Llen/8qbXneJ9Wu0pRhNHrl5y3C1hnsTicmMDSoI4P+7JS+4v5EBj2RRJ
	 m0m/5II1175jwODYT4fyacEO8c/JWgyZQoMdVGJKeRmksRoAWwpRUuqUG2uKzZQ29zq09
	 uWTVPNy0r7qGvN1wIyM2dh1h1z8ubnYWrLQSqZpSVxpECbz03TAHt4GQEfY1czZ1LXbO9
	 zXCVvvEQLMtLk6i1uEcB/YPlk303YC+dA0khofRuY1u86/Li8ahTcvJVh06IKKWSxNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798533567;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=86TldcRbGDoN4yTNIGlXSATgalWx1Sa8zz69y4TPCEk=;
	b=uCCTS92Nvv+8v65tPDMuXZS636CwqaRCKb2iLWzCRhaBRib4OmTKQjoPLPp6AnSwcRUs
	 FdtOC2Gjmtx/ljT5PE+B5+S/oozdQfvpnWyccEZ47qAenLtxwViCS2mva8VCiDFqNZHPV
	 B9pp0QUjyTCFjNzvE0K3UkUMDZHOGyznBkXZyjsQXAJ0vgrR5YkADl4H1P1mM0uotqSEv
	 88cnGYaUGvOfDQv+YBN+MYavTm8gG7SSPJ3LjDlpBdrdzfcpMVChm8Gq9AtjamuS9lbf+
	 YRDhyxkDLk0P7t+itiU9/QZRujaMY8fvdxFxCDPWYy7Tx7NFDTokh+wd5XFP0ibB0/w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8FF6F1F000D9;
	Tue, 29 Dec 2026 08:39:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798533567;
	bh=86TldcRbGDoN4yTNIGlXSATgalWx1Sa8zz69y4TPCEk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=GXMgfnEk50cNpLN8g0LCq4/sahQJqq3XrtDP96cprrpyzgCjqZf0wyGWNlBhk5vZ2
	 eKxxZa2On49gbsz9vkFE7Z4BloE2AGBLxyCl9UG2uX0kykWsaUrbGyC5LOf4Oy3nrJ
	 UHjV7pyITRmQ91p2FzinMmaBEcz+qlXJ7OI18wMK0juD9c2CQ3ytAIYJwCSDfDZosM
	 AyeY7moBf+n2BndWMJ3sJXwSkwziNoXvPJXizevj0POgRZDe1yZV2QRP6TrxuPNaK7
	 eEy54e3XFJ8vv58FVSSeiaREsO42jAzde3TvO8rOZ5WDyBQ5y+uMBxIZeb7jDttwjP
	 VuNuWKUxi2qQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E9CC5585C1;
	Tue, 29 Dec 2026 08:39:25 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Tue, 29 Dec 2026 16:39:25 +0800
Subject: [PATCH net] net: eql: look up the slave in the netns of the master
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
Message-Id: <20261229-eql-slave-netns-v1-1-bffd2d1b47f5@gmail.com>
X-B4-Tracking: v=1; b=H4sIALxxM2sC/12MwQrCMBBEf6Xs2QUbtVB/RTxs4sRGyqrZWoTSf
 zfRm8eZefMWMuQEo2OzUMacLN21hHbTUBhEr+B0KZnc1nWtcz3jObKNMoMVkxpH8V3cx152OFB
 5PTJien+NJyoInX+lvfwNYaquinkxsM+iYajVv7XOtK4fqfgwG58AAAA=
X-Change-ID: 20261229-eql-slave-netns-fab6f4f9a3e5
To: Andrew Lunn <andrew+netdev@lunn.ch>, Paolo Abeni <pabeni@redhat.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>
Cc: "Eric W. Biederman" <ebiederm@xmission.com>, netdev@vger.kernel.org, 
 Maoyi Xie <maoyixie.tju@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798533564; l=2729;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=7GYUCN5DzcKCtCOyoDkTEUyF5FT6MdoD5JE4DmaxYlk=;
 b=a05itoBXbi7K5tHwDO9iFHuXYqvczbs+VuuHII6ypRlKkqTehcCKiWSyeJYeTad+hcMf50Qs6
 YONQke51O3tDwsT5jD9lOP+/V4LBRa+f9gNxPH9BbbIeDIg80tJPZxt
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

The eql ioctls look up the slave by name in init_net, even when eql is in
another netns. A container that owns eql does not find its own devices.
EQL_GETSLAVECFG needs no capability and shows which device names exist on
the host. The other three need CAP_NET_ADMIN in the initial user namespace
and act on the device of the host with that name.

Use the netns of the eql device.

Commit 680451326592 ("ieee802154: look up the wpan_phy dump ifindex in the
caller's netns") fixed the same kind of lookup.

Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in QEMU on an unmodified kernel, with eql in another netns. The
fix was tested with the same reproducer.

Fixes: 881d966b48b0 ("[NET]: Make the device list and device lookups per namespace.")
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the reproducer and this patch.
---
 drivers/net/eql.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/eql.c b/drivers/net/eql.c
index 06083b9841ba..ab87ac1afd46 100644
--- a/drivers/net/eql.c
+++ b/drivers/net/eql.c
@@ -418,7 +418,7 @@ static int eql_enslave(struct net_device *master_dev, slaving_request_t __user *
 	if (copy_from_user(&srq, srqp, sizeof (slaving_request_t)))
 		return -EFAULT;
 
-	slave_dev = __dev_get_by_name(&init_net, srq.slave_name);
+	slave_dev = __dev_get_by_name(dev_net(master_dev), srq.slave_name);
 	if (!slave_dev)
 		return -ENODEV;
 
@@ -461,7 +461,7 @@ static int eql_emancipate(struct net_device *master_dev, slaving_request_t __use
 	if (copy_from_user(&srq, srqp, sizeof (slaving_request_t)))
 		return -EFAULT;
 
-	slave_dev = __dev_get_by_name(&init_net, srq.slave_name);
+	slave_dev = __dev_get_by_name(dev_net(master_dev), srq.slave_name);
 	if (!slave_dev)
 		return -ENODEV;
 
@@ -490,7 +490,7 @@ static int eql_g_slave_cfg(struct net_device *dev, slave_config_t __user *scp)
 	if (copy_from_user(&sc, scp, sizeof (slave_config_t)))
 		return -EFAULT;
 
-	slave_dev = __dev_get_by_name(&init_net, sc.slave_name);
+	slave_dev = __dev_get_by_name(dev_net(dev), sc.slave_name);
 	if (!slave_dev)
 		return -ENODEV;
 
@@ -523,7 +523,7 @@ static int eql_s_slave_cfg(struct net_device *dev, slave_config_t __user *scp)
 	if (copy_from_user(&sc, scp, sizeof (slave_config_t)))
 		return -EFAULT;
 
-	slave_dev = __dev_get_by_name(&init_net, sc.slave_name);
+	slave_dev = __dev_get_by_name(dev_net(dev), sc.slave_name);
 	if (!slave_dev)
 		return -ENODEV;
 

---
base-commit: a786e9f71866ac875e994e166e555e1da57042c4
change-id: 20261229-eql-slave-netns-fab6f4f9a3e5

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


