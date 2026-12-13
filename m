Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155121;
	b=UzcmkqyPzXBy5szUmen3mM9roh4TRpwHRC01trFAKTlGMZ52n8HAjChWCIMRyu5p0wEg
	 BV62T5LudnFaCXFEtkYl1VS6o28vsX3ajsh61Jpe3N4gfMDCoY9ACKuSJOiN4IuzoNzlS
	 i2J5XT2+Qfx4xQTOiguEGYvSZzFIrABxI9RnMm4ePtlyOPqQuhAgLLDPVJyjk4ERnh8mn
	 riOzAUFlZAVOK4XC7omon5zdUXS6VHmIzGTEvGrytCgrCzPWclMIIYMOsC7UrJLRyY9rM
	 NhLZAlRNGH+V8kVmL98gBuV2MRAdoi7h+ZRhAhEGgLVQ0z7NTpHox2hYmodDc7IYiOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BttKzIsmJkmXlYtnR4MU/EiIkjcxAtQf+j5S4v0Y5w4=;
	b=CqQl0P9o7A87EO37UUjDKJPwC+AeSDJ00/fxsKmkfux/82Vct9ySWwaBEWdohjImxOA9
	 gPq1d5eA514iW2BibUboVaWfjhyDdK7Oau7IcDB/1hTSLI8Q3C5DSr7YYl7wgJ93C4gcl
	 JMgsLo1PxJUcYqAb3d011Hiu+MCqssjwjYzBWAZWDgbg+rF8gtWQcH8AoSFOZMWXQaZe8
	 o/jB8jlnLUEGCb0hfqiv3PcGR7V8JQpd5ZPpEvLCgPyd0lSlv7f5DvcEWq3ih5awwnvPc
	 FH1IGn7242E3ThsS59sNmE4eL1y2VbVMp3I5qGW2WdBYsveM0crJK/WpeAcQF7HMuiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syWM7wXT;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C38606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 09:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C38606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syWM7wXT
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so1180175a91.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 01:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797155121; x=1797759921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BttKzIsmJkmXlYtnR4MU/EiIkjcxAtQf+j5S4v0Y5w4=;
        b=syWM7wXTR2H2zPt/4vLBdWO9x3JbcfKGG5hDY+Og5lO2GrNtnnHb1+ofRBdQp37rrc
         rXUd68rHb5LM4EWi/i+arNbzCq1U3Nig1F9uAowIlaEMyxCoWp2syNeP4FNtGbKrj8RX
         KHX23LhCjeC2RcIPY/vO4tZVknHU97DaRZ/KeUTDLle8taMJ4GT13wXBZ98Di6iEtTkW
         WpUHSZZAkpNfZL/QYPA0uGOaLRrg8Q/farV4x1gwmCacdg8oaVKR+NfJLSuMqCQB/rkE
         C4A1Iv+ibUkOWm7d+z6tW4mZPZxtDuskWH9jAxDN7SdNVUZ9IB0PCVH7qlTjnBxHs3g7
         eO7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797155121; x=1797759921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BttKzIsmJkmXlYtnR4MU/EiIkjcxAtQf+j5S4v0Y5w4=;
        b=0DRGfdneuM9a51mocrcq47UbiZ4l2eis/7I4E8h+amXBlLH7cepVek33Avo8FMv/bX
         zXvA+ilIiBkpfx7g1w47QA67zH+L9MSh3EV0Wklg1hdq2nFPL+nYO6u7gwxcRhv2vbkG
         sNc1tdw5jY7APvue5h5AYQ7Ra1VzC+V5EXBsCMcdeggKbDakUmlKrNQHg4CWh3n3Vb2z
         YcFhX23MDZofJV5rs9Bnh4VRCIdMsxnUKwEvwxQIVq/tYgaoSUtw9iVmvLWMPBchP+Ao
         tXLdmmUQ2AQLbtmILiFOPhL4i9y7E/LnsSF/3O3yk7ZTY3nQdl6NRexfKa/FwEtzVidF
         vYgw==
X-Gm-Message-State: AB4q+uGlVWYnVJUUn8gfP2DSQ649wXPNcYk04tNu0EJ+f++8E7JVf3d9
	Nm4aksdxwjboGwUpOq/M2RjdUDZKBrNhXhGW53J4nOZGZcfYXHtD+Vy7n37GDA==
X-Gm-Gg: AZFdTZeIE2TqTWivI8T67AxtrFZ+nhcbNMh3mgpWajttfV1PXkhZCDhAB4qa6VfVDH3
	/f4rZzw+SwIEnOnDYUtQnxeB8LZilioPDRFjXwZfXVH2MspDMX4Y5pMhLjri79hlbwZXVLL2gwf
	HMVI8SgercP25KMoyVdb36PJxULj+S4cEsbzf6shQRI3irfV+6Vjr5xzwjiyf7Mg5Z7teoV0Tv1
	rKzTEj+myZ5Zlv4X/88qh0wVMGW4g6Xw4HrTzAaNY4Z65Gp2f84o1LKsS7bbgbP9BoXjppRdycH
	asSsT6W4FnVK+6ck5G+bWtd5l3Octw9L4IsiioHCO15RrFHPaS2A6XX0IQ+VOGKpScTfM9voDRZ
	kSS9HdSPaPFIVQAa4YrtgPKqaGOA5Spj7vaczJTteoS6Qw36aA8ozQoz+iiwCE/3MSSw1lbhcso
	gGn99ylUO0qLz5zAbnrOsdy+hlz1TEwD8vz08D4F+lvN5/T2WDuoNd1mZ8jxI5Vd6V7Br5IBowK
	cTELx2cuk7dPQnBnmSvYOthknE9pADqn+jlhJ1R1Nq3NWCFkz1afz7h+Cly+zWair18dXnmxkPY
	bef5JzLpmgKbOHHKvsuGR7YfBIlg5ekXMqyzQ9imQr+VVMlYTBGteZbr
X-Received: by 2002:a17:90b:4a92:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3b8ea034c9emr2259224a91.55.1797155120687;
        Sun, 13 Dec 2026 01:45:20 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm11482150a91.6.2026.12.13.01.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:45:20 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v8 3/6] net: dsa: motorcomm: Do not block hairpins on standalone ports
Date: Sun, 13 Dec 2026 17:44:36 +0800
Message-ID: <20261213094446.1963274-4-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213094446.1963274-1-mmyangfl@gmail.com>
References: <20261213094446.1963274-1-mmyangfl@gmail.com>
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

Port isolation takes after REDIR judgment. An ACL rule redirected to
itself on a standalone port was blocked before.

Lift that block despite rare usage.

Fixes: 8eb9e7520b17 ("net: dsa: yt921x: Add ACL support")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/chip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index 544464a89fc4..a8b85005a430 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1261,7 +1261,7 @@ static int yt921x_userport_standalone(struct yt921x_priv *priv, int port)
 	u32 ctrl;
 	int res;
 
-	ctrl = ~dsa_cpu_ports(ds);
+	ctrl = ~(dsa_cpu_ports(ds) | BIT(port));
 	res = yt921x_reg_write(priv, YT921X_PORTn_ISOLATION(port), ctrl);
 	if (res)
 		return res;
-- 
2.53.0

