Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798534456;
	b=Na+NFQHecnhTWV5qfMdjP2yf7rTwSjPB6OThGRAkCbh2R8MtllzPWGkdqR5KVUkGo1Bh
	 B2+lqaLtl5D0oeJM09OW+7WM12/pVvCJPGO//7d/lRIqT5sF+AC1o6JFGIrLt7FKV5/jG
	 21irJG3MXpNdB6FT1zfIHLqbdtnGcr6x4Xtl5wK/diyEWKHJmBFlQfwf+8DJHa6WgqmNZ
	 z8gfbMSXltSF86SxxOifELCH5cvqgLD2pTsfoprqJ2/GqidvOTun9y+rw4067dqJnqjUP
	 3PIBH4YzeESSv1KuD5nSejOSk0NS4yeaUKuVVVJeph2Hox3jK6GHALaYeA0S0xF8HEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534456;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E8axhJ0J/TPNVnU3/VXKwS/iSUMKVorVXINeY9WHnEc=;
	b=fjX1tD19hAVP4ht9RIZaYl2Z6JD4IBEDSmH241u9svAidnGhsr7sGjo2BdEkHiLRgzTU
	 y5h8quhUJy+BCUigcg8IIH7VI9oAaWUW4g9f/PX4jRpvivcKfe+pzEXKVktS1eg9mimeL
	 ClcX/F+VEiD3xlmnQ7yNZLC9VgtNVjIgDA1vziOZT9ZPmxeQRIu+iLdLVW8wxNJPH2LSL
	 TNJs8L3yERhhTCRXLEtde9kBXluKvVFHq1NeSozFd5oNzNW5iKty8edorxbJvX1mPsp0w
	 8AOU06PEg70YgWHkNX6NDbdE8/gfeCxDSCibvgJ1CW8P9/9Tq/KCnZBSaC21DlUVntA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejkn0B0b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF77606A692
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 08:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejkn0B0b
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798534456;
	b=F3v+1h8ohYXNFCXM2FjoiR/eWpzOq/GM24HxOULZ6qsHcu8locpLW+N8k9HpBoUOPE9T
	 jfw39oE0crDM1AqVXuBlSAI9OyJRcf0P6vRrm5L4YHmPcxD/k2oRHU4fYaO9wIuaozsmY
	 GKVvGjQAJq3NZidv/BSaOdLR2od7gIbBI/o+u41KtDU80JSx/jGF1mHuYeBFcaBxpjauq
	 mEMRYnhsv3hrMIX3zVz4lPLctOY+dnu0JgSyI7HBjI/abeJsGglppS8soo1nYbQps75VI
	 OmG3g+1GgEu/dr1sFFIcX1l876nOD9aHmzzOOAJ7fDhNpH8uiAaIODDM94/3y+siI4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798534456;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E8axhJ0J/TPNVnU3/VXKwS/iSUMKVorVXINeY9WHnEc=;
	b=00HSu7zothThBkQPk3lcdtmdGOC1uLAn1X2R8CVrAISz6gJuBuQoIfl3fB1CQUU3jAT3
	 3w0pjbX42yIQXZbrchRS7K8/EcQXiCsAa3+BOZ/+zEIrNwDwk89zAz3dadOU59S1tjPTm
	 p5OmOIfhP4SLdGnjdwnwIv0DJVsBusNDyROS+mmlXBZ2t3SyfSjPB1P5QJg+/bSihWsAb
	 R4/YKJPHw7YG+rjOEWh9yE3aNSyGOIVXRSanVWq4OGU6fuqLFFgKo7PoavPzVbxo8G6ce
	 77rAQvdqxOVwzrChVh6qa5CM7UyhnE9DWS8uW/ybOAZmQKiKXHShd/dCVZsWVWlxdxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 80A3F1F000DA;
	Tue, 29 Dec 2026 08:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798534456;
	bh=E8axhJ0J/TPNVnU3/VXKwS/iSUMKVorVXINeY9WHnEc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ejkn0B0b4gIXG1DEpJ4IVI8XV/dS19RlUJMiK2C2UGu9pcz17spq/VtpgrcWrM4GT
	 UYxegL43+OkBl7Q9633cE4DbQaNS4OrYuOaycy7aYOySxXEOMYFbrK8K52QlRhFfNM
	 bArWxRSeXIy2jdtMSoYJsks3K0hoRhJjLi5XHqZJrRUyOWr7CrP/hhhNmGa2kgnQpa
	 gIwg2/b1SgXbgylvxcOPKugW2RjVGVzrl2rvKbvRFlvecffE3OEexbPUTYiqDEmQtV
	 Lc6OlMKXRCiTGoNcnGzcVQFokHizzF2pvurGyfGv+eNmFSdAn/P3ExDiR0LQZw9R+b
	 yNLX1C2FBEMgA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 00808585CD;
	Tue, 29 Dec 2026 08:54:15 +0000 (UTC)
