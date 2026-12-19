Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690810;
	b=ccszR3WkeZTHu7hMzHu6/Y99Mtk7oQ/e75ZAdM4Xj/ceubMIsvVHoPsJayvlIM9w9Dpv
	 0DDCOdBJF8CYWIHmDlhN28f3kO8aXdng28qxeVspCaJ2JJ6Ty8O9+90z32V8C9IdZX9yV
	 gHvQ0t4HROLLDhI8hd6G7ABtRW76trqZHd91+uPOFwZCDsbK6uXs9axlQtluJadBDH0cu
	 unebyjzi/PTJHEgY98uMAY5ZOrT+iq3nqYK4b0YUQvI23Cgsq2ZR9AzGhLGqkxb/ZSVa4
	 3tXmvAiALF23dAeI3QAXqd3/pWOEviZ00cOIi+woivk9gNbkJyXj7DJJTqxF2JYgtyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X/rmvBKzNjBoOj+hOqEGFZorMNMfy0UyyeFh5WbSMc4=;
	b=mdYViWBJpxbHWx9tdJ4WzCHOPGB2LF+6vAP0seiyNeiXk3H79LdSHqsf/hbSGnCQ1Xir
	 iwjBoL3B3cpolC5x0Svr9zdlC63f4XRNOgabTTJm5CA9PQ6LBLSNaeN3hFEQrjd9TrsaZ
	 B6+z41OgkadbIbUZwqPeuMfpGtow5v+a6/7lklkRo9cZw7xR7pYvl5+lpJ2Mtgrjwoo1L
	 qt3uSDXvwSdBitCOJgiR2dV0n83B2UtRPl/OeoCK6biLkxStYgxzEBxIhc+ZdmK6IC0nt
	 QajwyJCDwUcNRDdN1TATcpPJwd8lsT0ppr6NrnHjGkLkLB8ZEAH2vsrwBA80r46VkMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iFndL7e0;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C95606A338
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 14:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C95606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iFndL7e0
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b546061d58so7071968c88.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 06:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690809; x=1798295609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X/rmvBKzNjBoOj+hOqEGFZorMNMfy0UyyeFh5WbSMc4=;
        b=iFndL7e0XqL2GM8vDJuCEZWtXCGghVpLOW6nNEdrzCDHepa4MXAkclkxTVRmkzMOF+
         cKAy1c1E7+G4f+4W7fsgV9/Zk7r2LvxPSSt+cJIR6gbkdVnCmmuYaipyqqEo/Dxb6Vwe
         Ntx1rqhfaYEoxUSQtwQafqIIjYiOoCToPBR7vt3hda3h7KBgDgJ0Dj9adayT9kZj9BSk
         ZgppTJorKQL+/YO86yhGb3tadiOSlprKYIE4J8NIQZSPc5Kb9LkedUJeuV4+BCOZK88P
         k/RGpLU3wJ33jxf2GhYDz7SdUinlNmxVzcdhbv0cmTzUs7r7vTtOznM4imriHijuPqQh
         TOEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690809; x=1798295609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X/rmvBKzNjBoOj+hOqEGFZorMNMfy0UyyeFh5WbSMc4=;
        b=o8WHJhM8y/MmdKe73ETh1mtX5pBQG2e8NKhuz9jZPC3XCOxh7U3ELuMyBt6hF1IbOD
         I3zM8pY553dkSgntTK6bZ0HpM/tiQyufeQRrzdB4woG3emNNIfdGGK84JZ36HGKe8u/b
         nQc5+orroMkQogp011W+eIOG3SCqyfQIid0+UMtSWhD4Lfo/TdtLoAfBQ06rDUussTAA
         VftqU9sSEa4VuhmiEVLa9KV/AUO3A2r+jj/kL99u36KtQCbB0F6TJtPs9Gul7jj7Utjm
         5Rd9d1EazzaFuqK1ioxGMZztUdJfnAQeXRU0HN7/XYAtX4/iSHsLHeoPUjkCXmA4JNDG
         dxPw==
