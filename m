Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291738;
	b=qD0ubbE+MOCyBce+v2m/iBQ/4sbioobNYkIgcIoTDdn4gqIQsJZgB3jDiEUQZ2w1mcRM
	 PMfGESjt5YA52XOB9wLYipUzR6ipgw+kwQyxy3hnJ9hjdv1hgVpVip6cVy9Kq+HPII35G
	 xoBaGMUlvB6axBq6JEiyga3gXgTLQ/loxBlI29o2GMSoVGZMK57V1HgFE0blPvhOHlJZu
	 +4tsYBAaT3rnojedYvfsrVEtiJTB85VCIgp67VzPPSoC8HDa3nvC3gEYZ1NnQivGgxEIT
	 gEiIGcGOij45VTiNomOLL4ecRYVvuMyuK601m6DTlqgb4mC/EPu9zthSZjw/LTwVyzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Gbv4NtD5Dv76x4IPsVeogLaoM4T5Bts0w4q5fOOLW+A=;
	b=op0x7I1sNe62H1YvlsfJu5TCLFYAf8t0mIbMmwsU5nvLL/CGsbAoIBBHkyZ78yY5gZP6
	 iKZcRV2jjoa1xviLmdRGQFyPI3JCeg7nsGp7SRnMq7Wx1U4DALzROUt8pX8bQkqhdiS0f
	 eDP7haDLkyDjk7yAP7OoJGkM7mRo7Uds+CS7l+nUdQl7IAtQxoRkAbbwO6afONUwocRqd
	 7/IWozXvqrFaJWPNsz2yTUZkyUycsARyOLh1PtqxEB71GzhhiFXwosLe6qVxpkr1CyoP1
	 KJ58ak8FVW4saw4BnBfwD+6QgggKkX1Ief5+cE0vXKVhcM8+Uw5YFmdA7UUCQGWADJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qUNDoVjP;
	arc=none smtp.remote-ip=74.125.224.70
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D3DC606A321
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 23:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D3DC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qUNDoVjP
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67bec5d62ebso401936d50.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:42:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291737; x=1797896537; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gbv4NtD5Dv76x4IPsVeogLaoM4T5Bts0w4q5fOOLW+A=;
        b=qUNDoVjPgGMlWgqiwn3SKSb8nl+ts4FZDhupIdOWRV//jlKFcr2MNv67fs2JdfiMcL
         2cPrO8zi7H5dXCHA3xLF0cYJkPybkSsfqC1FdxiSK/OlwAhHCga1pMVhRpPHA5XTSaPe
         vTZsSiJo9irFn/hKMEXD21qQ3TDilscjyLVo9ZzIkIw/G/7h35dBK3QiJta5Tky1JxoK
         yGoQlDbxHVBHn4R8WzB0c8bdXcrGdZYTcDqaFJrWUm0RfjGBMIw+uWTDMRawNSXSh96B
         HQLyO55/KcGUep6l1Xmi+t4Mz/k69QOPSKW2hh2dyKLgBxQ9JfMYqC7VH3HHGo9J292t
         hu5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291737; x=1797896537;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gbv4NtD5Dv76x4IPsVeogLaoM4T5Bts0w4q5fOOLW+A=;
        b=SxULofRZIWfYqOoOXKbZ395gH1VEsmSQzpi45iHQfth+dyTDlpm2LAd/24Bqr8bno4
         L6dGp+uysdUTRiOqD1zqFc88E/TdVwfYC+qZoaunSybZjN1nMyggu9ji/B/VzX3ABO3K
         NJ5No/AB44t+WsBySzKq/9NMriGWc59do2ffpiI+P9Wi2RABuXXDcy3vwltCUv/CqyuE
         WArg6hnaUpRYmlocauUApaSjey1aISnzm5Ov6FNtHJiypYFWCwNuYs2yCG7yiBIWs/IE
         ndyh7iK72+H5tICkWxNA9nmnRyrxAZVZIRrv7UXgqV9kGX7X0GpKAJ75axp9n1MD/GZE
         cVNA==
X-Gm-Message-State: AB4q+uFI9f8jDkfwhOLe//j0riDp40Mxds4RgfV3jUY+e/qVKt24IY+X
	NzofFAtGvK+qj6vzsZu+tCm4fs8D0Yi+7rsv+IMXZDEqFXCmnvKVnLMvo053YLRZXl+pRtDf0JN
	Bfku/JOfy1g==
