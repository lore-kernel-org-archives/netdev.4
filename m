Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012490;
	b=dzXX+h96js26AAxDZ6Z39Hj2DBqT+4SBLqK92xY85tRG1Qf0jt6tG4GDaFd7WeJSBIw1
	 pgWrc8Tvx0IT9kmh9J39Z05uo+q3DV5uSpUtjkEvvjAN0Oc6+n3TOknVKeNOkgp5MIAxf
	 vHwYcDtNDegKcZhFJ5utdGDyoMtkEK0rQ1Z0IiuVf1y7ZVRPeXXqPuokbzCLfclpuHRrJ
	 ZmOBoTtTInPslPzDMZwwbSqYeBFCDRdFC8P/z+rpsbQRPN0zyTAwOOoPuAUy4qB8MrU2h
	 Oj+JngLOGiRUHGNbox4Dsjx0jiTG5hrDERazrpD6dUTrpLgTmU4Y+cq2CSI3lkzZTcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=rZIvCnlssQrzU1Yv/szSyQ7KIy0gng8IsspXEnw7xcs=;
	b=uy4Hxo4QRTVb8thvFhCLWViLiyQdUdCgXcPqAZKY2d9NRiu6Ueo8J31+3bFF5n+6ZKcl
	 e9cKZjKsTBr2qqxm4HUql/wKZ6YhjHtKBbgAcFpSbPJr9m4mIXcKC4ZEBqyA1V42jQ4y5
	 8J/dkfUTjeLR4v/a0jHlp9K0M29Q9xy9NXKlAUGPimx1L3a3rsdIH0Nvk1URRIUT3ieJo
	 WKXc44YbcJ8UDHCIVTq+N9H/+8cRtvSABmOjnyIMtBrGfUto2SKY5ZpypRiiMAKIdWCIs
	 DeMDYpKKGOjoBg4c+rm0Ji4cQTkKzxGDDpzvNQj6ZgYscA0alO8W3l6i5OYbsD1UP5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8E2Hpi6;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D89E606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D89E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8E2Hpi6
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38d01d7e090so958816eec.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 23:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012489; x=1798617289; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rZIvCnlssQrzU1Yv/szSyQ7KIy0gng8IsspXEnw7xcs=;
        b=u8E2Hpi61UMuFQmZThqQ1sDxlhOX4uRdYhUrh9zE7igQx0V+D3ZYuXYhCS/KeqXlGY
         EeXUnLCakij6/gDevfV+7jPgOVF7VarrSf9xCI+cYKOr5Ug1yUN4E/j0jAm5wAYixAD5
         dat3SR+uwWijG3mf/UbGnVlOaLXjax2q7oxWzNiRO3EitJFp5VqpTRwQ34wsyj8FTk5q
         Q0aVErbeDB7RsfPwpUq9dU+uykKon2R/R8Twdj3vkoZGVFcPvGMQVnTNn+dBlZs2gKvl
         RvDSbwwmp+oS5leV42GYjOLVAAeGAQg9D8XN4l6LRHAh8ZE97AIl2vQtrBWd+K1DGsyZ
         8fmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012489; x=1798617289;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rZIvCnlssQrzU1Yv/szSyQ7KIy0gng8IsspXEnw7xcs=;
        b=NTYvyYWS6bbWSRP6LQ2MN7RI5K8SbGySKdsh0UQvn+GZuxfjqqxyAzaGxyxXvmz6+z
         qSmyd3MlcGueZZ9tOp58c5TNkItMjnq0tTxUefiD+zxefwz1E4VRchWjuAGDyZUXhV56
         n9bR+ml/Wwq7mC0wiooxjnNX39MT7REzxTObljoMAWXwzJVP7HCCt1YMWgCdhmVzCER4
         LHIrf54YKY/o4tVtlJLpAXLI3cd9GMp9lcYaXeYspNlPFbu/3n4pctEiL5P5hDPG1Ydj
         A3SBWnNNVyrN4dNVeJd7a9BvIC5w6/YZr6lhwOnQBJCNZ9NiNA9tCFxWh/D1HozoKr4a
         NdMA==
X-Forwarded-Encrypted: i=1; AL+hErFLNwgBe7yS6vo9vSBCZ3rF4L0OuGr1DOxd37xGVnD5er+7EZihZCuvmLWiEvGmBgWRU4XiPIk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmL07LiQQ7vcCGXR2eOMoGCjAmR6L6Rrej8DcHM1H5QGWfnCUe
	65O8eJ/2gBIcslJ9QHBFWZm0SwSaysG8Zfpj+b8BiAx5xrZcaXO7V9jd
