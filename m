Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797512643;
	b=FmqxwzNLOrLJ4d8k+DjNlktPC3mFU6mGJcYtDchJhdOUaq7lAGq7f2yvs91Mc2Efw2nX
	 1Dx4qlzVcwsut+kzWPtReDJi3zCYcRzUOogy+nqPqjH9PCJjCEc+1ZwrDswC8e82CqeZf
	 HHIs5DtsTDAWKm9Ywd1Ll1el9h1v510mY1e48eX+bFqMGO5s74pkvlcMmbUCW0pcFwr1n
	 VDOH1nD65wpOSz4J5aK+6XeBnTD9AkH/ycbM27Xad3Em54wA51ZvvqtOKHhpQb+HL1Mfz
	 FuQbVk8tbfYwdeSXgZMQci0XOqcnt+ZvtY57XggijmY8suo5UUy22DXkyTrQ4H5PX8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=NHPIG3ObFQTcAJ/77dX4NnVEzZlwWlwwxcn8FFFd4Wk=;
	b=3s7EQAnqt/vY1OGTZ8jnS6iOZhbEZl+iEjvNtGEC/Q2PqQY4gA71hwqnMYCUQ5iiz7fb
	 JycAXRsd+i/SpNAvyTc+1Hhp4n4gNrw3RmYBrj5MfkN7JRBLbR23ZA27Ro0CPBgNIPkvy
	 nXiasY8NMEje6HKYsJbrh9KRge6w874ibKu/i0oRVWJGS5QHvDifC0elAG1LUv3lwaMIe
	 MY3yZXy4C1OHocY+YwpoSgB1iEONHHemMJwQR6ZyTLpWZvgCZ9/Z9OEprwuOJVf89gqr6
	 Aitq+S2N1+S9k+8qn2ICjPFJKXEiNEY3o+XqXabsiHvZzST/MJCunHVMh9RvWwxlHFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8HrRC0e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 543EB606A323
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 13:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 543EB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8HrRC0e
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c52748f6330so106560966b.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 05:04:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797512642; cv=none;
        d=google.com; s=arc-20260327;
        b=UY+hbI0OJA7UqCjbeuFV9iNPMzvMnaefJw4cahpQfOEJMsv7uze2PwJ0J5HhTe8AaV
         17HhwsGjZEBgY/p9DPHfQrjV7DZwVaQwvBC5QzTTGh6aFw2007zM6tpacih2SiAZiASH
         Rxd14NLUj3JydjISKILOpweMAQupn0wxmj2BIj3kwXgRFYDrFNNELIktSjEuj8gcecmq
         ya9vIzT7lo/6liqA2bYJsXpDTAs384RNnJlE8Ds21/pm5aA/UCpuj1SqiItNhIHxSCFT
         7Z4lrvvwDq8A0xSFCv+5L2hNYHNjhb+jGFGTFiAnBxhg4j3asjh+YZgGF3kIjs2JW9RD
         6v0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=NHPIG3ObFQTcAJ/77dX4NnVEzZlwWlwwxcn8FFFd4Wk=;
        fh=YiXp60cTK+YNbf/NJVQGNQvEJSc72rHPGOi2ct5Hmzs=;
        b=a0ta7wtnZdCbIS7YUTiU6z0gG239z0xXiXuH42WFQRvxYsFp3CrqT/wm9IPKgNvpEX
         R4M7EwmaZp28s/4ImB37TmOmq6Tj8N3DMItvhjGdsnhH/NfwHJMHTiM8lDHeQ3sgBh3A
         gb1legJvZAaBw1LbqUINdChx9VXjP6b0cPR9DOCJBsmdYye9DgmCNfjKr63XUkbnfkq+
         L0B7eB/+Lt5cglioSvmQG0hbtiNQr9tSh8HyhR6Cgy8bCicOnC894GLEKrpz80rG791g
         ANmLZlcZ3+3+OCmUSAEMSll2nEXjeFLauA9JO/RpK/fwR7yGqxONxtsbIrmaQw/NYBJG
         yndw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797512642; x=1798117442; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NHPIG3ObFQTcAJ/77dX4NnVEzZlwWlwwxcn8FFFd4Wk=;
        b=s8HrRC0eSMnlgZJt/yR3xRD13nA3aCODFBS5U1pRZI0NpOLJPahfHKVx3x8IyEB0zT
         MfYOk1m9Yx1jj4i5VRlYxUD6ikONUVeforirMg5UV2Pd0p2OpyolTV4baSV+S9Xk87Te
         hJtBW88mDuAJSe1rJo7H5VzyNqP1UJhsnrHbhsyhfGlcsmw47r5UbVLapnOZE+kOSOcr
         MnFOudSPfZ76dXiwefQxfQ3f7KwO9qTvRcEGmEogSpyKqpBnXfmz4yoOKocAT5VPocjc
         DIFauK5yzynNoKEd30THP8ypkzEypVacE4xjrVIsq1r+pcFrgJO19xWVT+LEWHKxkFln
         x2vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512642; x=1798117442;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NHPIG3ObFQTcAJ/77dX4NnVEzZlwWlwwxcn8FFFd4Wk=;
        b=qmYNslT/8FYzT/iKq8KR9LmcV6n8IynOksOLtinak+aWQl3glMmiSftzp5ntwjlVoh
         aGF6Sr2/6LgAtWYRuk6EjrUOkCl/r4hnzi+HsM0ruO2NFfPpwsX2Y5XKCDTvtbeM5yKo
         kz07SK6ovF1pnHJlMbmQklqicXbQ8/yO3m3u9fqZfp/wvOagadV7amhKXe5B39e5QVhb
         eD/6luLH1EAv+AdIgid2+0gGxlJOZ7ykulPdaLT4ZZU5irGf9IMlkLMRXv80ejdTJNf6
         iAXHdNaUcF77pAOhCd4FJOeriAN2H5KLWKbGfawRZkFbZCubFuNaZJsi8k2sgw1edESD
         XIaw==
