Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012526;
	b=bLr3Gzkl4wM4M1fxvUDEQQDYnuojRvpTkLbcu4NjkPPKvC7zxDuKwc08BF5f9+AgtHSX
	 6y/9MZ3EyyYhD0LKYZXH8R9KF1Vz7FB3ti9ejpgSPaGC1otMgJ/9Cv0Uq75ROEwMd0/LD
	 wWfR4Zb1f+4VW4E95r/SJIbsMVWoW/sOmJ3BEePM//Lc1ezVChd5Whx7j7/L5WhZm8udj
	 bEvXozH7nd+jb1BAaMc4ZXbO9t8eMuBhK7NZcvIyS8melPe2WyTBYchIVgvTrx9y9gaaz
	 c7FuDdCa7VKPEaRAsIqmok7Q1UPivmDeg+LzXLMJ405hrPKBh7+yB6Urs9pPB0GxsLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=T6TT9eCeZUoe8BfJBbevMt4cpOMEno+VObteQnguXLM=;
	b=Rw/miClixS0PJQpOWzHtapZdx0ERQc2U7K06LAYTkJ01yk+V1tsJdyVsQOsShh4xKfEb
	 uRsXgpg9yp0sbOhZ1ARZHp641+CJbGpz8VYibVngb9fJRsw83H7dF8AppbT5xlrIJhXHi
	 bFuzsY7W0mJHZ1kxFD0mhGAS+fiZeNloBv2j+gmYwgc6RdLQ1fgEZwQL2+q+FkMZFQWSn
	 Y3RXiH276kLTI/Djg6x3+HFXxkCN5DyQTKn28cyfX4ZgiNkPhtAQn0TONH7CxpZd7J/l8
	 jHZX5YYrQw5IqrDKrRshsNDUeDaV+OcXYiPcDJMmAV2/fHhgQG86grqKzRZWLULURZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OxuVMH7c;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6982D606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6982D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OxuVMH7c
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1088385c88.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 23:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012525; x=1798617325; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T6TT9eCeZUoe8BfJBbevMt4cpOMEno+VObteQnguXLM=;
        b=OxuVMH7ciPj/9oguGMlIM7v2C6akUOoz4M6IkxUUg2+6Q1Ine91oNAr2U7fSLwUdyc
         ySt0hfhpu6fxMiuju3BybAA5ksIHylRNZcmR6tlPBlq2ytC5y8dic7MSOWW9q9KVyanH
         j/+J2pE3+DNTJ0sHUadIkBG65kaK88MAzCDcsouOOXQNekOYoY/Wo9PKG9YWncAYqJ3R
         AU/wQfx8pXDIvzNHReV34vKaL7CtWdC2DTkq23X6XO2YTHpM85UHK0qOW2gNYPpjjiIN
         Jpei6+8cXq90e6RjL3j62w2VQN1vvSgsGh5kG1I98bTx0FH3+8vZe+zBgCB0zSjV0Y7Z
         BvTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012525; x=1798617325;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T6TT9eCeZUoe8BfJBbevMt4cpOMEno+VObteQnguXLM=;
        b=xFCkMMD8kYjPSvN0xIq7cphgdEn3FD8Aj3sUnxyyNAVy6jx2R9pPVtuqqjGWcEzrjo
         9oLfmVrq/kHSxloe/3pZP45NXHwcIGV1WjcNsd9CyrGW3mxbYQ+wVPQlKwTjYMYLOxmw
         KBTZU/iSuaQRZcYdtlqsaOsIREfOk+zRFHx4jmFs5SMP4m9Iu5MdRxiDsPS4De8EksV9
         OnnnvARxSP8jkf6d3URGvscKYNmynNMQIYJ6c6J4ls23iofaEvPOb/AkYtCdysV3WmwJ
         QSTzyHewe85YpEpGYdtN2MletA9r0xUqQX8ssiQojaVvotbbzWJNq8yBzIILmXv9Wg82
         f6CQ==
X-Forwarded-Encrypted: i=1; AL+hErHJRKAOgGrT0IOYDuww3/TSFUnzZf4rK6eg7Tc4rC39g+3DaRpTiMfw1BdkLmPknRASWbgyc0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFufrVLJwn3bz+/uMkWOufwbUhyN7oYV1Xsz4V9uI7DyNW15nnB
	b0aM/oBVzI/o+DnnlmROze+XPccFS09cFQTlUMb0rcyEf5pcfwuRPrLe
