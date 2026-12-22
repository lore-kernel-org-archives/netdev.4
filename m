Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797916593;
	b=IA90WBcT1U79Ett0PnGQa3iMSkN4jC8Qo6qL3gCrn0O/HwquAaouwawA0Yz+/5GlZgyr
	 RugnkOai05seGHzhImtIQYaidXz2NmeIvGp/wfR8JBWK6h7cfwTVGsQOzlQHqSHz2setD
	 2AowWt64eDSVUIjfnqh7ruVTt1CvCv3GKA8qWqDzq3VcTxOAyDdbAGWBzjjm6zqWbn0vS
	 i1WbDwySscTlJDoQ39axXw4VXnIkDCS+ptfPsiHuMITgYe6HT0IQmP76iE+TO+bJnQ4d+
	 NH0fy3qn4dauADqoLmosNLSHWi0TQYzRSJcMZS+wZbayF7bDF1ZPInT7sjXonQ/v2+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916593;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=wlS7mNh1HnxSI1apJzqX4HOX57PY8YchHB/161aB8V8=;
	b=l4RUIdPrzzLXnNolAOu9GnOuVxgJJFNV2RBTLjbvLaa773jY04+upqWgWJqpdVApn3Dv
	 1WZdE8ke2KPdAp02AbdzFamPdSLzB7BRLYvf3d3QGnYxsSqn4mPw2ba8vBrVC32s5gkqB
	 AXUyJiQU/GeKD/foWDuylBIUWIq25FdKf5GBeqpEfU0wJ5ZhOXvTfE7aObZZ3q7IzOn+S
	 LXbwLS9jKTjvDCVD3A4ctD05T3lsbZwlHm7yYOznWQdF3Bb+hF5Lid+OkyYk5lE7Ez+LG
	 0Q0/VuHrxY2Fvj6KV765uES+wuyBMG9kKqaVWt8hi6yxQZ26j1ow7SzMq6q+CO6bzgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DP0CGHLF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0798C606A33A;
	Tue, 22 Dec 2026 05:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DP0CGHLF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797916592;
	b=HnVqHdE2q6O7W5QigknNL6itsT+iDysm03bhxMO1Lg6dmI+x6/6Dsan4OoHIFg0L4aF3
	 wrbvtGzSR1Yg9V81BHYUd4HD/6gpoEzqebN8+AbljY50+tV0Cui4oFgUAKefE9voYPOQO
	 11z9z2r0gA21FBEmjUJaBO+6UyPDNRFSCmgrkF97BifkWD7JlYiLY01iz0gW1lVe497CO
	 J6qH/d0sIoLv0oX4yrgMH/F3tOEZoKRrqXP0FGVfeJY0G906yKy7Zi3M6q4RZjtE2CIJi
	 4kghgvG6EUXaKdf/tFJtzBj2YPlbYV0QoVjVszWArYDbMif242clb4NmIYVUn7V4zLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797916592;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=wlS7mNh1HnxSI1apJzqX4HOX57PY8YchHB/161aB8V8=;
	b=GqpnaGK29W5NdaEQY2WRRAx5odcj+nWqtzP13QqgZjLnztXO8uZ+CaGl+a+MMcjkFMnL
	 h5D58KaxR0HqEbUbTZh49rF8jED6TwUSzWEU65bgbENZ6RV+OpZjhMeF47AKdyl1XGIhQ
	 5XDI2/PRwbDSztN01Bl9LIQXiQ6sB8Hrbc7FXD9FJt2vot86b+VDkU1ub2+pTzcVtjEXT
	 wum/qHhIxgt7t1Wa8RRMfyju5fXYpONTs5YtW/hUnaplVTd9ywRdIR7gkzkDc7zCstYeN
	 +jNpFJ6c/Z9ndL7b3Bhj9F28TQIySU90qSvgDewl19MJ690unaJ/5QOrkVnIOZqEZ/Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 12E3A1F000D9;
	Tue, 22 Dec 2026 05:16:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797916592;
	bh=wlS7mNh1HnxSI1apJzqX4HOX57PY8YchHB/161aB8V8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=DP0CGHLFdqRoibcP5PXHZPIHGcsPN/8R6wmWcPRw+uBw4SQ0NMfWe4jh206YgBK6c
	 R24PWBMcQk+G/4qvlR6mJTRTAlGhWBGy1HZ7ApQpIU8raF+72fAFU58lJP/7URcQLv
	 +vYVLHs8zboGCZAbi5HvTpD6Jna3wcTuTKhVfl362NuiLQhwWyHAG0BaZu23UQQqRq
	 n2p1EkYgqWgVOFuukz31AnB7A8NDE3bbb6rzDtPbUcKlYpeuB/q8h0Z+v/LX3jybet
	 +qiQtqXpGmOdw0U406/ehWxLZxrsMgb++R8chRtcWrdGEh10kt2JdSyG429N2CluI9
	 JlTjiaoYN+YWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 67A1D5662F;
	Tue, 22 Dec 2026 05:16:31 +0000 (UTC)