From: Maksim Kukuruza via B4 Relay <devnull+cyeteam.proton.me@kernel.org>
Date: Tue, 29 Dec 2026 12:54:14 +0400
Subject: [PATCH net v2 1/2] net: wwan: t7xx: Skip TX release when no DRB is
 done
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
Message-Id: <20261229-b4-t7xx-fm350-s1-v2-1-ec45ade0692a@proton.me>
References: <20261229-b4-t7xx-fm350-s1-v2-0-ec45ade0692a@proton.me>
In-Reply-To: <20261229-b4-t7xx-fm350-s1-v2-0-ec45ade0692a@proton.me>
To: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>, 
 Liu Haijun <haijun.liu@mediatek.com>, 
 Ricardo Martinez <ricardo.martinez@linux.intel.com>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Sergey Ryazanov <ryazanov.s.a@gmail.com>, 
 Johannes Berg <johannes@sipsolutions.net>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Willem de Bruijn <willemb@google.com>, 
 Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
 Maksim Kukuruza <cyeteam@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798534453; l=2209;
 i=cyeteam@proton.me; s=proton; h=from:subject:message-id;
 bh=pUSMzdb0pGL0BIuYYL8GdCVpuDpuoiAJlj6qP2rn5XQ=;
 b=d6oeNP56NobxrflfNPqzy4wDjc6+ItnEQL7L0SlWkBiazgs50N1f12i0qJcCufDGRjNUk3i0d
 fENLo9/UZhfD9v+3YGdfRaA48sqXnNXMW/Hk1g2rNwyN6r4omKFYxMP
X-Developer-Key: i=cyeteam@proton.me; a=ed25519;
 pk=uUJG+WREb5BxI+5gcvuWh+gdI+boUQNjJ4NhBkL1ptI=
X-Endpoint-Received: by B4 Relay for cyeteam@proton.me/proton with
 auth_id=1847
X-Original-From: Maksim Kukuruza <cyeteam@proton.me>
Reply-To: cyeteam@proton.me
Content-Transfer-Encoding: 7bit

From: Maksim Kukuruza <cyeteam@proton.me>

When the release and read indices match, rel_cnt is zero and
min_not_zero(budget, 0) returns the budget instead of zero. Because the
only caller passes the full ring size (6144), the release loop runs 6144
iterations with nothing completed. It can unmap and free buffers the modem
still owns, then repeatedly log "DRB check fail, invalid skb".

Cap the release count at rel_cnt even when rel_cnt is zero, while keeping a
zero budget meaning no limit.

I hit these TX stalls on a Fibocom FM350-GL in an ASUS VivoBook S14 M433IA,
with invalid skb messages and DMA unmap warnings in the log. Reading the
code with Claude turned up the empty pass, and an instrumented out-of-tree
driver reproduced it by rejecting a simulated bad read index.

In a local KUnit test with fixed indices and no DMA (on 38541e187605), an
idle pass raised the free count from 6 to 14 on an eight-entry ring before
this fix and kept it at 6 afterward. Partial release, wraparound, and the
net_core KUnit tests all passed. The modem ran an equivalent early return
inside a larger out-of-tree patch, not this exact commit, and I
build-tested this rebased version with GCC and Clang at W=1.

Claude wrote the original fix. Codex revised the expression and commit
message and put together the local tests.

Fixes: d642b012df70 ("net: wwan: t7xx: Add data path interface")
Signed-off-by: Maksim Kukuruza <cyeteam@proton.me>
---
 drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c b/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c
index 236d632cf..3fee2925a 100644
--- a/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c
+++ b/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c
@@ -143,7 +143,7 @@ static int t7xx_dpmaif_tx_release(struct dpmaif_ctrl *dpmaif_ctrl,
 	rel_cnt = t7xx_ring_buf_rd_wr_count(txq->drb_size_cnt, txq->drb_release_rd_idx,
 					    txq->drb_rd_idx, DPMAIF_READ);
 
-	real_rel_cnt = min_not_zero(budget, rel_cnt);
+	real_rel_cnt = budget ? min(budget, rel_cnt) : rel_cnt;
 	if (real_rel_cnt)
 		real_rel_cnt = t7xx_dpmaif_release_tx_buffer(dpmaif_ctrl, q_num, real_rel_cnt);
 

-- 
2.98.0


