Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797916593;
	b=lZ+VVXCZoJacFdoUSClQDKRklK5RfvD8nsODQwozve0sauda+Jxn90dz0sGLLXJZw+Dl
	 Fhu3+4bmroOEk+zYMopO/YPRH5V0/tcxWNQy0qA6Y8SWOVjGbE4xLjEfpn+YjL9X6ISm3
	 B6rLHifwkYgI1hQCHeyxtooK13QDTf/EAoofLZy4LNVCquMnMO1rz5aOhQ3PhKaqq7EEF
	 Ia16vJrMJBSJ4RDY716OK+Loa4HpD/R6hDTtt1M5foAi02xTKA2v3V/E/nxhA/5a8GDhM
	 glmYC9ngsQNPdJsBq4m/3XHZkuG6650qAyeiHMPRxRZK9AFScomq20T8OKz7BQoh/dA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916593;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gYxI5Al49vjnXp4X5brtXyfvmBcUUeSo45dh7IXTMgc=;
	b=K2ji2qfRH1/zQ6y29G4HeKkzqMRF0lKwp0rg6M6bKjn2C3nHJnlqJb5p9aJqjGjV1v0n
	 4G2dYdvGCCf3ALDui84X+awUa+oqzigAExraXIm8kZbcwT8zST8Psk/3iLiHpvMUVTzHw
	 VyukvGN1+6ux8Cv9vScEcnfaIQDxlknuibLbu6hOrKZznYfXzzQRRCN53hEVNmxy5EL5b
	 zF6WRdzkOrXqfV92VsxUJ2ud4EtEko4o3CGanecTCBjFglZv9N0KZO/SNSgsi0dUiQudu
	 cITEDud2/51sOlU9e77eYvP+ZZEan7yq+It977gatRUXo+A3XUbmIjh/0VwMy09bWnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWDCompX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B4B606A33B;
	Tue, 22 Dec 2026 05:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWDCompX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797916592;
	b=Mllt4sn0My4FrFU+PJFfT0v3ixh0vI7wgO/fCl8Ya6vOAU619Vecvy0ei8vzAO9tNJL5
	 ITTvnjoA2Yuz5/mSv/NZgF+CMshr7nJdvnzdKSMqxZFmK6fLcULzrE6RMtASuRMPNDEeA
	 wuOTjF2W10q9gsQXRH0CZraugTDtpvN4ShiIzWw2gv7vvSQTbWREGUxoh3e9WKluAMG1U
	 F+YfxMGrTR6EQa03wZRTvXWRAC75YmAxF35x6oteMkO3qJNbj1BXJSx5xOsiH3Q3hBn/D
	 LnSJz2xl1jYS9z10/AXvuMrSbf3rWJV7ZLs/eTyTIPQAnGq6e4r3w+gYPq+WxBDU22g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797916592;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gYxI5Al49vjnXp4X5brtXyfvmBcUUeSo45dh7IXTMgc=;
	b=ytmChfcybrbShOS43dDDLd+Fv7webSri0ob3EsWhBsSvhcNOUlkMolxk+N0hgdImqPff
	 KtF8zTFAdACr1hZUtLw2//sHPudyqDI7CRZ8ZZxHP2v6wbpOkOzgjcWM8dzvei/Q2+gkm
	 hO6cLCqCUaXTGZwrNANkCg62tgt6/iHwf7QC4yo6y57sPoEeh0ZargyLqs4/hAQ6moz+j
	 P++1gDLBQbEY74+cssgDbVo1Tp1+10dscO4l3BudsCC/CqK6miuJO3+YzAmXYKUCb1yab
	 z7UauH8jxIo4Ajiry5VxeFPNENMukpR+OSYLCI7IUrNlh5uowmy6om3CbohL5ukoPXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 297F61F000DA;
	Tue, 22 Dec 2026 05:16:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797916592;
	bh=gYxI5Al49vjnXp4X5brtXyfvmBcUUeSo45dh7IXTMgc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZWDCompXqdf+ysqeVnCmjoYaovVEBRyNi+g4dx335MT6B9zX4Bjc0RbZyVUm/Dbpv
	 Gz5sasG8bYLBK40RcKjONcgxgT3mfBVn3l6qYk/4FmxT/wsGIjy+VqwcxABh0g/scg
	 c+RzyPq/9WEMMSJTkgPRKqVHZUGsZtnYyF0SghhtasG5GyBSjLqsWp9Hrvosimac28
	 xRQkBCKAPEd4TCkpyHAZjR2rEiyl486IcpsJ00+rMJjLFI6SC/UVdLIaLAokdO+85/
	 keEjW85wnpBjxeu6iQzgqEXHN0OYGC+mZvShol5RPmXxirJIBPjdD/d2zeVY5BWAQt
	 xQeaHQKBXsE/w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A9A755662E;
	Tue, 22 Dec 2026 05:16:31 +0000 (UTC)
