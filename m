Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798239061;
	b=MetPUcTI9/BTbqc68kTPWBdJwo+CS281l8M+JjmYeHXDXDFS1RG6jDxMFeURa3f1To22
	 ZcdlJhnl8EcAyjV7A9nIaMvfmdAwid40KOfJ16P0tU1MqR1BCRs8KnkeAvOResTGCaZBm
	 dg14Z5JoOy+yw6HqIQS+gWKRHnPDXs2FYeaG1HPSMw4VwF/9nhj2zZBCC5n3H6Bwm23Rq
	 NVXKbq9z31ltw81+bbbPo5m7FZnMNHGwAYtKhpl/zlh1WSp46TTx2WqmNelIdWcwr7NPQ
	 xWWLbJha1GWfXE+anLnkt0WQL0bLIMu5d6dngE9HBgkdQCDPDXhyG/Z5ye5BKl2vT9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798239061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2v5YipSjlreKSKj5rlIUB3mJIEuOKZUgqx9CLqXfj3s=;
	b=gygc51ZsaSvd3/75QxkptESunfWirRWeI7IeB0b9FsnYxqPj9YL+ayK07sv4OLDSfNoR
	 QiPOtUN01lzdNCy+YCqbw3k+QoR+utyzaUMOQ3SDLpQYV5sHCgC8bVPw3j2+f51fiZxg3
	 tcLZ5Uvr4rOT5TgWjJmOINhW6qfatMF7RnFUEtbwshgZwOlC93ibbJVwnEYQyJUZBOp0o
	 NX2diz4Vs7knn+y28ua5OKtFdQ5J4FaGhGFJufm5LTIMVX3/pZuumBO3Q1axdxCokg774
	 9BXtc+Y9OwPsDYtCzposm0FIps8hi5hTntVr2PAn7cWOjQTKZLGMI9j/7pYSlnGQNWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tAg0ytt1;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBCF606A32C
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 22:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDBCF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tAg0ytt1
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bba3b1ef79so2240617a91.2
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 14:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798239060; x=1798843860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2v5YipSjlreKSKj5rlIUB3mJIEuOKZUgqx9CLqXfj3s=;
        b=tAg0ytt1ckcuohClLdVC6Bw0DDGDUOcLKhe18BvSMuYDkgIj0Avp9NEZwETHYpQsdt
         CgAb6lB/sJ8lbnjOaOqUd+vC6ndxaRlZPJRCt0rOOIA5eCiBSzp8fhq6m7QIvSeElSq2
         hlQXFEYuuVNJ2yMuoB1SZJFQFe05SUy7WyZAck+KgD0EVY2WLXe/rx1KgxLsyEy8LzID
         XDWHUtxyp1AD9YupTf6zws4yU1WwbPDYtit03E6jWS2DaSNST/t/8niDAazgYbGJFRer
         TAe2j7YhwhCKslB++M0B5MoXIEQ+X/fB+ZLMfK3WeXIWODsWeMz9pkduiWx4gQzt0Da5
         +ApQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798239060; x=1798843860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2v5YipSjlreKSKj5rlIUB3mJIEuOKZUgqx9CLqXfj3s=;
        b=PZ/KRzmF3cRI/TVbIKOIbNZBusWouuiYzA+MT1cfm3aNWeiXdlqC16HQH8plTOdhNe
         1Ufsk2R99pbK1wMaSni+Sj8z0Dn54Ju8fiv2PAIULpuX2AOIpjAsHDPxE1DU2hYA0ipV
         iKxhCoKaVCrDyBJoR1IC7Lxb2nw8AdSuvIy8FYTTQdUYglhQpniHQXzlcB9MVXStamkQ
         iaWYWbeygbksXb3835NHQ5iHm51lJyciuyCLjfAn4h9fZmTlP/vmc7jUT7zBCBKR5OgH
         u5HhVv8mgkLgb8Zm0pj2na+6MWoNaocUeeHzZ9CvKzQ/xQ6jrC1+0HGilVyIOJ3goy4t
         bsoQ==
X-Gm-Message-State: AB4q+uEB21QNmQRNtrUjg/A9Epxik8g6egk2Uo5hp/JsX2kfZRBlMAMf
	GuaWCBPdQG0MuVeTAQbPMIq7UahA5JpDPOOYpsSmpv+2nRPXG4OU7T+q
