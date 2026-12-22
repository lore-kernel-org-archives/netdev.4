Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977303;
	b=Fwe92PzmdrITL2an7kXiHy1U6ySl6drLae6EZb3qHyrpG5WuQIinJcmcPCG+wvTiapPO
	 EZkFM+AMQyP+dPE0qiKPbBkN62oHk/d+xISnBP/OGbI2JOwwKy9yTA44o1sKBVTc94S3C
	 E8YfCuKUZ7PbvY/rXqOZeLfg+5yc83JkOAA4ssGqiHuHbvRAypXionliuIX+PGvyFXkqb
	 qe1pe1IDuF2wtkk71i/edXagzrVEVlFjEaSjP2JvF4SD4kXTS1tVR7Ch031oGpKni/e35
	 NeXeQlSgIqBjtU0arE/Ea4862B6hs7NR3JO8IkVKtTA9Tkxs0/YDkTbSdeNkjQibRkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3fm1QABmFHEvJ5eKq6AeqqnQWGqIp/A2+L52a2xkkcI=;
	b=yqGnDc886qYhedSfZrgErU62sLXnU16bOFxh8YkxlN7+MHTqTkylcVq3IMHAJg3bjV+W
	 FSHTOS5mdGVGaVr1R67KSbyXBQlxJMYkCQ7RcDyNwFzRAM/d28z3j4Wt9aY4l7wKFAsXr
	 PVniPkOtxWP3uuyI+5uNzgM7j/P/haPGQFHHeWY+Bg1VtqmELPYkskTlU2W/bilIMIr4V
	 p4GfhPhTFXODiJzGHR3MoruWPZLRFO2B+IiVANcjZWzT8eNmcD6BrcWvbrBI3uNvK3AbU
	 2A2lymx67j9+enHWSn47XKf9zy2pVUqliR/nBbG0hoAN9bkYmkNQjKKUGPPD2rt0qnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kHF/wuTf";
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1A5606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 22:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E1A5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kHF/wuTf
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4d26094beso11436817b3.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 14:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797977302; x=1798582102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3fm1QABmFHEvJ5eKq6AeqqnQWGqIp/A2+L52a2xkkcI=;
        b=kHF/wuTf5AYqkLm8an0mta587F76VMUDo/wlX9lnp8lkSHtYzicV6K1gtoY9LTDRa5
         y2hIIcLb2YZQ6TXags1Zj0PmrunexSuH5NljEyxMBp/yFkC7iaUBRfE8t15oCBbVQdAu
         CypxI2af3oppxI+OtVAJRaK2RcIVTIG3hv+BL6EaaE7E1Tp2+Z0SGnDweJ/5brnYi9Yy
         B88F/IXvsBv3xuyFb+jF/tohj7OzOAFkCQLQU+DaQ2pXiQ1Lml7BJCr9mJGQwVTwvJ6R
         ztqVJjZdCR2/69gFobr92/F1TEnMS6MOeVX8ZxdxcjQCMDWgQEpAj14RdCi29Lvaq2/o
         Y1Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977302; x=1798582102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3fm1QABmFHEvJ5eKq6AeqqnQWGqIp/A2+L52a2xkkcI=;
        b=LQ8xArU0+hFggaybJtmEk2oRlNZPJ2Y98IxpEv8Gv6ao2C4On7WU58fi1bMyz62L7M
         6Wn0pH/JS8t9SbkBLVx3pCXghUf8Cvt+VeGVTi4jvG96cyPwaFzKLGOvEviYSXtftqje
         bND97EUxVzwUSltG3NjoUGGf8C0/b3vmquzhfTP8mlA6AhhvJHbn3H2CuSiekU4QAWKy
         8OShH0lswahV0i4JL+a6DdtTCI+TFKL9YttlM5QzN/w1Qh6y/1NUedH1qsxcjPbJNv3V
         UeucVbVISwPqPuwM0uhgVRmjfA9bjA1klR/QWWdtTOeV5GFAvM0K8ZPMgxdCqrlVmS5E
         Vw+w==