From: Yu Gao via B4 Relay <devnull+evangao.dev.foxmail.com@kernel.org>
Subject: [PATCH ipsec 0/3] xfrm: iptfs: fix skb ownership and packet
 reordering bugs
Date: Tue, 22 Dec 2026 13:16:29 +0800
Message-Id: <20261222-b4-wave1b-iptfs-v1-0-f0ccb2f9f18c@foxmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWNwQ7CIBBEf6XZs8SCxUR/xXhYYGvXRCQsVpOm/
 y60xzeZebOAUGYSuHYLZJpZ+B0r6EMHfsL4IMWhMpjenLUxRrlBfXEm7RSnMoqyobcYBmPpdIG
 6SplG/m3GG3AS8nDfY/m4J/nSbK3oUEi5jNFPLdqqxxdKobw/wLr+AQQT0xGfAAAA
X-Change-ID: 20261222-b4-wave1b-iptfs-5d05ad425e39
To: netdev@vger.kernel.org, ipsec@lists.linux.dev, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 Steffen Klassert <steffen.klassert@secunet.com>
Cc: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Christian Hopps <chopps@labn.net>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797916590; l=858;
 i=evangao.dev@foxmail.com; s=20261125; h=from:subject:message-id;
 bh=KM7N4gjXhm/TlmI65AcXTSLlhn1nnx7hXt5/voxVdug=;
 b=9kjARZHAOG7FkLOIYMHzADpJFWZfDrJRGbTL/sMAFfqKDFi/aWzCkk4MhoaR4D3KHDL5QdYpF
 Ul8oTdTc0ImBpiGUYEksZTGJ2aPfRdTeF94ui2yPsZb1+rO9MocFYPl
X-Developer-Key: i=evangao.dev@foxmail.com; a=ed25519;
 pk=HtDU+fHDhp/b7yb+opRFNaSEtNxybJRlJ2dM9BnxMwU=
X-Endpoint-Received: by B4 Relay for evangao.dev@foxmail.com/20261125 with
 auth_id=1956
X-Original-From: Yu Gao <evangao.dev@foxmail.com>
Reply-To: evangao.dev@foxmail.com

This series fixes three bugs in net/xfrm/xfrm_iptfs.c:

1. Orphan skb2 instead of skb before aggregating subsequent packets in
   iptfs_output_queued().
2. Use memmove() instead of memcpy() for overlapping shifts in
   __vec_shift().
3. Shift by count + 1 in __reorder_drop() to keep xtfs->w_saved[]
   aligned with xtfs->w_wantseq after partial drop timer expiry.

---
Yu Gao (3):
      xfrm: iptfs: orphan subsequent skbs before aggregation
      xfrm: iptfs: use memmove() for overlapping shift in __vec_shift()
      xfrm: iptfs: fix off-by-one window shift in __reorder_drop()

 net/xfrm/xfrm_iptfs.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)
---
base-commit: 481815c2a56c0dd952f4ad3a0a02f6cc3b5f1232
change-id: 20261222-b4-wave1b-iptfs-5d05ad425e39

Best regards,
--  
Yu Gao <evangao.dev@foxmail.com>


