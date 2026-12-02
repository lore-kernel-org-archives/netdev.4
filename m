Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251809;
	b=KEVxH6bMuSX1o4b9NoIlbhqoLRiCmu9q9vYC5pJa7/HzcZtV80hlOrgIgcb9CUwsZ27m
	 Aa054rj2inqPf1smp6QuGeeXZ8A1GdvubPf5wUAjt6bymGky0ycwBAkn284Px76U9jL1X
	 GCUI16ZareXjw6jxrQa/UrscHAQ4UXELsTXMroSPyWQQSJ07LTWkhLtoPWnPyd2TtuJcT
	 cIMe19R7y6PjwqXH8eS4Cp60MfovYAnvlNWR9Q5xgX57lnyhPYiwA+ddjHmucvMM1wo4H
	 fGKIRSBKgav28pq/TyEkrdcXfOAi6u0yboDnAnJUY0eSZ3vGmeuiW4uFfJjIjetYjLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
	b=2v3Cd8dTwmSBQcmnI/t8NBJLr0ho15sW6/AS27075pVZ2JeEEMtg61bWsjJUX3IzlAtO
	 4Xdtt4RRtLsasWkuj088FXRKXW2JG7a9AaOEXB3FUDyd66PnBQn4DsjSQ6dzCjfu5kEhS
	 ZD8mude6+S/lIdqU/l8aBZkZo8xyGwjbM9uuT7VnKjvqiVaS4gLbP3pdMLrOyU262qw6t
	 mgu47fuvg2rtvG3i0o0U8Mn7Au5T+3sGeVrWZTGTxeN7WQUCZIQo+D1tNPyHOzs9x/wt0
	 W2wf6L7SeSHiWajEfQfymoGVr3qRurT0GQ6gpuJi8EFuoNwmATPbiA/1WK6xCpF9WZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t76hpPXo;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6686E606A69E
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 22:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6686E606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t76hpPXo
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b563e32936so9308346c88.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 14:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796251808; x=1796856608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
        b=t76hpPXoT/xSHngcYD7PZEtBbm/7FHyccgsoKjv8Lm5j6AuiDXJCRSdF78/JdVuMQx
         T6Xk7EkSO7MYLIHEb5Y6PtRHOz7HflwVuAP9sJKt97XtV2yEAnMK4hYmeJBvdmw/dbwH
         8dx/ti1yuveBwNimriYJaKSMwdZ35Ya3uuGiYteUZGnhLczKzVEUDLDRGpS49mkW8Km6
         Y23YqhTqxjn+89Q49VBjV/Jm/4UgFD+tSRB7PpCE6y5sJ4e1I0wkM8MFkVKo2RieU/HO
         4s2TloQXR9v9y4oV5RVa4YjFZQAyBnxUVHz+xoeHX1PoW3axUPH+5w4kLcGRlo8XXCth
         FeqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251808; x=1796856608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
        b=PXKDP0Rr2rV1ydKQakN9NstO635KMokMM5QW7XYbBD+ZNpF42tJNzeQh6/cdhE+DUD
         tdoR77Do9WJg2rJiSrEKES9N/5D7KG7yHqb8iJ5sycCqYDD3CwBmlh3pge/44U3lMx7Z
         WejERj82elVVhruqBFuVooYWE9ZXaDZ8BmeBe5FSvsoQG/zdy7ciKOb4ISt1XGFxDutL
         TGybVqLqTSfVJZahEUZAOoO2iq6I7JtFMwpOOQkc2vL13zPdLf+4MwwHu0G9JbUWbxP8
         +QoSeUpY9oO3gDiX6st12eXBA3OtSUFxOdFee/akZYbovXSbu0wU+9oiPDmmU0uDVX1/
         /f2Q==
X-Gm-Message-State: APuU4Z9ubT9klCLGsdNYhJyx5fJpXiC9kT+Ett9vxzWL/N3KxR4dkEh+
	eeg+2OgjT+i59OuuvFykiKNBGwtvyCNMRl8R6mRODQeOeNCnqZN81rcOIf6hxQ==
X-Gm-Gg: AZFdTZeyZhB/rlWGmS3QHHv5FJOTRaNNz+9nP+vQQgDcCggT2V7awufL/jzXEeT9XK6
	XCZMYbI9AnXpTcxVldDAiwg+xHa5/jABWXupdTS1O+G3dbyOT04qnPqGSsgJIb3ZZZfsg+qahNs
	YV4hSKu52eclzxcpLPyC+NdSKi3UpXtwSLUB1bZa1eOQ89fjTUf90tw8N80gOBXgQqNqL1UR+2z
	Y3UatfrAZsJHUI4dO22iYFAqlnwiMplnNMILsuNvl4nMCQ1YYOjaTfSroL1raInZU54RDU9h676
	VhzrPWEWu41hMtB2ChLk6f1qRsZNGrllq7MTnNVNeg3uKs7Trr5QmWidNbOcqQvNbB2Bac/vi+X
	G7HaZYZICvN9lBmZX6PfOkZGgPLqF4xR5UvytD87x6BdEKO6IGW60eFjO23xWVswfwOB+MxEX5c
	YNn33sW/KDQjL0lQbFvCb0RudgAl33TONijKDSw6Bta1Lb87s8jUk5edaIUcA8OE8cLaX3f5vDw
	rIJM5hK83W3IZx0PXnYRAnDU2rZrykF818hY+m0YY4+f7MLAxYHfiNEc0xN1vfawzEmOuXdPeqB
	LyVzjA76/shaAZ2RAvLV0cIMRx+p/8E4gvdSZoDkKgeHXPyagg==
X-Received: by 2002:a05:7022:3c0d:b0:1b5:39fb:c684 with SMTP id a92af1059eb24-1b556936838mr33575061c88.37.1796251808360;
        Wed, 02 Dec 2026 14:50:08 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88:d294:66ff:fe95:a98e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm151770048c88.14.2026.12.02.14.50.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:50:07 -0800 (PST)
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
Subject: [PATCH net v5 02/10] net: au1000: clear all-multicast mode when restoring hash filtering
Date: Wed,  2 Dec 2026 14:49:49 -0800
Message-ID: <20261202224957.3043478-3-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202224957.3043478-1-f.fainelli@gmail.com>
References: <20261202224957.3043478-1-f.fainelli@gmail.com>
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

