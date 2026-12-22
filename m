Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977304;
	b=J+U0S8weAjLdg44NeWocjHMEA+eFNq586d+X8hfldtdfDRohWCr1drJPxNHsCZiPV2H0
	 Ma1yg4Sz6l9iAU8FSzdxsG5QOkzyBtoH68bIbhSxqU8XQi21ONAkJEsZ96ZfZXyFQ/J0r
	 xfT8oJAVsSaWHQ3GQ2Ys2KFGo/adJh0z2DO98HTck5NJzPnS0w7zFKfuj/KMiB6Mh7ROf
	 DNhrECo05y7GORMMoRQkG8R4PpOewRHnS1wCgPWOFDNcjtLSXFWgDWw3czF7wZHGvuTlZ
	 Ke4P36qsLMTS4FUmpL3VG/2ggUfycCvlAt0neQSs7PnOiemdpF83OtYg+Y6DW3eV2jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sN3ZU4gZNG7pXvlTL33sl50uHeDBkdvEQKPC8ieqysI=;
	b=pf1R9/O0UmoTFEKQ5LZJTOO0qMOm3MNp8CrjpXELn8Z0SRMkSAQY4lexwEMmz/X7KAQa
	 3klAJujaCZ2+tWZ/mKj1YxzBa+oFEmIkzCxr1lr3N30p0ZZWqMlbEtPzCiWtOHpsRAMXm
	 v2hjVLgRh+tvoK7uU8wmdhfVOWq0GW1/dgKbf2b+OrourUq5OQ+0x26PbQz2u8NQ8ch0P
	 N+GqWuucGJAizSLHPU1uVvQjzDSEPmhOzxsXZsN0589Q8tiDMhkcXJBkW/xQxTpKGRqCu
	 LLyTctJgtCWl/7vUAhGadTTZij/BVd07s8Suwv7dDzTG9vpfO8AV40WF1pDGJV7jquw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6p4+tbz;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F87606A680
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 22:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23F87606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6p4+tbz
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4d26094beso11436877b3.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 14:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797977303; x=1798582103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sN3ZU4gZNG7pXvlTL33sl50uHeDBkdvEQKPC8ieqysI=;
        b=X6p4+tbzb3OA57/cMIbn6BcH8PryB1kWdHykI2Z3E0LuZzotIsZJNu7UJXjxhIAjwY
         rTZQeYlPYDmmaAJQs8DyODeEcHiw5jL6owsmIuEo+e487A2w6wSEjQqVraNBQCsZqshy
         pH3AUM83GAIfkrS6GdXySp+pVN9J7H01/8tMEab2fKQizgJo/ClN8i5XuQ2+b3iZDm97
         fMLNuNzTY/0PSYPRwJhpScsqKeQnK4YJmb9P0VQyYA+MoxEzqbypN5HvMwOGrJryf9W3
         t/JPHnanqMe2Lz2ztgEPYHHs0q0ayFDeVKs1wLrS0TLIqP0qHoUWsqwuqagbscga5oy+
         Wbbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977303; x=1798582103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sN3ZU4gZNG7pXvlTL33sl50uHeDBkdvEQKPC8ieqysI=;
        b=hlNd14btmZWIk6Q+Jh+3MB42DEeJBaa9JrRjj5DJxJwrG7VCP1NBNKBAJUB5aPmwFY
         HAAtItlP/mALDeUwB3HdNG6bbxeJqv29OTlH2qSNlmv5qHl29R4uFQ7wwOiuxY460Mtj
         k/lUkOpQKDF+x77Rft5njyenhjLF5SBHXbWpfriUXK68lYIdVpma2VgF9TSsVQsfG34R
         liJ+K7PvIZMj50Vb624y+i9QJLjhHrgpmwJ2VyFnVPmiTGP9zyCwM54xJByKNfry+Ube
         kEMPsIYcj4+UdYodHh1NEr90O6nqiBlZIfEfdNd0+3IIVKWRhaKV8O2Qj3gt1zNiKHfr
         gtSw==
X-Forwarded-Encrypted: i=1; AL+hErH9hKRHWeTMI+akHZwJdAanGGBgdKQFNX9fiP0bcxVebVN84LosZWqQLrr0BuRTqX+dbbN1cJ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqF6BBDDjhIn3MF4rfCt2cPOfVDW5p1C0p/mwlkGq5f0IPYaCa
	RgOaLKY9MUgU04pl31W3E3tdomPdnLrE09xWbYwgWeCb/Mvs/rbLe7wc