X-Gm-Message-State: AB4q+uF0xb4kr9ZZauYl1P9eXHpmDDFHEWVRE/fZcxMUGWp5ok3/wT6/
	+87NiJj1qbi8hao4uTMN72s+tVwIaVMCGoh1ycboy/6Umo48Wsac1mAzS15ImDL+No4=
X-Gm-Gg: AZFdTZew4TAvlG4n/YaRQzeE9g3YZCfI1Acio5etPpznWGx+wD6EWhds1NAQK/FUfA6
	ME284HtFp3VyvQ6ljoOYTRycdfT0gws09ynI0mHOX/rC7PlreaGTDGXDS1rZ0oy3WEIn8X+SOKu
	uRX10TVJBqzAklUm49AEulWL7elAElyp3NUnKJOZJOJrPfAW2WWzLckg0HAL8qQVpVtqFy0pI7u
	xv3nEOXH6UbBNHzIJE9nj6tfsIlj7jSJ8zcwFyV0gwHeeilgjyx0IapQMSU/7z9fY7TCTU3A2/c
	t4ygbTahIUKOXDbldT3C9Az+YcNUKgubGsR8MVDlTnqkDDm//6vfRF0jxlBnYs7PTK0XYDwTZSY
	VoIJngpR9bBjXhHOoP4fFmGpyYQb4j/g6YTHYTktI5E5x4s+Ym860cUBLbDve9+ew2SPFaoVogx
	xrzR3Ur0NZUV4rd/WQPdv2VqqkHEn7t3gPe+Y4h1mbwaGrO+DJNfx/Qaau5z0jFhcPudnI/j4hz
	JQYzsAVu/z+2tTT91FdkzXVP5B+GI5iLirp6B5S7X0JroHdWNsT0Olq0/8UFg4YIbMWAQTqnCme
	t/eOWAxi5LQFaZAs+PN2aWrsg03MKYkUBbXFdmq078lukK5h6g5qtA9EwEB+ksNbNuXT5iBUCGR
	2dqSuNdJsNyUBizY/0rtO4Tph8WcASR70xOtGx34zR/ixQ6ArVUQU6EfNLlp000yel8/DOcuPii
	L4SSze0JXbvCithRRX5jZ740rUKak89DQybSnfUaI=
X-Received: by 2002:a05:701a:6985:20b0:16d:1e24:5cc3 with SMTP id a92af1059eb24-1c1c2f54798mr1371702c88.19.1797690808930;
        Sat, 19 Dec 2026 06:33:28 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm6618767c88.3.2026.12.19.06.33.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 06:33:28 -0800 (PST)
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
	arkadiusz.kubalewski@intel.com
Subject: [PATCH net v10 06/12] ptp: ocp: correct the DCF output frequency
Date: Sat, 19 Dec 2026 06:33:12 -0800
Message-ID: <20261219143319.46964-7-ahmadexp@gmail.com>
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

The output table uses 77000 Hz for DCF, while the input table and DPLL
capability list use 77500 Hz. An output request for the advertised
frequency fails and reads report an unsupported nominal frequency.

Use 77500 Hz for the DCF output selector.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index 12b0bd35a19eb..df4cb5e90c536 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -1374,7 +1374,7 @@ static const struct ocp_selector ptp_ocp_sma_out[] = {
 	{ .name = "GNSS1",	.value = 0x0004,  .frequency = 1 },
 	{ .name = "GNSS2",	.value = 0x0008,  .frequency = 1 },
 	{ .name = "IRIG",	.value = 0x0010,  .frequency = 10000 },
-	{ .name = "DCF",	.value = 0x0020,  .frequency = 77000 },
+	{ .name = "DCF",	.value = 0x0020,  .frequency = 77500 },
 	{ .name = "GEN1",	.value = 0x0040 },
 	{ .name = "GEN2",	.value = 0x0080 },
 	{ .name = "GEN3",	.value = 0x0100 },
