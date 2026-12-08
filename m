Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689981;
	b=csmcuJgaC9BMxS/SRK11MfKnfD5edqK9oP+x3ZtOxFMpVKM3s8FYGjQJeDFZ4rZ9sdpY
	 X+tMAVIitiS8eZ9d53d5KmVqLtljOedRKtk9PfaS2GxUfd1LSYEusud/aRj3QURYSRWUI
	 FqZmxw+z86C7tBEkchrNUjIfubp/okkKnprfh+cTSPrgr4DGKxnwaH8HKhkatM/0LCuc0
	 AQNaIPJOflJmM5jtsEnvAzdIsN/I6iIKAh8Vh46O/iFs6v5OFkhxufu19Ik5FyiNB8WjO
	 lehvY78EFRLdceUEvAR8i+PXgj4e8bEqH86nfX7LTJJU55xDg4tAH8/KxhVP6oMRHiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r5nQIWD3pwc80YiQipr0xbbFcegW/REqG2lTBssoupE=;
	b=ENw0kClHC4DOhudCgif9GmpaBc1cwgAHeMoQg5jcAbIdjjZgzboUvY88YZIoBLK9WnP6
	 HJ8N8u0DAAcj30Ac6gzTPRB4yO8CCZol/QRhtIRcL7/Z+fJBiRpE7HMAvWwsMiV+VrWjs
	 xvXRUyuKNuaFUpzadvPFMyfw8Kfza3gw1h+jUm+E1mD756wCGDQL2TPLVu1QphbuEZ4k0
	 eBcPHiR8aGCqQPcCtZUUwVivD+qXJ72jBMUlP3DsEvvtA1rj+5XK+U09ZHqZXJr/RrqQr
	 n+BMCrn7dGFCuLfvX7uc3YIMnIiiv4PtfLbfFaewA8Ze45Qx1lePrpwQV6Y61QvO6MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y0/UJ5tG";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1757606A68D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:32:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1757606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0/UJ5tG
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b589050416so4188607c88.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:32:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796689971; x=1797294771; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r5nQIWD3pwc80YiQipr0xbbFcegW/REqG2lTBssoupE=;
        b=y0/UJ5tG3Bnu3jo0c96DamIGIiO746i3OC3sZl717qNa2oUQ4TtbWdoRW9kST9hpMY
         pfPqLYSxacPaDnhSlQ3HdXt+iguZYLGROXJQe4obuM5nSTQiaS/EQJ7oaVM7m7Xws0bj
         qxU6+Vl+RZIOXW90Ey87RehD0uegQTDwv49lVO0f71hi/KFCLY8hKlUgF21Y1bQceAMo
         qGLyowltEIzJvfFKo6Usrs7dSwAcE+8xMMNzTub1pcs6ErX6OW2HoyqjUdql7ybBA2BF
         gLi7geblCrpBHt1yKYB+USrpudupIbQMuuqSM6dVDAUprD6EKguciPgITPmRUMDsk6+J
         80Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689971; x=1797294771;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r5nQIWD3pwc80YiQipr0xbbFcegW/REqG2lTBssoupE=;
        b=iuNp3tEth2zSQupvA9BRVHWemMF/KR2UOJLeooVRr8Cq35y5Z5PO3LujC5lzjkbGXC
         mItMaTCmhoSki36mrwcvxcoax0MVgUcifWQSuveOrw9yKjiIr08O2sl7kVE25nq+qQw7
         ww7/8B++SveqRmUxm3dppNnKH3LQij6vRJZRr12bNm35uMpf5m0TeKVLDkjgH89Vzl7b
         R0ZakY+6JM0CUaidipQkoSoHRC+e7fB1jXBIzwzL5QGV7rejYGUxO3ILoyHOwGEjy7/R
         0AR0HQXpOctt1qVdEt7O/hfwKEThkFZadWcO3nb5ONuZLQ0PVayCxZ7A4V9q/GJN4NSA
         +TGA==
X-Gm-Message-State: APuU4Z88IVgXWZekGHBhsB/aj1Gdk2T7rd7VOMyCzWMu60f+fIgW0zqK
	x/RTREQ3MWqjRnCHzP0LQ5DcGnme1U4H5xUlx1IHdrrtuQdZa/dx2AZ1xcqXSJVwcZQ=
