Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990699;
	b=Q4JvW5sWuKGvA/0dUvOBAGWG92MItknXleNqFMOff2RgJTz4tMt9EQAnQGqmNQ1xztAB
	 21YadKgdYqLU5xL+EOUf6XX+/jt+FqdJM4dU9/BIQ569H7HtsgNkXEnsVH76FEA4kI3RB
	 bwgthjC8qr+Vex1wyoH0byMF2ZOiUZUiJ5LZGWHjoM4gIT0v3e1FsnaiZfsvo3fSHktVS
	 H65pFppMnCJQaZst01igm8NbmXkora76+2zrBXsaRYxVJjUG69bgK8uhQ4GLV0j+xNcRm
	 ruBm+/eOwgDa0SULurvVi4R744zlYWRZe3WhNvOprqnzIgiHkzZFeDI5QDxY65vMaEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=t9PxpDLR4RUD7hLqChyhD81HrjgCfVVYWVEhkpVv6fE=;
	b=iGIQeH/a6QlMPcUMuJ6kolPsMTyfWg2RjrMqcxq2F3uUNCAy52RF6mEWjsIicU+pcFei
	 DfJyCmVg/HDG6xVXDIDKCEyAB7Fbo+qZt/4KCbIoFI2Mc1BpM6awglqyIyTQCwgFWOdyu
	 PohFhUOVfJT1ZrOUb6vDqzG5N6O40UyoUw5pCf7b9sJ/eZLjCRM8+COWs129i68naoPyB
	 lDvlEPualjGP7NdFjieppYm3tYgb1j91IEelHqqdeJHZI8wttrJgy3njwJVTtUh44dL11
	 7a3gYrqTP6i8DWkd2w0Tp1PJXxljgjBxYIB5oHpd4INmYBtQdSKPNMPvKz9X5swy+9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFkFXRrI;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7EFB606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7EFB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFkFXRrI
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce12f7fb764so396224a12.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990698; x=1797595498; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=t9PxpDLR4RUD7hLqChyhD81HrjgCfVVYWVEhkpVv6fE=;
        b=aFkFXRrICteNaoTUQ+SPFVWf0ae0s9ndy0O21UaTiRmaOJR3Aha68pVDeqVV2I2uYz
         9+be2WssgFwEtgq9TXhnWt+1R9WXUdzcHwIE3/uKCnGg84JvvlT5sKPauS0qg74BslcV
         v5KKM1q0cXpSbRr4U1Qh2VWMptobTe+LPVzSEMbCn2M8nvomoUeZ9+nN8EP6SSJK8EPP
         tTW8Zlqqd6q+5yvLGAuFauE3aBzrIlJid+EhTkjV7+SwFVdXtHhoOoaIJkdFyxpF1y87
         TKDCGG63eYEelB0mhvoqQayq2Y9FcJd8pXZJioOMns3Q86zbtHNj/dtApAPjaTk40j6N
         TsVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990698; x=1797595498;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=t9PxpDLR4RUD7hLqChyhD81HrjgCfVVYWVEhkpVv6fE=;
        b=HqY2FxoUXi/UtXoCIWgbPVEyFEUJquJgAWIPNuJpHyFro7QLPsujBK9OhICJI9oK78
         QWKQnTt4c6LfCycFZL7m2xa3CCpKETc6TQ56j1zOTnsZDRZm+/cDSJqQY4Y0NWVj71wq
         VBv+Kj0i4VK82SxMVWt4OLg7aoz6kdgLE7sOg3Sii+tDaaqjSaozxg32u52r7caxaExU
         GqzeA3D9lECSYwB+nZ2ddVPlTp7CgrhPIeU24p7lEfmyjpJ7gI+vOwONM2DwDXmAuvNC
         zoFNfmsjgP3Vv3b+Foikz91D5H6KM4e6//d5kC7JncPOTnn+/KzFrxv1AlSm5KHKZ50b
         z3Ow==
X-Forwarded-Encrypted: i=1; AL+hErF2vU4xeo8YQjItEhTESq1cs00znUKovKTd6VFc/S3UcxvDHmdfKouTjXsSW/yRl6srupek4TM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AsaPuG+hBdY2NMpUV5L7Qg2y8a2iXWAGWQZUR0yqg4l6PKctG
	UV3PwutkLzessH/IOjsc/0axdQY2y7J/L7KqU+gh36tT5JU5aD7naJRyZV4XYg==
X-Gm-Gg: AZFdTZcY/DfvyBcuhJjA+ac1Yb9Z3GSMfJ3YnW3usxJCwjNKAxWTZfkk3dF0F+Bm+jo
	2FzrGRozLw2Qba13+f9eKnNqgIty4QdcA4758TroQfiLZs8XPZN782fqurBZEjK6cYhZvfM423T
	hu/hMW2l2MgpDKFj7L63hsxVJEjlNlcU59ab0P2vF33CYzIfZrmQUnKK/nBQ/5fjNoTD/HDv2WB
	yS+GZcIS/Osq5dJfH6gpYUqFRVtkegpq+UYQy+eWfsojs5yaYhu94mguAh2RHR6ufWA7L5eTEXX
	kLOdNdRILaUzmYIXgeoSBuz8peLpJxKBXswdTDvhTDfMeALivsTHtga+iLD6tn9EQhyY9OqsJb+
	ULYQ5rOQ7uQBYSLUV7hVVNF8KUD45CJPSXmbYZImzmzDLc6Bpx/eVx4c2Vqk458IXXScPb0lBNv
	12y4uNmsKaf/4XyMWrjK38vT0rYex8yEOIDaDNFHGFZ67i8eV2AzwOMnOD/lGuvmt1rREMY6GjF
	Iiv2RDnG+BhgOWsJlLyzct7VvVIo6BOWQkuAYMDm0uI/x+iNLim7QdDn2ovO+gk2owOmVJ+U/nY
	81HIDvaWiqizLRz6asI6HwYpaa2mAb6LRTZmdJqhHq3LHpqNQUsJE90Mik2VsFHEqXLDZ3dbI4I
	H9WnghcDD0b60W30YxJtvj1sQ9nOMzmpRsr2P6DuBZElgjhmcMNq5dOz1L4e2TTU5D1QNpfkiz+
	er
