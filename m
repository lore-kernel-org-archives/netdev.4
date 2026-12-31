Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683823;
	b=bLbQ4TE9ajvyAwC53hz7yCQhaFjIM5uVOAxQetlRnPWT9FWyuP1rmH4qlyksEoMjMNUl
	 6US/BMGWVmx3Qrmrw8J9JpKjYAb84PmMen4oJoXKGlbyEqhKSftL1bW63uGoYB4jYxzyj
	 xLg21HaD7cxXnpLVC9NgAreVeKfbnQ2oH1mVu1AUlfMbbEJ6/9lERfivmlyPvIdDmDNtF
	 0AuKQbJGk8VfBhiTrxQDCP4Cp/JCa5o2nj3SMnV7B9cZ1KfBsk1ho6noQV+t5bXC4bFln
	 7s4HjohSoVhID+Fo6LgnzrPUVNwBhaALNrVve+Rn13HMeiVOfz/FM77DzcbZSWBo5ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683823;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nlM5Ld4TgVpT13sRB2SubuVEKDo7s+ynwU/1ypldQlA=;
	b=tt8dkqx65QlYA262NNdyzOwwn/4wUnL6h0YmpCBKQGcMKMIfpLsGzpIfSE1cjxm5ccDs
	 nDDtVzA2WlVXp7guw/qhuwUIqSXk0dRsq863lJU+hvUJQqDhLls6EluLLCt8FhSw4irrB
	 EU5FTnVbZ9hu7Kto5uNs5lt9TQzJ0QXOozwUc+cogM4KJ6q1ubltjlkRW9nWl/U1xVjSx
	 6tFfhIctDwmdTkUGcD768M6aUaa/Rz1HAIykrJHccDg/aaG5z9gjkMtiZ8qKgOvA6fJ8K
	 zYiw5T4vhjLZg3I4qZqy54wKvGLcjs0xdQg0PgL/rHJbdIUW9FxP/93lW5UxpCPb5qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E973A606A685
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 02:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E973A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 2e4e885004c111f29a56ed5b684f684d-20261231
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:765141ea-8538-49b4-9e57-d33a1d0ab5db,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:4f1e641ff271a49b5a207742318a379c,BulkI
	D:nil,BulkQuantity:0,SF:102|136|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-
	100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 2e4e885004c111f29a56ed5b684f684d-20261231
X-User: xiongweimin@kylinos.cn
Received: from xwm-tianyi510pro-14imb.. [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <xiongweimin@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 2040829109; Thu, 31 Dec 2026 10:23:35 +0800
From: Xiong Weimin <xiongweimin@kylinos.cn>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev
Subject: [PATCH net] virtio_net: reject unsupported adaptive RX coalescing
Date: Thu, 31 Dec 2026 10:23:35 +0800
Message-ID: <20261231022335.1439685-1-xiongweimin@kylinos.cn>
X-Mailer: git-send-email 2.43.0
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

On a vdpasim_net device, ethtool -C eth0 adaptive-rx on succeeds
but ethtool -c eth0 still reports Adaptive RX as off. The same
happens when setting adaptive RX on an individual queue.

Both setters use virtnet_coal_params_supported() when the
corresponding notification coalescing feature was not negotiated.
Reject adaptive RX in that fallback with -EOPNOTSUPP.

In a QEMU guest with vdpasim_net, both requests now report
"Operation not supported", and adaptive-rx off still succeeds.

Fixes: 6208799553a8 ("virtio-net: support rx netdim")

Signed-off-by: Xiong Weimin <xiongweimin@kylinos.cn>
---
 drivers/net/virtio_net.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 5eef2c3159638d6870227bae887f005c4a2d34fd..ffba54f9e51ff4491c9bb4b84f282d796028c1e1 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -5432,7 +5432,8 @@ static int virtnet_coal_params_supported(struct ethtool_coalesce *ec)
 	/* usecs coalescing is supported only if VIRTIO_NET_F_NOTF_COAL
 	 * or VIRTIO_NET_F_VQ_NOTF_COAL feature is negotiated.
 	 */
-	if (ec->rx_coalesce_usecs || ec->tx_coalesce_usecs)
+	if (ec->rx_coalesce_usecs || ec->tx_coalesce_usecs ||
+	    ec->use_adaptive_rx_coalesce)
 		return -EOPNOTSUPP;
 
 	if (ec->tx_max_coalesced_frames > 1 ||
