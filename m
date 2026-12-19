Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690816;
	b=ZPxXKpgnzf2De4DMPkAKXX9Fi6Ryn6RVIa0GsWdcczE+odEOD8gwLkg1OEwfKkcxaEgi
	 u1Kz4xMBaoGa9rMt86NvFfz4GvrQVvS+nZ/q5PqgMIGUD/uFzhs6lV+bka6CHvOphqH0h
	 QJ404VFiYh0RfJszQYrhswI7uObakkEjzXdGCyKsODohzDQvXRkXK4YtUyMk3yOdfJ0gl
	 Qd4lEb9KG+ID0WQsMCun8R1n/LzJY4qPO0BYssSS1ivCZjnoADhJVt5dGslidf1dHAy1z
	 tLYJDAP9GhBB79LnSaaTeGaAY47DX/K4f8px97KE9YW1Cxp62GTmr55soYjmVOOQAUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qbifAi/6LgCe3CtdrAOd9WbaKhkYEIWP8x3CqlSB1NQ=;
	b=Trq+BJgyMwNWKgEc2xYmUo+xb8jAgNcSdK5GOZJ98jfG0rK2t27Ln5270vgy7IJvGLyn
	 ncwwFhELyzSjPTyP+iDn9vP/hB+Deb3PfY5NXnhuyUJ1lVsAEhmQiiaufEnR03q3Wx0+O
	 EHJPDjntvigwrjTr1XHlEQ0GxTit6hiBUQ2eawBnJq36+AYXSz7AUHjaCr5ysdJp0Q2DT
	 e2DIqqtOXMrZlDc3Rd93eJSoztnn8heD8v0sZYLabadenDi1Gka5Qxsjr4EjoM4Qc1k5I
	 U01qgXeC26Dl/Fjw2fatixbau/6hqqVHJFut2mjnDS+Vw2/19KBzm/W4TO+3M+u1AsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7Ov3rjZ;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83658606A338
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 14:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83658606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7Ov3rjZ
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d60183f9so2520271c88.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 06:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690816; x=1798295616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qbifAi/6LgCe3CtdrAOd9WbaKhkYEIWP8x3CqlSB1NQ=;
        b=N7Ov3rjZoZhMynB7KEuKTnKAHl+gzZOMchdB0AhPez+eD3hQxzTcaJBzuHDhPPB16q
         2ur44QCRFKtyASgyZ/Ep+hHucKUghMcEDAcjpHfj0lckQSIicZ+wLEvsLye9xAR4fgrD
         /PL6/js2n4ChsQz5JovsXzdNuwscEbR9EunCOGfWbxxifedv8+biyLLUNn9nn+VPRY/q
         9A8bVV08pN8hAOoWo5y2n6eG2PStvDcSbH8jroEoV5T7C5Qj3o4qEn7MpobDX3gt2fWl
         IcqbVmEz0ak299evY2AbVTzSpoaxhOFohCWsd23O5OAwOfhjB8oQHwSFfHYq2efRLx2R
         cG1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690816; x=1798295616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qbifAi/6LgCe3CtdrAOd9WbaKhkYEIWP8x3CqlSB1NQ=;
        b=H/KsL5c6KJ2z0uzv8h4/HtNVL+Yz1lRvV0QtVOtJNZLx6bM//8ogVKOOK6hlsG2gum
         C4IRzVzlzv1k6DfwB1S9QE0Do9hZ5waHDWNXM6BrIbzGRG2/YzMTYgG8U/d6ct7bArYr
         zTOshm+O3aukQezvbQbGHUrX+gfC4WNWj7FlCVDTDtlqGJ8G0MHBZuid8HShbXLiD+wm
         UA0xEetfh3NJ2D8TDwpG4k2I2UvSoRqI17KD354xzTdrL6twL24pBuq3jbAH/TdOW76c
         E02lJsQ+HmnhmZuHrtHwdNSwN7hQ5LSVs+nnGUyaYtYn/SgAsFXGmWfOak8UlDhFgRGW
         QgUA==
X-Gm-Message-State: AB4q+uHbFAz7vTz5Dlta5E5E8Sz3G8zK8MNti0VO0BSgOpkjibexb7Vp
	Ygk9P52+vBOL43Fc5lFM4+QJeaG61uYiyEEwEd0lXN+6JvRnuwwVAlxT0liiaipmWhI=
