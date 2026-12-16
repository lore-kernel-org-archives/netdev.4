Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416623;
	b=wOO9xB6pXxK8RsqWVfIoTJlGrE1a28VqcWG4WKTjKMy1XEqMxLN7CUkvFh7M4NdCiAbd
	 9jyCsYoa4hJSAx/idv2jr2SXK063MSybqgaACUd60f3L6umAgfZrGiWmOkjbtABPqgJyA
	 0vKeYFJvjD4mnLBF1pIJbdy5zFDeQMxzJoh9ZQhwARvuYimZgrmcPS2Zrm3F/ZBgWo6+F
	 LCRv5hqePuSUMiFfzfKNIImuc5/ehD8TWZSmKli2dQjQSCllSWOu03lWR3m8JE6fvVRmF
	 kXXgnzL3/5abyqsIplhvcPI3VQX3xbzhKdYjpVs+PTGWkFk2ddyDRsBG/eDTWyk4IXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=OiF9Yz4NR4BDi1picQLIVTFfCaOx720qKPMh4/BxCLk=;
	b=ILCtoopyUXJfWv3KZgCRI1lRWqqzB5gmYQAb549WsDFKISvhMsQ67SoM8XW2aOba9+kg
	 kGPDeN75nN35EeiMG/4IwiALK8yxJCh0mhnycXy+CPgeAd5DZDArDw/Uh5xE83KsYZO0T
	 2/1TV7cckPlPxYht9EAIEPNDYhfYCCZ4WDsxHFsmuvf6jZCEm2Fa/rk6B5I1zUHq7f42w
	 GayPfGpsf1v62rq4YMyNet+TqntG0HJHXHytZWF/uQ51mi4OEgQirukhcsbdBQTleeU5A
	 cyTMd69KWuFvcjpJIUhR2v8eo45ZoG7RT88sNWbXYb4lgE40WXmM6DsNeD8yJoisHAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--stani.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aKRa2g0b;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7385F606A697
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7385F606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--stani.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aKRa2g0b
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9496ff065bcso236780485a.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 02:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797416621; x=1798021421; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OiF9Yz4NR4BDi1picQLIVTFfCaOx720qKPMh4/BxCLk=;
        b=aKRa2g0bfha5sTT86U4UEvBeHKTgqz3ixOl0KAu51eC2ZbPEU1/rnqVBlr5GK1O9n0
         upZIE+xrs+9cmBXwb6tY69Y+EEmnlpukNwZxmFQsNowfxg5UIquxcC+pF9/7hrbxI1Bc
         9Sgwd0vtC2meqaeaWNk8pBuhaGJyo3KRmHN8GeTGbIh3e+Fi0cUZWbmU/CkIiMqWB/xs
         9j5k+Y1VFsXFGRj6tiwzRoS9/V8DVDEAOb402y7kwzZiZmLWCvP8ZlWGOU1aZVQjvI1n
         7rVgo1dsn5fsdRJtqyS+Jl+vKjHVNRBIhOujQAR8tKiPQRADP3Be8vfnQBhgsQeKfU4s
         ydXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416621; x=1798021421;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OiF9Yz4NR4BDi1picQLIVTFfCaOx720qKPMh4/BxCLk=;
        b=1PavgpP+xjT+6pDtNyjv1oshkzFVl9WYwRfLCn/ejGBITKXvssVZylpk8HPInzGO4z
         Ab63aeWqEMqT/Y6Jp2KenSBDyNI3AJ9EYwd/4ORlqvQbJZi0T1FZuW1c5ytLS9UhG4u1
         bwaEDmDzurCKtiznGMzJ3S2upeuCLegkXYWhfrD/MCkFNWnqUFpSus4DSjPn7Z4HDsZB
         oRZBp99rbDyzU9m/T5lYIBnTkXFlgksDt8jzi37KK++HsVQT23IObnvpXTSPxIpuMRaN
         uKMzZSRwekiZjluIcq4rPg1HYYUqo2cEHzewVP1LvP6VYvpjM1l8zGIKUPpsKWd9XeHv
         eV7A==
X-Gm-Message-State: AB4q+uEOqNaR1dqxTB0ReA9SkNSYuaHf96ThTkc31xQ2dw/DqTg2uinE
	aMQU2DUosyFGVE/sf7LG3lJg02tW3SpGdBisYzEay4hsL4aqYh3zy/Eaq3KMK38AZxppwIunUY/
	0XQ==
X-Received: from qvbdu8.prod.google.com ([2002:a05:6214:9a8:b0:924:28cf:e289])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:251a:b0:560:2bdb:187
 with SMTP id d75a77b69052e-5603dde1a34mr34347531cf.41.1797416621195; Wed, 16
 Dec 2026 02:23:41 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:20 +0000
In-Reply-To: <20261216102331.1525250-1-stani@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216102331.1525250-1-stani@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216102331.1525250-4-stani@google.com>
Subject: [PATCH iwl-next v2 03/14] idpf: make the mailbox workqueue visible in sysfs
From: Stan Iliev <stani@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>, Sridhar Samudrala <sridhar.samudrala@intel.com>, 
	Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Daniel Zahka <daniel.zahka@gmail.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add WQ_SYSFS to the mailbox workqueue: the workqueue attributes are then
exported in /sys/devices/virtual/workqueue/, e.g. to inspect or change
the CPU mask and the nice level of the mailbox workqueue while debugging
mailbox latency. This is one of those cases where, when the need arises,
we wish we had that flag enabled, see https://lwn.net/Articles/967016/.
The PSP workqueue added later in this series sets it too.

Signed-off-by: Stan Iliev <stani@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_main.c b/drivers/net/ethernet/intel/idpf/idpf_main.c
index c855572c5315..566d5804c8c1 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_main.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_main.c
@@ -319,7 +319,8 @@ static int idpf_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 		goto err_serv_wq_alloc;
 	}
 
-	adapter->mbx_wq = alloc_workqueue("%s-%s-mbx", WQ_UNBOUND | WQ_HIGHPRI,
+	adapter->mbx_wq = alloc_workqueue("%s-%s-mbx",
+					  WQ_UNBOUND | WQ_HIGHPRI | WQ_SYSFS,
 					  0, dev_driver_string(dev),
 					  dev_name(dev));
 	if (!adapter->mbx_wq) {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

