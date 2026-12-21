Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863785;
	b=ve+vh/zFtuRrZgWiuJXeooFfXj7sPD0k1PfAm1jFSjF/tjU60uEQ+oUIAZGZrnFboP5A
	 h9nwJeNTHL7BEhJz5EFiaHCW8Rsd4e0gGInMyVm4FfJZ4dB2wAIRJIQXJ7ifU4AL+xpis
	 upU7qEfgtGGLw0Z1GBFxH+7li0fQvTrBtx73Z5ykGkFQbQgnee+RJnkGLOhmaV/3gy3QE
	 tySZqcirA2XD3X3sFVKF8wUt5GBHQ3oXSp/WvQZh8oMhjhOpYqm21u9sHO5zwLNt0WOT7
	 vIcfjj5SYM3ilaHW/iEGcjAGgReWLD1sMzG4zt+PAljdmKS5H6T4vb5x50Axg7tLmlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e3DYnlp7zJGtR77fM9CeEEBunW09vG1aIWbHDexj7/c=;
	b=l9jOGhSBh2Yhc0MyXPiFaWdQrdijBodr148bm3nER3KznK/mKOEUxU9Yja6zzP5Yn11C
	 9dMNzGGckyBlmzL9loOSvOAK8sSXGXPXM1otLp4oHr2gZV2IE2/6G+Vf1lNiStFik089i
	 uKyNZ00zLDIpwd3lYR5Z+L+yVLAdqwmg6T5zwHyocDMOcvueTbk9F3zSLuHKZpLjYE/wv
	 X/Nf5hWXJApM1H4w0iUqV36BsI6NvlPF0VXQNP1REi7I89QqZCI9oSTRi6HdOcdlmcfPa
	 kzYf2fkiRbfL3S7TkwwCBPc4WXal/S0fqDnBBCUM/Y0l7krm2tm4heJIxJEUj5k848w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DpC9ZwTn;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C2C606A335
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7C2C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DpC9ZwTn
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1b586179dso139524a12.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:36:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797863784; x=1798468584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e3DYnlp7zJGtR77fM9CeEEBunW09vG1aIWbHDexj7/c=;
        b=DpC9ZwTnvuUCmmudcPeBuJKkF0AAA7Ptji7U2OxaZp+UtCgefrtLR1YqRFU0Yl2A3K
         PLXnQHku+8X++dKnblbV8f+FIEu/XooXEYsQbBaYpLUbUMUtdFC7clDNVEcRzc+OELPU
         hY9CfTJ9qnckChoK4jtQP1/PDb3dHUD+9m5AhRgIvrEv+wth4MBSwEkGb/5l2rYg4jrt
         woPJdli45I5vubWNUrdgs1PAoXho+brK/WTSFu2fxxGzwpWZToGojLLLEZ/N18DGBA0d
         UnwdI7DmBsPZH3hxGOPw1sdq3K2zoYdTmh59Mhrmm4PhklU6vkpY/y19JNM4uQ6f6Zvf
         opCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863784; x=1798468584;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e3DYnlp7zJGtR77fM9CeEEBunW09vG1aIWbHDexj7/c=;
        b=IrRjXDrt6ZMC93fvz923Rl/PrkWTSxrwnPMv6Nk2565IvD6XPbK6a9ue9KsoCOzLsy
         FxzVCJFgEOBGJrpDuRHApPY30nCEtzDCFGRRywUpQa0/VpE2zNnFMiJU1zmE2TPDKo1e
         E2q3aVy+tQZX4Ubql9CLZeH4gtChG0crEcamgarhNiMrQXKGPnJtqlmsqqSTsXSzcZVB
         LuduJpD8g+t7Zpomy3Cy5ec7WBmj9D9oiH/pnAiJGvmjuz2WN10koPG/FBAVLinAz54p
         zxR8k90FuvCFs4zfp4Ue8epbUDTaEZpHoALL8qH83Fa/+bkTBGLKTeYdlZr1r6C99vlO
         ySTg==
X-Forwarded-Encrypted: i=1; AL+hErGQgrL9oq1nQTs8vQD0ihc7DBJlLfzDn34PPi6RFO0ppv6EEbQ/YSgbbQoCkGjU39JeseLPyCA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoKrPiyUv63otq4vOfc+X66Y4NlOt7QzfRPZ8FVRY4iU1iS1et
	xQgAA8x1ES0urfZIB92Wz1xuibt3VewsfNSeEITkXfkudMOBA9NEUrvY
