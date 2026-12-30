Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598448;
	b=zBG/38l+Ak3llKl4KgRNEOsKuAKbL5hved0Ux+d+pxpZdDGxbSEV72mjJcGIge79AKtG
	 CGc0bz3cg0y61Ih3v+Vw7oNUwVJ9jkVwGFhsiYzOqyBdp/WbpaVBPkIdWFZ5a404Yicgi
	 LsItWlAK9koVcAae+1G2nFy5Hw7gKCxAQAP1lpjG3aXb9fILhjCDywwH0rzB3rMQ9/z4I
	 FNApEm01ssSwowc74YFJK2lFmdvGjYkYPkRDUEUeRu3U8nKYpneuhLMwoueKSecpKA0eM
	 ukiMP8hIxxKbVm//sVhQjIPfY+8IzmRMvXkFfCXTI2bseukUrumlhLLtNbz2l2fnbHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=msUpFdwLm19ipCcm4HxosA/5RzgjoyWST4w1Sm0ULw0=;
	b=2ZzsSZTWzU8lkevu65xgkXYCxblk/ImiIGG8Zy2RjirVFy6pmR1LgQwsCoylAP+G48aN
	 mpPsFWfwUNCq7G/eAAiLP9bslfQXHzulZ6rF9zn5XKQf0mliSh0vUChBKs76VNCmypZRa
	 aERLMNSAPSJ4F9Mds7tD9wEr1aGuNrbboIxXhhV1a2oL2RBovNzUW+hDH/xbmAY2fgskA
	 7Gp/vAMIl6SYMVtGpkW7U+LmKEcVJ4Klmha1UOBXT7TL+uGO1y/xqnaaZhg1qBX3e15hm
	 pPPtpY5SX7NvGGk56WRPTn+1JEzHLizpcdDgcJ2SKFJREP2B+3P6y55soXbTca/eWLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9IzG0T2;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED18D606A688
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 02:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED18D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9IzG0T2
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38adaf3b69aso7296295eec.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 18:40:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798598447; x=1799203247; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=msUpFdwLm19ipCcm4HxosA/5RzgjoyWST4w1Sm0ULw0=;
        b=X9IzG0T2eDt5i9ZlKZJCDDbU11eRmsYhx7IpLG8QKiS2N72QOuww4CNH+kqEoi5/D1
         6orGAxrDfKc3Lpm4LLmERiCKGd+VZK8TM/SdJ/6GQr63z0v56tCci5fEA4zupdGto3kv
         OVKGs/b1cyIAdW1tmcRBK9tpP2Krnh99FiohpXMqo9PihmMpQbdvgD6pe0ihUQwEcl1f
         /agEGS9mAek/YQ1nFlFMEsXdWaZgCB2YXQGm1Yt+PFA27auE350vWJ/AjpDrmdKP23YE
         VuuxX+1m+RkFn05cqSG/hVn7F5iblRnebj7/zUgLlwTWT/HJo3DoBLvsWqii05RojE68
         fv3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798598447; x=1799203247;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=msUpFdwLm19ipCcm4HxosA/5RzgjoyWST4w1Sm0ULw0=;
        b=afN9aYtvaX5JHWWgSwnQpe7dylZd5bfg6xdJp9iQapJJ+6+Yy5yQUgC1yt5qwrtRmw
         YoLTs7L75+TJEq1Lp3fcgW1Sz+rfrLDfq5X98Ol5j6KWGs5Nl+RM4/xNIa9xiZLIN0dT
         ll9chpB0djmYAq1B6oh/42zU6mImertgXtW4fPApsBbAB8YY2wtnMUi3Kw9zCK5pyEkS
         T6DY9Zl9MI/79m/0k7UrXvjra4kvpwlmKTGRHKRmOKPcHbLYKZbeuSc61YDWeCmZfi8K
         i1U8c8spPyaFirOh/XPMxXFHAINmS3NOmbwLr2DYswe1uY1decOJT7Sba8ODAn+K0lqz
         jNRQ==
X-Gm-Message-State: AB4q+uF5ra7P/U8cooYTy9eJ/RUVpumQfFSY8O0KWYE7pcaUhqLzA8AL
	QnGC5msy3fZZYTKYOPkLefeCVYWJSd9IF95Lopf6jvfvq7YBJ6dZEecr
