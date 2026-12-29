Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798570707;
	b=v8n/hHquOgLXoA3gZZiPmzFCzMxijqoOuMwsgzzOwI44BFWEeuLlIfwnDkjG97/BJjwG
	 5WOoc6uKfWS3qIyBY5z9QmNpMcBWh6aotdtEaYL8keQIADQ74Z2NWtAZaJcNg+Hmd0Zx8
	 FTkJvKsh8TTSJ/d8Cfe0ECh+V/mFNRsXuaf3xRMm4ahluG6KnKQl8/HxVyFwiGHlOWxl1
	 Sz+iKxvN94vXjnJk82/tX7BVtW/Tri+X6TRNG3UluK8oYxX3q1Cw/Ww20HKdi5UifP+dG
	 GwKJHepBa4bMGOchmkmBvPSbVJNPk/jyMn+ZBnwSxKTw1mFtoeSsJZ4P5/VA/4PYZ1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570707;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BS2e4nQk1ayoTyHeIk/7s73UkMClfhA/rIHEGWDKVto=;
	b=jkJob62YbEGWWsPQjf+Ci3c6sAJHXb/m8E/C/Ckxou1hAcZgzwxX2RW0/vInvyQu9+mR
	 wcGPEBPwSwmPsnwV79obdRHQF9bcTBJzQoW4n8faIT51A0YfesFqsQYwpytytnwI102Gb
	 iNqLl/SZpbBGB8yUBERlcU9EwQ4/80wFZ8kHA9LDC2RZ5wQ+leJ90F8WXqWLtLc6VW4Sy
	 xyr6z9gJcyLzrTPYn/9e1EQ6kS/vOPefCOK702PhaXGf68ZIGeNS3Ziovf2/2U6oYg5JW
	 Rn9mBBSf3S34RH+GfuL9XetEptJfT5JoJPM/sGz/LN/L36uwE13FI1NNzAyr0TLafZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LR/iPZBL";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 532AF606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 18:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LR/iPZBL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798570706;
	b=SgCSFpeTuW59lYr8mE4trCscdVDDwJPs5J066olQAmywq+e2iv6FcUuK3RI5u6HbD8CI
	 t0LPw/256EOE5ViiWAbrp6RS2kJ+Fp7cSyAz+XWmh9OizDDr+vuJbKWufja0jORTYxGCh
	 lE+DH9DRPJJM24L+jnwhxBt1GFixciCGRk9llTSXuTHT0B/z9gJYOdttx5cikoyYUAj6v
	 JURiWkH7jYIaI601JKIDKMO7Odx1hbl6ewFKbXhoxggzT8jw20Yv7m2HnK2QnwON9wElv
	 JG9uQGs452zRRZoQySGog6EWb9KcKqh15VmgtF/kiCyDDW8WOmmrWONqG0IHJ70PZYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798570706;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BS2e4nQk1ayoTyHeIk/7s73UkMClfhA/rIHEGWDKVto=;
	b=hY1thvoElTypFoYHuzdVloLDo4Wta3Zjd9gCUhhJaZ8iF+Xl5ym8BDF5KRVvFI9HQIUb
	 ODt7l49iN2U19fsKa3EhGzzcD3fR4Qs1MRTi/NBp6MXFTZPHtAvY8+tnFaHJvVEtOD42P
	 tR4etiTDPQSff61zXvm+ZogDhe0ENagCv9/RNwi5KjNC2nJ/tTcYdcmN6PycNsxIibF1M
	 FImIdHrhOxLlNw9ZeM0g8ky77prlO5VZtNtGYdq5Cc2JSK9ubdH4WoBhBIF9/9qQjYRFP
	 v+oqqQEULeewOrq23QA8pLk/LW1cflOiIHrelVjMDOuiaiqW7UfeZ/ibfWQ+Um+X9qA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0F72C1F000D9;
	Tue, 29 Dec 2026 18:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798570706;
	bh=BS2e4nQk1ayoTyHeIk/7s73UkMClfhA/rIHEGWDKVto=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=LR/iPZBLZAV4Zv/a/yub9MXYZ+mrV7JNswt9Dd7AhaFXt1C5Oz+8WfbCn7R0HNxb3
	 mp10twb9Mp0yRDArq443aXuC1b5SjKtkxgQFTqoGGyFOM9+R5eUTyvoSD9uYJt0O8a
	 Pw0RqYY5sRTwgrrqcBb5c/AtxMWAJ5LT2krHX+WzGNaEKBvnAGR9a+/+XZFiV4TRz4
	 c6oSQdKtnYTagw/pnjVMBJcoOrlIbDq3RPEpIcjRw0P9FMTmo/LeDfLq8okXq8HIRS
	 B8n0LLLxRLVMWrEg9RyVfB1sTc3ReHxscJ0aaYODMr/iiLXhKusMEXFzrXwAYU1VL1
	 z/QWjHa3YEy9g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5EF8B58865;
	Tue, 29 Dec 2026 18:58:25 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Tue, 29 Dec 2026 12:58:25 -0600
