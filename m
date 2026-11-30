Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076128;
	b=avUJQXJSoJTLE6TzlM8xvS0IR5bzjLaNreDXAOfnDpcGnZTXDPxUG5TZyivPtqbmPTkv
	 MUtaSEx09y814tq/uek7cwYdiqPtasNu/IJUafzgpQhN+YplafJsn/+1aWdJj2fmZZy6S
	 DwG5hhP0HWTAQYky1p3suzmc0g+ssyQlYuNKpNAww27YU2r0DO1d5wFwp9BynCLQyx2tq
	 VaWqphC9KPMI0b5zYuko55MXL2euv5CDa2aO2cpaCOA45EMzj3mxPzg6slP1mStvQWj81
	 bmfb4h7T/o2v5aP5ZXdJP8RWQ5+A9UAdcEgICM+wk6Dn6OeW8PIfGRigBdZkY4ZZAiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076128;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=+1J50A8bEMsf0ZLHbXa5z530IvhQDYzlQR7jr/L3AoI=;
	b=qJ3Dgs/uAGEC7xWrHphEYN4k0buDonRm4ivvjyAkO7uo5EoAAu5MMTdixn5RMItKEwhE
	 yazM9BnqUsb2ABxLvtWB1woRUaGPuJm8p13tir0pDJsh463Qq/L31be9wX2a1EFnp9UO4
	 mBgaxDDWvxoUHcwKU9dT+5klNBLtM+v8gSlkP4TGASZ9w5zBKOhl1ty5lR/jczPcylUXM
	 abQA5KhPMjNI/OZXnq9nHkLohzU737OCM8rMtLy2hIIvRcCYkgtJ+Xyvh8O1t6tQGXytG
	 w3lDe0Et4idWENTC43tgp2FIzwR3vixZFYWY2xbRX0R1WVD7ddwK2G81oEHsokWnK1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=T1UGGA0u;
	arc=none smtp.remote-ip=195.10.208.50
Received: from mout-b-105.mailbox.org (mout-b-105.mailbox.org [195.10.208.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B93606A320
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 22:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B93606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=T1UGGA0u
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-105.mailbox.org (Postfix) with ESMTPS id 4jddKS07Pdz9tSD;
	Mon, 30 Nov 2026 23:02:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796076124;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=+1J50A8bEMsf0ZLHbXa5z530IvhQDYzlQR7jr/L3AoI=;
	b=T1UGGA0uZe9v5RAQ/DIqePAvKULLrnyk31MnV3iGk9wqfndSdotqyXmnBIwRQAk93pLTKh
	ITsVX8ebJqBMvwO0ijDW8eSTEQNWg3OCVOjhKrPC2jGX4ZrXmFx9OFIeTFIzq7RmCNa0h/
	BInvI5KWQ3e430SBc8XBiiooQFoSr9/CQjUmMBqR9M1tKPAKJPc0JFYOqrCGc9LUf6QrNw
	j6PHMoH2lplBK2FIEs5MzfBLyFyYlVNeDl3qhneHm5s605MUMedEGWR0U3BRYQn3roPpAR
	/oupgA3JN6JLinGbyrboQqYXbac2mfULFqYE6r3qsYVf/R2xpMd9wyMZ1a9AiA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: netdev@vger.kernel.org
Cc: Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>,
	Sean Tranchetti <sean.tranchetti@oss.qualcomm.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Daniele Palmas <dnlplm@gmail.com>,
	Koen Vandeputte <koen.vandeputte@citymesh.com>,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>,
	Antonio Quartulli <antonio@mandelbit.com>
Subject: [PATCH net-next v3 0/3] net: qualcomm: rmnet: fix TX aggregation bugs
Date: Mon, 30 Nov 2026 23:01:57 +0100
Message-ID: <20261130220200.3378310-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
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
X-Rspamd-Queue-Id: 4jddKS07Pdz9tSD

Fixes for rmnet TX aggregation bugs still present in net-next. Each
commit message includes a reproducer; all three were reproduced in a VM
(KASAN, kmemleak, DEBUG_OBJECTS) before the fix and are gone after it.
Patch 2 needs a debug udelay() to widen the race window, patch 3 a
32-bit kernel. The bugs were found while reviewing [1] and reproduced
with AI assistance.

Patches 1 and 2 build on 7bcccc40cdb5 ("net: qualcomm: rmnet: bound TX
aggregates on byte-limit update"), which touches the same lines.

Changes in v3:
- patch 1: refresh the timestamps on retry and flush at most once per
  skb (Sashiko)

Changes in v2:
- drop patches 4-6, already fixed in net-next by 0af0e210b5bd and
  4f89bcfa1e16
- rebase on net-next, retarget to net-next like the related fixes

[1] https://lore.kernel.org/netdev/20261002143529.3217189-1-koen.vandeputte@citymesh.com/

v2: https://lore.kernel.org/netdev/20261127150827.785753-1-antonio@mandelbit.com/
v1: https://lore.kernel.org/netdev/20261126163219.1744750-1-antonio@mandelbit.com/

Antonio Quartulli (3):
  net: qualcomm: rmnet: recheck the aggregate after flushing it
  net: qualcomm: rmnet: always arm the flush timer for a new aggregate
  net: qualcomm: rmnet: fix TX aggregation timeout overflow on 32-bit

 .../ethernet/qualcomm/rmnet/rmnet_map_data.c  | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)


base-commit: 02e8a63b4685a4321c60d562edabecc097f4a0d9
-- 
2.56.1

