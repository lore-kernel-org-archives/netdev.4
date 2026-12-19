Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690811;
	b=V9r/1JxJr4gQgB82PKIcTNT7D942IrIWaaNzHQ2Q2/iv7Iafuq5WHFAQPoL43X50wvH8
	 9lpxjJYZ7VMg0Vagd/WgkOMhgQuEEFAxV3hI2s9L2myX4PqnqXpj3uMTH0z2YtKN2/ClZ
	 lvpNUbdtSlzfBW6N9x24wlq02/9U14TnOIiwAFTJlNpHHTmhMlkgQXwD4IOEqdGWWwMmQ
	 a34QbHVRR4j39cfuJLZp/ezSGUCoScFDG30VbVGsgROVkT8GBnu1B7MrFTDgHWhLhCWzp
	 X22gboQLpbRZRJfVfWsBU+8BDB7Oe8V091BuuM+75q14uo+B9z/c5ABy0fK432VBX9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KsXMT05GqLgrxTCd4TNNKmEQOYK1vmNZQrRxwRDnSKY=;
	b=uYjAwQbLpEQDaLpJ3YSb6gGbO8IT0+bTgPH1JK5pkc6oFJaS/q8utytai9HZ/+uPihgn
	 rl4ruaDpScsuKNFaGxQ2JfXCS1+2hjTmrfs7RJjUw2WXxbW66+LWhJ7AdL1ExGXJ/dDYf
	 bM5gV73j7pxftkxE9h7X3sLazoM2VdCjEIWEBeidqNxmJCwI8ecC4B2LUoYfIcyF2ezx5
	 NlinFr3h7TSoWSd3Q420uI2HwDRN4TKnCg2oPaOXlNNtY0LW2su8h3Xx2wyAP8nDHNrqB
	 l1mauWBmLzyRv4DAsqS0imNutY7oTX9uRPtmMQSabkEItjUFj6+If2AYlAXnMCuCtkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jljUsITm;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570EE606A684
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 14:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 570EE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jljUsITm
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b589050416so3412438c88.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 06:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690810; x=1798295610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KsXMT05GqLgrxTCd4TNNKmEQOYK1vmNZQrRxwRDnSKY=;
        b=jljUsITmhIvoa1Q70NO1vGLUFDtgBMQuXhXvVVAKPEwbmJnW6PUQVP53uahfAj0XF8
         DfpBX/z6ZVBY+P0FJvm7G3vckydurb9mK4sbH1E2js7K5uA8osLluO+TtJRZ7GJYtUh1
         HUQ9WjJisSps5KFf46cJC+3hbqpDdjJl+rclhnwWLRJv1r1RsUCE+Y9+CFhyx6xQEyiz
         DViO8gUzaMC+f16sJFubkWxxPIVmX0FTs7fTc4vLlOQACO/nyv/wMvl6LsSDm4E0mWX4
         tbi9KNrOrHPotTSGXWVNTtTV+PyyqAbf+k7jiCO7PBnmYoh/2tial9mwTYw0FHpjpMKU
         hJVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690810; x=1798295610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KsXMT05GqLgrxTCd4TNNKmEQOYK1vmNZQrRxwRDnSKY=;
        b=O14MDmWZTECSeifQNH4Z1YR0Tp9i5kq1LOGEvH8eD3VroL4VRY/FnqWXKlt0Sbhvvx
         B3HTbjWc3ZlCu9EtEqFNQ/pedlfkGLUvluJjNcXlkyn6wm87YHIDfajCTBO4ThCWVAYS
         3wbfcHP32zBE07s0gV93VYvJl5hg6uRHpNAEGiaDfzFpW13/zuvw4CVigH7ZA6gyntsC
         Agm/hvhEaGiq1JDXHAZhXZOFsL29Vm97KZQGWOduqYQ7Zf8tQDl57IL9I7RwRitzpR1r
         1Tf5tg6pc/E1neZp346llppPw6pjpi5qtOoDHLZqhr2lirt0wgA9Px5c/xieNZcWyKmz
         PJJg==
