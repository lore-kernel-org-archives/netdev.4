Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796554897;
	b=0C/EM1htI6uo7OTP7D8LhAwHRlV79IKrxkRBOSbqePTDAlZs0M4ceKEVRUedF+mOdFN5
	 XNrL4DTp8s6MAgVDU4MfsFFUnrwgGkw/YelgX5dmXlehF3d5Ttvk94t3xq8Y69TemftLB
	 5fV4Acl9n/3NHSlTUVcMEeczTNBTKxYGgE/JAYSJVYj/RB0mRzqn7XODA/RD0LyFbTHXj
	 Cy8mNjMSLEIHrJGdB4gdLXQv/79J/g9287pZaP9ygY9tIrTlTdr8u2rdOJBmX0BaWQItG
	 B8xvgFopjVHjLpqFXhytxigwfy5FYUlnlwpiNIBTCeXcrTdzQu2OJhtKrQEHGXp5xvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XXF+O+bl0K/Gb2jXgxxACIfxN0FwCYp8+iC/fhnqAk4=;
	b=ZirbGHG+H+61yGb1SnDTyTCTX1qPR29vybTb+KZ1u1nRztCO6VwR2UkHmPglTgKFTCS6
	 7Ql8f23qhNSLYagae6BMoktadUFUojpQFApDfdRfnu0doL3cyvTBHeQ+7z+oGDidnkDUd
	 Lrkx/1X5ZO532jS/PihREF78pNYInzI1jYJiNBB+ht5lHMvBXkOP6knfK7m/t9reh5N/t
	 JZVKB4+/JMvnsMY8b5a4q2fhqWrx5hHehs54uBDwIGX6OrZN7EQvwS1xgQtlTRpiyoOAV
	 LYyMq4x8zPcAhLsWbGSOWf7nl8rbph7Irk+0hpcz+7VOIXNZkjsT4WH19eUmVRgAcgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xn+yJVeN;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C117606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 11:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C117606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xn+yJVeN
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso1683630a12.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 03:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796554896; x=1797159696; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXF+O+bl0K/Gb2jXgxxACIfxN0FwCYp8+iC/fhnqAk4=;
        b=Xn+yJVeNmcdUMBs9fZom7tzePYq1ZDRfVpts69r0C4prQsCiI8RWlhCxf9E87qLT30
         dqv53iiYPmUD7JlTj8zbYwSyzwiTJqJwMHKeFWb86RtYJkV70gPIpgs1miNaW0cH72XB
         pjjN4MkmtEEgMoBmnxOQlOLGUYIBd9D3G64wPmaURlovqR9HeHw2k9PKZwnvcOwpV85T
         mO6s1shffNmgcC9MdayYN9HMThxrqdhCW1H/e2i1Ex6/LTTBr87NMNmpLeg1Mq16d0bu
         ZENubRw6zvioIaNVHc3zPfH2vrVHvnXaE7D6y8uu9ToFpaZC2n0oOYj1hqi3g7V+g0h2
         JrEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796554896; x=1797159696;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XXF+O+bl0K/Gb2jXgxxACIfxN0FwCYp8+iC/fhnqAk4=;
        b=FLIaluZtW0e4epTGm6mZmwNknFmiF9FkGQm3lpedV0OlgUGU8kCSN/UEbgIUxUkB6T
         GnKvLna06TgeeJul5EYTwOzHI6voM6CgFO9P9rUYaXb+Lkl+s0eN0EpzS7a3P1B4vpjA
         5ez8S9C/CrCgrzOR7/K/uuWct0dvIE66AASQR3GrtmPQVxdp5BIMy+tyetBB8Qtwvqdy
         A8gwKbS6NSBagli+bj66eP0QZsiOnxKeDm+XIY01XMlug5i3V+VqPCpuUZmGmqV6gZBw
         FVHeVwRs4JSYGVhOYbKcebsKEqBFZg52/Sf18haNMg7hpdFhdYy4qHxpejLezVkV6kS8
         jl5g==
X-Gm-Message-State: AB4q+uH1za+Lxxu8m6zMS06CjNpU5U1IVo/w0KFkeaekiEYRilAhaeTP
	8WrVxANjCSnEQZ5ElL/1AbiHDGmkRWSI/k0MlT+SL3F568HB/RIw4iXUm6FdEcLR