X-Gm-Gg: AZFdTZcyOgj+CNcb2mnsu2rC4rQQDUSjU4ieowlYkYM9oTwPJCiInGp/u+XnVyiKWJc
	ALRGIg//IpqziYJXwoplF6Uz0xniex1klzb2UF3Wdh5bw91fQAkNvMdSo+97wpXAsqtSnHx/m+8
	TKwPscEM4nA2Tnh8xMbIszZlox7dxP92Huu/2yKYMfwx7vmnzkKlpka/wUxb/nGrmj1yIWXqszi
	FgKGnZ3V934Idbjc1HckYgN7YImC1ldyIKTUUR7rS8m1/Y+q1ouSr+9Fzsfk6zuRlZv7qZ76+NC
	VeoWGgbYVH7QnVPEN6iLXOC4c0SOq6Yo7a71eV0ImFDmVtTcV/cpOPk70/S7QHkkj+0lQqtlKjH
	hlRD6I+pLRjoCQWeQUlSpughMabeE0s2R2uNHhxokBr/wTK7sq6U36JXp5uuDejyCgyKGevKzXS
	o8BjKLgrRcba+kl5xEZ3uc2kWTVUueCdISD4qyOdwV7P4L9z2Zq8HcEvhUO8T9ezJYg9eKlIx21
	Nh+I8uxG2xpax+WXROni3yNk9z+uV0dbFLibaGlpLibsEjy/yOnJAo2/20wCPCprF0tXlo9y3BP
	pUMSUz1YvX1+veZGPvDG/xnaiya9NsrlyEwzINAifne8CxVB1yHQlZqsdXJQpoDxI12EPni7PVe
	Ps9aaN/k3w6yOMtWjRdCq6CMQ2hdpR2LkLaW+CjsWk6JWwgk6Bwe9B7cTaoBlK//r3waVeFVp1W
	cwYdbwNtTxd0XiTPk7lEzylTroqjGNW15jL+GnsCyKw7TNQhbsg58r4PrBt8dR
X-Received: by 2002:a05:7022:b151:20b0:1b3:af3a:e78f with SMTP id a92af1059eb24-1c1c3fb6d7bmr1439397c88.27.1797690815507;
        Sat, 19 Dec 2026 06:33:35 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm6618767c88.3.2026.12.19.06.33.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 06:33:35 -0800 (PST)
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
	jonathan.lemon@gmail.com
Subject: [PATCH net v10 11/12] ptp: ocp: clear both SMA routes when disabling a connector
Date: Sat, 19 Dec 2026 06:33:17 -0800
Message-ID: <20261219143319.46964-12-ahmadexp@gmail.com>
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

If firmware leaves both enable bits set, bind retains the connector's
default direction. On SMA1 and SMA2 that is input, so writing IN: None
clears only the input selector and leaves the output enabled. On rebind
the driver reports the supposedly disabled pin as an enabled output.

Clear the opposite register on explicit disable even if the cached
direction is unchanged. The ordinary write then clears the selected
register. Keep probe read-only and leave fixed-direction pins and the
ART single-selector path unchanged.

The v9 Sashiko review identified the stale output case. An out-of-tree host
fixture runs the driver store and bind functions against modeled
registers on FB, ADVA and ADVA X1. It checks that disabling each pin
clears both halves, leaves the adjacent pin intact and survives rebind.
No physical card was tested.

Fixes: b2c4f0ac53f3 ("ptp: ocp: Add ability to disable input selectors.")
Link: https://patchwork.kernel.org/comment/27470198/
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index 0b0ff8b1351ed..85cb8885576c1 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -3488,7 +3488,8 @@ ptp_ocp_sma_store_val(struct ptp_ocp *bp, int val, enum ptp_ocp_sma_mode mode, i
 
 	sma->disabled = !!(val & SMA_DISABLE);
 
-	if (mode != sma->mode) {
+	/* Disabling must clear a stale route in the other direction too. */
+	if (sma->disabled || mode != sma->mode) {
 		if (mode == SMA_MODE_IN)
 			ptp_ocp_sma_set_output(bp, sma_nr, 0);
 		else
