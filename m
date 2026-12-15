Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797373496;
	b=blEVSqdVPhv1NTm/AEA3tbRSsthmiZDnC06EB1LWfjv5Rvabw9o8ePYr9OgNIGKnVSV0
	 HqfDOhFBoRWeV0IiYT8a41J5UJl9nLXu68MKcyF9p6wE3aCqtQV0J/TTDdzW4p7mBoMKG
	 nojKTEs3p8itG6FA4z9NR14P35ZqlaKOnYSCmYhTGR+su/Dy9MKA5trK3aVhYVbmfqCfx
	 o2+NVXXs+38AY3+f9JBNXaoI6mHcwxP4VbyJH4tEIT4rJpYB/SztMETEeVlh+sTNrpsYM
	 /j4LUoaiJdI+Msaz5WV3Be6SuVrJQRTBJrNSl+atUInYNeYIHXCddLbY6s//ZF4/MIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373496;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yLEk/c38ja8pEenTdxrDLhoaU6H1TmO28bhQFtldXwU=;
	b=fNZ2lDQ2GWdwyYoq9Q7aHiVZ0XdjOaLwJS930z+VGVFyHKMVo5rGrLb9qUPgTR5VmQPB
	 7D4NXvrY+2/aOBonhiwcohkIsysTEh772Q4r1ySqhB5pgNEjl0Y1cyUCrwl55EMscd0yQ
	 1OR3osG4hSDgm1F89y3g9TnPUtfELiRTT9oMNopy4ebhpRtUfgu9k92aR9H+JnfaGI9BL
	 EZum8cAo6HcirlEuWpzeKMPM5evFdvBUKMAL5WlkViKh6gn0Br7lf/ju40gdu1nMoZgtH
	 O91njgSa22ls81jiPJJKYBSPuz98KZuaGOkWpnMtoHdtIIzcW8K1WJ/TO2FHk3T3OsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GpWCI+aZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36FC4606A321
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GpWCI+aZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797373495;
	b=vAJ9LSt/OpI2j75gmRzSNMifTxjAOaT0ztINVEzO55t59tJZkqItGRxaQYV0GW8GwGSi
	 SFYE65UKu5RXhhWgjWMoXdei2i6Mf7Pgp4SJMYOPI4dmcn7GMXMcpTDjZgZEdrpe3PGXq
	 8awb1UxTJkcoREeE3ytZt10r25PW1x96qjgDb6O7UXXwPdCDCkcgVr4+YKpctxjMXS5B/
	 pZLZgxqJuQxsHMjXAfR8EUJJc9UwziBfDpp22KFe6JWYSE7FbX00B3m30D2MLvgrkUrw4
	 p859zUo9oiLIpK/ixqPv77mMXWkOOWfpoRX28UmC68kMbves6UXuaKYKnN/1r+b7hUg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797373495;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yLEk/c38ja8pEenTdxrDLhoaU6H1TmO28bhQFtldXwU=;
	b=nLMRo81Yc0i4xn05uKvTh0FE5ybEfikVhNFY7SeVtPVpSqrCtLrFK4jAjfJc6Qb4KDW7
	 aACtwV78gzrXCzuk91RPpRlfo+DBajOnXg8Zzcx8M2fIPVK38g983teYEPIq+H1bPoIVC
	 UqTyQ/uBEA2ja5aE8CMm2WM8zGMigQebLyLNacDwPL62j4i3A+FUFuRfxi3IBDGpZ4snq
	 X6Xjd8bx3TigU5a4cQnCT+TbOSPm7ANtxr1d8OM+NzP+gz6u2sUgqh7XGsOWztF/h/UAp
	 iQqKtjCUcZlrXaQcE8IqkunSqbcDKZXLdm/YLi80tz6o55d+lIlI9FTM5LTs+Nx0/Fg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3D7201F01567;
	Tue, 15 Dec 2026 22:24:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797373495;
	bh=yLEk/c38ja8pEenTdxrDLhoaU6H1TmO28bhQFtldXwU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=GpWCI+aZLVlgJI8WIJsFvhSduH0Ohgfehj/bvAOpbmeLu7Ap+DXs72RxDMSpHAmv1
	 jaVnDiTn1o9+z5eC82fa1JD1vZ3Lg2GDROUqdhwPX0pdMxNCVTck4wChO9ShzOIcsZ
	 Ebz5wAhb4kZLdDRYNA2sUasj9T4EBPElgmSQx1Dpz7nvkPL00phIFwjA7Bls7OzfAG
	 HWP3mYzxQM88xlFEJPO9MWvhCSQbViOo5stulUNn7h8b4rCDHHsOGhtJFpDQcE+kya
	 xiCnI+uwqfF2MPk3lpolf/t3paIwXaY70k1AXjeX3rszVcYW372MeEZ0DrGsuNq2Gk
	 avf2WyKqxN8aw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B004854398;
	Tue, 15 Dec 2026 22:24:54 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 16:24:55 -0600
