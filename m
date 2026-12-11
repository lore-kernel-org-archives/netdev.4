Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017520;
	b=hmQNmkoBxLXQ1UoXICJQyXSo2g40/F/F0NiQCoLULuOD2rrsJfg5sg/q+hcvyptQjhcU
	 Yc6twUel7hJwbEjs0miGbg6BnteBzUW0n7AX5UwkAKkgSsbEePRfK83LivmTxpZA+h2Bb
	 TTw27WdQjuTjvSREGjUq8jIq2slZratS+Q7BZUpFmv7mre9lB+uDSKC/LbX5YAVpZuCIM
	 Gb4c5JgwWCBuoq/cI0SQTV4ZasKsob8HDAbKk3MLKl6zhPcBFMlcYjdtFEymKnDYkr2vv
	 QpZGNu8uqcW8t4IGOhLui0ikCbfk77CMH+9/hpxcmb184KGzQGYL73RnuONFZ97mZHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID:In-Reply-To:References:User-Agent:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=q0yJRauoxxGz06az2pMLL96RrPGJYaCpsZu8lOCQw9k=;
	b=gogPKYbUta92GHljbdUBh/AkFcFZPGYxrs1QIpdPP8w2lxdAlHnxQOnjwDdVTFpBPRXg
	 LdrUI88iJ4WXr5QJrZZlbKvPz0Nja5/T1G/N9VGvNVxIKV547nU2RYgO6bsuzo9qr7esp
	 T8peOFZBb4QowyZgfY4/G8Arh66B98fOGzReKZviz49eK2Z1Qaa8VXYzwcxAcE9X5SC28
	 kjDQt5u8hyQd7jYlUrzAFzTEb8b2SirowOB39EiBlTEB10zU88vRnyLY1CroyGDdID4Fx
	 SGJUf4z28winehaFc9cAzdCHwHyitmEYdZ36idiD4CfFFN6tXhpqyvwGirll/LE/PUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBgkScdB;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 275B6606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 19:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 275B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBgkScdB
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so980479b3a.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797017519; x=1797622319; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:user-agent
         :references:in-reply-to:message-id:date:cc:to:from:subject:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=q0yJRauoxxGz06az2pMLL96RrPGJYaCpsZu8lOCQw9k=;
        b=TBgkScdBw9mw5p/nMPzFNHcqMkCQREErnsu2TjIiDMqywLu17eHlxJMeBdVHTpzxYw
         cbQVxEYys10xhQxqAQ6/VO/EILZgZ+qwxAxYHSKuJd428yruckSZV3olcNZ6fVSw58XP
         8pJaMNZ6dOZ10EDbvMWkBGt2ZHg7bn9pNfvU39r+tF7vvT2gjOqLEasKRKaLnWdW01yN
         GxszvcmHFatrONeCgy4kzehcvT4gzFP4qcfh0cyN8UwgcQSVF1792AwxNfaATMM7nFre
         rFWW3f3gx35vLrnqXM34Y7d56eriJ693krl4Vj9iqikXIYqLc58KRcG8/xQfCcngAYT5
         Ar9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017519; x=1797622319;
        h=content-transfer-encoding:content-type:mime-version:user-agent
         :references:in-reply-to:message-id:date:cc:to:from:subject:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q0yJRauoxxGz06az2pMLL96RrPGJYaCpsZu8lOCQw9k=;
        b=c7pmJdxLkmZfNq0A/uyZ1nb7JV6KiD2+5dGT/J8XRHF2Ov4l3G2CSmZ/NP0JqlS9tB
         naKxQFrOVR8MunUX9gc5O+jpiQ143aFtRVJ0QIIrCW0GlCY4s2dSbHGuXbMdmVTr4iPE
         Mqvx1ADeKpuo6vaBvEPGo9mATXsXuwYq7gAbaVGfTf79kHhgJDWhBQE08PbtbvVvw/tT
         gptGaIGNjrF13EOOELqb1UvAEBnOPgBP4kAoh/VijlSpKFkba9HR+TQT0HmZVmjD+13+
         NqxkxQreOBha8a1clvZt9tFawXtEurqWMsKWWnXKc9R0/zFOdQckyyVzU4BzQZu1Oy8F
         OUnw==
X-Gm-Message-State: AB4q+uF0zLB0rkCqkKFF7fHjVc3McQMc7OKrn9K1GtdvP/9dwtlnWxtU
	R4RQ+uY6ILCAsmkIWseZ/cHvq7+DvpltJ8vcu4xfWIsFSqrtqHoKUDYP/qeIEQ==
X-Gm-Gg: AZFdTZcmcmDFPyjzUtZnIE59NeWNZ91q4IZ/N32Oc3JV7V2MKZzMlDA0TS8m/bk3H5h
	68Oap/9OufsGJH+HFjONf2l0LebrLDLwIw1t/DDZObIaOOR419bssCmZDpFolRPpW/36QVMecPZ
	jLCC7ipEliawG+3SsQKvKsr6INlzqMOu5h0Gzk9BJL3TkyUse71vqQsJC1sUvYmNkcALxUxIPMf
	p90r3hKqFzinDChbqeB41zxiyxFDt0EOYnAgtkp+c0XUwU6EH/65+PsC+lrLiYAruefauzcJDqO
	AsMRIgOmwrhZQrT3AB3aLzTP3gXHcL9QZrmAD6aHzP3WXs0IB9o+fxO+d1wZv/rUI23P4CCTvbF
	v9T+MOKBuGouHHKSXrX59DIk7uLcWi+YFmxKUmq0ZTOodVckgXxpqGU3nTgOGNFYp46REm9FmIe
	d6EjIb8G/8Q9o68lO26+RsMwoKU5GWNBlheGFtWrqIolH1+z1oybwNNu+a6KOQTuGOLJaSu/I+3
	yojvLSwa0zQevI+Azjn6vEuENHlBRsv0Ym86adr+p63zzbzqcDre3piCMuPhqvT0IYj23qKliG0
	NWsZ0bH5IczYSCt6tyBeC0FYJL8eUn66LPynFylU8+bQRSKEfb/Tmm3fIM4eLcI5O9RMfQHsghf
	qyOBI/6+jj7Di8wj9FM9J1mZUofEcxdKmpz/HjgyI7PIuPQ==