X-Forwarded-Encrypted: i=1; AL+hErFHwmGHAY+5suqdbW5z9/8udV5iwhf2IflplDbl4bj8fj7ian19tFSwfkl1vV6Ktg5ml3/xH2E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHAzaOfdohGvAzHH0zkd7liP7ypVMsQAhL0NMNQ4C/LEA1R6KW
	2eJDdxMKz9W/c2lPIJ/+2w0xjE/uApdIKHcUwmHRyLKnQLeeuClB5udBumH5T94mNgmeYQGbmhb
	ESBJBxOlVqVC3iYIf5fMoEwtgTKIpchqpWBNOKwo=
X-Gm-Gg: AZFdTZdyB2eZBf93Ux6EOMSWATq3hR1YiXSmfZAcg2Qq9PajrcQ/x+b0qy+ct2TpCkg
	qCm+M8weJzZlJNQ33e0achHk3OcUgZZarOFdG+rgodz26UVkQztwDWtlrUCsQluNenak4fkPyx4
	/Ttajqd1V3sWYQAPOu9Eb3r+b6R8yiG98/XhBVdBTN1uzEv9AkaZIE6WwrBUxacoQpm9CYk5t9M
	QzW41u9sxdQlVL2Rj6h29RAZBvPgmopjY2A9kh2eGCzF3NuQjJtzTzVnzWPMwgm0yoQypaioeM2
	b1852CK5KgxWBrDI9oo+x7Ok3s6AmSUItFJLUdEpYj8WsvOBm6Nzq4e45RdfsT5a9TEFQbWAWQ7
	U9ySXrcletKgeiGeGThOZeNdhHfJAmTUWLKMU20tmSIRXzZ26cW/08APtTO4=
X-Received: by 2002:a17:906:4fd0:b0:c52:7613:9b3e with SMTP id
 a640c23a62f3a-c56a35c04bdmr131539566b.18.1797512641327; Thu, 17 Dec 2026
 05:04:01 -0800 (PST)
