Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798383008;
	b=kVMTD8+fpdTBnB8wuprIZAICZDG05/f2ko3Bo8dO53JfRpsr6Gud9+ETi0oP+sFibGNP
	 Q6BtaHiWCMcyirnn6NDUDTyPLL7nN/b2u5u8j+Kia/+LTdYMPTAU8Zyb9nJKRiHr39TiS
	 D/q4yBaUvIb228AkZpPatC2lrUL50t8egZ6gUV+3m/gap4bMhxf4l/ivuF74B4oUAvDS+
	 XTgHDMC+EYSIFOy7ijEqob/KMKPUlLOidQP2Fd7jFaFu8Cem04W5cPwNIzX3+1a1qJOsH
	 Gjd67EuPzDd8+BkGvX0tJGsKQBwciHn9BOzbH2T+e85XEHlVw7+20Pd6izkUnpRX+uA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383008;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=03XGI7xyfhXe4cH1i+MTnx0mIaPmt9yItzJNPhM23XA=;
	b=03cjY0vl9VxNpjKYbq9uSiMPeqrlazRP021bVVObBKUqSPmvnW1yPfSs1mmdAsrGxVkD
	 +tGDGmHcA7FI1+A/AeGuORP0j7TkeF0UOIqK5VzSZDR+eSGnca5vt2XsMYa8ZpG7gb2aB
	 P09kL12X7wkl/SuqdG4BtZpfHNAxNq+xcCR0phDiGzAL4SrJ3gvwqIu/Agk0/Q+m0JibX
	 meQHLYeEcPssN5mLoDwMUMY0RAPcxWSGYdHEzaL+fW4yms2u5KWoECQWfDymCAs4bmSrJ
	 fuYd1/nMj2FzE+ziPIMHL6H5IhSl4OXBAuIY2gHsIZVCxCUIinw7++vGYKbnCEcwUYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFAPjnHA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC2E606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 14:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFAPjnHA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798383007;
	b=nNMgAmxZx172qTrWVdha8nYcB+jp3TenmBKrCaFQe3oXdhn/8YVvG/Z5FmxfkcWUbeHf
	 WsPL5d1aGaPAxjJwkMrfZb4PJwuBzJ2ERn0emYxkFJFCDOP8t9qLqWPAbrGzDzvb67wNr
	 9GBQIlw0A4G61EdQBvbPrgaI3YUdqFnwyyAlO+Zwr44mzKwMggscuCBZmmRoivougJ9Yd
	 KaSUzk3PvHGSDDEz7v1D5eHlKfGXO0C7lomp1pRhM3nQrS5uU7Qj9zwP2E9dOgJMwvVDC
	 K37zEu6V2R6UuELsIhIbnFapa1erMRDDfvZrBDVwOyDZE4iqqVysiPWM6wPu6Xn1CFg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798383007;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=03XGI7xyfhXe4cH1i+MTnx0mIaPmt9yItzJNPhM23XA=;
	b=seUtaTA8h0hh0JmczvRCUekuSjjUZdFwyBRQjc49sD1SvZm+Ca6ZksVM7OSlbC0dAJWg
	 nmHnEDj4TeEpaYnb3e+mRRvN1qP3PXNN0swWrWT8vlB5GNhLHceN4YWV6M0CjCjywC8AI
	 rIEeRfcczNoyHISd1h+K91Y3kPNLVSywPq7tOH5As6qYGLlaTYfEm2jH75tQ/fjwytQp3
	 biXE9NPu7H5qOltK0G9n9e8tsW9QKPDcq78/UrxrJWqyDW4+xDFENaPhD8+rHNe9ynxlz
	 06EUHPz7BnQXACRVxthiYvjPw5ThF9qp33LOrT5WlU43PTFk0ajd/uMrJe9ZXBQXCJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 10C941F000D9;
	Sun, 27 Dec 2026 14:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798383007;
	bh=03XGI7xyfhXe4cH1i+MTnx0mIaPmt9yItzJNPhM23XA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=IFAPjnHAS60CMQxIQ29lk3wsnLJYYjRLDf6W5c+Cg3hww4H3hhM3zuGIxBBVRvPDX
	 VuK6Rcd0BOoWeTNkuFcdzFwElKCBY3VRtgn55Cb52m13xcyFp+zcX2ZLBEbTdWiPEc
	 YIRLZj+/vBH3xlIsWIoeIriIvrgYo9v0yHiNYdu/7dqCGpJCH6LxINUcBB4depn1ot
	 OGIORoFsNxrq3oOFtuhFhLgOX21KXb/Cma26DD2iDZC8DTmRJoBY4djLWNK9/ONXjU
	 2x3SKTYTE5VBlrtOSyXkkaIWKzp3gaZdWUj9Ai24fYoIcor3wX55dNlomMAG9bjLVW
	 diVuHB9DkB8bw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 998F3580DB;
	Sun, 27 Dec 2026 14:50:06 +0000 (UTC)