Subject: [PATCH net] net: thunderx: Free the RBDR page cache array on
 teardown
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
Message-Id: <20261215-kbug-l3390-v1-1-b5ef623e80df@gmail.com>
X-B4-Tracking: v=1; b=H4sIADa+IWsC/yWMQQqDMBQFryJvbcAkKMSrFBfq/+rXEkuipSDe3
 ViXMzBzIHIQjqizA4G/EmX1CXSeoZ9aP7ISSgxTmEobXaql20f1ttYVikjbksg5Ry1S8Ak8yO8
 /e8HzhuaRce9m7rd7g/O8AMfBU9BzAAAA
X-Change-ID: 20261215-kbug-l3390-dd135dd999da
To: Sunil Goutham <sgoutham@marvell.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797373494; l=1466;
 i=zzjas98@gmail.com; s=20261209; h=from:subject:message-id;
 bh=6rXwpHSJtaIEUxhCLCm9dEU82z9J6Z8shnPZSPHZYWI=;
 b=FOq307CFepQLd7jsJcpqZyF7Dy2+KwjbGf5OoOqHckAFzqq/cauUpsVBu2QyJclXWqVtuXGhK
 4QpClhtgtYIA9w9V/X62apRCS9EfesO7xhrSWgC/E+1Hfc1gi40cqGQ
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=HjBxYGLAafapgD/ZkFAPuZPQft4Em3KsG+24pbfhdm4=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261209 with
 auth_id=1816
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

nicvf_init_rbdr() allocates rbdr->pgcache each time the queue set is
enabled, but nicvf_free_rbdr() only drops the page references held in
it and never frees the array, so it leaks on every RBDR teardown. Free
it in nicvf_free_rbdr().

Found by a static analysis tool.

Fixes: 5836b4429777 ("net: thunderx: Support for page recycling")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/ethernet/cavium/thunder/nicvf_queues.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/ethernet/cavium/thunder/nicvf_queues.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/cavium/thunder/nicvf_queues.c b/drivers/net/ethernet/cavium/thunder/nicvf_queues.c
index 3ffa672ca29f..8ebfe0395c38 100644
--- a/drivers/net/ethernet/cavium/thunder/nicvf_queues.c
+++ b/drivers/net/ethernet/cavium/thunder/nicvf_queues.c
@@ -369,6 +369,7 @@ static void nicvf_free_rbdr(struct nicvf *nic, struct rbdr *rbdr)
 		}
 		head++;
 	}
+	kfree(rbdr->pgcache);
 
 	/* Free RBDR ring */
 	nicvf_free_q_desc_mem(nic, &rbdr->dmem);

---
base-commit: a6beb9999c18f98613e49465ff52132969d5f5e1
change-id: 20261215-kbug-l3390-dd135dd999da

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