X-Forwarded-Encrypted: i=1; AL+hErET52aYcOOqZw1WRE1jqPwbVKVKQoXpY5I7+k5kO2TcbTqDCh5yFgNiFwo+WKVWIp1353DyfFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEP895qiuXBY9xKJWwk2ZB99n8iFxb6C3kZFpNVLqv67AngyHg9
	d8g/5XaDG8JCAyxEosK1ffBIO/nZE/NFUM390mQa3DM2xMXQlkZ5SNvV
X-Gm-Gg: AZFdTZcVXpHcXv1++Ngd26OkbZdU3t62/3LHFH5ZVbZ7bd2zqCLnTaJQ/8hdeOneMyK
	iewJPQhcFcYAk9obAWnXFP/san5HqS/Rm3IlTNRL7GCXEhaECmY+j2W6s39ZToOVzstRlifJTPm
	+Qzt+v9t5sphx2/DyQ3x5ZW6h2AgASG4XJDofHYk9N1k8DcrX6hiR2ME7pA/PbzLDjPfcnkEtKp
	GpE7iYEpCfyv0Xo+4hLUKtV2+8sqaCKT7wJklKh88tB/E2bWnypMjC45YAO5TOCrO3vJk41jMvi
	0WSB+1ltKyt9F1IRrK7wzMEVf9qn2x0xcbwk94z+7yyClI9NV8loTuO/DrjOsgDSxcmGjZQdwVo
	2KmuRIK7VbhpNcYDkPGtOQdXSGC5VndrYZH6y5qpgA6zTJlVP0kLH+ZbSi8pCJWiRZ6A2CmYJMM
	v3PMark1ABlOGzrisibrWZpq5G2miwVSqe6QGDLu0BLuhqOi/eY6/QrlZ4XcsRxdbB7tZpGf7wO
	ylZnMvCFSeopezNHQg0JbzASAZa9jd++6jxpGCUta4UepHxwL0eta2bTattWNhIrTw0y5h2WEwp
	Dnmatrk3cqggc3TqJFHpN9vUnwfseuL4lsZvNEioTQ0pxUYMFOxahwv2gTSeKTI2D9c0+6m5dSS
	UCBatlsJMK084Sw1lzor9Srz0RHU=
X-Received: by 2002:a05:690c:e3e9:b0:8b7:c82c:b39d with SMTP id 00721157ae682-8b919261e1amr11997827b3.33.1797977302233;
        Tue, 22 Dec 2026 14:08:22 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eca28c3fsm47010007b3.39.2026.12.22.14.08.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:08:21 -0800 (PST)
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
Subject: [PATCH iwl-net v3 1/2] i40e: leave DCB state unchanged when port Tx suspend fails
Date: Tue, 22 Dec 2026 22:08:19 +0000
Message-ID: <20261222220820.1792330-2-jameswidner2@gmail.com>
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

During a DCB change, the firmware can reject the Suspend Port Tx
command. Before this command, i40e_hw_dcb_config() changes
I40E_FLAG_DCB_ENA and sets __I40E_PORT_SUSPENDED. If the command
fails, the driver requests a PF reset but leaves both changes in
place.

A dcbnl request can reach this path when firmware LLDP is disabled.
Nothing in the PF reset or the rebuild clears __I40E_PORT_SUSPENDED.
As a result, i40e_vsi_stop_rings() skips the wait for disabled queues
until a later DCB change clears the bit.

Clear the bit when the command fails. Change I40E_FLAG_DCB_ENA only
after the port is suspended, so that a failed suspend has nothing to
undo. The code between the old place and the new one, which stops the
VSIs and sends the suspend command, does not read the flag. The
transmit path can read it until the VSIs are stopped. It now sees the
old value there, which matches the configuration still in use.

I found this by reading the code with the help of AI tools. It was not
seen in normal use.