X-Gm-Gg: AZFdTZeUiRzB0rkqc0cgMJCeRAOuFpkNmxCxa7m6hDCdRQgr5qw1eMwcFq/cZ51d3rF
	7DbDq8lcDImYtz5BR1WhBSoJRnnNhOTtCtYpMteqZ9qViyv19ONX0lnjck2Nd9j8lG8XYO6yCfs
	5UIAZostnslXrLHdOps5zBIkg3hmvT8DJEg3drcvjcD8EQKraCMe1dDVxbK7QnsZ2+D9Yuz/Dta
	9k+BYud0chXqv4XDFoJTZEDRucAdHgeT9Q0ItkExwp0wz638U1IZ8NOOiLhoOTKAt/ONVvnawTi
	f9MuNaHOtGpnLxEMEJQ2LeVtNuxvDYs370m08OQtwThqfbkKBzKGzn87anwwasqyAtrfdL+wq+k
	sFNzKMaHAYfyV8vyJlMU+N8+5DuW3gRutWMXlDgSNgf69JzDDKylmqsfamjcFGC5nUxZ9VPI2+v
	K4guggP3NZeptBZ7xkg55zg/ZYtbFNeZDDP9ySBTi5PXvodUeXBqG/4PxSci78g5sopuQaB3zoh
	KaAFGVSvvQg+Z9vucrSeYkYn6UMxAQDG/VOHXiQt3qRhYtRsr+GljSClI8V3cSFAh1PL+Ytne8f
	BhniEU40IuCZHnHUS7dSep69kKaSp+QSKRjdWJ8KwVOL5b8yZ/grW06AiCV+kA==
X-Received: by 2002:a05:693c:88d1:10b0:38a:33af:4895 with SMTP id 5a478bee46e88-38ad4b0099dmr5690079eec.13.1798012489110;
        Tue, 22 Dec 2026 23:54:49 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm13485934eec.3.2026.12.22.23.54.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:54:48 -0800 (PST)
Subject: [PATCH iwl-net] fm10k: Remove the debugfs directory when probe fails
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Alexander Duyck <alexander.h.duyck@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:54:42 +0000
Message-ID: <179801248220.3137227.1308781710084095384@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

fm10k_probe() creates the per-interface debugfs directory with
fm10k_dbg_intfc_init() before fm10k_init_queueing_scheme(). If a later
step fails (fm10k_init_queueing_scheme(), fm10k_mbx_request_irq(),
fm10k_hw_ready() or register_netdev()), the error labels never call
fm10k_dbg_intfc_exit(). Only fm10k_remove() does, and it does not run after
a failed probe.

The directory named after the PCI device stays in debugfs, and the pointer
to it is lost when free_netdev() frees the private area. A later probe of
the same device can then fail to create its directory.

Call fm10k_dbg_intfc_exit() in err_sw_init, which every failing step after
the debugfs creation reaches. When fm10k_sw_init() fails, dbg_intfc is
still NULL and the call does nothing. The order matches fm10k_remove().

Fixes: 7461fd913afe ("fm10k: Add support for debugfs")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    fm10k_probe() drivers/net/ethernet/intel/fm10k/fm10k_pci.c:2156
      fm10k_dbg_intfc_init(); :2173 fm10k_hw_ready() or :2177 register_netdev()
      fails -> err_register -> . -> free_netdev(), no fm10k_dbg_intfc_exit().
      Trigger: any of those failures at probe, which is rare. The effect is a
      stale debugfs directory only.
    
    Similar fixes:
      500d0df5b4b2 ice: Fix debugfs with devlink reload  (debugfs entries of a device were not removed on a teardown path)
      fm10k_remove() in the same file calls fm10k_dbg_intfc_exit() after fm10k_clear_queueing_scheme().
    
    Not done: no reproducer was written; the fix was not run on hardware.
    
    Threat model: regular bug. A leak on an error path of probe/init; it needs a
    failed probe or a broken firmware/device tree, with no memory corruption.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/net/ethernet/intel/fm10k/fm10k_pci.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/intel/fm10k/fm10k_pci.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/intel/fm10k/fm10k_pci.c b/drivers/net/ethernet/intel/fm10k/fm10k_pci.c
index afe939f8f4ef..79975b65b4f6 100644
--- a/drivers/net/ethernet/intel/fm10k/fm10k_pci.c
+++ b/drivers/net/ethernet/intel/fm10k/fm10k_pci.c
@@ -2216,6 +2216,7 @@ static int fm10k_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 err_mbx_interrupt:
 	fm10k_clear_queueing_scheme(interface);
 err_sw_init:
+	fm10k_dbg_intfc_exit(interface);
 	if (interface->sw_addr)
 		iounmap(interface->sw_addr);
 	iounmap(interface->uc_addr);
-- 
2.43.0

