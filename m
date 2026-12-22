Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797916593;
	b=xUs66KaygfCokwsZ4NeVLZAi1WMDqGkygSPVZJ1iU+J1cOXBYY/APws9XTFsXdbXHu+P
	 cdiJKpoQQnCpEx3qubs7aEHJqwHxhbNata7VyhDFqQ6Tne9NBj1Wk9c+CVKvNlnZkTjFS
	 OHkxAdkZOlM1IWltHsvWB0E2jkjF1hPy/N+IFBqvWVo21cMQ2+0dPf8P73Ju7vkdd4IRb
	 yWfY33yiLcQISNAQ0aahPP/4pPb8plGpU/ggusUEdEJS8pIognrc4QUIAYzhqJ/0l0SW1
	 qdKavYvWMZwSFqa4UpvDUjkeZIWXsCHjU+3N2/8mG64G3YcKHZlv2ipYiubK2pXeZaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916593;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tC5UxhlllchlITBGPH61ptmOVx0+Uy8OwMXrdjrSqks=;
	b=0ndWdaj9Y/ij/B7TrfFAgJCEAbercee99+bzWCUZsXJA/btttE517lfn3XfmtiuNq4gg
	 6Z9kGOIQCLHJxfm/ouDoDwDrjJcns1Y9SvdeLm/6zhF4u5HSvCP0NiDqU81E4QS9eUEAk
	 RmFeUsEh/34qGxHLTjQ5NE73XiIQo4bH87ee4S28//5gFBU2H4VFNmABiJvVaRQWpnPTp
	 p7ne2hVyCS2AqUgQDQctAROpVyCSf04HIaVxrnU6l/uDIntBTG2Npi9+Ru+cH31QQZwH8
	 J75c8EVMFP+LokvqAfOU2x4PXq6iyNlHEAnSO+Yax9BJa06zaDRTg827sl4vcbPjjpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9Zm0YvH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77973606A684;
	Tue, 22 Dec 2026 05:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9Zm0YvH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797916593;
	b=TIULTw4qe0L+2u5inuxMFRYFORaPbRgQqsfINc0h/sPM7Wzg6MFQSEV7+QP4jQBKhZRG
	 FKKR7C5BK3QPjVhXAnglQxRCuASREFUwusD06cU8NMb9DmmKs+EtXcH2fAsfhH+dNvDZP
	 JzGyH0Jk6FrIn55ADBKKSb9heTGCdzR8yIgvWuMNUvsEwnD2k4b6Hy9Biqt1OelZqusES
	 FEV7fE4Azb5VE/Ff+nN+PomueNTPT2Mbia5hiPHkIuFWph2Ecm3nyTW2OoSfwxjwD+Qp9
	 sRIB/9iWhki1t9RpxdgQa3eQ9dTfL9HwecdY9459fIe3OjC4LkfP4DM5hg1HyAdH6Mw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797916593;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tC5UxhlllchlITBGPH61ptmOVx0+Uy8OwMXrdjrSqks=;
	b=vVwHH0WqCunWuEYFCs0e629b3bAFIJVbbkVMj3SiiqONqiyTlANntfW8a1kacfpQ5i3L
	 3JyreKEIdRWr1lSRnq87Y5bY6s6o6yKv9vvVoIcUh+bCdtwzbB3Qe38wGxxAeNZig8YxG
	 giVNeeQ7NCNXZptNC2PZxsGchmz7fGaqlNyun/lR88/MDK+4ICj/zOFHyc5e/xwhR73Jq
	 f3gLAbRlRBBYLFSq4B+g6DRVS14t3axa6OndfhwgID3ScS8HooYe2MkbCf61PPHxGoRtY
	 XwMmCTLzUTyblXMicwLYH0zyrLKPSHzLm5DJ+LBMB5yoX7yrLP7p7seXUv+jqp2MQng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 65D281F000DE;
	Tue, 22 Dec 2026 05:16:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797916593;
	bh=tC5UxhlllchlITBGPH61ptmOVx0+Uy8OwMXrdjrSqks=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I9Zm0YvHND7N3mQ0SCYvmO6oImVWe6IXmXqshI7WQ/W8rkCM1OfrhUxMazzVa2XDG
	 DlCAPk0g9+KmDlwfrjhdpXOGPufnGAao7Ab87seeN2TKzXiTiF5kGkxNIraaHJnyS7
	 dN4mX7NacOgFTbN8gVfHDOxz+X3Pl+fqVEUqxky55A2xR1BhgzbEJ3eo35C3B6uJXb
	 9+nEUmz0XS5Od7IUr0ZA9Fl6JTHdEwoP9u8O/reZro6N2zVTFbVdntq09Vc933nApb
	 eU4ysYnzoCmErJoKvg4yhkMJbdIFR2ouTT9g26YdFCVagiAUHeC9U6m3sGzlygTcKn
	 6kdeagbo9zsrw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E3F0C56633;
	Tue, 22 Dec 2026 05:16:31 +0000 (UTC)