X-Gm-Gg: AZFdTZdLlmHvAqvAAs5gg8rviGbKvChzcQYbTAAsEdKfDPB7fQ4CwZyMA1K022k2YBe
	+VFAw35Wic0zsFE/sBr5l3ImEcYK67Z2Br/4z7dFdDS7wKVVz6Q/8ZvyEf8XwxnW1Z4SK86qvIW
	XQEANk0gFyK4jS5pUIy3UfhVWqScMfH+24RfrK6CdRK6AA9RH06GOWGh1lboYSQpDybQQyiHvuH
	oEudVqldv4ZDvX2P1yADrNhOzvY9ovcfLhDPy2hJOWDhwHRc77W0yFo8lYh6CVmpHSVZgQWXgMm
	QMjQHM44BEVAAdOz6XCpa/OH1merN/7Vmt+wY0HFAGMZw2pZ8eImNm5tnJp4tFzlcjTy2crYSVI
	qMOoqV3wLj2wdneTZcr8IlfCWMFGYbO5gBGOetAUzvurwCIcMpWsHU9Lftd/wdk/f6Mzh5/7IhY
	2vM4w4Ua4YkXHq7nsHHRWpi9nbVGr5WAKVLDuOG+8cWIFupjdN3JvbbioIMhDylkQIoz15wbPb/
	8l2DKHrAV8fEKp8LQxd8+tcv/egvm4VQCCZcx/6FjWLJbWm9E5tVSDOYndNtfSdXHahG8kWJkfg
	u9FRXHsa3TFoPq6K/MPRAYpqd6tSktAxgkTPAyl16/bxcp27rOaWUySQcZKQ5A==
X-Received: by 2002:a05:7022:b1a2:20b0:1b7:5df6:a606 with SMTP id a92af1059eb24-1c9b80913b4mr4273317c88.13.1798012525397;
        Tue, 22 Dec 2026 23:55:25 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm40198105c88.5.2026.12.22.23.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:55:25 -0800 (PST)
Subject: [PATCH iwl-net] ixgbe: release PCI resources when devlink allocation
 fails in probe
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Jedrzej Jagielski <jedrzej.jagielski@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:55:18 +0000
Message-ID: <179801251857.3138179.5550762032080124813@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

If ixgbe_allocate_devlink() fails in ixgbe_probe(), the device has already
been enabled with pci_enable_device_mem() and its regions requested with
pci_request_mem_regions(). The error path jumps to err_devlink, which sits
below pci_release_mem_regions() in the unwind ladder, so the regions stay
claimed. In addition, 'adapter' holds an ERR_PTR at this point, so the 'if
(!adapter || disable_dev)' check before pci_disable_device() is false and
the device stays enabled.

A later probe or rebind of the same device then fails in
pci_request_mem_regions() with -EBUSY.

Clear 'adapter' on the failure and move the err_devlink label above
pci_release_mem_regions(), so that both the regions are released and the
device is disabled. The err_pci_reg and err_dma paths still land below it,
as before.

Fixes: a0285236ab93 ("ixgbe: add initial devlink support")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    ixgbe_probe() (ixgbe_main.c:11612-11615): pci_enable_device_mem() and pci_request_mem_regions() succeed, ixgbe_allocate_devlink() returns ERR_PTR(-ENOMEM) when devlink_alloc() fails; goto err_devlink lands at ixgbe_main.c:12072, below pci_release_mem_regions() (12071), and pci_disable_device() is skipped because adapter is an ERR_PTR (non-NULL) and disable_dev is false.
    
    Similar fixes:
    - 85308d999c4b ixgbe: fix memory leak and use-after-free in ixgbe_recovery_probe() (recent ixgbe devlink/probe unwind fix)
    - The existing err_pci_reg/err_dma labels show the intended order: release regions, then disable the device when adapter is NULL.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
index b9496f0bee13..b12865db644b 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
@@ -11612,6 +11612,7 @@ static int ixgbe_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	adapter = ixgbe_allocate_devlink(&pdev->dev);
 	if (IS_ERR(adapter)) {
 		err = PTR_ERR(adapter);
+		adapter = NULL;
 		goto err_devlink;
 	}
 
@@ -12068,8 +12069,8 @@ static int ixgbe_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	free_netdev(netdev);
 err_alloc_etherdev:
 	devlink_free(adapter->devlink);
-	pci_release_mem_regions(pdev);
 err_devlink:
+	pci_release_mem_regions(pdev);
 err_pci_reg:
 err_dma:
 	if (!adapter || disable_dev)
-- 
2.43.0

