Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822520;
	b=lC09HZTClLAmVBytB8+aLoGM0ZIaCuKwjtNSJowjbszA7o+QWY3mlHK39OcIeYaigHeB
	 +VNYfDKOz8bm+orY/1OL44k9zsW/0fkx1fkcuE3CJoO5PxePY8UmRC7D74cIcjodMlTcc
	 jh67pp23grpCVL6htPJp9R4HTN87Dnsb7RP0EwwQXG6moA4V35hqUkfhWP2TANI821Ubj
	 qESixsgIY+ZzRm3ij2qv4ZzzbfAc5WhXeDf78BZTduYrTX6r0DYPPlxmoK8Fvnkz9d1WE
	 69X/vXr4alYPD4Ej++Cqt5cl9qlNhjhuh+dNI5GzAj1dcSHAlzrHiQVDW7nDrs/ytDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CtcBiLRO9+wGrQnNJHnO6bSph+rbQxwcykHlus5hImM=;
	b=N4JIp8Wa+/q23VTl2VpyBV8S1DjmBXKaJVk80I0Y9ndSXElB/1Ux+7IVK8BYhvmM4i1f
	 NpQRBdnbUUjosG6vYIp9zEwsJtcugZ7vJDUeUBAmDuzv1KEI6dkaq2KAm6jbtJIxIRNKy
	 V92kO73iaxDWUGVXMOWtFUQDjJ6sMNPmwgJ205nJmHiM+Uux0bvNNQkI1ylWL0sB0Zn/o
	 vQdGiEHjenQM4bJJ/fKet8An5Y/Gum4uRLuGK0VtkzHsqNqVteUERRV1aBTyr+wiJ7Oif
	 zc4ubnwdPVjTH1U3mvIayJfdW6o6Gnh4tbw/ITdE3kjfq57Q1HnYI1egzmJREFpHCVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hsj5xdaC;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B72606A339
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 03:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23B72606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hsj5xdaC
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b8fb9dcb2fso5869107b3.3
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 19:08:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822519; x=1798427319; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CtcBiLRO9+wGrQnNJHnO6bSph+rbQxwcykHlus5hImM=;
        b=Hsj5xdaCSCAyZGHAvL9E85BAdB9c/gvOAcyhZDo8IOeDnq58kfLpXAsgYqM76zaGKd
         CgKyHFNIBtvLNJ60u6uA7W5vgI5bEZ1FKeZPZVEZROHqjqx73McTWAT6Nw45A6cr4EZj
         BNO0Y8PZgSUzPhprHNGweXwdbDmP/Mg6lKmGGd9rMNTt29/Z1aYLcGGysA3O6j2W2tt6
         9uMI5ZqQIJb8aqGvbubOUvDrck6VnblAGUm3AulRSJ3m27NlsEgfuAhwUaDyIBuMJyLW
         VwoRxW3zZFmQFfdGiH3d2eAulMhGIAocccU82IHVFLhhWF0j4Oy5CrxsGU8nyOEw+j/Y
         1x1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822519; x=1798427319;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CtcBiLRO9+wGrQnNJHnO6bSph+rbQxwcykHlus5hImM=;
        b=UX4+BUPSURhiN7QjdyjjUURxRDGK+8Dbfhc+bIOfSW3MTw3VQ7r9wISCPasQKPbfFw
         0yaucPc4Jvc5x18Q0S3EBVUzTDA2+fzn0eKwNoWiWvlcqIwxgxQVi96N3CBdCJRGEKo0
         TO6k02nxnphQMoWwIR6a+ou1FgGvIcWkyeFCaEw8mVk8zOoufZsbZ1PYP6ZoLWnbntLL
         bGOCjHvt4w5q7U3zxqNpFXitPukZxNLBn2rtr2oXyEJRrie0YqQxQ7s4//X8dsX/1iRK
         0CoOdIs3oJRLUyhx6zHuXCnnfAsBTNijw6PFqWMfVgPXZabFdOSFiur5Vfp0CQ1hFkVs
         NvOg==
X-Forwarded-Encrypted: i=1; AL+hErF2HQL9PqvQFgYUiGX5GJnFk4ZFy9EVSeSXimBTSBIHZ8X1NtdNdy89mb7EofHmQh4tu4/ncT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH29pnG97eN6UJwm2fJgz7VE1/W5hUBMjP9MSKzwrHPuSm6lkX5
	dQ8rlch5dmaNXoMnClX5bEvhGP6hR1RWLjq9RO2iiRY+jOC79AA66cGU
X-Gm-Gg: AZFdTZctC4MMvzeoGZ+yx4xGde4Op6X7Jo/f2n5TxQfn5EByIMnlcdPSZZ8C0yZaZS+
	yTnVsGEb01+4JjNoywODrvQpCrKRubGc4rSj/6Vn3QD7cL1d47W4D+hMZpmLNDebCTQ6WFJah/2
	FecshKQR6wT9IS+rgzqXNLEBjH9UeMPAC/U8OaX2ry6y3+cltqOSg777/Fh2Go6w1RD3BGimQQS
	66Gxhc8HQUuqCNITw/WZbnPSS4n2i/nMOKeArTNL9GLlX1cTUJ7m/GrGX0tnvXBzikd/2myoARe
	EaJh5+Sp06rAaIKqwVhR1Ocn5IqhwMk3KnomXOyS7nTs3sisqMB4N1uo8BUOvv+F1JiNQh0X0r9
	OU3YohWjXe6jRR1A3g13MuM1no0A/8pzjPZO/rk/OwJ+fkqxjutfAgXQJN6rWmrDIoLKX6xtvSY
	O2WN2+e/slSUViErG+JJ9AK22LWBeYZTCiC4iEFnhXbdIRshcTN+2/JXiMfQO/4ntHHVqCQl6Qi
	bmax49xv8Jp8Scmp1PXI95jbTq88yi1nnKhQvrSwWmeTuNJLBQYe8tfgQajaaPOnEaPNnsswSDx
	bn9oL0J7vfiwLwNxA41KntSisFspPNJmBfpsCEcJjVBtMfljqn9EVy2DpU37mkrYaqEWm0nHLtM
	rrOhWIg==
