Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690805;
	b=cvvApagsUhTdw62xl+hRZkO5rKqT2doG5ffQ+IiHXdJXheM+Pv5C+23qX5SLp8IwLRX6
	 pfs6iE4CcCT3Jf4/z0zDSudGbvU454lVdNvXUxGoqG3qDE+wnuAZ4ZXCdY6panp4OhDxQ
	 xM7A1n0NJDgknQi1yBQLUhcTa9Bl6dsUBbCpUMv9fb4CX7VLP6OBTBQ3p3ZrN8w483VJY
	 o9S5nXvsLxdIcOTozXhLPt0XVARAAV85filEGtWtzndoI0j5PTIH5Nxm4YGZC0H9ewlqe
	 Qp4jQCIH/aP9UzG1F4d1chP3fY3fcF5ALbbrKE2m0RRRfaKjdIDzdoYRQyFo4+F9sCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f33+FgVc3plKxl76NP8DnJT1k3qR7ifymwaHgOGYSN4=;
	b=5G1IUSOLiSGS33NFKk5cQrJg07Nj0dmZV0DFy8uO+/k2gAoRRZZs4wP3w5YPCeGy3n2l
	 MGMKt6qAt8I9FrZkfzmmfo9Wi/HZkSw883bZKd7Wg2CHYIxP6Zdl5Fgr6ppL9o30OHBBh
	 Btq9bwVLkl07kZ+0zVILn50Fe0ypKyt4H+yrh1gifbAG+s8dR7UGAAaFssQOZ0GOhxBQ+
	 Iih/yoR/USBGSW+Tiwxcg6qD9QB6g06q3TpRKDBBqZhTe44dwhx0WTc1e2aGFsUdg8Vn+
	 PZGcjcQ4swO62BOG3AnVIRcE17jkP8z5EK2E6uclU28uOt1wL9Pv48FtYOrl/If+2qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDbp3n9U;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE9FB606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 14:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE9FB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDbp3n9U
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38692f62b22so5461839eec.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 06:33:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690804; x=1798295604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f33+FgVc3plKxl76NP8DnJT1k3qR7ifymwaHgOGYSN4=;
        b=CDbp3n9Udt+/u57310+rDJd32HdPgKHvYStUqo/hH23s7xmWxnOkBo7nAb83C4B4lQ
         v/hVSLltMmXIupTDlIiSHvjZFKoPxhM9OmyNe06UhSb0o4xTrWj6OJX4XrIvPPoXgmgy
         vQXoazUg0RxfbarQmt7TfCSw5qaOMYBxLQG2eC4JV2eLHYNZqbnLvWQi3D2tpbnXbElg
         mSPqdXFKb+bS4ZLysA4II02goeaD2oavyUssAkYy6OzqZCQo7L9cMaW21jiOOVKduqlG
         I05tzQ6IgywNmh9z4YI0vSuDe12yvIkgccxCnHAFTmP6mC7lAvKfguoNYWiSQSIdeqGH
         hj8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690804; x=1798295604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f33+FgVc3plKxl76NP8DnJT1k3qR7ifymwaHgOGYSN4=;
        b=zj1koSBYvCPDFVym3wT71P68Xzk/bf0nGcKhbu3JISu7shtNRMyKDAXNocWsEtdMQC
         QhkIuflZ5gYHv7J6opYFVrqe6J3DXhI77P8gob/e8rn4UZ/q7KOnPuL//WuC0D9g5f4x
         +qLwZbhGZZ8aDO1RgAxtPmSOL5pkkw5V1sQjIdCI/GprFBU7lQ3FeuZtz04Lh9+DcYdE
         96f3Bd336bhOteC+46c2qNOw+3jfItnbO3+dtDS6alZ98foIzbcxuRw/P3f/07CHgoqv
         lr9OGpvG4Et2E1MvjXc0hml2mLuzatRBJl9embM7Qo+8YI5NKyqAajyhf9HSUYn9r7lx
         abzQ==