X-Gm-Gg: AZFdTZdSYGjBMPswOBAK1NnHD5w7MXklAvqbbRy4zD164vaiCNLwGqLYBqKqKU87tkE
	SlLtA0S5X9nvlVdE6rvMIu1/73RZot1CLvBlmDsIopY0UfxZYc56Vophw7DtEndMzo+ien/A511
	nUKB+2pozXquScQrIg98ThLR3pD3Fof7vflEdQekyL1i2GXpfDfdRDyvOquQUI9tmdiOwEz/UZ9
	VD5EOp3US/hJY3dzgTWPrGXvXQidvXe6pK/85i2MXfTHntsLCdV2JuAgoD3oHJYYhz496bjXUlW
	CbrjWe3bAgdWbkiKO34sSITmwGcnD8L12r+swDOUShfcUs9aBxkzMQ4SLVzMd9ygn5Agh95YaLo
	imuxw8gWKzIkCuyu1n7UMycyKqFdgE2ToNzpcZj1qWCp6wOUmU1dWqFbbyKktyws37cB5+gkZy7
	iD9nM/QFb7RTT2LX3wlCXzIPxNT19soX/FBwKGzITf5PmL2tknYDzlNX2fndbmHW7aIdZ9ppLbF
	NF4tUEp4fiWDtnaxP+ez9BMOgj4muouKgcGYELx2j3TvUt4UlbHJB0okG4Eqm85NS3zt2YL83u6
	LvalKKJ4CDKVdHKPA15qKL/9yKIDQHaKclbAtuYaRj01y+r3sMXSsdoDprCeXKoTdXSBJ9MU7tD
	MswxSBpKgsBvwFi0qTNflruOQ6IKgu7dbrpC7iFGTfVaqmFmml7YlA+osYdc7m4ncelQNOkk6aG
	viMMbr2N1MCx+qfmPlkMhK3eSxblch6aVcv1QYF0J97tXvOKasUOC0/MRSdZU=
X-Received: by 2002:a17:90a:e70f:b0:3b9:b95a:8d09 with SMTP id 98e67ed59e1d1-3bbbb44e517mr10054579a91.16.1798239060153;
        Fri, 25 Dec 2026 14:51:00 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm18517192a91.13.2026.12.25.14.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 14:50:58 -0800 (PST)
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
Subject: [PATCH net 1/3] net: dsa: mv88e6xxx: use the default CPU port as the CPU destination
Date: Fri, 25 Dec 2026 14:50:28 -0800
Message-ID: <20261225225030.435296-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225225030.435296-1-rosenp@gmail.com>
References: <20261225225030.435296-1-rosenp@gmail.com>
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

The CPU destination for trapped frames and the ingress and egress
monitor destinations are switch wide. mv88e6xxx_setup_upstream_port()
programs them for every port that is its own upstream port, and since
dsa_upstream_port() returns the port itself for a CPU port, every CPU
port does so. With several CPU ports, the last one set up wins.

On the Turris Omnia, whose 88E6176 has CPU ports 5 and 6, DSA assigns
all user ports to port 5 and only brings up its conduit, but trapped
frames such as IGMP/MLD reports and STP BPDUs are sent to port 6. If
its conduit is down, they are dropped.

Only program the switch wide destinations from the CPU port that the
user ports use by default. Nothing changes with a single CPU port.

Reported for the Turris Omnia in OpenWrt, and reproduced on a Linksys
WRT3200ACM (88E6352, CPU ports 5 and 6) running 6.18 with this driver
change backported. With the conduit of port 6 down, 0 of 20 IGMP reports
sent to a user port are received without this change, and 20 of 20 with
it. With that conduit up, all are received either way.

Fixes: 0ea54ddaaa88 ("net: dsa: mv88e6xxx: setup global upstream port")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/dsa/mv88e6xxx/chip.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/mv88e6xxx/chip.c b/drivers/net/dsa/mv88e6xxx/chip.c
index 2af7ae7ecd46..d7c645723114 100644
--- a/drivers/net/dsa/mv88e6xxx/chip.c
+++ b/drivers/net/dsa/mv88e6xxx/chip.c
@@ -3348,7 +3348,12 @@ static int mv88e6xxx_setup_upstream_port(struct mv88e6xxx_chip *chip, int port)
 			return err;
 	}
 
-	if (port == upstream_port) {
+	/* Trapped and mirrored frames go to a single, switch wide
+	 * destination. Every CPU port is its own upstream port, so with
+	 * several of them, only program the one the user ports use by
+	 * default rather than whichever CPU port is set up last.
+	 */
+	if (port == upstream_port && port == dsa_switch_upstream_port(ds)) {
 		if (chip->info->ops->set_cpu_port) {
 			err = chip->info->ops->set_cpu_port(chip,
 							    upstream_port);
-- 
2.98.0