From: Yu Gao via B4 Relay <devnull+evangao.dev.foxmail.com@kernel.org>
Date: Tue, 22 Dec 2026 13:16:30 +0800
Subject: [PATCH ipsec 1/3] xfrm: iptfs: orphan subsequent skbs before
 aggregation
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
Message-Id: <20261222-b4-wave1b-iptfs-v1-1-f0ccb2f9f18c@foxmail.com>
References: <20261222-b4-wave1b-iptfs-v1-0-f0ccb2f9f18c@foxmail.com>
In-Reply-To: <20261222-b4-wave1b-iptfs-v1-0-f0ccb2f9f18c@foxmail.com>
To: netdev@vger.kernel.org, ipsec@lists.linux.dev, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 Steffen Klassert <steffen.klassert@secunet.com>
Cc: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Christian Hopps <chopps@labn.net>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797916590; l=1512;
 i=evangao.dev@foxmail.com; s=20261125; h=from:subject:message-id;
 bh=9J79jn8B7MwNcQHPe6VK3FNMxl3Hm02HNhss8SClW7I=;
 b=0HzOT35IK7tjnCpsnIcKVNg/tdGQCxhX4p0SJQ5WEel5kUueal4aOCr+zUyryNx1PkeWee02T
 ayWqMBcWl7PD/cIDKtA88CIFtwyzdFMQ7t3tszb7dTDqqhF8oD40KYZ
X-Developer-Key: i=evangao.dev@foxmail.com; a=ed25519;
 pk=HtDU+fHDhp/b7yb+opRFNaSEtNxybJRlJ2dM9BnxMwU=
X-Endpoint-Received: by B4 Relay for evangao.dev@foxmail.com/20261125 with
 auth_id=1956
X-Original-From: Yu Gao <evangao.dev@foxmail.com>
Reply-To: evangao.dev@foxmail.com
Content-Transfer-Encoding: 7bit

From: Yu Gao <evangao.dev@foxmail.com>

In iptfs_output_queued(), the aggregation loop calls skb_orphan(skb)
instead of skb_orphan(skb2) after unlinking skb2. The outer skb is
already unowned (orphaned in iptfs_first_skb() or newly allocated as a
final fragment), leaving skb2 attached to its originating socket.

When skb2 is appended to the outer frag_list, its destructor and socket
wmem reclamation are delayed until the outer packet is freed. When
iptfs_consume_frags() transfers skb2's fragments into skb, it shrinks
skb2->truesize before consume_skb(skb2) runs, which can break socket
wmem accounting for destructors such as sock_wfree().

Call skb_orphan(skb2) instead. Tested on the frag_list aggregation path
over veth/netns by tracing sock_wfree() relative to xfrm_output().

Fixes: 0e4fbf013fa5 ("xfrm: iptfs: add user packet (tunnel ingress) handling")
Cc: stable@vger.kernel.org
Signed-off-by: Yu Gao <evangao.dev@foxmail.com>
---
 net/xfrm/xfrm_iptfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index a0df08490..e6ce1226a 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -2302,7 +2302,7 @@ static void iptfs_output_queued(struct xfrm_state *x, struct sk_buff_head *list)
 			__skb_unlink(skb2, list);
 
 			/* Consider the buffer Tx'd and no longer owned */
-			skb_orphan(skb);
+			skb_orphan(skb2);
 
 			/* If we don't have a cksum in the packet we need to add
 			 * one before encapsulation.

-- 
Git-157)