X-Gm-Gg: AZFdTZdFWlAFZZc30dmlyCkCPM/nzPvvyIQl9QaaGAAAEROKPCB34BjottXGmM2OUaG
	lwdAcJQukv77QeNYnUx3w8LS++pKeC2Lr4CMtTswo87LfwSRLPAMlou292r8ShoxXdtm98hhEO9
	mfaR9dlt440ZTwmqzByH9lgT6ov8U2za6PuRAoGzP7nURMy86avUbYacFxfKmBk82ix2PC0yhUz
	mghBQ3cmIt/E4sBrVNIMXPzWSItEb3Nvvd/+B5gY+QtZwgPkIjc3tYmYmjf/4QKfdf1/dM8DQrZ
	ydW3Ii2SZH/6rczDCN9EnvqKpaI5rMzSh8P/850Haeh7Vmw/EhGG0g02bCTe6I2mNSVdoeoRaSk
	Tef+F6r0j/WXaih4Pgi2jPjOybFDqC78lanUSH6nBZMPENgSJ+I1AOn0GcuqYbXUkl3EUBFrlYr
	VQ6rlib817w0zt62aIi6N3JliCmJH+2qKpd3FC4Yyl3uW+m744qlwd2CTmvU/0h4jBWYTgHGYy0
	ybsZYyKzcjOn6eEEN813gB95TqiO9eCi5vdllAnPuC40QOU119LURu1dg9tHrIzZA2G0U4ZNPO6
	m9Ap/LFtewxD628rdUNzmRxGf12HoqyPJ3kwdyBYy4p2e8eTGQCH4jHYN5gITswLNcQ733NWgh4
	i3QhXQQ==
X-Received: by 2002:a05:690c:dc9:b0:8b8:e5f8:82a0 with SMTP id 00721157ae682-8b9192d1343mr13691917b3.53.1797977302958;
        Tue, 22 Dec 2026 14:08:22 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eca28c3fsm47010007b3.39.2026.12.22.14.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:08:22 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
	Jedrzej Jagielski <jedrzej.jagielski@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Jesse Brandeburg <jbrandeb@kernel.org>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Subject: [PATCH iwl-net v3 2/2] i40e: return the error when a DCB change fails after port Tx suspend
Date: Tue, 22 Dec 2026 22:08:20 +0000
Message-ID: <20261222220820.1792330-3-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222220820.1792330-1-jameswidner2@gmail.com>
References: <20261222220820.1792330-1-jameswidner2@gmail.com>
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

i40e_hw_dcb_config() programs a new DCB configuration in several
steps. If "Modify Port ETS" or "DCB Updated" fails after the port was
suspended, the function jumps to the resume step, and the result of
the resume replaces the error. The dcbnl request that asked for the
change gets 0. I40E_FLAG_DCB_ENA already has the new value.

With I40E_HW_CAP_USE_SET_LLDP_MIB (X722, and X710/XL710 with firmware
4.40 or later) the function also goes on to i40e_hw_set_dcb_config(),
which stores the rejected configuration in hw->local_dcbx_config.

Return the error, unless the resume or the queue wait fails too; then
that later error is returned. Change I40E_FLAG_DCB_ENA only together
with hw->local_dcbx_config. Skip the Set LLDP MIB step after a
failure.

A failed "DCB Updated" comes after the Rx ETS, PFC and packet buffer
registers were written. Request a PF reset there, as after a failed
suspend or resume. The PF reset does not clear these registers. The
rebuild sets the driver's default configuration with one traffic
class, so the old configuration is lost in this case.

A rejected Set LLDP MIB command is still not reported. That error is
lost in i40e_hw_set_dcb_config(), which this patch does not change.

Arkadiusz Kubalewski pointed out the problem in his review of the
previous version of patch 1.

I tested this on an X710-T4L (NVM 9.53, firmware 9.153) passed
through to a KVM guest, with the link at 1 Gbps and firmware LLDP
disabled. This card has I40E_HW_CAP_USE_SET_LLDP_MIB. The firmware
rejects this request at "Modify Port ETS" with EINVAL:

  dcb ets set dev eth0 tc-tsa 0:ets 1:ets tc-bw 0:0 1:100 \
      prio-tc 0:0 1:0 2:0 3:0 4:1 5:1 6:1 7:1

I booted an unpatched kernel and a kernel with both patches once each,
and sent four such requests in each boot (three as above, one with the
shares swapped). The unpatched driver reported the rejected
configuration as the current one all four times. The patched driver
kept the old configuration and logged the failure all four times.
Changes between one and two traffic classes still worked afterwards.

"DCB Updated" did not fail in these runs. I tested that failure with
KUnit and a stubbed admin queue, up to the reset request. I did not
test the reset itself.

Claude Mythos 5.2 and Claude Opus 5.6 helped with research and tests.
I reviewed this patch and take responsibility for it.

Reported-by: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>
Closes: https://lore.kernel.org/all/MW4PR11MB698422F21178E41B23C95CEE9B58A@MW4PR11MB6984.namprd11.prod.outlook.com/
Fixes: 4b208eaa8078 ("i40e: Add init and default config of software based DCB")
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
New in v3.