X-Gm-Gg: AZFdTZeBnGt5dbYhNG/4abrFFAMOaKU6o85zdob56qQZYrNkWhwOtNaFwC4yeb7NDiZ
	1kfWKYwcopZ4Lv5u7EHKMqYHGMDHANYVG6MjB3jcO0IYjTvgqiWw1buxY9wRTOj449xcqvV13SX
	JJptp3muPZoPsvovIWPfBdp6CWGfEDjZDaueTmm05mh3L9roez5STB1Gow6N1Csp7vm5JjBxYvS
	CAUxYm4f9Vd38zORtXgRgsjSTq2i8/tcjxIT0YDwNxqQsPgblZdgs+dJBXcyo2eTkmzZnyatYSP
	F08VY6ibNFQHwf+Iuk2vOQvaGQQpIk+uQwUvaVUh+s5K4d1Bf8hr5jLSn8E5E5NwEsN5UrOmLBa
	OaB3cw9TyYPutL8tNnQWW/RLco/ayji5g/HMvrTCDILmixgVv3bhcM8engG/zMOtpwacyP22ovH
	+fYOL5x6szk9NsYDY52sqX91/R60BJF6bmV8gIRe1fYz/gUUhvm62fO9VSKoJHlARDLYLL4fG+I
	JB7/zJzNQHcVZVHFGlWwX4yGVEANtz9QKDiIASBeG1pkRNTIEo0N79Hb+t0OYvb4KbDRJ5XbzUT
	/o4jj9T/qC9L+I3VI6/jHJHL1pIkkhURGbkWkbZfnoer+Sdt3V+9FWjgS6UfIyL3hm4wSMp5ufv
	JaIoiM36SyHtg69BzCNHpyRHr4X1qDcyh5Ztmsirl8e26ZhWqpvoGMGVeaaUz8KKT8YX9izJ/9f
	crTzbJCZDR9cJ/x8RssQ==
X-Received: by 2002:a05:7023:90b:b0:1b5:f6c7:1069 with SMTP id a92af1059eb24-1b5f6c71316mr273852c88.15.1796689970758;
        Mon, 07 Dec 2026 16:32:50 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm39761061c88.4.2026.12.07.16.32.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 16:32:50 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	vadim.fedorenko@linux.dev,
	andrew+netdev@lunn.ch,
	jonathan.lemon@gmail.com
Subject: [PATCH net v8 5/8] ptp: ocp: recover SMA direction from both enable bits on bind
Date: Mon,  7 Dec 2026 16:32:38 -0800
Message-ID: <20261208003241.28083-6-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208003241.28083-1-ahmadexp@gmail.com>
References: <20261208003241.28083-1-ahmadexp@gmail.com>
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

An IN: None request clears the input register. On bind, interpreting
a clear input enable bit as an enabled output (SMA1/SMA2) loses the
disabled state that is already represented by the register pair.

For configurable FB and ADVA connectors, use both enable bits. An
enabled input or output selects the corresponding direction. If
both are clear, report the disabled connector as IN: None. Keep
the existing per-connector default if both bits are set, and leave
fixed-direction hardware unchanged. Probe does not rewrite the mux.

Fixes: b2c4f0ac53f3 ("ptp: ocp: Add ability to disable input selectors.")
Link: https://lore.kernel.org/r/179579808276.3135.5382400825629748441@kernel.org
Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index 7b88469b08dc6..eb1026af13b17 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -2926,13 +2926,22 @@ ptp_ocp_sma_fb_init(struct ptp_ocp *bp)
 		for (i = 0; i < OCP_SMA_NUM; i++)
 			bp->sma[i].fixed_dir = true;
 	} else {
-		reg = ioread32(&bp->sma_map1->gpio1);
-		bp->sma[0].mode = reg & BIT(15) ? SMA_MODE_IN : SMA_MODE_OUT;
-		bp->sma[1].mode = reg & BIT(31) ? SMA_MODE_IN : SMA_MODE_OUT;
+		u32 inputs[] = { ioread32(&bp->sma_map1->gpio1),
+				 ioread32(&bp->sma_map2->gpio1) };
+		u32 outputs[] = { reg, ioread32(&bp->sma_map1->gpio2) };
 
-		reg = ioread32(&bp->sma_map1->gpio2);
-		bp->sma[2].mode = reg & BIT(15) ? SMA_MODE_OUT : SMA_MODE_IN;
-		bp->sma[3].mode = reg & BIT(31) ? SMA_MODE_OUT : SMA_MODE_IN;
+		for (i = 0; i < OCP_SMA_NUM; i++) {
+			u32 mask = SMA_ENABLE << (16 * (i & 1));
+			bool input = inputs[i / 2] & mask;
+			bool output = outputs[i / 2] & mask;
+
+			bp->sma[i].disabled = !input && !output;
+			/* If both are active, retain this connector's default. */
+			if (!output)
+				bp->sma[i].mode = SMA_MODE_IN;
+			else if (!input)
+				bp->sma[i].mode = SMA_MODE_OUT;
+		}
 	}
 }
 
