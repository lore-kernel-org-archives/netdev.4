Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116781;
	b=ySpYOARdDhJ1oBKoHsMXLyB2jq8+1w7zMMh0VARsPqALZmXC55oRELUudoSAASmlX00c
	 zBXlgYvoMYy8wh/L6XTX7CUHZHBsGC1IzorsZzyIHTqEIEMr0CeYSAEGzeyB9lTuAwdDH
	 dvrgcPcWeRln1MQUthgkok04Msr9Jpe8g6syfuEZ3RnOtTmdo991PMWN9QGes3CCv0Xp8
	 U5tPkMJRTC0H2MnbGrhuO/OdaVFn1+B7XbREU1G8cgL2uESTpoQW09kkXhMHJOxc2dhCX
	 9BITjmI9LmzNZkBCNIXeufIeX+v+ArtFiaEQ9cvqAW9EmAWk8asD3399wJoVDQbtmBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116781;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=75/ZgvMK0WVYCkIq5m2KRKBTUTXLa6MGeUcCGXWvmI8=;
	b=unWwAEzcVNpNxeF9yc+2yc3MgBcapaCZ2G6VR2eu2oLmyqngOTMQQuAaH2LztwMVKzSw
	 cSZlUM1TpFBUdieHHMzbMSJPDkQowMWbKd/6zqDb+QgJPlXQPTIvnuASyRtoD7ONEzy58
	 bLDzdWJSrr5GcNDsaZO3Oc9iCNa0ERqOVLer2zQdyAQOkltyipL4yOYMDbaQZrbiJ6Ttq
	 W/YFJTlJCeVP+7KS+lMqZ5XsSYEBkvkfvxfazg8cj640vEu8FnPBm1oLdewAqa9pj+Uui
	 fDqUkSkRy+F3uLEqHicOLdfKR74pEFgY0nsafgDoZs6XTaXZlVERriF2R+pXN3Sxfyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtvWJcfN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 123A9606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 12:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtvWJcfN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 052DE1F000D9;
	Thu, 24 Dec 2026 12:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798116780;
	bh=75/ZgvMK0WVYCkIq5m2KRKBTUTXLa6MGeUcCGXWvmI8=;
	h=From:To:Cc:Subject:Date;
	b=QtvWJcfNGYHnMgw/T4ozCw7gdK5PktuzOY08E/kykWWeZhbUEBvd2gNBIjrt/yZxR
	 hp0ugh3R0GQ8oci3FffntRIPdSesW9UikaQ9xUPZVZkzn2PM5NCZLLEhpXw+52QHMv
	 8fM+lGezBYPoWrKoO82qI20iQfS7/MLECgQKYe84Z7ybD63oq4ultIUFosqLI68mai
	 Anl+JLy/tYW8MUHV9dIdPBJCRCt/QIgmXS8eoQ616Ja1OEWJ7lcDRC7teBXUZFqHUu
	 3MQyLVBTSUpaT9Jt4E8m8iG7EQL/XWi8mndSL3a1tl0rjssGE2rjs3TV6ZNmOtG8Rb
	 42pCUqMQ8ibgg==
From: Sasha Levin <sashal@kernel.org>
To: Shahed Shaikh <shshaikh@marvell.com>,
	Manish Chopra <manishc@marvell.com>,
	GR-Linux-NIC-Dev@marvell.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org
Subject: [PATCH net v2 0/2] qlcnic: fix RTNL use when IP addresses are restored
Date: Thu, 24 Dec 2026 07:52:57 -0500
Message-ID: <20261224125259.3896312-1-sashal@kernel.org>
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

Patch 1 fixes an RTNL deadlock in the 82xx PCI slot reset. Patch 2 stops
qlcnic_restore_indev_addr() from sleeping under RCU and makes all its
callers hold RTNL while the addresses are walked.

Changes since v1:
- Hold RTNL for the address walks instead of a reference to the VLAN
  device. v1 only shortened the RCU section, so a VLAN device's address
  could be freed during the walk.
- Cover the main device's address list too.
- Say why only VFs run the VLAN loop.
- New patch 1.

v1: https://lore.kernel.org/all/20261218164757.3544212-1-sashal@kernel.org/

Sasha Levin (2):
  qlcnic: fix RTNL deadlock in 82xx PCI slot reset
  qlcnic: don't sleep under RCU in qlcnic_restore_indev_addr()

 drivers/net/ethernet/qlogic/qlcnic/qlcnic.h   |  2 ++
 .../ethernet/qlogic/qlcnic/qlcnic_83xx_init.c |  9 ++---
 .../net/ethernet/qlogic/qlcnic/qlcnic_hw.c    |  7 ++--
 .../net/ethernet/qlogic/qlcnic/qlcnic_main.c  | 33 +++++++++++++------
 .../qlogic/qlcnic/qlcnic_sriov_common.c       | 13 +++-----
 5 files changed, 34 insertions(+), 30 deletions(-)

-- 
2.53.0