X-Received: by 2002:a05:690c:6893:b0:8b8:fd41:7420 with SMTP id 00721157ae682-8b8fd418793mr7081187b3.22.1797822519201;
        Sun, 20 Dec 2026 19:08:39 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8f6cbab58sm15724897b3.8.2026.12.20.19.08.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:37 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
	Harshitha Ramamurthy <harshitha.ramamurthy@intel.com>,
	Przemyslaw Patynowski <przemyslawx.patynowski@intel.com>,
	Avinash Dayanand <avinash.dayanand@intel.com>,
	Jesse Brandeburg <jbrandeb@kernel.org>,
	Mitch Williams <mitch.a.williams@intel.com>
Subject: [PATCH iwl-net 1/5] i40e: restore DCB state when port Tx suspend fails
Date: Mon, 21 Dec 2026 03:08:31 +0000
Message-ID: <20261221030835.2626358-2-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221030835.2626358-1-jameswidner2@gmail.com>
References: <20261221030835.2626358-1-jameswidner2@gmail.com>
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

i40e_hw_dcb_config() sets or clears I40E_FLAG_DCB_ENA for the new
configuration and sets __I40E_PORT_SUSPENDED before it asks the firmware
to suspend port Tx. If Suspend Port Tx fails, a PF reset is requested
and the error is returned, but both changes are left in place.

This path is reached by a dcbnl request with the firmware LLDP agent
disabled. A PF reset does not clear __I40E_PORT_SUSPENDED; until a later
DCB reconfiguration does, i40e_vsi_stop_rings() does not wait for the
queues to be disabled. I40E_FLAG_DCB_ENA keeps the rejected value until
the requested reset has run; the rebuild normally calls
i40e_init_pf_dcb(), which clears it.

Save the previous flag value and, on failure, restore it and clear the
suspended bit before requesting the reset. To do that, move the reset
request from i40e_suspend_port_tx() into its only caller. The VSIs stay
quiesced for the reset, as before.

Tested on net with a KUnit run of i40e_hw_dcb_config() in a QEMU guest,
the firmware replaced by a stub that fails the suspend: the bit and the
flag stay changed without this patch and are restored with it. Not
tested on hardware.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: 4b208eaa8078 ("i40e: Add init and default config of software based DCB")
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
The requested PF reset did not run in the test (the service task was a
stub); that it clears the flag but not the bit was read in the code, as
was what skipping the queue-disable wait does on a running port.

The test code and the logs are available on request.

 drivers/net/ethernet/intel/i40e/i40e_main.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index abbc71e81..4c092c6f4 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -6870,7 +6870,7 @@ static int i40e_resume_port_tx(struct i40e_pf *pf)
  * i40e_suspend_port_tx - Suspend port Tx
  * @pf: PF struct
  *
- * Suspend a port's Tx and issue a PF reset in case of failure.
+ * Suspend a port's Tx.
  **/
 static int i40e_suspend_port_tx(struct i40e_pf *pf)
 {
@@ -6882,9 +6882,6 @@ static int i40e_suspend_port_tx(struct i40e_pf *pf)
 		dev_info(&pf->pdev->dev,
 			 "Suspend Port Tx failed, err %pe aq_err %s\n",
 			 ERR_PTR(ret), libie_aq_str(pf->hw.aq.asq_last_status));
-		/* Schedule PF reset to recover */
-		set_bit(__I40E_PF_RESET_REQUESTED, pf->state);
-		i40e_service_event_schedule(pf);
 	}
 
 	return ret;
@@ -7013,6 +7010,8 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct i40e_dcbx_config *new_cfg)
 	 * and suspend port tx
 	 */
 	if (need_reconfig) {
+		bool dcb_ena = test_bit(I40E_FLAG_DCB_ENA, pf->flags);
+
 		/* Enable DCB tagging only when more than one TC */
 		if (new_numtc > 1)
 			set_bit(I40E_FLAG_DCB_ENA, pf->flags);
@@ -7023,8 +7022,14 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct i40e_dcbx_config *new_cfg)
 		/* Reconfiguration needed quiesce all VSIs */
 		i40e_pf_quiesce_all_vsi(pf);
 		ret = i40e_suspend_port_tx(pf);
-		if (ret)
+		if (ret) {
+			clear_bit(__I40E_PORT_SUSPENDED, pf->state);
+			assign_bit(I40E_FLAG_DCB_ENA, pf->flags, dcb_ena);
+			/* Schedule PF reset to recover */
+			set_bit(__I40E_PF_RESET_REQUESTED, pf->state);
+			i40e_service_event_schedule(pf);
 			goto err;
+		}
 	}
 
 	/* Configure Port ETS Tx Scheduler */
-- 
2.43.0

