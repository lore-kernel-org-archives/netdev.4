Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798909045;
	b=I0LHC9l9oEd6Ope0vq1VOa0LoGRVblTv7qttGR0pzhNF3sbOGIM35RYFyA5jNIDdzqkl
	 ZZxSBr1W7UWU/YfnkvIa4RoznRxf/2OSNmNYQx1ys905lhbybJnwD+NxduLzqQeiB+WJw
	 tMaYaJr11wtLBpThc/3w64TnDxzcthq5gEZuVKYVwE7q4W79XMtf9eio48gUIF/2F/nm1
	 DGR8b36hYxqsNBR1+iOsHPKpYQNOBLHTCFMpdMzIq8bhAXuvh7kAWkj0y74DhzDO7vEjz
	 c12zmhNhJ0P44t58uXl3PeJitx5lMobG0Tu58bnUbFcr6HncUj1gsG4ZYuLKd+Zu2cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798909045;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=nUGLKrepshLdaSkH7s8Nn6OOfAwNZe3KEXFH1T6z1NM=;
	b=vvS4yVJ7mQnztM/YXE8Ud3u7odV+/b6m0Je5MU66kzKKL6D+EofLKdsjhiKKSnnYwaH8
	 tXArcVis/oaBMhrRPMmhabRs9vVL3QMgUIG4tTmWfCPBvpxOf/iSWZHU3LgHGRLrcnjmn
	 TsLLEmPUTm6z+eo88reicdeT3BD7WSYy2sdD91M8Cc8jXNqij9Bmjk/xHKpI490B72VVD
	 0c87m0avCL8am9RWeqGt3f6giJPJcwvGxQat47AKSN1qeS1a5gziolLD0Qxp1/EFtB9qs
	 C2Pv/JZMcrLnnIIr4wNRfjxOuaawPW0h+K0VQtrPv+3Fh+UNLNHDXyewzV+TyxxISAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXKfkfwp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FDB606A686;
	Sat,  2 Jan 2027 16:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXKfkfwp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798909044;
	b=r440Ypv+nAPsXh90ZJf8qBnjhc6/Hmh7U/9V75pr7JPq4jctpfrY9zs5FQgtSqzx5ire
	 eit5+7zWcZZaeXaBSdX0LuuEeYUX/2RTzCPfX/cPFCRHh0/O/Yg+CK1eMtkltHnWxUv/7
	 kQfzgD+OlcaxTjqa9OGTSctzJBAkwYPu+YeQf5obZacs3yphbfs6yqWVsRai5qVScu6z0
	 wLhxyxdmF2xC62fhdo5oFO9OKo5jzupuWKbTQcu1puBQwisXerQR3Tjsdzdm05kbQC0zJ
	 UH7xbX/NS3C3S9XUQkYUEhrAFy0EmSLRUZNtlgkPRXcsgP18bQYkLac36WwSO0NUtkg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798909044;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=nUGLKrepshLdaSkH7s8Nn6OOfAwNZe3KEXFH1T6z1NM=;
	b=vLMFB0Y2t7Z0tvtdBa0QTAf5DULpBwOE2fugrKrD/C1A4OvY9MZWwyotoE3n1M3pIRgY
	 oCTis+ykUxHHwxQTzZBLYknuBl1SwTSNRxgMos90wcbax+2mHHbB0V90qYdzLLohSwoPV
	 Ursl5tbjhpLXxDYSREJGy5dNxK47zDqrnsrSpG5zt9F5t4sSSqlMNvvTJi/IrsJITQ/Kg
	 x12y6yTOvvZlohc7H08UJHyyyAQI/8f3bp4fc4EZB9p5Z+jdaIlYNc0C5Eu1+Uq1nZABb
	 tLWIpvyq6GfmP0rM9NvsvTLm76h1nhiaJPh+YaJd6bL2Cfaug4V6Q09oGuxxPaRVLyA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2E5951F000CA;
	Sat,  2 Jan 2027 16:57:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798909044;
	bh=nUGLKrepshLdaSkH7s8Nn6OOfAwNZe3KEXFH1T6z1NM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=QXKfkfwpwwvgewl4pF6B0ia4Bgb25DpjbKsHW8P2kKvK6px3iUkpAT5EGtD1LzBBQ
	 v4mLF4fJ4Cm/ljCnHymVS/fDEcZLpAtNvHXhOMPsGBilrWxtFGk1jHlLzKnGkELFAW
	 pJpwoySLfofqPAp7i3yZL7hZsaJr+p4O3GLz4Hqqqp9mR0FwdKkjOlq/2C36zHLupM
	 V1rV9OGNt5VPWplQ/P6BiKOFtTgPCWZfxJxDxyJzxv0zwf1qM4BQ8q5JpTwkgXcP/R
	 e7VgHUQ2YVWGJQSpjbKy6t51ZdPA+IIHTjcqyNUoqTaF6ijowJGY7cnvaphFf+yTFg
	 gEV0qtwKbaweQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 785A459667;
	Sat,  2 Jan 2027 16:57:23 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH net 0/2] net: ethernet: mtk_eth_soc: fix DMA unmapping on
 close
Date: Sat, 02 Jan 2027 16:57:20 +0000
Message-Id: <20270102-mtk-dma-unmap-fixes-v1-0-8db25353f417@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/0VNSw7CIBC9SjNrJwKpafQqxsUAU4sGbBjamDS9u
 6ALd+//NhDOgQUu3QaZ1yDhlSrRhw7cROnOGHzlYJQZlFYGY3mij4RLijTjGN4sOLhee3W2bE4
 EtTln/hq1eIXEBW4/URb7YFfaXotZEkabKbmpSZYrOEqhXP4PsO8fPCnZl6QAAAA=
X-Change-ID: 20270102-mtk-dma-unmap-fixes-7c41d09be25a
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 John Crispin <john@phrozen.org>, Michael Lee <igvtee@gmail.com>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798909042; l=1453;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=vqGWOrdFBzxsKxgCpc49tJ+vsQiO6NuaDzzaYOyv88I=;
 b=xBOMKC+oafODziW5k3+lcayE0CnO0a1wqd3eP3L5pUi2HJSJ0lB41KBnkyQZ2WEWAOsmab6aQ
 llavGZ12CdjClvYROmE5Cb7c2UkRRBiGGhYtccznH/53ZP4HevT9p6Y
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com

Two fixes for streaming DMA mappings in the close and reset path:

 - on NETSYS v2 and later the driver unmaps RX buffers whose mapping
   belongs to the page pool;
 - the QDMA scratch buffers are freed without being unmapped.

Both problems are old. The series applies to net on its own and does
not depend on my other pending mtk_eth_soc patches.

Tested on a Zbtlink ZBT-Z8102AX (MT7981B) with the net tree,
CONFIG_DMA_API_DEBUG, KASAN and lockdep, closing both MACs under
traffic 20 times:

                                 net       with this series
  DMA-API errors per close       4096      0
  4 MiB mappings left per close  1         0

The run with the series was repeated with heavier traffic, with the
same result. No DMA-API, KASAN or lockdep report was seen with the
series applied. No swiotlb or IOMMU setup was tested.

Claude assisted with both fixes, the board tests and the text.

---
Gleb Pesin (2):
      net: ethernet: mtk_eth_soc: do not unmap page pool buffers in mtk_rx_clean()
      net: ethernet: mtk_eth_soc: unmap the QDMA scratch buffers

 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 23 ++++++++++++++++++++---
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  2 ++
 2 files changed, 22 insertions(+), 3 deletions(-)
---
base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
change-id: 20270102-mtk-dma-unmap-fixes-7c41d09be25a

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


