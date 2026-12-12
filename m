Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797097553;
	b=u9rN+5AqLEVtTnWCPgpVuk7ZQ8ZVDqChyn6J8LLwXJwVS0Cow2VcOb6Nl65/gfUN2hch
	 QR3qqRE32HW+zAEHRPVN94PtV8sh2Lynw1vEnkKwRIj6jlTj0fpQGN/5hbIFrmHBECWVN
	 4G7ULpSREc3iBeSM+GKK8Qh8yYy9+uDhxYHq1mF4IdbTjS9on9YQYa/PVZswq2/5It4/i
	 e4nAK6KBWrnuNJvyVje/lirREfYzO8KHetFRZ6kMUXj/lsG4IGFmKYBZ4bRIqmthao5xB
	 I/NvznDRIjRIfDU8Aml0KDwEkvZZ1bASwvuC1xgIrh8qPof/DQk+gfMEPRoM2FCHg8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=YpSe81QPtJPEttnnQwE+hPx2/fU9OalQxzDxtrxy/f8=;
	b=sdeR99Jnytl8mjsDbw6NGDcWRd/xJ75Zz+7SaiHxYJtqKuo1NCiTihi4soWuCACKdb1x
	 6sOHBziYgq9pPiqpK3F2mnesNjLi47MKf+Y2Ye8728fJq/Qi7fN7kHolDRWvbnRuqEoas
	 l6k72Nx61VmfuWt7JyUkQe/cv9bGiJg0YkbOo4RQnx+Bhe8y9szNRYWWWT0p78tDhK1P2
	 3jxnWlpPsb7ZgvjFCzuOvKPiK99fxCbdDHZJqoG711haJWNLcW4g+MO7niCVwOPg9LEdj
	 NK0WUVCSXnGpgC8/BY38C93daCZ3ShRKM+7AWvY7Jdv0vgbmGCkNnzs7TUFS1z3zlEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gtlIpY+5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBE4606A68D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 17:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEBE4606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gtlIpY+5
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c527383d51eso288277966b.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 09:45:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797097551; cv=none;
        d=google.com; s=arc-20260327;
        b=Cv/mMc24SAFzzSf5SnWB8TDnttkFGzwq+t0aHXDPchEfI7VAzdrYANeCWT2A6xwVy9
         lni0AhEtu0OfSoqF2kZTlp9pShiL2yxktE4TvBOw0rMw1xoxBT6cNK71Mbk2eCeZNtzd
         81BEjpkDjtc2C3lxlL7MG6x8+2erL/CaQHbT4GXnChNxxtZ9BZKjEYD7WdUFbQ1MhtiP
         b9+jNnbtL7YehYSUMuuCbSI3ZScuH0bMbQCL4t6DssoDgkG8Wxk+6tBnk2z4dGOzc4JP
         AIWre3B1MvoJ399OazD3VgC3kU9oU4w64sfeE+sUO7lRi1fZ9FEDEJVUOzQxt/WDklgT
         Iv1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=YpSe81QPtJPEttnnQwE+hPx2/fU9OalQxzDxtrxy/f8=;
        fh=1wgQUNQHTAgoCaV0xNtJ4lYlrTrNNBjpb8OcTyzLge0=;
        b=QHa3GjF38dOS/xVFhIeq+9c+644yABcKMBq8l91PNCnQp4SB7m2T2y+zNbtZXKqncZ
         hT9GFfwptNkbX/oJKo4WJXvpVppnQ/RQdr3WLmV7vr7s3kl897N4WFKa8kXgh3d9P+HK
         0V7f5ZW2Trq7Tqr4NieZbE2zHhG14dVxdNQw1Ylo0AKS18rQSACg4pSm+FA/jWd6fK+C
         Ci5nKIIQ+YlkLPVWVZwbTyX6bz3q8OQ9s5Fu9NxFlPCjYgMDKJDyzIgQ+b250Zx87JKV
         mIcseR+O4GMoYtmUYna2SpojR0y8f6vDJl7gi7S898KmZA13quoCSPqiYenEmUZo+yij
         S6rw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097551; x=1797702351; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YpSe81QPtJPEttnnQwE+hPx2/fU9OalQxzDxtrxy/f8=;
        b=gtlIpY+5KvhS0wZesGRlxE/Tdxx0+zScADpFXIKGljDXPW6TFP5W0JdN372vwzSVbr
         A4av9XcKu2RXALMXNpQD8SHJXF9nO/FiSKWQ4UuvzL/PXQD0KHro3v3rYEg8nroHKM+3
         YqSrb0HiH9kE6k9yRTOfiRJxTM0p0flNYjEr5ev60MDPdBiGSjG0opXWGaBwz0lX76W+
         TiWiQDACcABLOaaUpQ4dgKQn/TeLygbdcpqxOm4ZML56MP6sXL6dkKrglE3tniG8Xo5s
         +rx1h9xX1kOyRgVzFjsmpsmOX4884OIlKzF/a/owenZ4Hoy5V12wI+d+UlGfWDxhUsjK
         SOlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097551; x=1797702351;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YpSe81QPtJPEttnnQwE+hPx2/fU9OalQxzDxtrxy/f8=;
        b=wymwCwvfgubyHEvPpAVlSF87obqX2pFROoF/mdS6vc6jmeQT1KSdq1DBhgkCJxdsuc
         0cZenel3cO4tW2Qgbs7M/qr3pSldDhZx9nIlmU6QtTJbSY8/Emp6ceG1qunOSCn58fI4
         F8hW5NAXItzKI2JHutK3aWxw+njpB85f81VSaMRJHBruiADX199zhQcnSetnEpeRj362
         ih7Ze3XNoPnubQ4FIdPAhbxftcMeSOfKZjVFNjgohNAkmbVv0rSi8stlRggsBGzp0hhQ
         wkQDmV9jdYImRjqM5LDtUrHNQkBAAlEr91jHvrOOTzQ9VjwAawuoErfe60QBNCQfoSDo
         a6kA==
