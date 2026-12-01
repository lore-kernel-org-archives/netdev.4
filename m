Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136965;
	b=vo8EsVhRATlBvI9zKXY+QGsxWSAcs7qPHVdT/MXWVge5jsQc9tUWBPHN48toAv1HHb70
	 Eq2C2G5eE9s7jcT7AxVAsOXYZrQ+TycwKqFJijrZ8LfZmbyun83pMW3h82l6QovWDFwVA
	 avNcFCDy+CWIA5aiJFYgb7HLnnIr4vnhFduslhOTG6+VUSJUnBrz7c0kWaXf9cOF5uEqZ
	 LGjDwIPdP9jAiOatBJXA7R7vKRv7u5RCaY9M+VJyrnynF+dZXJa4IAwMaWExjQGVY4diH
	 BJC3VfPO38VpNNobETAOBXgEnFmIFCgCGXBS+rVyZLIgQHowBhIjEr38nekimhbV4lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/gDJQuiWd/zmjwfXFqZvdgwZBOM2qIaZjlLR5UWCQzI=;
	b=a5b1c0l+r0Qsa+0nsOoywQe3Q6VLtCA2xdT9DtY0AHtCtcKJ7P/SaHuJG1o9yUfSRcI5
	 KHVoVYHcHIVPDpjftca3DnhqhiP4KZ+Ci7zAF3txhxDNAp6KgPyjmTgzpaPkbmDes6b5q
	 2AFIHE/5ld1NeW/4WJ/gFwfKyEXNgNAfngfaOGuGqEOM9IZMiwLwPfXU4yI/cxP5SEZn3
	 gZV+KY9MLdf941nWChSJAgDz9Kt81cdM4Grz/i01esTI1XHdm8UpmKcquLg0XtZdBd12S
	 QJSWbIW1pu0eL94Gc+M3FSEBuaYZ16nQr6FKrRv5OskrPsSzeU90qGxouDgW2SuQYkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PAyDPCZa;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 464AC606A322
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 14:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 464AC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PAyDPCZa
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cded697ba49so1931627a12.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 06:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796136964; x=1796741764; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/gDJQuiWd/zmjwfXFqZvdgwZBOM2qIaZjlLR5UWCQzI=;
        b=PAyDPCZawqfyNK2y3LkJo8aJnvbRjrHRwF1zYNz2a9bGwG8aTwUII5CX/21NIpcivP
         D1MvE7hy2wXPHbVYwPw55x5sRWmPzhu8Wt+3F3APJRF2sGO2gaWuceEDx297ldqLnncP
         oEeFHKLNy81K2lq29gbyVhubK0fhLHQ8au+t0BQvz0qgtTeJDXMhhHwCEoSEi93miZip
         pRZqQleMo/8jBJx7VdyxtkhXpKXwVMVwtcj5zSkaeo14BwpNPxr27Vd2HFFvLF9n7v5P
         oAKNPIJZjm+z7c47S4hNzpHa6M/CIXZZR4zAcBQF+aPzvCjvNHiIdgBkIedUIH4mKBuP
         xrZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136964; x=1796741764;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/gDJQuiWd/zmjwfXFqZvdgwZBOM2qIaZjlLR5UWCQzI=;
        b=Hpd6g6qbssL13vfQR9jcU7X7AFKN1MgQ/zU64p3i943SwSMt6h3qoTQjOKJxKe3V23
         moTZsbj67BOT5Akq0UVHfjYw0B1ifB+YBXLfkEiRkBuUdmbI1TbzUVKcnohk9rRddITb
         rdxgr9MzxHGU90tneDe+f/bARdAIj7u/c5NAzsrk21meF5rb3+LL/rn2V0depZ5RjBgB
         9xHh6aTuZUr9g+WlnoU/2wAeTpJSgYoeG8UrMsRrOCBIl8KrG5CUPxys3KkOMcDG98eh
         Q0Be5LRY0GU9G0QIB4M4P/dRc6DqhrsokZQNYBT6OhaBK4vAPoi+UtX+9rWNLX3IcWKi
         Hv2w==
X-Gm-Message-State: APuU4Z8E0xtuLH/wGSiIRJ+bqZhQkfAKOC4898NIa6+hxUH8AbaNq9ZT
	BeG2vZglD74EHAjJXw2hbxIf6WLtM6zIJ7mA1gqnOXJ4ELOtJn5fS/WX1J07N9N+Gx8=