KUnit with a stubbed admin queue: 8 of 8 cases pass with this series.
With patch 1 only, 5 of 7 pass. The two that fail are a rejected
"Modify Port ETS" and a rejected "DCB Updated": the function returns 0
and the flag has the new value. The eighth case sets
I40E_HW_CAP_USE_SET_LLDP_MIB and was run with both patches only.

The hardware run was made before the reset request was moved behind
the resume. That change touches only the path of a failed "DCB
Updated".

The hardware logs show exit status 0 for the refused requests, with
and without this patch. That is the dcb tool in the guest (iproute2
6.1.0), which ignores the error from the kernel for ETS requests
(fixed in iproute2 6.2.0 by d0e02f35af33, "dcb: Do not leave ACKs in
socket receive buffer"). The error now returned shows in the driver
line "Failed setting DCB ETS configuration err -EIO". Its aq_err is
OK because the resume command came after the failed one.

Not changed here: when the firmware rejects Set LLDP MIB,
i40e_hw_set_dcb_config() replaces that error with the result of the
resume, so the request still returns 0. I saw this on the same card
with the unmodified driver (all classes strict: EINVAL). The function
is also used by i40e_dcb_sw_default_config(), which has three callers,
so I left it for a separate patch.

 drivers/net/ethernet/intel/i40e/i40e_main.c | 34 +++++++++++++++++----
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index 937d95360..999700dfb 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -6959,6 +6959,7 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct i40e_dcbx_config *new_cfg)
 	struct i40e_hw *hw = &pf->hw;
 	u8 num_ports = hw->num_ports;
 	bool need_reconfig;
+	bool reset = false;
 	int ret = -EINVAL;
 	u8 lltc_map = 0;
 	u8 tc_map = 0;
@@ -7022,12 +7023,6 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct i40e_dcbx_config *new_cfg)
 			clear_bit(__I40E_PORT_SUSPENDED, pf->state);
 			goto err;
 		}
-
-		/* Enable DCB tagging only when more than one TC */
-		if (new_numtc > 1)
-			set_bit(I40E_FLAG_DCB_ENA, pf->flags);
-		else
-			clear_bit(I40E_FLAG_DCB_ENA, pf->flags);
 	}
 
 	/* Configure Port ETS Tx Scheduler */
@@ -7079,17 +7074,28 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct i40e_dcbx_config *new_cfg)
 		dev_info(&pf->pdev->dev,
 			 "DCB Updated failed, err %pe aq_err %s\n",
 			 ERR_PTR(ret), libie_aq_str(pf->hw.aq.asq_last_status));
+		reset = true;
 		goto out;
 	}
 
 	/* Update the port DCBx configuration */
 	*old_cfg = *new_cfg;
 
+	/* Enable DCB tagging only when more than one TC */
+	if (need_reconfig) {
+		if (new_numtc > 1)
+			set_bit(I40E_FLAG_DCB_ENA, pf->flags);
+		else
+			clear_bit(I40E_FLAG_DCB_ENA, pf->flags);
+	}
+
 	/* Changes in configuration update VEB/VSI */
 	i40e_dcb_reconfigure(pf);
 out:
 	/* Re-start the VSIs if disabled */
 	if (need_reconfig) {
+		int cfg_ret = ret;
+
 		ret = i40e_resume_port_tx(pf);
 
 		clear_bit(__I40E_PORT_SUSPENDED, pf->state);
@@ -7097,6 +7103,12 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct i40e_dcbx_config *new_cfg)
 		if (ret)
 			goto err;
 
+		/* The PF reset restarts the VSIs */
+		if (reset) {
+			ret = cfg_ret;
+			goto err;
+		}
+
 		/* Wait for the PF's queues to be disabled */
 		ret = i40e_pf_wait_queues_disabled(pf);
 		if (ret) {
@@ -7109,12 +7121,22 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct i40e_dcbx_config *new_cfg)
 			set_bit(__I40E_CLIENT_SERVICE_REQUESTED, pf->state);
 			set_bit(__I40E_CLIENT_L2_CHANGE, pf->state);
 		}
+		/* The new configuration was not programmed: report it */
+		if (cfg_ret) {
+			ret = cfg_ret;
+			goto err;
+		}
 		/* registers are set, lets apply */
 		if (test_bit(I40E_HW_CAP_USE_SET_LLDP_MIB, pf->hw.caps))
 			ret = i40e_hw_set_dcb_config(pf, new_cfg);
 	}
 
 err:
+	/* Part of the new configuration is in use: go back to the default */
+	if (reset) {
+		set_bit(__I40E_PF_RESET_REQUESTED, pf->state);
+		i40e_service_event_schedule(pf);
+	}
 	return ret;
 }
 
-- 
2.43.0