X-Received: from yxkf4.prod.google.com ([2002:a53:b244:0:b0:67d:a2ac:9f27])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:a05:690e:801:20b0:679:9e60:346c
 with SMTP id 956f58d0204a3-68093aa71a7mr142116d50.4.1797291736909; Mon, 14
 Dec 2026 15:42:16 -0800 (PST)
Date: Mon, 14 Dec 2026 23:42:04 +0000
In-Reply-To: <20261214234204.3449583-1-jmoroni@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214234204.3449583-1-jmoroni@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214234204.3449583-4-jmoroni@google.com>
Subject: [PATCH iwl-net v3 3/3] RDMA/irdma: Wait for the reset when a dma-buf
 revoke fails
From: Jacob Moroni <jmoroni@google.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, jgg@ziepe.ca, leon@kernel.org, 
	tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, jay.bhat@intel.com, 
	joshua.a.hay@intel.com, madhu.chittim@intel.com, brianvv@google.com, 
	Jacob Moroni <jmoroni@google.com>
Content-Type: text/plain; charset="UTF-8"

If the deregistration issued by irdma_umem_dmabuf_revoke() fails, the
key may still be valid in hardware. The callback therefore requests a
reset since it's the only option, but it returns without waiting for
the device to actually enter reset. The exporter then releases the
pages while the hardware can still access them.

Fix this by waiting for the reset to actually complete before returning.

Note: The revoke callback cannot return an error and has to return in
bounded time. If the wait ends without the reset being confirmed (see
the previous patch), the pages are released as before.

The wait only applies for idpf. ice and i40e do not yet send the event.

Tested on an idpf VF (GEN3 HW) with a test exporter and a debug hook
that fails the deregistration, while a peer writes into the MR. Before
this change the revoke returned at once and writes continued for ~27 ms
in 2/2 runs. With it the revoke returns after ~3 seconds and nothing is
written afterwards in 5/5 runs. With the deregistration failing while
idpf is being unbound, the unbind took 31 seconds before the
WARN_REMOVE handling in the previous patch and does not wait with it.

Fixes: 4707bf5f6c86 ("RDMA/irdma: Add support for revocable pinned dmabuf import")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/infiniband/hw/irdma/main.h  | 1 +
 drivers/infiniband/hw/irdma/utils.c | 2 +-
 drivers/infiniband/hw/irdma/verbs.c | 1 +
 3 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/irdma/main.h b/drivers/infiniband/hw/irdma/main.h
index 18e6bdfae0a2..85099ef90af5 100644
--- a/drivers/infiniband/hw/irdma/main.h
+++ b/drivers/infiniband/hw/irdma/main.h
@@ -523,6 +523,7 @@ bool irdma_cqp_crit_err(struct irdma_sc_dev *dev, u8 cqp_cmd,
 int irdma_handle_cqp_op(struct irdma_pci_f *rf,
 			struct irdma_cqp_request *cqp_request);
 void irdma_hw_reset_done(struct irdma_pci_f *rf);
+bool irdma_wait_hw_reset(struct irdma_pci_f *rf);
 
 int irdma_modify_qp(struct ib_qp *ibqp, struct ib_qp_attr *attr, int attr_mask,
 		    struct ib_udata *udata);
diff --git a/drivers/infiniband/hw/irdma/utils.c b/drivers/infiniband/hw/irdma/utils.c
index 1017d5b2010f..1c8124d20611 100644
--- a/drivers/infiniband/hw/irdma/utils.c
+++ b/drivers/infiniband/hw/irdma/utils.c
@@ -760,7 +760,7 @@ void irdma_hw_reset_done(struct irdma_pci_f *rf)
  *
  * Return: true if the hardware was reset, false if it is not known.
  */
-static bool irdma_wait_hw_reset(struct irdma_pci_f *rf)
+bool irdma_wait_hw_reset(struct irdma_pci_f *rf)
 {
 	unsigned long timeout = msecs_to_jiffies(IRDMA_HW_RESET_WAIT_MS);
 
diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/irdma/verbs.c
index 9cc1b65eea26..7fd56a12a051 100644
--- a/drivers/infiniband/hw/irdma/verbs.c
+++ b/drivers/infiniband/hw/irdma/verbs.c
@@ -3723,6 +3723,7 @@ static void irdma_umem_dmabuf_revoke(void *priv)
 			iwdev->rf->reset = true;
 			iwdev->rf->gen_ops.request_reset(iwdev->rf);
 		}
+		irdma_wait_hw_reset(iwdev->rf);
 	}
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

