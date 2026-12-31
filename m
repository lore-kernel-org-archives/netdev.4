Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798689556;
	b=cXdVkM14r2VZMfemPK0g+8PB0nqICNYojSaTx6Jjyrb4a401TZPd/ab1PToMDaHELyH8
	 A2fwYKL+A3PK8bTRCQ6/sg52lkmCBXYNi46XBYCNUn1YwsCNo7Y7CzWgJu+3w6vBYthqI
	 c2J32sBHodPQj1livMMFbaH6zZSM00QMdBfWnUxxh0CMk2v27vj9/9Uli66FQajTXO5v/
	 yKT6XGhrHog9U2cxc6NFrtHQ0WZgKgjH1+wFLld7RRXxw1NFdb2ie22VVXgHYwX9OLSdn
	 CYa6wD6ZNYVODDKCvd6Sb3/5ufFUutcgVqGa4+mVEDukg7+ucf0qhoA1cqmmoPsc6Wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689556;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AWhDp+u7MEGhKRqXJ98LYLhAa7hTD0+teOzrG6Fj23I=;
	b=fMx9EHbcqL2FXX3vaAkRTYWamJSQaNimMFg+QyiQQYxXaFh/J5aOSACXaV//SGM42Tp4
	 34caPte2OF907zfWVY+gc1HHOc3f2KwzvBD6DCS8OjLAYcFRS8wd0WnIgN1vsI3FdX0tl
	 cOsZfhVq4K9kGFuPdPzCpFu19qTuPG80cS0a16uAXbG0uVrOWHemi9CeOiygvIP20iAyO
	 F9lVGS1HaF6638+aqZkP9hmls9u3jjUF9+Hb1XaDJVzhSNG6y4h/90r9BVLbbL0RFjJ1M
	 t7gfEz/2yQEFTfnlWNlyISCC4cQO8ClOCglURO5s3GcrmIt1RXXoVcNJCcrvBA1lrgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fb8k+rjw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49218606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 03:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fb8k+rjw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798689556;
	b=dxVYMu4sN756M86UrwIUKCt8YaGSjNtLYQkWNnNkms/RXIvRe2uWc2g8tQ1bhe+mH6+X
	 Citvght1gRRbt41I9oc/3vdgxBPNGvkq1spyPwjxoNd2Ik/mIVBfuWV9OT/HdiUIVe1iD
	 mTZk1iIE7yV/i05alf8YQsOZO9bT0MOT/Jnxq+6yCvfR5TmyxFP/gJkcCsUJXt7IyCijk
	 Rm/vyRc6oO8D8a4ddA3bsB7jSQgwuBj5564WP3+3+FGZD4/60X7UrB/OAoYZEi0RdQxXc
	 A5D9MNY5uXZjQnyCKZADnX33GoLLoZJlTHRXDm8K+FVdnG64wH893Ri1wZPIQ8RpTCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798689556;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AWhDp+u7MEGhKRqXJ98LYLhAa7hTD0+teOzrG6Fj23I=;
	b=V8BOxrqIW4Z2Q/gFYBR5wgsAPLRekynEyX5tFPFHo6Af5UPBrczlhDv9gVgQ647HuWQr
	 oHcrlYbtQQsRWMWqqH6OYundkvPbcSaEm5q03o3RbzGWKmx4f8EE/IJL0WqIEfNw5PNcz
	 XZwDS0sXc/fvYQEbw6gn7wJ4VSj0JrubSWcxmvq1USsVgkAp4Mni6LitypFNvIryCSHBm
	 zEdoBTZkRY1TAEsgREfEVugGbEo8j5n+btFg4JsCMnirFkVuU6M5aGJtvxwj/L87abYZ+
	 tmq2tA0bgn3MI/cdXKYaYdqjNdEZhxKPPn+L7xPKLPcISUgVC7GcGXpSnsFJBYfFuIw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 90A691F000DB;
	Thu, 31 Dec 2026 03:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798689556;
	bh=AWhDp+u7MEGhKRqXJ98LYLhAa7hTD0+teOzrG6Fj23I=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=fb8k+rjwoe02TpI5ZKbTEjxNMj2y9q9ZPLNUfTBPdfEMgPQLCS7tT59lXpUDoiBlN
	 ixnM1S7JORSkjhvvrVXlG/2wGlX53W1YmssEbn+JP4EhAu8X6bcYG1+ICN662YmgcL
	 aAVm5h4xaHxaep2rpe/Bsp3bD1hZhwS/YFHAeYUaiKAnUVbZYEbazH1Lfq/R0q3u4U
	 NyM5aQulobiTjTc+jrLC9PWnPGU2ANYDo7YOznXRx9TpyGE2ELgfmNsluuQ0mN1LrN
	 6P/rEVzEu7JgLMwswFsreCOO4aOWLzjOM9Z65M5ABXfMsdulL8yCQSzISaOotQOY1S
	 keDUWFXiAdQNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E7E8A58D34;
	Thu, 31 Dec 2026 03:59:14 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 30 Dec 2026 21:59:15 -0600