X-Gm-Gg: AZFdTZdO7TefjJfZSw8QP8w70YDA3evySW583IQxtxDieUvqvo0YBwprPJQ34zca7HK
	wV12TOjobPcp/doMecSw9SgGyUZoXoXYyLGXZj6KN5CXarStBCXbbsOWLAeBj5R/+7euIgzEXl4
	KlAJzYT1ehGs9OdsXlbgTuYHdibj4ZelnpG+XiRR2xW9ioP7uYhd2HmA61XcQ+OcrVVqHil5NDu
	zUXd9yWwFSPoNHLVafUPpjwU3afTPxGWdvu772ZfKuV2jSx3s6q1qSFBzLRX0S3aV2sPcES/xbP
	TLTKYJYIXZC30PwMCqRedisfxCKly6Ed3ipnMqJJ99VRQ7y867CZPkCUGiGfSD8v0Fa5WMPp/sF
	QaCGJjDBRJAchAfSpVYsz19lIF8BQg9QCjW1/Pu2uEmKzP9RqY2VGDWvlcJhoA8FzvD2KrQ+BK3
	Tt6sHIaFERfqzIqRnnZAWAkTm/Hr6p4CKkGldtkmUFNzDsHZt3h1rJ/XYNlOILI70UAZjZkbiGU
	kNU+woe0Pc16dbVYlck7m8li9/6M73WwetIRDMX1GFEDGf+5IaoFHmmvfajrQw3NDf9ipzESY9m
	zZmFH6HC2pg0acX29wKLSQdGsrCPJUEjYIuCoHA9aazBjJt44NDeGHmLrt7IC243AGS5A4kEjFS
	kSe/tmpkdiFq172kGP9dg6EYg90wWpUsh5vDcaiT1lO574ipVrGhop9UnKUIad4Tsp+Z5WxO6+C
	V0Eeisiz/3LUK37rpPbxiNJv381oQ/emaUZWn8HB+1YO3pmgnF4qy5wSrgR5I=
X-Received: by 2002:a05:7300:3082:b0:38d:ee1:4198 with SMTP id 5a478bee46e88-38d0ee1461bmr34058721eec.22.1798598446971;
        Tue, 29 Dec 2026 18:40:46 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm76313170eec.16.2026.12.29.18.40.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:40:46 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Vivien Didelot <vivien.didelot@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>
Cc: netdev@vger.kernel.org
Subject: [PATCH net v2 1/3] net: dsa: mv88e6xxx: use the default CPU port as the CPU destination
Date: Tue, 29 Dec 2026 18:40:40 -0800
Message-ID: <20261230024042.78631-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230024042.78631-1-rosenp@gmail.com>
References: <20261230024042.78631-1-rosenp@gmail.com>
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

The ingress and egress monitor destinations and, on most families, the
CPU destination for trapped frames are configured switch wide.
mv88e6xxx_setup_upstream_port() programs them for every port that is its
own upstream port, and since dsa_upstream_port() returns the port itself
for a CPU port, every CPU port does so. With several CPU ports, the last
one set up wins.

On the Turris Omnia, whose 88E6176 has CPU ports 5 and 6, DSA assigns
all user ports to port 5 and only brings up its conduit, but trapped
frames such as IGMP/MLD reports and STP BPDUs are sent to port 6. If
its conduit is down, they are dropped.

Only program the switch wide destinations from the CPU port that the
user ports use by default. Nothing changes with a single CPU port. The
6393X family has a CPU destination per port, which was already right, so
only its monitor destinations are affected.

Reported for the Turris Omnia in OpenWrt, and reproduced on a Linksys
WRT3200ACM (88E6352, CPU ports 5 and 6) running 6.18 with this driver
change backported. With the conduit of port 6 down, 0 of 20 IGMP reports
sent to a user port are received without this change, and 20 of 20 with
it. With that conduit up, all are received either way.

Link: https://github.com/openwrt/openwrt/issues/12366
Fixes: 0ea54ddaaa88 ("net: dsa: mv88e6xxx: setup global upstream port")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/dsa/mv88e6xxx/chip.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/mv88e6xxx/chip.c b/drivers/net/dsa/mv88e6xxx/chip.c
index 2af7ae7ecd46..0b0d6d570bc5 100644
--- a/drivers/net/dsa/mv88e6xxx/chip.c
+++ b/drivers/net/dsa/mv88e6xxx/chip.c
@@ -3348,7 +3348,14 @@ static int mv88e6xxx_setup_upstream_port(struct mv88e6xxx_chip *chip, int port)
 			return err;
 	}
 
-	if (port == upstream_port) {
+	/* The ingress and egress monitor destinations and, on most families,
+	 * the CPU destination for trapped frames are switch wide. Every CPU
+	 * port is its own upstream port, so with several of them, initialize
+	 * these from the default one only, rather than from whichever is set
+	 * up last. The 6393X family uses the per port CPU destination set
+	 * above.
+	 */
+	if (port == upstream_port && port == dsa_switch_upstream_port(ds)) {
 		if (chip->info->ops->set_cpu_port) {
 			err = chip->info->ops->set_cpu_port(chip,
 							    upstream_port);
-- 
2.98.0