X-Received: by 2002:a05:6372:45aa:b0:3f9:9114:8055 with SMTP id adf61e73a8af0-41f33dbcd90mr2745575637.59.1796990697882;
        Fri, 11 Dec 2026 04:04:57 -0800 (PST)
Received: from [169.254.3.1] ([143.248.188.96])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce19621ca2dsm1363929a12.14.2026.12.11.04.04.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:04:57 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Subject: [PATCH iwl-net v3 0/2] e100: fix CB list races with down/up
Date: Fri, 11 Dec 2026 21:04:51 +0900
Message-Id: <20261211-e100-cbs-uaf-v3-0-4e9f8b1380f8@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAOPmG2sC/12Oyw6CMBBFf4V07Zi2UlBX/odx0ccUahBMC1VD+
 HehmvhY3tw5585IAnqHgeyzkXiMLriuncNmlRFdy7ZCcGbOhFNeMMZLQEYpaBVgkBaoMCUXO13
 kipEZuXq07p50R+JuDbTYk9OrCIM6o+4X2XJau9B3/pGGI0vAe2P7uxEZMEBrpCiFFQWKQ3WRr
 lnr7pLUkX9gTv8ejBwoUKVFbqwVhtpveJqmJ9hBgckAAQAA
X-Change-ID: 20261127-e100-cbs-uaf-05d7259c64b1
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 SeungJong Ha <engineer.jjhama@gmail.com>
X-Mailer: b4 0.15.2

I found 1/2 with a prototype static analysis tool I am developing. It
flags drivers whose ndo_set_rx_mode() and ndo_stop() share no lock.
2/2 came from the AI reviews of v1 and v2.

Claude Code (Claude Opus 5.5) wrote the analysis, the reproducers and
the fixes. I reviewed every line and re-ran the reproducers myself.

The tool flags more legacy ndo_set_rx_mode() drivers, and tulip also
crashes in QEMU. Converting e100 to ndo_set_rx_mode_async() would
serialize rx mode with the down/up paths, which hold RTNL. I can send
that for net-next. This series is the minimal fix for net and for stable
kernels, which lack that callback.

Some e100_exec_cb() windows in the internal down/up paths remain, from
rx mode and the watchdog, around the reset and e100_hw_init(). I have
not reproduced them and leave them out of this series, since closing
them changes the down/up ordering.

Tested in QEMU (-device i82557b) only, not on real hardware.
1/2: join/leave with down/up crashed 5/5 runs before, 0/7 after
(7 x 120 s, 42,313 down/up cycles across v2 and v3).
2/2: with netconsole, "ethtool -G" and "ethtool -t offline" crashed at
once before; 3 x 60 s of each ran clean after (2,192 ringparam changes,
42 self-tests; the loopback test itself fails under QEMU either way).

---
Changes in v3:
- 2/2: remove ndo_poll_controller instead of skipping a NULL
  cb_to_clean. The NULL check left netpoll unmasking the interrupt after
  free_irq() and racing with the self-test and the ucode load (Sashiko
  review). Skip Rx in e100_poll() with a zero budget.
- 1/2: drop the unlocked resets in e100_alloc_cbs() and set cuc_cmd
  under cb_lock (Sashiko review). Take cb_lock in
  e100_load_ucode_wait() as well.
- Point to ndo_set_rx_mode_async() instead of asking for a core fix.
- Link to v2: https://patch.msgid.link/20261207-e100-cbs-uaf-v2-0-0bc54dff5d0f@gmail.com

Changes in v2:
- Hold cb_lock across all of e100_clean_cbs() instead of only clearing
  cbs_avail under it, so netpoll can no longer walk or free CBs on the
  list being torn down. This also keeps the file header's cb_lock rule
  true (netdev AI review).
- Use dev_consume_skb_any() there rather than dev_kfree_skb_any() as
  said in the reply, so the skb accounting stays as before.
- New patch 2/2: skip the e100_tx_clean() walk when there is no CB list
  (netdev AI review).
- Note the analysis tool in the commit messages (netdev AI review).
- Link to v1: https://patch.msgid.link/20261128-e100-cbs-uaf-v1-1-efda575f56e5@gmail.com

To: Tony Nguyen <anthony.l.nguyen@intel.com>
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>
To: "David S. Miller" <davem@davemloft.net>
To: Eric Dumazet <edumazet@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org

---
SeungJong Ha (2):
      e100: fix use-after-free of the CB list in e100_clean_cbs()
      e100: remove ndo_poll_controller

 drivers/net/ethernet/intel/e100.c | 41 ++++++++++++++++++---------------------
 1 file changed, 19 insertions(+), 22 deletions(-)
---
base-commit: 861f4e7af2e30a0ab75d0043a41d5d237d4208a9
change-id: 20261127-e100-cbs-uaf-05d7259c64b1

Best regards,
--  
SeungJong Ha <engineer.jjhama@gmail.com>