Received: from 374130946952 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 13:04:00 +0000
Received: from 374130946952 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:39:39 -0500
From: Joshua Warren <joshua.s.warren@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:04:00 +0000
X-Gm-Features: Aa3M54qbUGW-Tiya4oSc3TW7C0PX-rrHDeVXQD9U67v9W3273AfZqvb2mKLlsUY
Message-ID: <CADjP6_BWD0opw9QBK3hANUUzkTG+cvOMJW-LA_FTGGZZiSyRfQ@mail.gmail.com>
Subject: [PATCH net v2] net: atlantic: drop redundant PCI state restore in atl_resume_common
To: sukhdeeps@marvell.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

aq_pm_ops uses generic dev_pm_ops callbacks and relies on the PCI PM core
to save and restore PCI configuration space and power state across sleep.
aq_suspend_common() never calls pci_save_state(), yet atl_resume_common()
unconditionally calls pci_set_power_state(pdev, PCI_D0) and
pci_restore_state(pdev).

If system suspend aborts after dpm_suspend_start() and before
dpm_suspend_noirq() (for example on an early wakeup event, another device
failing suspend, or pm_test=devices), pci_pm_suspend_noirq() never runs
and pci_save_state() has never populated pdev->saved_config_space. Because
pci_restore_state() does not check dev->state_saved, atl_resume_common()
overwrites PCI_COMMAND (clearing PCI_COMMAND_MEMORY and
PCI_COMMAND_MASTER) and the BARs with zeroes before pci_restore_msi_state()
sets DisINTx+, leaving PCI_COMMAND at 0x0400.

The immediately following aq_nic_init() -> hw_atl2_utils_soft_reset() then
writes HW_ATL2_MCP_HOST_REQ_INT_CLR_ADR (BAR0 + 0x0f08) to a
memory-disabled endpoint, triggering an AER Unsupported Request, 0xffffffff
MMIO reads, "atlantic: Boot code hanged", a WARN in aq_a2_fw_deinit(), and
a -ETIMEDOUT (-110) resume failure that leaves the NIC unusable until
driver reload and PCI reset.

On normal resume, thaw, and restore, the PCI PM core already restores D0
and saved config space in pci_pm_resume_noirq(), pci_pm_thaw_noirq(), and
pci_pm_restore_noirq() (and guards the error path in pci_pm_resume() and
pci_pm_restore() with pci_dev->state_saved). Drop the redundant calls from
atl_resume_common().

This issue was observed in production on an Apple M5 Max MacBook Pro
running Linux with a CalDigit Connect 10G Thunderbolt-to-10GbE adapter
driven by atlantic, where it reproduced on every sleep cycle. The fix
was tested on the same hardware and resolves the resume failure.

Fixes: 8aaa112a57c1 ("net: atlantic: refactoring pm logic")
Signed-off-by: Joshua Warren <joshua.s.warren@gmail.com>
---
v2:
  - rebase cleanly onto latest net tree
  - document production discovery and hardware testing in commit message
v1: https://lore.kernel.org/netdev/CADjP6_DcFfzn3MvzurrSkXAoA=ybCQeGkV-_7JqCYXHj1fPjrQ@mail.gmail.com/

 drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
b/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
index 7a4afd25d240..c58cf898647b 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
@@ -399,17 +399,11 @@ static int aq_suspend_common(struct device *dev)

 static int atl_resume_common(struct device *dev)
 {
-	struct pci_dev *pdev = to_pci_dev(dev);
-	struct aq_nic_s *nic;
+	struct aq_nic_s *nic = pci_get_drvdata(to_pci_dev(dev));
 	int ret = 0;

-	nic = pci_get_drvdata(pdev);
-
 	rtnl_lock();

-	pci_set_power_state(pdev, PCI_D0);
-	pci_restore_state(pdev);
-
 	if (netif_running(nic->ndev)) {
 		ret = aq_nic_init(nic);
 		if (ret)

base-commit: 41c6ccdec670217047a390d35c2c86289a7cb470
-- 
2.39.5