X-Forwarded-Encrypted: i=1; AL+hErHDKaNsr7MsOK0kJ+7stWkBsdfi4QDHzSrzGWH8egjEo4SjVqC4AdDKBsS2GoPFaqTVMzZXQRw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vTNlFoLLxebn7nCZwXBhqMs9996zqYJ5FTjOKj0gO7f8gjlq8
	dBz3/o1i8mlgMjCcYl+AJ/sCkvm14S07IyKYPGelP1DvUEWJAJzgkMbOWxvQIjmdLE4QqTK6dem
	FM+Zn6C3EpKaBqKnrGn9dh+mT/p7Anh+onnnF5Ns=
X-Gm-Gg: AZFdTZdY3szM9jpbTsJdnr1jiHHKXaf/sRpkDSEOAB6Sq7hN+QpcnISKpqGJdrmbaKy
	AXNr582WqBaeR8FE6os+hTvL+LnxsV97IGERG+xvIm1s2Q7ON08JP7RFXCk0GrveXCOAYK28HG3
	qk3hUe7nW5gaWsif0Lq0mmTTyFJqeAE+L5zB3Kt0tXkUkb0+MEYEKHj0tBaXoOIhmzrfbpMkyGG
	12uUaVuq0zJWLnrswF4YMhgwAzn/cpJVMPWRBUkbIFhnTMVwC9BiOK2a08GdwTUDkrys2g1lEjf
	nW0xYInf/kbN/RryH7kx7/lFoMWHp6XT5wCQl4ldZlHrLubX8VItjXx3Jwvk10M+uNmSBqUyvGS
	QRN48/ZkIe0W4DLVItn1URNsKmbR0rNTtNILHuO9pNtvjMma11jycFgFHLQ==
X-Received: by 2002:a17:907:b40c:b0:c52:5185:e6eb with SMTP id
 a640c23a62f3a-c55e936c1b4mr195585466b.4.1797097550999; Sat, 12 Dec 2026
 09:45:50 -0800 (PST)
Received: from 539206464776 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 12 Dec 2026 12:45:50 -0500
Received: from 374130946952 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 12 Dec 2026 11:39:51 -0600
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
Date: Sat, 12 Dec 2026 12:45:50 -0500
X-Gm-Features: Aa3M54ogxSLi4RLr7Rkr1YnsnAerh-OU6QbfoU5u9qmLprKSjydkfJMskoAJcqY
Message-ID: <CADjP6_DcFfzn3MvzurrSkXAoA=ybCQeGkV-_7JqCYXHj1fPjrQ@mail.gmail.com>
Subject: [PATCH net] net: atlantic: drop redundant PCI state restore in atl_resume_common
To: sukhdeeps@marvell.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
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

Fixes: 8aaa112a57c1 ("net: atlantic: refactoring pm logic")
Signed-off-by: Joshua Warren <joshua.s.warren@gmail.com>
---
 drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
b/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
index c15506667b54..9b6c7bf04215 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c
@@ -400,17 +400,11 @@ static int aq_suspend_common(struct device *dev)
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
