Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798862466;
	b=ZybZcJSAovFn+bS8LoyoDLJMDXEHhtmXi9BifVAanGCWpxKXQm1tH/a77/h6bhwfLuzC
	 2Z0x3/20F/noJqXhWZEpUzbo8UGRCy7OHeP6BeZBBfLR7vrgy3JBZ7KB+f8nxzWPaNssK
	 cBtD8kuQ92QKDQhHQNg9rsu0k31dw5cLhl2Kn7c2BaUePmIeP4m9NnpOi0igne+PD7uf4
	 F4RGRW5B5gK6t9+/VsiDRtrCjDFgH+xprv1pB8U0msuYTo3BCKMqRyWitG9OeuUnyoNZc
	 H+JJGS7+GeWfqhC4dw4HvkMKTSHllJh8WzTlNaIPxCPidkgc4OyvaDBp9e1u8FF+DYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798862466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject;
	bh=oMArP5i6YujeWlWh1KEXT/s4D5OAhvbGVir1C37631A=;
	b=xL0a9MM+62rIZ8w3QUnbpNkQ6VgsgSSMQj7831EBWJS+yQQ17MwpNbcXZCpToE5aZEBo
	 ArjNCRsPFuvQkQKURCMlUeFUki5iLgNlAUJeMuk/1rHR+pPXMNyVGYDrCYBOrXCdTYkEB
	 siNmUl4nkyPTJk3N0KSQ/9XN8pIFCenNaNgp2wq+s0sizw9PK88WuCLclv/WJekinAGJW
	 cTPbNgarGyC54Zhv+sVps+cID42H7x9cHu+HL6miZg90LINZi1ZV7oiFzymElYn3LE9QV
	 rYsxYqm9QhlhmhHuJHcDAvMBFLmW3Xzurp4w1PlRQL3UrpnNgaKrkdt/uSPnt0AzPQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ME9y0hWc;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C230F606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 04:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C230F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ME9y0hWc
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-9525216ba0bso1119548085a.1
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 20:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798862465; x=1799467265; darn=vger.kernel.org;
        h=subject:content-transfer-encoding:content-type:mime-version
         :message-id:cc:to:from:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oMArP5i6YujeWlWh1KEXT/s4D5OAhvbGVir1C37631A=;
        b=ME9y0hWcUhszHcNMvHljQU97ErBVxFXiA8fmcXAbPOxjCGrjVb9Zn47kqeNKhskFsV
         QmCACgqqiW+S+QpEJY8jImMt6X8Y33qMRfh/N/kRoQFvmH9YdHuUbGOas/q1CrQSF3c5
         YiF9ux3eyrTw+OMLQsiPhZkJl8f1YiEYc9ArkMGCJjxUJjHEEyt6qXcfhJq8HguWpwEm
         K8UBeKD3JKALaZ0hvwxPuo3HCTuC7xZNz0fdfRCf6SIVDl55oeAxjlP4YNiCGtIOz2Bw
         WOjSaAOjnVt8zFqJcoi2AniiHfVZ/3updu21yMkzh9kprshPEo9aBX+fLIH1Zos7FQcW
         dHWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798862465; x=1799467265;
        h=subject:content-transfer-encoding:content-type:mime-version
         :message-id:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oMArP5i6YujeWlWh1KEXT/s4D5OAhvbGVir1C37631A=;
        b=w+UMsFbHwBQjBLz+nPu3EhYGNa27bmqFdthPp+n6Ty4ZHUcIUjKCGB//1nVzX1SeAa
         jt5jOdmzcdw5RpBJX+FpPGisKd/e8UbIjINF8kssTYsU2kGm9lgoAsgf+LjBhO4vZLlH
         2ufr5eMv/8+rL55fDP76loCX1OrFEPmwJ7iY8YnwaNMI2PluLUK6FSNfTaYTNeLTYGY1
         ZtnRLOkulo6+EUIoicWF/QqgGFk1IvZNCmgtzP8WAVzbHm9Osvvv7555JKxsWeq+dZZ+
         ZYZ0veKo1FiimtC/dVx4M8WTQ7OFYN18D9CD4HDRky7al8WndOcV1/Kx5pKM+3Hemzhx
         fC+Q==
X-Forwarded-Encrypted: i=1; AL+hErGIIya7N24CfghL/aiZiqDQTnHZJ03PzBoBmnr1kc+Oij4nUu+6os8gD9tuhk0ChauPblsxwtQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFa99VCFasQi+lx1JE/35gqDGXMpwHZ4UujFItshArH+79zhkFN
	4Lo6WPumF5por/btnVbkvf3Q5J2mAji7X2uCYYLpC/QfDUX/249vf/U9
