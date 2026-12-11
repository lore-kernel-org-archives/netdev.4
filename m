Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025073;
	b=Hcf+gAZNRdRuHQZNNcOMQmNmnJSqUkeRshMMw0KI4PtOiFZ1f979lBHKiKu64uADg1/z
	 D/tJgQ9LNeMiMssPWbwxbIDJyRYDGRxO6AeurAIerVfLQm5niuao2ZkHrWAsqs5IOyv9Q
	 YX6H6POn0bNf7Ra274gS2qf/sUxMMcA99s4aK5QbHy8r+OL+t00/3HI6TCIo6teF0oZ/Q
	 9QSB9vgFPdsfEfJb0zDhzUkTWz3bgl3bjiOhoXQSZer4PKzxCP1PW5WiGLQWzegvk6K4b
	 Mwk6eLDleFiky66WLzxDY/VK7aO7IZS7h8viJtxSi2dqJVHxI/vsv4AFadyYs03P9Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uVN7R8NRvf3jvhswKrdRTQxs32Lss9CsaLz9MwBFY9s=;
	b=oG0BPchmmoXMSsqjLhxT5QBy9T2w18Mavf8FtlhXzDEI0xioQ8oiwmx91YrCHezvYGAf
	 N48iWvXxMUx1CZ/dvz79jJD0TUfn0TyUHKS8l08+UmOOGUfcQterVHgGBKJulnnhQsZHg
	 9sJc8U/NSdCzTVNYbQijuPZiv0tTr3Ssg1rUHZnuKJVuf6sbRaJWSZ1FfiSTpN1PguApL
	 7twQwU2+cjKKfckrCnic+FHNRivqwXnlBlauSbjqLHOOVMqRisudCp5syw7xwabu8C/C7
	 amk4C9MZFvx90LhYfvMJypfNX7cZYpXlYBKAhGb1kFsmeKIRcV4UAmT1nvAnwS07sMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ILKdRk2i;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8375606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8375606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ILKdRk2i
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b413997581so766575a91.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797025072; x=1797629872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uVN7R8NRvf3jvhswKrdRTQxs32Lss9CsaLz9MwBFY9s=;
        b=ILKdRk2i6gkM9CyblC/y4PShgOUdlbfLsp2WcM+CdX+Dh5Txlwk9Rj0kxfDnShDIg4
         LDcMoGjU/UVnw8C1kI/aryMm7XdFLhtf9G9N/YrkwZJvuZ1HAllcgW/WfbjA3r36gDVV
         /mc6+uGaOlLN4UM/i+ap6HEKI8vaqkdds59j5raRyt9a5Pvu0Q2cqyUsV7YNb9ehIMm2
         W4ITtPLZgETsKsNB41ClRDtF0ze0Tj4FWSLhDkRtyX/KuaSdGVqF93N14YN8LSTGFAbz
         SzlLK9lW10bfmuorA17QoydOJihkspf+aTMUehYu1sIziudnGZEfBACqPHQa7P8uCEDA
         /7+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025072; x=1797629872;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uVN7R8NRvf3jvhswKrdRTQxs32Lss9CsaLz9MwBFY9s=;
        b=Q9gcmCDNYfsrrPPma79fatJykyyeY0l/I16eS0ZnUardesRAiAanA0EgZpvl5dVi/S
         lJnkyA+c2bgBZK+rCNMRcsKb3oAy/Lts4Z7bvJMeNRY5Fzkr5GULdHV2W6kDsSuBqpzR
         kYxU4ovyyplpY2pyTxkp8OpW74MABW83/r9YwhKe5McS+RxGVsUlqdlcQzo9g4DJ83ER
         /Z6FexfP2C0m4BZZtjp4clGtyX98ti90pwJG5hfhbRJUMaQRxvAlzR1NdQU2Oatkdch4
         N7QcARBNEuq9LisnytdBE5JLfYiuFhrhCKqNPNHv4RIqXCaLYotR53F7ydu96eYgYu83
         W8pQ==
X-Gm-Message-State: AB4q+uEwYQ/WSurg1MENIjv7Rj1gMjOMiv69GPzOzLN//kziYRYtoOrO
	KQ3XLuvl4fvo5Y2g7RyWtnM5Vs5NLMCbv5t8dqVR1yBG3EX1uGWyj92qLwXQAw==
X-Gm-Gg: AZFdTZeLJV8BQQXsIgOOhKs6VsstqABflYC1309yrTVhkrQPnkVg33QE9ai+g+hnb0J
	yszPdbo+PG2w2eMhfdMWKECvF5ZOoM86hibuvrvy/0p+ZBQpen4CAskmsM/bMnAVg7j8ujcESKK
	V9bCJh0/iFG/K7DoXZyLYfJ1zKjIYuDEE5DuCvuU+YdXuvZlIjpxAfFNN2LCNvVDTLzg0G/39il
	812uE1YRLk6lG5FSH6nqZrR9QlxbvPCIx6CS6BGbAOw+uA12Kf3UTYug1Y9N2XXXBU9A8srZWx2
	oFNdd60cUBusNT8gG3CYDE6evUXaTODHSeEUH1oX3uDjaZRQ43QQTIhua8SAmVvJR03mQeA4m58
	nWB1NW+Ul+8bp/IyN0wXFsHlCk25Hh/4ZmedqewPUHt0HSi/15qTWsShCzn1ruW9HSkFyoEx5+v
	z5QGJTpUXJ062QbZBh2cTpe2BCnNB8+rAdRuAH5QXHP05W9Ya55at2fEOZRP4JDcwn6wutm5JjK
	X7YEtd+2W6DO/Y34BEf8jL3LNKgTnJ6RDcL5VyE0wQ5KF9YRTVEeh8anKcZ77HQUODKWFXCJgqO
	ZGw0AzMtG6I5rZVD75BYV8h2yBXqI7XvI6y0OtE8HTdt2sOcNd2lrNX2
X-Received: by 2002:a17:90b:1a82:b0:3b3:cde6:d8d3 with SMTP id 98e67ed59e1d1-3b8ba821c44mr3081805a91.38.1797025071934;
        Fri, 11 Dec 2026 13:37:51 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c5c0bsm5346969a91.16.2026.12.11.13.37.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:37:51 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v7 2/6] net: dsa: motorcomm: Do not block hairpins on standalone ports
Date: Sat, 12 Dec 2026 05:37:20 +0800
Message-ID: <20261211213729.1433287-3-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211213729.1433287-1-mmyangfl@gmail.com>
References: <20261211213729.1433287-1-mmyangfl@gmail.com>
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
index c96512faeca2..6e57c9262c68 100644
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

