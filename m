Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359758;
	b=XydBsp4/fqkyhO+omYrKcdxf9cv6WHOCzfeSbvsTTahFh6XNHf6MpPEqYfQzcdFfKkj8
	 RCe6vgm9859vSbun/tEgDYPeF+0nKOut3E6BiQuCVatxb6ZTdl/MAbVNieo0JTfk04ZwT
	 4hQULHgCBtSJyhnfrrjJoty9TT2AsXkwbk5I4IOjy5GT8Bam/devWSCq7gori0YMQ8WjS
	 s18c6J0hwiGWEDs74Yom2yNCq4TLhjzNc/TUaLXvHBUJfjD2+P017S+k66wybd5DSITke
	 0qCETuJXZMskEXT4fPaoBCRX5Q63EqM+A41+I9xa7JXTpTFJK3B0nLGvmrz//JUVr8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=21zQDr3sZOjXITaKISm+6QTFq9Vdk0PXUfHi9nR34ps=;
	b=SDHq6JZ2s441pba9bn5+nTSb7RX2fgmrW6gW8bp19qJiPUcPsNNhV9qrlzlW0dqipMgE
	 R5Ag4sk7KavCahsgrTSAlVQ4jWEoTs+HOZCi4ItAPpMIaO84hHFMmiASzaWVRyb6ce5yI
	 /KNgxDXvSMWovxMDmfmBGb9HttJ06li9x11jW8hp7jEkPesNiim+54Llvzb27zkwo3R70
	 W3cnogHXZSquvgUkXgs47J+2ZvHZYat1Ipx5goIHfZs/r5jAi74iTGP4ooEmAGUJE3wrl
	 fIkwk8Znfb9djHr4fyTojTrKNPpFa0Y8CirVBeYJAobytxSnf06o/Ad5KdVyWHUgEhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KzSvmUTO;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43471606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 08:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43471606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KzSvmUTO
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso2380828a12.0
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 00:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798359758; x=1798964558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=21zQDr3sZOjXITaKISm+6QTFq9Vdk0PXUfHi9nR34ps=;
        b=KzSvmUTOFOxodX56CmIEefVDtTNaet9VRspBQG9IgME2PLqdIP9L8LW9lBB2VIoDRZ
         JneQrsYFbh1+Ov7C8tBnQAq6yXeCtwRKZvz+8i1ZgmS/mwG/MJwHOxyCeUGNwaOeatJ4
         IXAO8a0nwctfS590IMOCIWQLGip3s47eg7UARCWlKDw3ny/pPDnUlMLec+fpgZ7VBKjL
         NJRBSKE5/5KPYC3cpS4TiKYnk1Zmmh5TzH7yKxLkA4m4o7WytUrQ+TSrS9V/ND9ctrTg
         9c5F/4CcrSKWETL5OI46X5eH/GPje7OPS9NoxU6/WKTCHa2vo+0YctjYX473VzodPSPm
         jcoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798359758; x=1798964558;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=21zQDr3sZOjXITaKISm+6QTFq9Vdk0PXUfHi9nR34ps=;
        b=DHbzufYm8iwbfJN9HbEakVRzSqYsbi8cW6yWp6sQQlv70BbVIBddG1E0iSnqL2bgyh
         J59i4/TZ8x+36cEuXAijYuMrL7/DvFatocXpkOPEJloWe/A7CchNTd/6bys+XdkZOCSE
         2pD3DXhecOQc7f8HUI12bgCB5xVnVutZcsA8UZ69CnvjpgLnGRXb6Ceo2Z3iLA0im/mk
         smnjVRF19V4hxusO6YWbKjXM9VVskaWAUCvE9ot9Z3rQksdTCEc832ILfrHPuc5Ln+Im
         VoxXvkFloFXd7d2NONCyHiBK7+iSzi8zq0wsY3qlWWo61UdElVXcV9zf4Oe2eoJ/40V+
         OQ5g==
X-Forwarded-Encrypted: i=1; AL+hErFFhqLtAl5aO1uiKMqDnWD7faMhXuRiASGwXM9bTAnxtgyZsxjylYRQh3kOYf4Y0Pl2WTi/dsM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWhb64SES1BT5a/G1Kylkq9vDLp4WKTyjlxh5XgqebfPzEHAKT
	2ln08SuVNmEqGKa10t43NEE8kkvHXgxIRWLsbwiQ/6p4184ou/BWt1b8