X-Gm-Message-State: AB4q+uH+oKPB5rkpZ5D9dl+n9s+iurexk8HKoxmM4LzZNG0hThg3elHA
	5bsN1yE9GTbjaQqjwZd1vsO3wBD62L/C5/lap2WKHhQAfW02wJeqlLul5kFWAokQD+Y=
X-Gm-Gg: AZFdTZcv2pLtBRTxgFVQQq5wT1jQ6s1oDi/MB9EjWbsrXatYL2nNUl8YtO05oDwGgmN
	3sbu3tACknvSAa3djkIV3SJBifSeD205wtnxc7k4rDb8s5tfygxBgXWZSOsKVZzC1wqXrsl9yZe
	uF2qk2pUD8jjxcstOQejXDLPQINwLozCWZg9lAoZW/lBSm07VaOwhd69cCsB+6GGA0/pALS6KXO
	eYvfogQc31fnA4znrrUss+2/EZfx6ibk4gbQbExvkrzIANZYW/muQjNtuV2GG2VQoZ0jBCdsoFp
	LWLH3L6gjC+Qsk/Hz6pPdwqBPtnS/0Xgbfbhi4vczldArFTErQQAuRhxplNQxbz1lZjJ48EzHbk
	oQ5f/FLWn4+b53eubTU473I5OXxMdkpZlBKrAqsN+fthWbaL4LumVmGLsRABn6/71uG7Hxc7NSK
	u5OfmlrV11WD+xMXHsUgbkpY8mFxUI0w7rac2i21bAMFtCtN4uthHM22Ca2VSOuSzcHE/bgz3aZ
	HlCWfa1w0LU4ZQORiV3itm+WrIAaOIcNNYySJ5FdJ7y2nk+uk6vMrVgUaQYJ29H1NUcJATkgqY8
	YQVKSmINX0w2qJk8IEke3snIWREw4qbX4KJxeCrV4Woa5huF4rWEfl2sF/zQjeRD/sM/g/oebwN
	5MB74QT1Kf087Ou/IdZhqgOm46sfrJU/Pm/qu4aAVjuC/9520qV6GTqrJIJAZgJ+zEJR5V8HyY8
	cYOCHeg9V33WG+6UhNOLlv3DKPiJoQ5nBs45qSYSw=
X-Received: by 2002:a05:701a:cbc5:10b0:1b7:ef66:feca with SMTP id a92af1059eb24-1c14f466754mr1773038c88.7.1797690810332;
        Sat, 19 Dec 2026 06:33:30 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm6618767c88.3.2026.12.19.06.33.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 06:33:29 -0800 (PST)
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
Subject: [PATCH net v10 07/12] ptp: ocp: correct the ART 10 MHz input selector frequency
Date: Sat, 19 Dec 2026 06:33:13 -0800
Message-ID: <20261219143319.46964-8-ahmadexp@gmail.com>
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

The ART input selector named 10Mhz is recorded as 1 MHz although
the pin advertises 10 MHz. Use 10 MHz so DPLL input requests and
readback agree with the selector.

An out-of-tree host test checks the ART accessor and its fixed-pin
default with modeled registers. No ART hardware was tested.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Link: https://patchwork.kernel.org/comment/27456771/
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index df4cb5e90c536..d42acbaa66353 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -1386,7 +1386,7 @@ static const struct ocp_selector ptp_ocp_sma_out[] = {
 
 static const struct ocp_selector ptp_ocp_art_sma_in[] = {
 	{ .name = "PPS1",	.value = 0x0001,  .frequency = 1 },
-	{ .name = "10Mhz",	.value = 0x0008,  .frequency = 1000000 },
+	{ .name = "10Mhz",	.value = 0x0008,  .frequency = 10000000 },
 	{ }
 };
 
