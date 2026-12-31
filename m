Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682493;
	b=prjHXGMC0aXqdAduD/7PxzTU45PdQ20rUo4bI2G1U2L5HGXpX0G5/StL8cF+SZ+hut8p
	 4/Fcg1UaM3M+JjAG4v6w+r/PHMjsdMvr6XOAumwor5I+QU0Vm9A3DOkYGrSmIinQ1u1jE
	 umDkfXSxwYm/+2iyQVZe0j4zUVmVv9tiKOolL4YjtbdBFUORrd/cDPjPqDxg46qz7yuir
	 xpKOltwy4DmsPiw1eFBBYtYy+0vFrlewWJi+VgPscD1SfBd9E/47GCojaIOV1XIvpaEOx
	 4ur8lnXNozg45E08HpciWSBumi2UtOA9FxFInmmh9nxuxNCb4aoQQZKcyuR+t1i564Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682493;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6f1mrI5k+iVvymmd749QqiCbKid4ZR3fe0wLS2iczpA=;
	b=iaqZdrMcr41LMID8iz5GLeRwj7SSHrAav8R4usbJYGM/uPmkKgVv0/1e1Sr2HNRbnZW6
	 hXq7oWn2fmCS99G9XdvX67vuo+JvoA2ZXAXusdcljbLmbJfb8+JYGru3I3OW0iwR0NJnd
	 85PqBiautGpyGIxWLW5NKHmRj7WjfnKHqWpK1zHcFXjmCOdE45NUtX5syuhPRgg4IlnK/
	 RAOwvnCRDhATTdTqNlAyFHd4H8B9UYjKjeLODqbJJdtJ++YMwXhtf09NRBMFq7S81uP+y
	 19Gw3rypIGL8TNrDEovY2RNZmDL5MtbJAfAPNeMqLUHnJGiZyKIdvQ4FJmnCjLvGmPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHr1BlW1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 565D9606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 02:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHr1BlW1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC4651F000DA;
	Thu, 31 Dec 2026 02:01:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798682492;
	bh=6f1mrI5k+iVvymmd749QqiCbKid4ZR3fe0wLS2iczpA=;
	h=From:To:Cc:Subject:Date;
	b=lHr1BlW1KOqW2RjwaL//Cbg8TzwUJNURzVSpQ4WbnifEKBbQQVPYrqVwMhDWn6b2p
	 hUDF654WJGrPE1lirVwUwkVMljNnaiThxL44+R+lh4vK9ZxLuNEKPnAichd6U8+LG4
	 y7WhTLUx873cdN0vN0HKI5g56JSkA6dDpW/4NKaPvsY/SQILXyvhH9aHoDiJGrRuxt
	 grHGZBo2CGpGjZFqIXj7w5Rhl2lmzFH5bZsbtNAo/oQDSINQxR4cqwJy0sqbZIkrMS
	 tV2qwXR1bwWo24raHnGbQePOwZ2WtW/e5SENMRapeeIEDDGpAFvmGhbCnNSq2zJUsf
	 rPPNHBKl2CFfw==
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
Subject: [PATCH net v3 0/2] qlcnic: fix RTNL use when IP addresses are restored
Date: Wed, 30 Dec 2026 21:01:28 -0500
Message-ID: <20261231020130.320460-1-sashal@kernel.org>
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

With the interface up, the recovery of 82xx adapters from a fatal PCI
error has deadlocked on RTNL since v4.7, so nobody can be using it. As
Jakub asked, patch 1 now removes it instead of fixing it. Patch 2 stops
qlcnic_restore_indev_addr() from sleeping under RCU and makes all its
callers hold RTNL while the addresses are walked.

Changes since v2:
- Patch 1 removes the 82xx PCI error recovery and nothing else. The
  recovery of the 83xx and 84xx adapters stays, and so do suspend and
  resume.
- Patch 2 is unchanged.

Changes since v1:
- Hold RTNL for the address walks instead of a reference to the VLAN
  device. v1 only shortened the RCU section, so a VLAN device's address
  could be freed during the walk.
- Cover the main device's address list too.
- Say why only VFs run the VLAN loop.
- New patch 1, which fixed the deadlock then.

v2: https://lore.kernel.org/all/20261224125259.3896312-1-sashal@kernel.org/
v1: https://lore.kernel.org/all/20261218164757.3544212-1-sashal@kernel.org/

Sasha Levin (2):
  qlcnic: remove PCI error recovery for 82xx adapters
  qlcnic: don't sleep under RCU in qlcnic_restore_indev_addr()

 drivers/net/ethernet/qlogic/qlcnic/qlcnic.h   |   2 +
 .../ethernet/qlogic/qlcnic/qlcnic_83xx_init.c |   9 +-
 .../net/ethernet/qlogic/qlcnic/qlcnic_hw.c    |   7 +-
 .../net/ethernet/qlogic/qlcnic/qlcnic_main.c  | 169 +++++-------------
 .../qlogic/qlcnic/qlcnic_sriov_common.c       |  13 +-
 5 files changed, 58 insertions(+), 142 deletions(-)

-- 
2.53.0

