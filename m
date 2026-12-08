Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732695;
	b=ZIG0dK7noFCKPcQ3uzdUOUugBZ8MSOMA6/ltmgfVglikiLovNdTjXoofIY0/VrhAZB2O
	 Z8d+dbTHJONuvtsZJKqwoKv+zZaSThAEw40Rt/W/lQUvIgy41/dsCDtqN/lddYtVimyY/
	 eDv/d+WaQaDmrZTukHAtZPrHCkYHUmPRELeeUSDkg++PCDxs1MsaYG8xiRWYPhJqJqHSq
	 0+8QRwnKQ01b0pQuZmhScmRpPYXLKg8frstkYi329QdPK6qChmaLJBumR882umjz5NisM
	 n9bnfloE9DLRGFjeO7GcDJghAxBhywFw1za3BbjPafg+O3eny0dhQM2b2yNlvxtGwUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732695;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0B/27Ol68g99zhU9tK8c5FxNwa09QD6nkpYDDr7wB38=;
	b=n7yFGl5llkEvg/eNhHFQxwK7gcDhse9PUvH9y7UFyD2MoAKnjX/pgKilFc+2kHekUS7B
	 bYvCKGzVt/KdX+pt7ujU3xIyYXT66rDo/j/pu65CcEGz8L4YXKIOR3+ROFKEJsglOVPv9
	 xAKXElmdEzYepG2bgasOzmFOIZaaLJg10nIGZa9J9rGNOANscYeH8uKkV5PhpgvlGXFaP
	 eck5j0+TGcVZYrcuGvpVClDnAk/sGWRWddC17zFxZiVQrRIuPLOxmGNyXqIQUvtoOs0Wf
	 FMUWrQbyZl9noqqItsvoYABa4gXZqhf7HaMOvlVbmyykGG6l4Vv43WjMpP0OcmMXL3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=j8ZaqkpZ;
	arc=none smtp.remote-ip=43.163.128.54
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.54])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A7EF606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A7EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=j8ZaqkpZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796732692; bh=0B/27Ol68g99zhU9tK8c5FxNwa09QD6nkpYDDr7wB38=;
	h=From:To:Cc:Subject:Date;
	b=j8ZaqkpZ5PCVPgbyWX2CWlME8TCohx63RUKrYB1AYv3oN/+Xzbn7LI0gQqjT8K8vM
	 Wt9yh12KZbaXrmMxXt3yeBNK5B9VVNPtj/EFwRUCEsOPJWOgB7NhbnDk0YDOOBpTFE
	 eS/Vm42Vt2kz4KM6LXfXCs99PiYdRvajgdRXwjAg=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 62D0240A; Tue, 08 Dec 2026 20:24:45 +0800
