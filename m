Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421690;
	b=NZP4+Hta0fe6gIz6cU/IC3lx9DlF4TzCom8qvM9W03PZW/27rLV4eu7U5PsWqiLIqVc7
	 bh2dMJI618dWJaL9Y3ttVNe9Qg1anmZW99YCN3jSb0aNJmoyOOXVlelR7Sdb5VdnhwfG3
	 XortJHceJ3kizG4VnY3arF5ySJnQAjlltg6QqrTEKmJkNkhktIo3YXJmr2P4w4RynWqtT
	 QOcHqVHajIxCBzG2l36vXey9zbfYf6Ulr3fdwiPM2ULNR/pzDLXGbxUvRSO4X/vFgTBdt
	 r1Gn6DQN1sLZR2qNn0ixLgGMkUqPcbG6DOVh9GHyiLII/nxiqDDDRP7WSXORz1qAM5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421690;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5vGGV4+xkK5jm6jD8HK9ksH2719Db6bnemMwJa7MjTc=;
	b=Yv99kC/kYf6DwvRzSozENWcfMiOzwubjDQtyIkz7poXT6m7PYxQ8NbDa+8Mw7xk0CU6P
	 DJpTnP5DOgXCNaD1d1keSf3ZDnINxs9DAGqpJc6SczwAN1u3P3rTe9jjNkr5bPfjzK7Zd
	 sHEQE9Ln0VTCYH14WmJyarCh7F52tIVPeB8nS7iQArmNT+0WI+bhRvjkTWIIxTV6jhfoy
	 iQbV06AZK9O7qaBnrGBN2tAzlaC2D/B7TxD/I7Jh4C/01cWd7dhChOh8982U93gARPfZM
	 u/9/utVGyMeqVhyqnZGrjobMIQfGqIA0KPZ4EtX/SoqRc3BeNTGHSghSDB4UBRJX5Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="Ec/djW17";
	arc=none smtp.remote-ip=185.70.43.102
Received: from mail-43102.protonmail.ch (mail-43102.protonmail.ch [185.70.43.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F289606A32A
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 01:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F289606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Ec/djW17
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798421685; x=1798680885;
	bh=5vGGV4+xkK5jm6jD8HK9ksH2719Db6bnemMwJa7MjTc=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Ec/djW17+w/6W/QaTmb6Gjo+mc78G9Rkm+8oOIJiT7U8nhEltEPQcM3LejZpduNds
	 Ol/ETo0FMMhpPzBYoXAECkX4S8+gKG9pTnAfVQegxF8i2cGy9xJqaNIL+q939c9pUb
	 ZPQlROEo2QK1GMKgcxa/0gR0tckd7gG7z37f2u1czmsFQPkNocKJLgN25AqtTYuXCX
	 iOHcqEUfHQTKQ9JcRXzDVu4EFtTqYG1U+cleandhpFUsgaPRpwadDwt7TIvMyQvGkB
	 Z0YV8X+3PaJkCOsXAOMAVnkZUClLWWy/STBLwWT+hUgCVbj/3n5WClEstOKr7iTHkl
	 h5dTiVmubBzYg==
Date: Mon, 28 Dec 2026 01:34:44 +0000
To: Alexander Aring <alex.aring@gmail.com>, Miquel Raynal <miquel.raynal@bootlin.com>
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: linux-wpan@vger.kernel.org, netdev@vger.kernel.org
Subject: [PATCH net] ieee802154: hwsim: fix MAC802154_HWSIM_CMD_MAX definition
Message-ID: <179842167863.2162195.6405559542574195315@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: b757ca6f5fd0d89b17d2e7351f1d80d5c7c006a3
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

MAC802154_HWSIM_CMD_MAX references the undeclared identifier
__MAC802154_HWSIM_MAX instead of the __MAC802154_HWSIM_CMD_MAX enum
terminator.

The macro is currently unused, so this is a latent compile error for
any future user rather than a present build failure.  Use the correct
enum terminator; the command values and ABI are unchanged.

Fixes: f25da51fdc38 ("ieee802154: hwsim: add replacement for fakelb")
Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
---
 drivers/net/ieee802154/mac802154_hwsim.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ieee802154/mac802154_hwsim.h b/drivers/net/ieee802=
154/mac802154_hwsim.h
index 6c6e30e387..4cd740e3f1 100644
--- a/drivers/net/ieee802154/mac802154_hwsim.h
+++ b/drivers/net/ieee802154/mac802154_hwsim.h
@@ -32,7 +32,7 @@ enum {
 =09__MAC802154_HWSIM_CMD_MAX,
 };
=20
-#define MAC802154_HWSIM_CMD_MAX (__MAC802154_HWSIM_MAX - 1)
+#define MAC802154_HWSIM_CMD_MAX (__MAC802154_HWSIM_CMD_MAX - 1)
=20
 /* mac802154 hwsim netlink attributes
  *
--=20
2.56.1