From: Egor Demkin via B4 Relay <devnull+proshkapro25.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 17:49:34 +0300
Subject: [PATCH iwl-next] i40e: Hoist synchronize_rcu() out of queue
 cleanup loop in i40e_down()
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
Message-Id: <20261227-perf-i40e-hoist-synchronize-rcu-v1-1-4ecc1f8ec2ff@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNQQrCMBAAv1L27EKaiqJfEQ9J3JgVScpuqtXSv
 xv1OAzMLKAkTArHbgGhByuX3KDfdBCSy1dCvjQGa+yut3aPI0lE3hrCVFgr6iuHJCXzm1DChOb
 gvaPBxTAYaJVRKPL8O5yAn3fMNFc4/41O/kahfgewrh/5+TuOjQAAAA==
X-Change-ID: 20261227-perf-i40e-hoist-synchronize-rcu-09bbae3afc30
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Jacob Keller <jacob.e.keller@intel.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>, 
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 Egor Demkin <proshkapro25@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798383006; l=2804;
 i=proshkapro25@gmail.com; s=default; h=from:subject:message-id;
 bh=HyzbFAxo5bHfVsti/nCPw0GD2YPBL/fuX9MtUpkaniQ=;
 b=quXrJhJWLGIVvfejjrBmxQ9wBQ84p68wDSC7hcc6Ss7Je5a+XXOvsuXMY1yMSMFJFALMdr20s
 wi7JU28xH66BXMyfyAsvHXNIGi1T4gbCzRleDZthOsjksmx9xXWZGLH
X-Developer-Key: i=proshkapro25@gmail.com; a=ed25519;
 pk=lPvmeHvlHeXJlyelj/bUyf9EGXhEGGv1OIf1eEnVyME=
X-Endpoint-Received: by B4 Relay for proshkapro25@gmail.com/default with
 auth_id=2012
X-Original-From: Egor Demkin <proshkapro25@gmail.com>
Reply-To: proshkapro25@gmail.com
Content-Transfer-Encoding: 7bit

From: Egor Demkin <proshkapro25@gmail.com>

In i40e_down(), synchronize_rcu() is called inside the per-queue cleanup
loop `for (i = 0; i < vsi->num_queue_pairs; i++)` whenever XDP is
enabled on the VSI.

On systems with many queue pairs (e.g., 64+ queues on multi-core
servers), this executes vsi->num_queue_pairs sequential RCU grace
periods instead of one, causing multi-second stalls (often while
holding RTNL) during interface teardown, reset, or reconfiguration.

All callers of i40e_down() already set __I40E_VSI_DOWN or
__I40E_CONFIG_BUSY prior to calling i40e_down(), and both
i40e_xdp_xmit() and i40e_xsk_wakeup() check those flags before
accessing any XDP ring. Waiting for a single RCU grace period before the
loop is therefore sufficient to ensure all in-progress ndo_xdp_xmit()
and ndo_xsk_wakeup() calls across all queues have completed before any
XDP ring is cleaned.

Fixes: 59eb2a884f53 ("i40e: fix XDP_REDIRECT/XDP xmit ring cleanup race")
Signed-off-by: Egor Demkin <proshkapro25@gmail.com>
---
Testing & Tooling Disclosure (Documentation/process/generated-content.rst):
- Detected via a Python static scan for synchronize_rcu() calls inside
  loops, followed by AI-assisted caller review and patch drafting
  (Gemini), against commit a79543c10b20.
- Compile-tested on x86_64 with `make W=1 drivers/net/ethernet/intel/i40e/i40e_main.o`
  (0 warnings), checked with `scripts/checkpatch.pl --strict` (0 issues),
  and verified via `llvm-objdump -dr` that synchronize_rcu() is called
  once before the ring-cleanup loop.
- Not runtime-tested on i40e hardware.
---
 drivers/net/ethernet/intel/i40e/i40e_main.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index c8337bef5..4adc99794 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -7611,15 +7611,16 @@ void i40e_down(struct i40e_vsi *vsi)
 		i40e_force_link_state(vsi->back, false);
 	i40e_napi_disable_all(vsi);
 
+	/* Make sure that in-progress ndo_xdp_xmit and
+	 * ndo_xsk_wakeup calls are completed.
+	 */
+	if (i40e_enabled_xdp_vsi(vsi))
+		synchronize_rcu();
+
 	for (i = 0; i < vsi->num_queue_pairs; i++) {
 		i40e_clean_tx_ring(vsi->tx_rings[i]);
-		if (i40e_enabled_xdp_vsi(vsi)) {
-			/* Make sure that in-progress ndo_xdp_xmit and
-			 * ndo_xsk_wakeup calls are completed.
-			 */
-			synchronize_rcu();
+		if (i40e_enabled_xdp_vsi(vsi))
 			i40e_clean_tx_ring(vsi->xdp_rings[i]);
-		}
 		i40e_clean_rx_ring(vsi->rx_rings[i]);
 	}
 

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-perf-i40e-hoist-synchronize-rcu-09bbae3afc30

Best regards,
--  
Egor Demkin <proshkapro25@gmail.com>