X-Gm-Gg: AZFdTZdncNqleEmfQxIHNkzWOT14zzskKnQgx7nieOJHLruVr299npnbf/g2Ngtlu3Y
	6JNrM6gL66WiSfmGJ3TsnM1jnJ2MoTseIu2YUFrL6ez4u1MK03tnkfP/oC7FnOhzO4ghTr/moTb
	p7ZpwceOC3ZEK6W5V2fVlCjk61zUSqY+Olfh/x5OIUxJkUvY72gkGWVJjswsI96XycEM//pYRzn
	y7K1qhoUMeAkO4ND5kq37aLkK1WJzNPIogdi1p63d6gi23JXUcupWCWClSHBdWqrYYcxBjn5KE4
	GjO6/9ltWu2OEphzlCyTgcwJq4qHPOuqrVUz072EfFzh/nseAMBRS7s0heIkKC63RXBlDPymGxa
	mxa+X5RPc043ac6URom9p+QeJlmrHr+Q35DzI5Zo7n9z03+cKld2sey8N5LSHt4ZaIl6ahbcIGS
	J3EALg98NHybeSJR8eLijOm0WIerRRngb/x2tUWwrEzeC9slfIU17ZMOyHYXuF3I9O+3R9foucP
	kcVK6+Gfe0d0lMDI9IeMQw6Ph5eFUeyrR+5W3nvrel2eMvlGuFzz+EY4hyWvE8GkQqNsC1U2nOP
	IryFyyxlf6Azuav8qlKDK16M5PsRkuL68uGw7E9vQY3m4uj8DMHzjwrxAc/DwZ0Oo5oMpqw+KLC
	+QCBb4WtnbcGAnYjwMBBi4Yz4lRR28VYhmWl0N2meTd1ThAt9z3fon5/yEc+dO3qg6LlVjCmitU
	vb
X-Received: by 2002:a17:90a:d005:b0:3bb:7e99:a198 with SMTP id 98e67ed59e1d1-3bbada0db41mr124993a91.32.1797863783849;
        Mon, 21 Dec 2026 06:36:23 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm12831987a91.12.2026.12.21.06.36.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:36:23 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: ms@dev.tdt.de
Cc: linux-x25@vger.kernel.org,
	netdev@vger.kernel.org,
	Hyeonwoo So <sid753855@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] lapb: orphan skbs in lapb_data_request to prevent UAF
Date: Mon, 21 Dec 2026 23:34:03 +0900
Message-ID: <20261221143411.1737-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221143411.1737-1-sid753855@gmail.com>
References: <20261221143411.1737-1-sid753855@gmail.com>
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

When X.25 sends data through LAPB, lapb_kick() places the original
skb (with sock_wfree destructor) in the ack_queue while transmitting
a copy.  If the sending socket is closed before the LAPB acknowledgment
arrives, lapb_frames_acked() frees the queued skb, triggering
sock_wfree() -> sock_def_write_space() on an already-freed socket,
causing a slab-use-after-free in sock_inode_cache.

Orphan the skb before queueing it in LAPB so that the protocol-agnostic
LAPB layer does not hold socket references through skb destructors.

This was found with AI assistance and reproduced on v7.4.0-rc6+ with
KASAN enabled.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 net/lapb/lapb_iface.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/lapb/lapb_iface.c b/net/lapb/lapb_iface.c
index 670e0859a3e..6153219a551 100644
--- a/net/lapb/lapb_iface.c
+++ b/net/lapb/lapb_iface.c
@@ -378,6 +378,13 @@ int lapb_data_request(struct net_device *dev, struct sk_buff *skb)
 	if (lapb->state != LAPB_STATE_3 && lapb->state != LAPB_STATE_4)
 		goto out_put;
 
+	/*
+	 * Orphan the skb so that its destructor (e.g., sock_wfree) is not
+	 * called when LAPB frees acknowledged frames in lapb_frames_acked().
+	 * Without this, the socket may be freed before the LAPB ack arrives,
+	 * leading to a use-after-free in sock_def_write_space().
+	 */
+	skb_orphan(skb);
 	skb_queue_tail(&lapb->write_queue, skb);
 	lapb_kick(lapb);
 	rc = LAPB_OK;
-- 
2.53.0

