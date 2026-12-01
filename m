Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152396;
	b=BY6xHXWYVXqPiHYmZ3qfpWa/lc1239F1eM7KAwtSkwIlqzfUvVAicWl3uxshTg3UIL45
	 fJ3kaRGNbBYcUw6eiL3abASTNgFbBnkbproxeE1TmNhUWkh2srU/WsWeNBn3z9eMK818g
	 lSCA5VGIRLxBr1R3WCP3eGOCkjjynq95SNWDdXREj89Iu6W4z4rTNnqmgTUGI182OtNJ4
	 hrS9RZAU4ElwsofFWDMjTvywNZeuNVNUsRYwSPe2PGe4vn0H7FzyyyOjnTsQzsQvlzpNX
	 F1XxNvO2oKbZZH5Zy+gP1AoKKluwB7mL4yNsDZMU2fD3mtWSrJ/nnNzU0Xp8tqBGybg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152396;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=v2eJKrNDMWR29fg30GKSgMGTNqLUa9V9745x2glSWDg=;
	b=Az3fiX1dcRmQ/LHFGB9SdKrlrAiYdhJUJGJawQqjpY6PEip42XBU37JHJ53XKbw2bqPq
	 dm5CZyRSjsab6joxBYad0tEBykD5qnMO4qANpQ8XhzQdGaU5UwJ1MfF3+zTJwmwh/SMnp
	 ZalvDQmijxQtW96ZzuwNhmYYEppTpO/V4zDTU125+Q2+0g7sep50asFhX3NJ1udJUG8/P
	 rJQhwGN6OOMDY45kdOfBTJCWQljM8uJFZZqXvdrFxiFGS+nPqMQOCz11qm+EyOeinbdQw
	 fYVlWm4OKINIXycqXQ7yI3rw1Q4zYpTdh6u6CAv0ExIVgm5F/j6exZejXdgOc/zXYIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2ZUAyKo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A6F606A322
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 19:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2ZUAyKo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152395;
	b=naUIb9QUnzDOGLa6SiSKZEb246n/uzvwqqui9NVDMEMykTvrowWTbvjtP9Tu4qkBLGoz
	 CAUr2VonL/R/G6ry3wYOwXIy9QvaPQiPWwpksikA7h0imtBVelqKQehJtBzdm1Gju5bOR
	 qfzowHT5BHEeiA6qgH71T8nne0OUEYQg78r/bjNVPv+UpS1NILt3vsklX/HalNwLn/uCl
	 uBz2kFD059THIquAdIMEd2j5mMW3gXDZIY0YU2Ex91uQrAr5EVtukMkXBXfhruuRKM71P
	 Kmzfoq2Q8nYT7XGVwvP2QBUYKom7fvhejsxu7swmFNomMt/5R8mYYHuVZOExhfS9/Xg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152395;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=v2eJKrNDMWR29fg30GKSgMGTNqLUa9V9745x2glSWDg=;
	b=Vr1AYRtNrwjXIwyAbKaTi2w068xTmqIsjaJ8UrnP0gxHHd0BLKaI8UGO00sDVAJfxfo/
	 GYmU5/yHms/Nfs8jJHZClEovYrL23Nd+KhJoRvCh2vrGUPtoEdcuhC5/5BZdv4oGaXxcr
	 DgVT/l2Zi4rTUdWQfouWKAUvIhuwEZuooNhn/JgOh+SlqrbW086uUo8YNSxd5Kl4kRZNN
	 7LLgGoSN0PAhEsDBk205BVw7cz7y3Cq5Ct1lmI4v+sVRVsWWt6pGsvdO401v0SwFbo/LE
	 YWVjJjRnMFXOzhNrtEHMJ4KsXM49Lt5icvreY/BwbtFmtbB0a9SLUwM27wT6q5tN/WQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 29C111F0089C;
	Tue,  1 Dec 2026 19:13:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152395;
	bh=v2eJKrNDMWR29fg30GKSgMGTNqLUa9V9745x2glSWDg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=h2ZUAyKoGzPISQBwHhi4vQljF+U9d3XNeqifpFB6AQkj68rULRb/plz6a+yZPs70c
	 RVUWQQO8DpVoooGGo5VCU/Nms6yfVQcmPUCIUTKCF+i3zOaH1NnS8L8iSLqrLQb10D
	 8SqSqp9IIXWgmcxxbxoadtDyDpcv81rRzRhJOs/JWhK8zR82XOuD0+FAj/hDDOw09z
	 m7Xn+kZw0cvYZJdaxPv8bnPQSU/7AJ9D18iiXZP9PFIPA94fXWbJSkrlAKH6Nuiap/
	 qwiWSg6zowAtJQDceLPwk4b9UmXDwADOsm29Sr3HEpvFmQMyMdUhuE/HE0UXFyGSgQ
	 s+PRCu5OOcuTA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE8584EF59;
	Tue,  1 Dec 2026 19:13:03 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Subject: [PATCH net 0/3] net: fix resource release in three old drivers
Date: Tue, 01 Dec 2026 23:12:59 +0400
Message-Id: <20261201-s2p-net2-v1-0-53345764a1dc@mbzuai.ac.ae>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQqDMBAFf0Xe2UCyUFF/RTzYdNOuhyhZlULw3
 xvtcYZhMpSTsKKvMhIforLEAq6u4D9TfLORV2GQpcaRdUZpNZE3MlMTWvfobBuCR8nXxEG+92p
 AKTD+pe7Pmf12TXCeP4OwgrNxAAAA
X-Change-ID: 20261201-s2p-net2-a6f815908ffc
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Chris Zankel <chris@zankel.net>, 
 Dominik Brodowski <linux@dominikbrodowski.net>, 
 Po-Yu Chuang <ratbert.chuang@gmail.com>
Cc: netdev@vger.kernel.org, Max Filippov <jcmvbkbc@gmail.com>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152382; l=1382;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=ZdTtKWwhEdAxp3QZNQZzPl4Gj3XWzbhrFOJBn7Whgoc=;
 b=qucfhwkMS3b9TbWvgWM87Wn08scuD3rhTYiSMQaXZ2PrsiFBA55ii1TF+Stw00nw8KYv82Dty
 YulJ4sQExBYAG5AH3ZvDYp951EMnwODDXx1wX2UVlNyz/+TSFsUbf8l
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae

Three small fixes for resources that probe or remove do not release
correctly: the register region of xtsonic, the net device of
xirc2ps_cs when its config fails, and the memory region of ftmac100.

I found these with spec2patch. I model-checked the probe and remove
paths of each driver with CBMC against formal specifications of the
kernel APIs they call. The specifications are checked against the kernel
source, and some of them are proved in Rocq against a transcription of
the kernel code. I also checked lock usage separately. With the help of
an AI coding assistant (Claude); I reviewed the analysis and the fix.
None of these was hit at runtime; all three were found statically.
Compile-tested only, not tested on hardware.

---
Arina Kharlamova (3):
      net: natsemi: xtsonic: fix release of the register memory region
      xirc2ps_cs: free the net device when xirc2ps_config() fails
      net: ftmac100: release the memory region with release_mem_region()

 drivers/net/ethernet/faraday/ftmac100.c  | 4 ++--
 drivers/net/ethernet/natsemi/xtsonic.c   | 9 +++++----
 drivers/net/ethernet/xircom/xirc2ps_cs.c | 7 ++++++-
 3 files changed, 13 insertions(+), 7 deletions(-)
---
base-commit: c712df600d056cc35ef7621e43c8e12513bae886
change-id: 20261201-s2p-net2-a6f815908ffc

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