Subject: [PATCH net] mlxsw: pci: Fix DMA page leak on MAP_FA failure in
 fw_area_init()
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
Message-Id: <20261229-kbug-l1294-v1-1-44d9eaa54d50@illinois.edu>
X-B4-Tracking: v=1; b=H4sIANECNGsC/yWMQQqDMBQFryJvbcB8g9ZeRVwY+6O/lSiJloJ49
 6Z1OQMzByIH4Yh7diDwW6IsPoHOMwxT70dW8kgMKqjSRDf1svuoZk2NUU6bomZylkqDFKyBnXz
 +sxaeN3SXjLt98rD9NjjPL7I747dzAAAA
X-Change-ID: 20261228-kbug-l1294-f1407e2fb234
To: Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Jiri Pirko <jiri@resnulli.us>, netdev@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798570705; l=1608;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=2PKB/q7lBGdt9G65o1y6SIvPDWnP/hDu/usIHZ3N+iQ=;
 b=gxb1k6wGFafcBT/MrECqBJQN1VshqeLNpn8iy9t0/yYXJPrysn3wfOF/kr9vRPHBA1qeuvAWi
 4+MMkIOLCaTCDPp0FLt/UX3E5NrPI5kgid5QSJ8yID3Wf8wCpjxh+w0
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

If mlxsw_cmd_map_fa() fails inside the loop of mlxsw_pci_fw_area_init(),
the error path frees pages 0 to i - 1, but page i is already allocated
and is leaked. Increment i before the jump so that it is freed too.

Found by a static analysis tool.

Fixes: 3e2206da73e3 ("mlxsw: pci: Limit number of entries being sent in single MAP_FA cmd")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code),
then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/ethernet/mellanox/mlxsw/pci.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/ethernet/mellanox/mlxsw/pci.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlxsw/pci.c b/drivers/net/ethernet/mellanox/mlxsw/pci.c
index dc6cad5637d6..38ca1f81c811 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/pci.c
+++ b/drivers/net/ethernet/mellanox/mlxsw/pci.c
@@ -1730,8 +1730,10 @@ static int mlxsw_pci_fw_area_init(struct mlxsw_pci *mlxsw_pci, char *mbox,
 		mlxsw_cmd_mbox_map_fa_log2size_set(mbox, nent, 0); /* 1 page */
 		if (++nent == MLXSW_CMD_MAP_FA_VPM_ENTRIES_MAX) {
 			err = mlxsw_cmd_map_fa(mlxsw_pci->core, mbox, nent);
-			if (err)
+			if (err) {
+				i++;
 				goto err_cmd_map_fa;
+			}
 			nent = 0;
 			mlxsw_cmd_mbox_zero(mbox);
 		}

---
base-commit: ad79671d21a84fd27629175d1b19eca6758363bb
change-id: 20261228-kbug-l1294-f1407e2fb234

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