Subject: [PATCH net v2] mlxsw: pci: Fix MAP_FA error path in
 mlxsw_pci_fw_area_init()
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
Message-Id: <20261230-kbug-l1294-v2-1-8d4a95134fc3@illinois.edu>
X-B4-Tracking: v=1; b=H4sIABLTNWsC/02NwQ6CMBBEf4Xs2Zp2LSqe/A/DAegWVkkxLRAN6
 b9b0IPHmbx5s0AgzxTgki3gaebAg0sBdxk0XeVaEmxSBpR4VIhn8ainVvQKCy2s0vJEaGs8aEi
 DpyfLr012A0cjlN8yTPWdmnHVrFjHYRz8e7uc1Qb/7MW/fVZCCa1NQVWVa5PLK/c9u4HDnswEZ
 YzxAx2uFCW+AAAA
X-Change-ID: 20261228-kbug-l1294-f1407e2fb234
To: Ido Schimmel <idosch@nvidia.com>, Petr Machata <petrm@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Jiri Pirko <jiri@resnulli.us>, netdev@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798689554; l=2214;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=GK4qnNGKundg3sSgeS+TPt9vXtPznMFfukcA9YOUIZA=;
 b=k3gKLD4xyUoU0eh7S9mtcnTXqUza/PnvSVYQgI2UtZD8O6bMrRjIE97e8CkQFSff73w6tY/Gz
 BCKLL8pxzuaAqXcGCHw6K3MEhBTeF9KJwn5rocORbQ03A8ENuRkSeXq
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

If mlxsw_cmd_map_fa() fails inside the loop, page i is leaked, and the
pages already mapped are freed without UNMAP_FA while the device may
still use them. Free page i as well and call UNMAP_FA before freeing
the pages. According to Ido Schimmel, who tested it, UNMAP_FA is safe
even when MAP_FA was not called.

Found by a static analysis tool.

Fixes: 3e2206da73e3 ("mlxsw: pci: Limit number of entries being sent in single MAP_FA cmd")
Suggested-by: Ido Schimmel <idosch@nvidia.com>
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
Changes in v2:
- Call UNMAP_FA before freeing the pages, as asked by Ido Schimmel;
  subject and message adjusted.
- v1: https://lore.kernel.org/all/20261229-kbug-l1294-v1-1-44d9eaa54d50@illinois.edu/

The fix and the changelog were drafted with AI assistance (Claude Code),
then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/ethernet/mellanox/mlxsw/pci.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/ethernet/mellanox/mlxsw/pci.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlxsw/pci.c b/drivers/net/ethernet/mellanox/mlxsw/pci.c
index dc6cad5637d6..e877945af8ee 100644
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
@@ -1747,6 +1749,7 @@ static int mlxsw_pci_fw_area_init(struct mlxsw_pci *mlxsw_pci, char *mbox,
 
 err_cmd_map_fa:
 err_alloc:
+	mlxsw_cmd_unmap_fa(mlxsw_pci->core);
 	for (i--; i >= 0; i--) {
 		mem_item = &mlxsw_pci->fw_area.items[i];
 

---
base-commit: ad79671d21a84fd27629175d1b19eca6758363bb
change-id: 20261228-kbug-l1294-f1407e2fb234

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