X-Gm-Gg: AZFdTZfUBSiEWU5/VfIGak8+i/tQLdP2P0k3V+yNRa/oR6uFif6kyS5RY4Zlr7Ok426
	1ilzQjlNzSvPuBjoO+5WoQPHSStMluojGRXJJr6ADMMPG3KT9JFTgY8nGx1WGHPTlZVTlyJ0KXS
	XP6q7n8hWnWA+PZXyL09iQ7GYetfpwZYCfw8Jx1N/GAtX50GYi84J/aRw3mLpthweuSbA01vAuo
	UyHjI4adiasf9o5TRcb4D8+Gfx5lxXdgrofFmi1SQWiZbrrWYUqgGJBrq4ZnaC5VgDVd41eqobr
	h/dE/amFLKdez+ys00kFexDhz1YiRq/rmpgsqHBBKuzlFjnScXbCGgEYIrX/9oVlwUgXdvepCl+
	9+l9NKxV7yJJfJHLq2Jz8RhapC/TzP8k89dBm1pSr3D7oDiIbDxmuwXvelXTOym8eVY2hmc5wMC
	/n3vw5JwG1sGFWwGlUqBo5YIzfp6Zi6CLBLKCchO28Q14NYXgWkGad3bG+CaJ3EOywx8+/Qu3dZ
	cjTmDfwqvKAc9TlQQTHOz7ale/1JpEdbyORBMFDu29T23jPsiSgIkgy5WTfgvQF8DFJKne1xv9C
	zO+POnbIX1O8fuIBgFFNeKwgME1QMRomk38ap4beKmqEEQ==
X-Received: by 2002:a05:6a21:2c17:b0:41e:a0c0:1235 with SMTP id adf61e73a8af0-430dd516f38mr14247708637.49.1798359757532;
        Sun, 27 Dec 2026 00:22:37 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm1668707a12.28.2026.12.27.00.22.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:22:37 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 1/2] nfc: nci: validate payload length in core response handlers
Date: Sun, 27 Dec 2026 15:22:28 +0700
Message-Id: <20261227082229.4072512-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

nci_valid_size() only checks that an NCI response packet has at least
1 byte of payload, not that the payload covers the per-opcode response
structure:

- nci_core_reset_rsp_packet() reads the 3-byte struct
  nci_core_reset_rsp whenever skb->len != 1 (e.g. skb->len == 2),
  reading uninitialized memory past the payload.
- nci_core_conn_create_rsp_packet() casts skb->data to the 4-byte
  struct nci_core_conn_create_rsp when status == NCI_STATUS_OK without
  checking skb_headlen(skb) < sizeof(*rsp).

Check skb_headlen(skb) < sizeof(*rsp) before reading the response
fields and complete the pending request with NCI_STATUS_SYNTAX_ERROR
on truncated responses.

Verified with KMSAN over /dev/virtual_nci: a truncated 2-byte
CORE_RESET_RSP triggers BUG: KMSAN: uninit-value before the fix and
fails cleanly with -EPROTO after.

Fixes: 6a2968aaf50c ("NFC: basic NCI protocol implementation")
Fixes: 4aeee6871e8c ("NFC: nci: Add dynamic logical connections support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/nci/rsp.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/nfc/nci/rsp.c b/net/nfc/nci/rsp.c
index 02024c94237f..845d00a3d402 100644
--- a/net/nfc/nci/rsp.c
+++ b/net/nfc/nci/rsp.c
@@ -34,6 +34,10 @@ static void nci_core_reset_rsp_packet(struct nci_dev *ndev,
 
 	/* Handle NCI 1.x ver */
 	if (skb->len != 1) {
+		if (skb_headlen(skb) < sizeof(*rsp)) {
+			nci_req_complete(ndev, NCI_STATUS_SYNTAX_ERROR);
+			return;
+		}
 		if (rsp->status == NCI_STATUS_OK) {
 			ndev->nci_ver = rsp->nci_ver;
 			pr_debug("nci_ver 0x%x, config_status 0x%x\n",
@@ -311,6 +315,10 @@ static void nci_core_conn_create_rsp_packet(struct nci_dev *ndev,
 	pr_debug("status 0x%x\n", status);
 
 	if (status == NCI_STATUS_OK) {
+		if (skb_headlen(skb) < sizeof(*rsp)) {
+			status = NCI_STATUS_SYNTAX_ERROR;
+			goto exit;
+		}
 		rsp = (struct nci_core_conn_create_rsp *)skb->data;
 
 		conn_info = devm_kzalloc_obj(&ndev->nfc_dev->dev, *conn_info);
-- 
2.25.1