X-Gm-Gg: AZFdTZe06YwSltHOh82rjaNtBm5kztYm5xA2WnHILMYZu9moPVIr4AhZA/fsSAuNgQe
	uyj7VJxj/CNk6fz02mnxZ8jvAXjPozDijOiyke+Kc0sLVglQQPcpm+4mNrJ7em1JJcm6fd65P8k
	F2j8Ym/Ufq/p/VTF76zxtUqMjJYOxWIPPPCKqY+0xU11GZb/GyqaV8UI66TUZU8SbIbNZmnUYqD
	sHLdl285IQbSyAe2Zz74cLosWZDs7GSr/PSXToSm0cYZobwjFmJG0nPgubLS4NLvyFMuynWNX+o
	gYNzXuCql5RG8YGnBcvQKnZg5B5i9FwoqhJEDrUNtHUz6zjuT8Ad23sXGDx3fSUX9+xErWT43/7
	MtJy+iJUtRKprVFvBXaq+xjerbcjVG1eytT5qugeW4UQZJPfyxSsBU1yAwI+3YX4fUIg1Edh5pp
	FZtIDpkNQ5AYPyoRoBPBMQo1Sfmk35lT9XLBcrBEVip3uuYPNpJMWg1f8r0Wy9dH7vAwh0aQLLC
	5fp37TgN6vq7sPPcEDrVHfThSc9EoUaIEHl/hk+VEExihPD677DxosZjZ8VCFVDvFOrieg/KcAf
	v6XpMmo5wI5zsLnbCiKwDA14y30h6kTtwjgpnyFJqiiRbNZjSLB6VH+TBQ90z1o=
X-Received: by 2002:a05:620a:2a16:b0:954:4681:7d24 with SMTP id af79cd13be357-9562c8c0c51mr5578453285a.40.1798862464633;
        Fri, 01 Jan 2027 20:01:04 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9525d587ff0sm3120294985a.21.2027.01.01.20.01.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 20:01:04 -0800 (PST)
Date: Fri, 01 Jan 2027 23:00:33 -0500
From: Chase Fiore <chasefiore@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, Jacob Keller <jacob.e.keller@intel.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>, Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Richard Cochran <richardcochran@gmail.com>, intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Message-ID: <20270101230030-igc-extts-00e5c5e0a963@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Subject: [PATCH iwl-net] igc: fix external timestamps on 32-bit kernels

igc_tsync_interrupt() converts an external timestamp to nanoseconds with

  event.timestamp = sec * NSEC_PER_SEC + nsec;

sec is a u32 and NSEC_PER_SEC a long. Where long has 32 bits, the product
is cut to 32 bits before it is stored in the 64-bit timestamp, so user
space gets a time between 0 and 4.3 seconds.

Multiply in 64 bits.

Found by reading the code. Not tested on hardware. On i386 the expression
gives 2601504021 for 1800000000 s and 123456789 ns, and with this change
1800000000123456789. Built for i386 and x86_64 with W=1, without warnings;
on x86_64 the generated code does not change.

Fixes: 87938851b6ef ("igc: enable auxiliary PHC functions for the i225")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Chase Fiore <chasefiore@gmail.com>
---
 drivers/net/ethernet/intel/igc/igc_main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index b0111a3c7..2a478c7ee 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -5648,7 +5648,7 @@ static void igc_tsync_interrupt(struct igc_adapter *adapter)
 		sec  = rd32(IGC_AUXSTMPH0);
 		event.type = PTP_CLOCK_EXTTS;
 		event.index = 0;
-		event.timestamp = sec * NSEC_PER_SEC + nsec;
+		event.timestamp = (u64)sec * NSEC_PER_SEC + nsec;
 		ptp_clock_event(adapter->ptp_clock, &event);
 	}
 
@@ -5657,7 +5657,7 @@ static void igc_tsync_interrupt(struct igc_adapter *adapter)
 		sec  = rd32(IGC_AUXSTMPH1);
 		event.type = PTP_CLOCK_EXTTS;
 		event.index = 1;
-		event.timestamp = sec * NSEC_PER_SEC + nsec;
+		event.timestamp = (u64)sec * NSEC_PER_SEC + nsec;
 		ptp_clock_event(adapter->ptp_clock, &event);
 	}
 }
-- 
2.98.0