X-QQ-mid: xmsmtpt1796732685t8q0278ze
Message-ID: <tencent_17089CC2B99FE8CE57580A21C0C7A2B1B60A@qq.com>
X-QQ-XMAILINFO: N6IfSeM/PG+tiidgtKxf9KNStk/5eF70+inIWBLrSZGZvOXk2odw4+EAiufX7Q
	 iC+7R1EhVTddqDSMPkxOFQdTC/INjpQWFZIrOhPzJHF8zNrqwixh5/Rvg3Mfv57kC05VEIHDd5g3
	 GZaWG5UBo6FfuRDy0CrvqaCg36mNUvPP1gmsBsYMkLeEtJ4Rqcu/pk1RWphsWPcAi4uON19pZDMv
	 9ziuY5UksKeylgi1enx0ZWjMcaImHZKKKdpyNxEV3LlLPRcjr1sQ2ysqXvC4vk0yGWfmuBfLKhga
	 1z47Njb/yryU3AiLKJZUaEF2McJjHhb/HisOUZnwxH3z6WIcPXEo8A+Sq/GJ2ghrH9ewJLAHB7no
	 I2k/a9rd6/0uJpwUSxeNWkoxNzZmyRDy+ln6TL74I+8RYLW9ukpK70H9uIAQ8ZlZ7I9N5GpdXJD5
	 cf9dGmZPoWOxYdfaCGHXxjwVbCMcTjLW3eWcqY7gobBrXu8Mf2O9OGPDizMHT3Erq33ceiniWIzW
	 G2J1BDePXhFX/8ciyhOSbUagXkN9RTxG8V/6i+3wTeMIMequv+anmVTwWRMTyDa9ZkzJcH6lX6+a
	 T+g2tw5l99piXFhX3og0jrv/IZtr+tu5m8p6nfSRnVBqFflijpteA2T1sSC+rrqA5S01Ru7dxDQ5
	 5qK6U/8J1PGNjzjDSl/gnrb5aEnmYmlJqILHkWpkNQ8NqqF1wdsNqt+PokNCAzXGLe3g5VlWYnkL
	 OKv91ik2rXZffmBOyxMox2I0B/vPpD4fCvz3CnAvdaLDLHZeaeGhyDwei7qxHYrbUMCOd1As/yG6
	 jjrrxnrD6A8zCHToY90D+GlxnxgYuj2otlnVRzERUYaC23UtFZUlWE8ItA8oLv6a0Pnw4Cp4hp/M
	 pHIgSXcLeMK/mAJV9I3y7ZJ7Lj6A1VKaW8sMcP/ulOlfL2g1a9aUGKeQIbhjhCxcQHQ0xmAeccfi
	 oB7+XC9iJc7A+y4vBxThluuUH4r+NN5/qqHTN8xTV6y2Opb39Q/GVwtKVdV6r0Uyr37YfryUns1T
	 E6MBT3GDhGdNY8Q8FRdIpor1iRaHtOBek9tzCvYvnm2xXcpKj75EosTg+tTzojYUHkNo3B83rLoy
	 EH5mthJSA3OaVwz8inXkB2IlZd7lijALQkJtSht+kXxiJVBC8=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Jingyi Sun <1045704958@qq.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Horatiu Vultur <horatiu.vultur@microchip.com>,
	Richard Cochran <richardcochran@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: phy: micrel: avoid 32-bit truncation in lan8841_rxtstamp()
Date: Tue,  8 Dec 2026 20:24:43 +0800
X-OQ-MSGID: <20261208122444.39999-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

In lan8841_rxtstamp(), ts.tv_sec is a 64-bit time64_t loaded from
ptp_priv->seconds (s64), which tracks the LAN8841's 48-bit hardware LTC
seconds counter. When combining the upper seconds with the 2-bit seconds
field from ts_header, ktime_set() masks ts.tv_sec with ~(GENMASK(1, 0)).

Because GENMASK() produces an unsigned long, on 32-bit kernels
~(GENMASK(1, 0)) evaluates to 0xfffffffcUL and zero-extends to
0x00000000fffffffcULL when promoted to 64-bit, silently clearing bits
32..63 of ts.tv_sec. This corrupts RX hardware timestamps on 32-bit
kernels whenever the 48-bit LTC seconds exceed U32_MAX, or when the
wrap-around adjustment at ts.tv_sec == 0 subtracts 4 to -4 (yielding
0xffffffff instead of -1).

Observed on QEMU ARM32 by invoking lan8841_rxtstamp() on a PTPv2 L2
frame: ptp_priv->seconds = 0x100000004 with ts_header >> 30 == 1
produced tv_sec = 5 instead of 4294967301, and ptp_priv->seconds = 0
with ts_header >> 30 == 3 produced tv_sec = 4294967295 instead of -1.

Use GENMASK_ULL(1, 0) so the negated mask preserves the upper 32 bits of
ts.tv_sec on 32-bit kernels.

Fixes: cc7554954848 ("net: micrel: Change to receive timestamp in the frame for lan8841")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 drivers/net/phy/micrel.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/phy/micrel.c b/drivers/net/phy/micrel.c
index ac3a12d0e088..b35bdaa2f0cd 100644
--- a/drivers/net/phy/micrel.c
+++ b/drivers/net/phy/micrel.c
@@ -5322,7 +5322,7 @@ static bool lan8841_rxtstamp(struct mii_timestamper *mii_ts,
 		ts.tv_sec += 1;
 
 	shhwtstamps->hwtstamp =
-		ktime_set((ts.tv_sec & ~(GENMASK(1, 0))) | ts_header >> 30,
+		ktime_set((ts.tv_sec & ~(GENMASK_ULL(1, 0))) | ts_header >> 30,
 			  ts_header & GENMASK(29, 0));
 	header->reserved2 = 0;
 
-- 
2.43.0