From: Yu Gao via B4 Relay <devnull+evangao.dev.foxmail.com@kernel.org>
Date: Tue, 22 Dec 2026 13:16:31 +0800
Subject: [PATCH ipsec 2/3] xfrm: iptfs: use memmove() for overlapping shift
 in __vec_shift()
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
Message-Id: <20261222-b4-wave1b-iptfs-v1-2-f0ccb2f9f18c@foxmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797916590; l=1347;
 i=evangao.dev@foxmail.com; s=20261125; h=from:subject:message-id;
 bh=BkOp5NHr+uSAPofSYlss1pbjHbgWP55DBlYJ0zwrpig=;
 b=KHf8YIm9TrCBX7o1Br273gOI27c4kNl0chkIePugwCZprju9HEAaptoZDRxSxWhcneteCm7Z9
 odZM3ZyKvAdCyMy58m90+ISyhMgh1DRgUPWHIodMf54G5aQhLA6dtkd
X-Developer-Key: i=evangao.dev@foxmail.com; a=ed25519;
 pk=HtDU+fHDhp/b7yb+opRFNaSEtNxybJRlJ2dM9BnxMwU=
X-Endpoint-Received: by B4 Relay for evangao.dev@foxmail.com/20261125 with
 auth_id=1956
X-Original-From: Yu Gao <evangao.dev@foxmail.com>
Reply-To: evangao.dev@foxmail.com
Content-Transfer-Encoding: 7bit

From: Yu Gao <evangao.dev@foxmail.com>

__vec_shift() shifts xtfs->w_saved left by shift elements using
memcpy(). Whenever 2 * shift < savedlen, the source and destination
ranges overlap, which is undefined behavior for memcpy().

This is reachable with the default reorder window of 3
(IPTFS_DEFAULT_REORDER_WINDOW): receiving sequence numbers 1, 5, and 2
leaves w_saved = [-, -, 5] (savedlen == 3), and __reorder_this() calls
__vec_shift(xtfs, 1).

Use memmove() instead.

Fixes: 6be02e3e4f37 ("xfrm: iptfs: handle reordering of received packets")
Cc: stable@vger.kernel.org
Signed-off-by: Yu Gao <evangao.dev@foxmail.com>
---
 net/xfrm/xfrm_iptfs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index e6ce1226a..026e0a8d6 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -1338,8 +1338,8 @@ static void __vec_shift(struct xfrm_iptfs_data *xtfs, u32 shift)
 	if (shift > savedlen)
 		shift = savedlen;
 	if (shift != savedlen)
-		memcpy(xtfs->w_saved, xtfs->w_saved + shift,
-		       (savedlen - shift) * sizeof(*xtfs->w_saved));
+		memmove(xtfs->w_saved, xtfs->w_saved + shift,
+			(savedlen - shift) * sizeof(*xtfs->w_saved));
 	memset(xtfs->w_saved + savedlen - shift, 0,
 	       shift * sizeof(*xtfs->w_saved));
 	xtfs->w_savedlen -= shift;

-- 
Git-157)


