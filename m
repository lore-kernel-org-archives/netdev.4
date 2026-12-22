Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961539;
	b=FeWeCW3ia30K1zQMYQPtht/rq3hP5Q82Ou3ZCD6RKgdtRJWyx3avFXBaxCjCzS3QFDaD
	 Jhwd//37H6USbfDK4IdEZUW1EdKuaVlEBM21GBef8XPVUh11JzXLe98oIhzA6ARj/N/aJ
	 EMOygxWBg45E66qCjruNqL9v975/qDid4SSMe28n8JlIKJpGL+7te5CNf227UYxGZYmqs
	 4t9rXUi56E99e3IWbHS/OgamLBWwCL7dqhyZOoj/w3BlbJKZaJanTY3s0MPNNkwxEO5xB
	 RVeGbhHniVcsLVyr3eGjjxFv3NnOlMI997lFky7rJqB4PMiwW+U9IrbS6T8tXcXkaug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
	b=DbcOSAn0IPyDoBjLHRJcEONCSorSNOu/z4aJk67xLir2pnavbeFQ1HX2GWDsmBHw1CYx
	 KOclpCE5DVjRxsSbpbozfXmPYlc3waz0BXH5lQuV34t5zgwHqZ1t3uyMz3pajPI6aKyz+
	 6a273ViVrBT4kyfmnkDjLKqTwohH8AMAWil4fiL+WPt+f9/klvbDH50EEC0QOkm/n9skx
	 dsmXpLkxPrP+Wjoa3sdEy/jIBaYZ2XhUyGEtFfRQFWt/YuRdWHUkydomBe+9t10395Wfj
	 dkbo21MXx6oZSdbkIAUI12gNQ4r5iJiwph+msOfez2yUmiuTnKilcic7TeUcTpFpbnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6Dx3Xru;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE87E606A693
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE87E606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6Dx3Xru
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so724131c88.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:45:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961538; x=1798566338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
        b=w6Dx3Xrupwfyd9fX+FtJrl0iaOYNvLldaVuqHasL14BolAxST/RRwl5ZwOow8IrO6i
         hwePRU0Oae7jeJI9NoDTJ5g5XFUcavNONEcGOCaJ8fzAS3Q3er7DnmIYCauNMqnlApuY
         5My42Pp1lBEkR3NsUhpqbqJhXGI1U5V6yOaA8Y/76YMO4b5JEVMfBJ9fEeA35sGm0GQp
         VPxj29ccfQb8JZ/fWAEbTEZ2oBFKr8JkuzuP1rJRsKpsRll474F1K0vKJftMAFxNSwDm
         FIVwIJjMS1st8Fs6Z1OmLGTPfZqozA9C6GWf94WvuIOWtwDQ6YSQtfekGY1ZATATIuEl
         6IXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961538; x=1798566338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
        b=rnWsbDxPgm37o/WffXnYpOMuhFKJAG2r1UdmZK7cGB8vg7NCqF2JBqLB8R/47XP/3H
         83nIYL48m31efw1Lk1nawrWzx+KXaA5rGYEGHAuUFC1H4QWzirjT9X3PwfbGKwvCC1J/
         7dJ5SK5ogu3YEbI7NMbQIKKTAZmO1KkPVOSfgPAUWxOJb2DYIKgxv4ZmAupJQ20Yz0Ra
         S1Na62jSTpAGiFnaLSvyX7hu7es9kRgNIBa7uH0Y2U6V1Kb9y/chRJEOE0Ni7t4LaZjO
         SYeN09E9owHcVoRCN4b9xrTKwh5hGXvfS5HnureCI0VlDn5/M7J6T1H85XSgQlHZOU6z
         Pidg==
X-Gm-Message-State: AB4q+uH611NNuwtdFMAhwU4xuys2sYRrOg1sOzmiFRW59fb/o0lINmGa
	FqTeEaqdLjdid/w/lpT1UIS3cQ+Iwcis92NRjTTXmRkocfUtkGlMtKQqiuoi7Q==
X-Gm-Gg: AZFdTZeL4j8XmgtgY8/AN7YQ0vfQKU4kxE0Z68FbfQ8AR76AHiR+mqNlWaP6Bc4OXC5
	TLoUai4VMalkUD0uZYftHEXfZjJaXjBr/i2RpcImoNUGG+mP5PVbsoIcb5Hkbf5ax36tHvCmCzO
	6k30NCbj08QskHKp4/RH+V936K7iE0JGZeatSNB1cwMAowiXtZ9V7IZEfb3erRgUXs+qgCdB/iZ
	wSImiReoQyFjYGPZcjgYU58LbiOkTAZutdmK0Jsitnbv/kbWz0HZuTDGzlffOeSkApU+1O5XrSz
	sAKiieLz7amBt2/kEYaNLNEkHDZuc5Lb4TYgmgF/TUbmkO/49ORSuTCGOpU6bbdQ9k2WELzJc5+
	M41ustMYGLLVkr1blYvEBhRQ21OeIpDGlagQ69+zKgxwf6geCyKpjdIeaNwK+vSVpXi77ZW+E2L
	LbDi2g9+5djEwC8vJ0SnUKWxsatJkdhuCUoVaIihFGG9BDHTk+JYGcBzdi3oEzP+c199R6RfuX9
	Qw7a7H01qoA25pVE2Q32zzz8Dsc4M0lMVv1kCl+hd1W6gvWf1DUM9xPM938cHAjGIlHn1hSr9yr
	QB6NK1HwoLWlCGGqLhy+cC676iQkhw==
X-Received: by 2002:a05:701b:464e:20b0:1bb:388e:31bc with SMTP id a92af1059eb24-1c9b40ec13amr2240634c88.1.1797961537685;
        Tue, 22 Dec 2026 09:45:37 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.45.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:45:35 -0800 (PST)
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
Subject: [PATCH net v8 02/12] net: au1000: clear all-multicast mode when restoring hash filtering
Date: Tue, 22 Dec 2026 09:41:23 -0800
Message-ID: <20261222174133.2885567-3-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222174133.2885567-1-f.fainelli@gmail.com>
References: <20261222174133.2885567-1-f.fainelli@gmail.com>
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