X-Received: by 2002:a05:6a00:4b4a:b0:8b4:b88a:c2d4 with SMTP id d2e1a72fcca58-8e7c9a0540emr3614625b3a.59.1797017519259;
        Fri, 11 Dec 2026 11:31:59 -0800 (PST)
Received: from ahduyck-xeon-server.home.arpa ([98.97.38.201])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f206dd2fsm2443238b3a.31.2026.12.11.11.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:31:58 -0800 (PST)
Subject: [net-next PATCH 2/5] fbnic: Do not report FW read errors as parse
 failures
From: Alexander Duyck <alexander.duyck@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 horms@kernel.org, kernel-team@meta.com, kuba@kernel.org, pabeni@redhat.com
Date: Fri, 11 Dec 2026 11:29:41 -0800
Message-ID: 
 <179701738115.268913.6045723149639830271.stgit@ahduyck-xeon-server.home.arpa>
In-Reply-To: 
 <179701687884.268913.17750237306935361223.stgit@ahduyck-xeon-server.home.arpa>
References: 
 <179701687884.268913.17750237306935361223.stgit@ahduyck-xeon-server.home.arpa>
User-Agent: StGit/1.5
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

From: Alexander Duyck <alexanderduyck@fb.com>

The coredump read and QSFP read response handlers return the error the
FW reports for the read. The mailbox Rx path treats any error from a
handler as a message it could not process, and logs a warning with a
hex dump of the message.

The error is already passed to the waiting request through the
completion. Keep it in a separate err_resp, as the TSENE response
handler does, and only return the errors found while validating the
message.

Signed-off-by: Alexander Duyck <alexanderduyck@fb.com>
---
 drivers/net/ethernet/meta/fbnic/fbnic_fw.c |   18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_fw.c b/drivers/net/ethernet/meta/fbnic/fbnic_fw.c
index 1ff45fde76ac..8b75e2bb4709 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_fw.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_fw.c
@@ -1036,7 +1036,8 @@ static int fbnic_fw_parse_coredump_resp(void *opaque,
 	struct fbnic_tlv_msg *data_hdr;
 	u32 length, offset;
 	u32 msg_type;
-	s32 err;
+	s32 err_resp;
+	int err = 0;
 
 	/* Verify we have a completion pointer to provide with data */
 	msg_type = FBNIC_TLV_MSG_ID_COREDUMP_READ_RESP;
@@ -1044,8 +1045,8 @@ static int fbnic_fw_parse_coredump_resp(void *opaque,
 	if (!cmpl_data)
 		return -ENOSPC;
 
-	err = fta_get_sint(results, FBNIC_FW_COREDUMP_READ_ERROR);
-	if (err)
+	err_resp = fta_get_sint(results, FBNIC_FW_COREDUMP_READ_ERROR);
+	if (err_resp)
 		goto msg_err;
 
 	data_hdr = results[FBNIC_FW_COREDUMP_READ_DATA];
@@ -1093,7 +1094,7 @@ static int fbnic_fw_parse_coredump_resp(void *opaque,
 	cmpl_data->u.coredump.data[index] = NULL;
 
 msg_err:
-	cmpl_data->result = err;
+	cmpl_data->result = err_resp ? : err;
 	complete(&cmpl_data->done);
 	fbnic_fw_put_cmpl(cmpl_data);
 
@@ -1355,8 +1356,9 @@ static int fbnic_fw_parse_qsfp_read_resp(void *opaque,
 	struct fbnic_dev *fbd = opaque;
 	struct fbnic_tlv_msg *data_hdr;
 	u32 length, offset, page, bank;
+	s32 err_resp = 0;
+	int err = 0;
 	u8 *data;
-	s32 err;
 
 	/* Verify we have a completion pointer to provide with data */
 	cmpl_data = fbnic_fw_get_cmpl_by_type(fbd,
@@ -1393,8 +1395,8 @@ static int fbnic_fw_parse_qsfp_read_resp(void *opaque,
 		goto msg_err;
 	}
 
-	err = fta_get_sint(results, FBNIC_FW_QSFP_ERROR);
-	if (err)
+	err_resp = fta_get_sint(results, FBNIC_FW_QSFP_ERROR);
+	if (err_resp)
 		goto msg_err;
 
 	data_hdr = results[FBNIC_FW_QSFP_DATA];
@@ -1407,7 +1409,7 @@ static int fbnic_fw_parse_qsfp_read_resp(void *opaque,
 	data = fbnic_tlv_attr_get_value_ptr(data_hdr);
 	memcpy(cmpl_data->u.qsfp.data, data, length);
 msg_err:
-	cmpl_data->result = err;
+	cmpl_data->result = err_resp ? : err;
 	complete(&cmpl_data->done);
 	fbnic_fw_put_cmpl(cmpl_data);
 