X-Gm-Message-State: AB4q+uFD60kh75viG8Fpu4kaClfbNV+zlYjzI+tQcvrOJb9Pk27jSdYA
	iba29ZbPskheFBQfUz/tR6f518HwjBKoyfZe8iUixBbQYjtOtAjD+hC1LRKHBoqz60Y=
X-Gm-Gg: AZFdTZc8CosLAOez4PJR0VmsdaxaVMibAWPL/NlwqQCxNLhyaQWR+cKjwBhdkjfGIow
	BfFgQXS5T/6nczZyks5ZGc7cnKG9F2E6FqG2cvrfppBivmvlgLalS65qfc25OaAxUHoSVHWEsjm
	BcojG/QNDFQqpbKhlYKaQmCLj/lLPu3DHw1VPVITcvTp2lHHd+qMzzoKgf3zSxMuTEo4L8OTJSa
	4mlz4Hn+VKy61wE4vQhEBTqM3yXfrvWiaus8FgRJb1olbrfOo0WjSSrsG+zAUrj8fMUPzUfCGEj
	HFNfKMY4pdJUdUNza0XCAHU5iBGobrXQ9U1RpcxfY6PYJsb4c6M85Rk4VGiOhqpHDfbtUXUlm6h
	VQmclncOT2WV4QHSSRDJO7Nt6yQY91/AwIPBDPdFUyA3vkrCmqLujJm3tUVeQRbbZj4XOkK2Qzi
	s46NMh7p/UlhvQRXFrAtAdRZDfwSEm2x/bucZgMkyDbbA6zxwgl7sojXzXjyWLOIGfAafSuQozY
	E+SLDy2gvy9mkQUULl7vaqvHgFYOkfcGajO2RYXUQA6zypoMDOUo5gZGZYR0XHDhtm+oqDipK5y
	++a7gjkvriFrmqGLBIaiQVS1Qcoio17fQ+b08UljnmRrOWFf0jhxlXyqCPNkvyB3SIeyEJnzogx
	LJ8zyaWQmsszcW8TQYL0w68/jdlUl3gkN+sITIXQWf4Lz7YacBeg84+VtmXbfKcdBW80bkH9cvh
	iBn20FUkx2nITCcrbIejqaK8n0YG8V74u3Q87no2Vb+7M+akRPoemtchlyP+TU
X-Received: by 2002:a05:7300:72c5:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-38a9a0b670dmr2824895eec.30.1797690803938;
        Sat, 19 Dec 2026 06:33:23 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm6618767c88.3.2026.12.19.06.33.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 06:33:23 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	vadim.fedorenko@linux.dev,
	andrew+netdev@lunn.ch,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	jiri@resnulli.us,
	arkadiusz.kubalewski@intel.com,
	milena.olech@intel.com
Subject: [PATCH net v10 02/12] ptp: ocp: program the encoded DPLL frequency selector
Date: Sat, 19 Dec 2026 06:33:08 -0800
Message-ID: <20261219143319.46964-3-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219143319.46964-1-ahmadexp@gmail.com>
References: <20261219143319.46964-1-ahmadexp@gmail.com>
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

The DPLL frequency setter passes the selector's array index to the
SMA accessor. On FB, a 10 kHz IRIG input request selects PPS1 and TS1
instead of IRIG. On ART, a 10 MHz output request can report success
while selecting the PHC's 1 PPS output. A 1 PPS request on ART can
instead fail because index zero is not a valid hardware selector.

Pass the encoded value from the table on input and output.

Code review identified the index mismatch. An out-of-tree host test
uses the driver callback and modeled register operations to check
the selectors written by the FB and ART table paths. No card was tested.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Link: https://patchwork.kernel.org/comment/27470195/
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index c5eaa014190c8..a7f6a99dbd2c3 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -5906,7 +5906,8 @@ static int ptp_ocp_dpll_frequency_set(const struct dpll_pin *pin,
 	for (i = 0; tbl[i].name; i++) {
 		if (tbl[i].frequency != frequency)
 			continue;
-		err = ptp_ocp_sma_store_val(bp, i, sma->mode, sma_nr + 1);
+		err = ptp_ocp_sma_store_val(bp, tbl[i].value, sma->mode,
+					    sma_nr + 1);
 		break;
 	}
 unlock:
