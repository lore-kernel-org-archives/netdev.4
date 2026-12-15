Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307505;
	b=vXTs8kAuqIdBjPJMd22lyjpmex8fVZNs9yDNE7xC2WpWXBsj+D17gtyv8jZyswhKNASa
	 MFWGoC0w4N8QxDvgStXaK0QbPqBzbpfh3u3mFdNsITJ+3XhMdwMobi+OJ0Iof+fGw1gKx
	 mr/sJ2GyEB/FVD9usffC6UfXo/ifeD+BG6U/GkR0B/9jXL9Xx7pygi+KEJMalWw4GASox
	 ueiq3h1DEX5Vxq7mTAkwBAA2g2WUR/cVrvtm12HTrf5VksLtNwOlLMYH2BlD5F0rIrMku
	 DyJ6VLMVYRcZ0kxfuRaIha8zniBkd3OETF5qASgHuW/DzJ9KVexw/nTsh4Tv9TNhyMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
	b=ooHezOfuTVswGxaKQrTu9fXc9XngWQKDAIpaxISEXnw/hX74Wa4j0Tb206SNeRFX0s2u
	 asETpWgpu6B4VQYHl1NkhSyifG2n1bktv6fvNJbSy+BVHG1UoWAKw71Eu9hKwoAgEmaFZ
	 FWdKL/Z3C3YIxPBqxtxzAfH+i7fMbIwO73zvSW1BR6sYA+XpEBwZDdGw5kH5Jrbw9wG2e
	 P2Lo7wi1VGBVOrcCF0hhFhWwrKQhXcUWZWn5lm6H21yF5vpuwtEor3qjkA9qh6BOACFZm
	 +QiaZct8Y2OcJ+3t5UZh2xYaVjjsov8clBIHh9eukyKrQnvmSQfGfSP0rU565PlKKpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aExvSUOq;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84AA606A693
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 04:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E84AA606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aExvSUOq
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso534644eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 20:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307504; x=1797912304; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
        b=aExvSUOqYlKTa3CdL0+y0pRb6HNicM0622ry5du1Qpfj3q67aaIRxI9PzUkwjH5ExH
         2sMGsA5Eyz4GbwDZHzbYUQOJJqd6S/FQQG0hxm69CIIOSxkwqpnRt5QJ/XYq4NZoiXlq
         ZQ1Cu9NyNCmAel1aIiEcx7HQvAjQDTLvd1RVSdqNoZThTZ5oL/caJBDOdX5HTFDKH8qW
         AWZMqJI44wOxDbwVbv1MOXerzGK9oF7yY8g8SUu17mHbH48C3pqwFdOAiCzKZnstwu0i
         PY59K2OZi0ZOUnvbrpXwK06PXqJLU3cKHhLK9ew/bImlIkv7uPtq+UXZKkiOOMv9BSkv
         AogQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307504; x=1797912304;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
        b=XhysPAJwnu685wSl5zKQKrOrmyMZnLdUzY9xXk5qHVB8LNYZsy3R8sQcnPw0G0ZAnp
         2GtFO2wn2eak1j9S6LHahLTaeiAuUWQPpUSgZj8mE8nU3hqIfTgQrouDYn3djVwgnb6s
         NXZDiW/G6/aLVMdK0dVNMAcUNZXhTJyz8FAcUyAV+lZt3LFqMwaYigAwyDegNaN1oeeO
         A7oi3UObmiHlr0j25WDMWU69VUzjSLb1GStEomAy7Rgejb/R5FTiwqtJh6hQ7bX1yGKe
         8gzwfkgxO1DuFBBK54deUPVr5pNieKUnNEimNcIGLMaPKGckOZAcwDaALdnyOVvh8iq/
         9fQQ==
X-Gm-Message-State: AB4q+uFb8bfsBOJYnvk9OSMYbdUnOQeJYWPG9y/rTBpfh+tWLwZyzb6X
	8+3n5Kh/c4GnuGyChn5HCpRTv+f4Kr9BH9JTZorKRBGHQNDYjRrY9GrXTt4q4w==
X-Gm-Gg: AZFdTZcEA9lKu5ML1kO2WFuRBR2g8BSPtXm9Hrc3Za5cu/OlX++67EtMmBwF29IzOFp
	lyNt+8Pa6xdq9Fidf/JOrmd2/ArrQ9zBFgC804cCERzMSU6wfugkZhkvPIRqqNdlU7gZFaRZwBe
	YDqdUTa5msGgywS7o2mwrphsSCB7meZMke4SnlJdWkaM3NOEUUmk7L/CAnp1grl4TvTM4CqMbva
	pZAMvGterxotCtcHBpoBxUyJGad1hMl2CZkqKARP0M4iWTWineHhjTSfltBH2GoDHWn9jgyFvu9
	8T8U3RMtWg03fs0dVu0fP5lfUJaaIa4mQkCXMLydWXWE0Y7TAjpFQKAcCth/wdgn/CJOkNu1zVv
	wGp3eCvLVLYvJ4NNYw/Oj/aRU+ewj4s+fukRuedxdMmWeQAr0Qtj9lyJTEfq3PBiEmpJS9nCqv8
	HNpysKgj+sSk0QE7Cjw5lCbcEk6+sUl2bk/HsEKSiX3bS55nO0U8FDbdIcyUBe5b+FsPzxVOEJd
	QkKGTUJ2zwAWs5t7s+x4EOK7vdSsuJsmb1aiAQs7rhhvtElDG2SsLtZmN0q5FJagDpOWiMa4bDo
	PfpLN3m9
X-Received: by 2002:a05:7300:430b:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-38a40ba9b08mr1117073eec.30.1797307503984;
        Mon, 14 Dec 2026 20:05:03 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm1823932eec.1.2026.12.14.20.05.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:05:02 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v7 02/10] net: au1000: clear all-multicast mode when restoring hash filtering
Date: Mon, 14 Dec 2026 20:04:47 -0800
Message-ID: <20261215040455.33732-3-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215040455.33732-1-f.fainelli@gmail.com>
References: <20261215040455.33732-1-f.fainelli@gmail.com>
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

MAC_PASS_ALL_MULTI remains set after IFF_ALLMULTI is cleared or the
multicast list shrinks below the filter limit. Clear it when programming
the selective multicast hash so unwanted multicast traffic is filtered
again.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index cd25248f4e3a..58bc8e1b539d 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -1042,7 +1042,7 @@ static void au1000_multicast_list(struct net_device *dev)
 					(long *)mc_filter);
 		writel(mc_filter[1], &aup->mac->multi_hash_high);
 		writel(mc_filter[0], &aup->mac->multi_hash_low);
-		reg &= ~MAC_PROMISCUOUS;
+		reg &= ~(MAC_PROMISCUOUS | MAC_PASS_ALL_MULTI);
 		reg |= MAC_HASH_MODE;
 	}
 	writel(reg, &aup->mac->control);
-- 
2.53.0