X-Gm-Gg: AZFdTZfSi0SJdEx94EIIGOYOmhX6WfWijZlbzV4c8KN+UqB/p4WpsihP9w5aGRwp6dX
	UIQP66GHXtLtIy6Ar9CsFhGybPFCWFO/+sMNf0c8caG0qpEzJB8H4lttn9Tf3OXuF92ba82PZZI
	ZDEKTP2gwYegMYGWAhB4SmcpXiVtwsdJj90s5OEzBcuifclVDYlWCViBKDLUM181YmKFnpPcYAS
	ebIF0YkT+N4spsAifaSlbhii235+80AGUrPrqbLUTo2EKhWSqQFWjuJ8jihEXOdaH7PpV8IJH66
	aARTsnR9Om+hW20YwzG8CyfnnMCEyJrgUhJLMXUJ7x+U9dZJvH9K58nekoUYAURSoca1AzuDC7C
	UopXmN/4qsYnXoAUSTULE/jlrdb+7RDo/Mn/zF248PBvif0FDEY/+cUeaJfnUwtt7Qkm9FYtl4s
	BlUgu/G8AxzC1GbQ8eKKq55cdEJCIjibYvd3+eKnDrHP0zRQw0ebjUjvgZNHDMj/dg1isr5sNDT
	RRzoQ4F5QGcyRSfzJtudCgrd7CE13ziLk7PT3JHAz1AmvayJYMWkdGxXJuDM77XHrGm+w0zK6tf
	KAro5cD+OIx2K1iiLHD2Zo0LLSN61eblyPRSgHFlXZxYIpO4I808HOv++hhFUrUIDLfKcmeRaE/
	8
X-Received: by 2002:a17:90b:1d45:b0:3b3:ff66:4097 with SMTP id 98e67ed59e1d1-3b5e0652b31mr6724945a91.26.1796554896266;
        Sun, 06 Dec 2026 03:01:36 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76a0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc37998sm12326040a91.10.2026.12.06.03.01.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:01:36 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Jian Shen <shenjian15@huawei.com>,
	Jijie Shao <shaojijie@huawei.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Zhangfei Gao <zhangfei.gao@linaro.org>,
	Dongpo Li <lidongpo@hisilicon.com>
Subject: [PATCH net v2 2/4] net: hix5hd2_gmac: linearize skb if too many frags
Date: Sun,  6 Dec 2026 19:00:30 +0800
Message-ID: <20261206110034.4094717-3-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206110034.4094717-1-mmyangfl@gmail.com>
References: <20261206110034.4094717-1-mmyangfl@gmail.com>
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

Hardware supports at most SG_MAX_SKB_FRAGS fragments. Ask the core to
linearize it if there are too many fragments.

Fixes: e5222b1c3f21 ("net: hix5hd2_gmac: add tx scatter-gather feature")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/ethernet/hisilicon/hix5hd2_gmac.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
index 46386a0954a2..4aa5cb559d38 100644
--- a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
+++ b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
@@ -907,12 +907,25 @@ static void hix5hd2_net_timeout(struct net_device *dev, unsigned int txqueue)
 	schedule_work(&priv->tx_timeout_task);
 }
 
+static netdev_features_t
+hix5hd2_net_features_check(struct sk_buff *skb, struct net_device *dev,
+			   netdev_features_t features)
+{
+#if (MAX_SKB_FRAGS > SG_MAX_SKB_FRAGS)
+	if (skb_shinfo(skb)->nr_frags > SG_MAX_SKB_FRAGS)
+		features &= ~NETIF_F_SG;
+#endif
+
+	return features;
+}
+
 static const struct net_device_ops hix5hd2_netdev_ops = {
 	.ndo_open		= hix5hd2_net_open,
 	.ndo_stop		= hix5hd2_net_close,
 	.ndo_start_xmit		= hix5hd2_net_xmit,
 	.ndo_tx_timeout		= hix5hd2_net_timeout,
 	.ndo_set_mac_address	= hix5hd2_net_set_mac_address,
+	.ndo_features_check	= hix5hd2_net_features_check,
 };
 
 static const struct ethtool_ops hix5hd2_ethtools_ops = {
-- 
2.53.0

