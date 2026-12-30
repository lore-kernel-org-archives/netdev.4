Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618616;
	b=1yX5iCkHDeVKJFHQCqlCAWl0uZ23cVrjPah43ddzRJyvygv33sc7SenK/3PqL6R+5KHJ
	 +0HOIuytC72Ev/JbqWUxebFqSd2Mx8fi8fH4MV34sNffCshJg34Tp+mH4eHxsy3KnSbQT
	 mYu81VLWJU3iTm6XnGB7K85eZiudjonBWwhw51WWdenuBo3pus+xBLle0tWC823huffp/
	 g1bUxvKXtaWoN/f7Oobz3iICqWBwzzubYu3Ko+Be92PChlCxt5ZsSzeXsm/Emgy4Pfk+P
	 0HAJh+exTXE/+1/qFSK+gD+kS9rUGEnraHDch9lRpGbr4M0QF41sWUDFTCdjUA77IpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=mFm2qkGVbQp0IHAyiwM3QpfQNraQSYIE/Dg1jFeHBKQ=;
	b=151IDOqjYcd8k1utj+ITBpZR9WacLYfU0zm0pnbkzOmhmmgRybiaFFeDq2Qie50Re2mr
	 /7XH1IcqC5XmORkywubhK8fAxxHB2+el8oBgBjH+36sS/W+7XINSt29HRUPRFEGxs7Gc0
	 NxsRBWWXlzJNXhlOo6B9TKb3AuF5BTzBKW8P9VVEd7NVetwbkO2ag0XHuye01CsYOrct8
	 TKBMRqWkOBhiFE/LypqrSDrW1ZniO1GAZo+w+PkGeZ7j6HvpSl1WSzJ04BKr7vTlQKMr9
	 7bNzPl83cbtIDVT6oRqLDaVZWcI03ppxNk3TLSsNWKagdDwC4wHVSdhBQH8Lzsg+pjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyes.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JdnCmjV9;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B29606A68A
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 08:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96B29606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyes.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JdnCmjV9
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce457ef96a1so4842596a12.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798618615; x=1799223415; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mFm2qkGVbQp0IHAyiwM3QpfQNraQSYIE/Dg1jFeHBKQ=;
        b=JdnCmjV9akofzb67d+oekjsdO39oOn8U2W2f11VNYaO9F1p8M786uGJN+A3Riiy6Qz
         iXNEC90DV6MV3huKzTKgCMvqon5i9h+USrlPojosrV74340jjlyZtWdBZmcdAtUEXCT9
         Z6XL9XnOX0jgo5egdr4flaNQ9xpcDX7rN/PEcFdHQZdVqkoIiTSthJUxtmYSNsQ9u5kc
         0j4UkRrwuD51BA+T4/ahr9jV1Ra8VT36kGFjaeu4JrUur95FktpPEO+emb+bxzv1O7oM
         lKiyiHh8oNF2tCK+pkt18PMlk50EjO7snaWsRq7WgH+E4Il5cx/myBVFgYAGfAOxXWGq
         la/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798618615; x=1799223415;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mFm2qkGVbQp0IHAyiwM3QpfQNraQSYIE/Dg1jFeHBKQ=;
        b=Oyh2PBxvz710QmR7nrHzZUIUhV8cDwH362H1LFj8cev+pMXZeKNshrx3OmI/IepVov
         CaHBWKYBV6OrXmdC838by9vDqlE+t8iUiUS50tqhsg2tuI5gxnmOovLKr5jxfK3nhpSl
         3HlVN8vSHzp67SIz/G9v9kWJpIud+ITghyRy9HDGZxfz4nRoe0mL+ONQ4fPtaLbDbKO6
         KFFfkjPtjkvQcIQYNZSfMKpnRxzKd8EcVFXfGCmBqhzdx3tqSLiOf8K+NyMYMEQmkWXH
         cKm8ouSXdZ3JLUh+UkGIvWKPpRampYmrWICJP2SyUZtAPWZTzw8gas/36NrkXvj0VpP1
         28uQ==