I tested the failure with KUnit in a QEMU guest. A stub made the
firmware reject the suspend command. Without this patch, the bit
stayed set and the flag had the new value. With this patch, the bit
is clear and the flag has its old value.

I tested the normal path on an X710-T4L (NVM 9.53, firmware 9.153)
passed through to a KVM guest, with the link at 1 Gbps and firmware
LLDP disabled. I booted each kernel, without and with this patch,
twice. In each boot I changed ETS with dcbnl from one traffic class
to two and back, three times. Every request succeeded, and the
reported ETS settings and transmit queue classes were the same in
both kernels. The queue classes did not return to one class in either
kernel. The firmware did not reject the suspend command in these
runs.

Codex Daybreak, DeepSeek 4.1 Heretic, Claude Mythos 5.2, and Claude
Opus 5.5 helped with research and tests. I reviewed this patch and
take responsibility for it.

Suggested-by: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>
Fixes: 4b208eaa8078 ("i40e: Add init and default config of software based DCB")
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Changes in v3:
- Do not change I40E_FLAG_DCB_ENA before the suspend, as Arkadiusz
  Kubalewski suggested in his review of v2. Nothing has to be
  restored now. The helper keeps its old signature and the caller
  clears __I40E_PORT_SUSPENDED.
- The bit is now cleared after the reset request. This is safe: all
  VSIs are already down, so the reset does not stop their rings again,
  and the rebuild takes RTNL, which the dcbnl caller holds, before it
  restarts them. The race noted under v2 was about
  I40E_FLAG_DCB_ENA, which this path no longer writes.
- Dropped the Suggested-by for Jedrzej Jagielski, because the change
  to i40e_suspend_port_tx() that he suggested is no longer needed.
- New subject. v1 and v2 were "i40e: restore DCB state when port Tx
  suspend fails".
- Tested the normal path on hardware.
- v2 went out through a mail client that replaced the tabs and
  wrapped long lines, so it did not apply. This one is sent with git
  send-email.
- A failure of Modify Port ETS or DCB Updated after a successful
  suspend, which Arkadiusz also asked about, is fixed in patch 2.

Changes in v2:
- Move the failure handling into i40e_suspend_port_tx(), as Jedrzej
  Jagielski suggested. The caller only saves and passes the old flag.
- Restore the state before the reset request to avoid a rebuild race.

v2: https://lore.kernel.org/all/CANY+HFeOn9f3ihaC2PZJX8ycvBWOSU17ENH77=fM2DqNvp+0pA@mail.gmail.com/
v1: https://lore.kernel.org/all/20261221030835.2626358-2-jameswidner2@gmail.com/

 drivers/net/ethernet/intel/i40e/i40e_main.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index abbc71e81..937d95360 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -7013,18 +7013,21 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct i40e_dcbx_config *new_cfg)
 	 * and suspend port tx
 	 */
 	if (need_reconfig) {
-		/* Enable DCB tagging only when more than one TC */
-		if (new_numtc > 1)
-			set_bit(I40E_FLAG_DCB_ENA, pf->flags);
-		else
-			clear_bit(I40E_FLAG_DCB_ENA, pf->flags);
-
 		set_bit(__I40E_PORT_SUSPENDED, pf->state);
 		/* Reconfiguration needed quiesce all VSIs */
 		i40e_pf_quiesce_all_vsi(pf);
 		ret = i40e_suspend_port_tx(pf);
-		if (ret)
+		if (ret) {
+			/* The scheduled PF reset recovers the port */
+			clear_bit(__I40E_PORT_SUSPENDED, pf->state);
 			goto err;
+		}
+
+		/* Enable DCB tagging only when more than one TC */
+		if (new_numtc > 1)
+			set_bit(I40E_FLAG_DCB_ENA, pf->flags);
+		else
+			clear_bit(I40E_FLAG_DCB_ENA, pf->flags);
 	}
 
 	/* Configure Port ETS Tx Scheduler */
-- 
2.43.0