X-Gm-Gg: AZFdTZeyVaMwpzk/AXneuFGL6bBPr/FBpTKo60KAj2qEpDOUCX6d27VS8f0nucRCvO7
	VCWlSPxbD5UWCMNlY2pTteC+OLLkeg4PtVBU8HYC4XWm69/WQJRYfgyVL9DuYofK/uhJo7vbVgy
	CPGhdmsgAPMaw7bQoxiPBXNv/renopureEAbmXHmgaac8Ui0bmYUnKKhhNC0pHPP2nnmj9nIAHo
	x9tExjcAHE+14BUluM6F95ax8Qr3r4zQN6WQkUHWyUknbZavTCZ/WR998QvtpVojg+7KKpLgiKJ
	TYwrZ6oFsxXZ4ZaOxKN6kZeZ+SvJPKCiInf+b6+tJnRRmkvIl0gfbrledKvwLU+W24tDWAmudEv
	2aDcQ5edeYF0X78w6UjYKrOhCAPv17qXRsskDaCpDl+kkJ7GZ+OZOz2Q/H4NYGD5eEouLY8bhxX
	XKyqeL5SSd/Ld2JR9zFcsXpL6jLD5Opng/FnwsFr81kLniapiIT4SVYxDOaNLHqP2twDvvlOu6g
	71IRlijE55ZbyNQpUrQpKcBXsTjXieDyK+5Vfftf/pwtw/gTnh/vr19/FKSAxeQLTISwfGlfwqz
	FrZf0tJTzysp73xMgMrnj74JBnKmEFOqnXNncYH6qRdIT5Xdh8D6
X-Received: by 2002:a17:90b:4ec5:b0:3b3:a6b0:8991 with SMTP id 98e67ed59e1d1-3b41c96180amr35116146a91.60.1796136964328;
        Tue, 01 Dec 2026 06:56:04 -0800 (PST)
Received: from x1.home ([172.56.108.68])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7a8c64sm27144744a91.3.2026.12.01.06.56.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:56:03 -0800 (PST)
From: David Westen <davidlwesten@gmail.com>
To: netdev@vger.kernel.org
Cc: loic.poulain@oss.qualcomm.com,
	ryazanov.s.a@gmail.com,
	johannes@sipsolutions.net,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	m.chetan.kumar@intel.com,
	mail@maciej.szmigiero.name
Subject: [PATCH net] net: wwan: iosm: clear the MUX pointer after freeing the MUX
Date: Tue,  1 Dec 2026 06:55:53 -0800
Message-ID: <20261201145553.14624-1-davidlwesten@gmail.com>
X-Mailer: git-send-email 2.56.0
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

ipc_imem_cleanup() frees the MUX but leaves ipc_imem->mux pointing at
it, so closing a netdev that is still up uses the freed MUX:

  BUG: KASAN: slab-use-after-free in ipc_mux_close_session
  Call Trace:
   ipc_mux_close_session
   ipc_wwan_link_stop
   __dev_close_many
   wwan_unregister_ops
   ipc_wwan_deinit
   ipc_imem_cleanup
   ipc_pcie_remove

Clear the pointer after the free; ipc_imem_sys_wwan_close() already
skips the session close when it is NULL. Do the same in the error path
of the run state worker.

Reproduced with KASAN on an XMM7360 by unbinding the driver while
wwan0 is up. With this change, two such unbinds show no report.

Fixes: 3670970dd8c6 ("net: iosm: shared memory IPC interface")
Fixes: 60829145f1e2 ("net: wwan: iosm: fix NULL pointer dereference when removing device")
Signed-off-by: David Westen <davidlwesten@gmail.com>
---
Previously sent as patch 1/2 of a series:
https://lore.kernel.org/netdev/20261126194143.32283-1-davidlwesten@gmail.com/

 drivers/net/wwan/iosm/iosm_ipc_imem.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wwan/iosm/iosm_ipc_imem.c b/drivers/net/wwan/iosm/iosm_ipc_imem.c
index 4405c8531888..998493b730b0 100644
--- a/drivers/net/wwan/iosm/iosm_ipc_imem.c
+++ b/drivers/net/wwan/iosm/iosm_ipc_imem.c
@@ -635,6 +635,7 @@ static void ipc_imem_run_state_worker(struct work_struct *instance)
 
 err_ipc_mux_deinit:
 	ipc_mux_deinit(ipc_imem->mux);
+	ipc_imem->mux = NULL;
 err_out:
 	ipc_uevent_send(ipc_imem->dev, UEVENT_CD_READY_LINK_DOWN);
 }
@@ -1245,6 +1246,7 @@ void ipc_imem_cleanup(struct iosm_imem *ipc_imem)
 
 	if (test_and_clear_bit(FULLY_FUNCTIONAL, &ipc_imem->flag)) {
 		ipc_mux_deinit(ipc_imem->mux);
+		ipc_imem->mux = NULL;
 		ipc_debugfs_deinit(ipc_imem);
 		ipc_wwan_deinit(ipc_imem->wwan);
 		ipc_port_deinit(ipc_imem->ipc_port);
-- 
2.56.0