X-Gm-Message-State: AB4q+uFLb7llNoZHJVjDiN7g9tlR02LIxdc3dHg7Rqib3bS5NOr9+X6s
	oOngORPZxfhCR+IgyfC7ehtgnAypWk+3pAOFjqGKHqZOiK8gZQLxYAaCZbGA8tVQoGZ7VgGopw=
	=
X-Received: from pgc17.prod.google.com ([2002:a05:6a02:2f91:b0:ce4:3c12:b544])
 (user=wyes job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:e210:b0:425:4627:4db7
 with SMTP id adf61e73a8af0-430de2f25bfmr15748483637.36.1798618614643; Wed, 30
 Dec 2026 00:16:54 -0800 (PST)
Date: Wed, 30 Dec 2026 13:46:13 +0530
In-Reply-To: <20261230081613.661621-1-wyes@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261230081613.661621-1-wyes@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230081613.661621-3-wyes@google.com>
Subject: [PATCH net 2/2] idpf: remove the RDMA core aux device before tearing
 down vports
From: Wyes Karny <wyes@google.com>
To: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com, 
	intel-wired-lan@lists.osuosl.org, jacob.e.keller@intel.com, 
	tatyana.e.nikolova@intel.com, jmoroni@google.com
Cc: netdev@vger.kernel.org, emil.s.tantilov@intel.com, 
	aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, joshua.a.hay@intel.com, 
	madhu.chittim@intel.com, brianvv@google.com, praan@google.com, 
	Wyes Karny <wyes@google.com>
Content-Type: text/plain; charset="UTF-8"

idpf_vc_core_deinit() destroys the vports in idpf_deinit_task()
(idpf_vport_stop() and VIRTCHNL2_OP_DESTROY_VPORT) before it removes
the RDMA core auxiliary device. The RDMA core driver's remove callback
then destroys its CQP and releases the PF's HMC function by sending
IRDMA_VCHNL_OP_PUT_HMC_FCN through VIRTCHNL2_OP_RDMA. By then the
primary vport is already disabled and destroyed, and the control plane
rejects the request ("Primary vport disabled").

The PF's HMC function therefore stays allocated in the device. kexec
does not reset the device, so in the next kernel irdma times out
creating its CQP and fails to probe on the PF with -ETIMEDOUT. The
cleanup of that failed probe releases the stale HMC function, so the
following kexec succeeds and the failure repeats on every other kexec.

Remove the RDMA core auxiliary device first. Its removal unplugs the
RDMA vport auxiliary devices (idpf_idc_vport_dev_ctrl(cdev_info,
false)), so the IB devices are still unregistered before the vports are
stopped, and PUT_HMC_FCN is sent while the primary vport still exists.

The issue was found while doing back-to-back kexecs into the same
kernel. The fix was tested on a v6.18-based kernel on an Intel IPU
(8086:1452) with RDMA enabled on the PF, using four back-to-back kexec
reboots: PUT_HMC_FCN was accepted before the PF vports were destroyed,
and irdma probed on the PF after every kexec. Without this change, the
irdma probe on the PF failed with -ETIMEDOUT on every other kexec.

Fixes: f4312e6bfa2a ("idpf: implement core RDMA auxiliary dev create, init, and destroy")
Signed-off-by: Wyes Karny <wyes@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
index 6bd2a6221a87..a771f0e856b8 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -3303,8 +3303,15 @@ void idpf_vc_core_deinit(struct idpf_adapter *adapter)
 	}
 
 	idpf_ptp_release(adapter);
-	idpf_deinit_task(adapter);
+	/* Tear down the RDMA core auxiliary device before the vports. Its
+	 * removal unplugs the RDMA vport auxiliary devices, destroys the CQP
+	 * and releases the PF's HMC function with PUT_HMC_FCN. The device
+	 * rejects PUT_HMC_FCN once the primary vport is gone, which leaves the
+	 * HMC function allocated across a kexec and makes the next CQP create
+	 * time out.
+	 */
 	idpf_idc_deinit_core_aux_device(adapter);
+	idpf_deinit_task(adapter);
 	idpf_rel_rx_pt_lkup(adapter);
 	idpf_intr_rel(adapter);
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

