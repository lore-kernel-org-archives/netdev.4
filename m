Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410621;
	b=v7RkM4qRhnH5b7Bfm0G87Anw3u5A0qhCFgnIbtUT2SUP5bWdmQ0WPG1Bpvf4tCsIEOFC
	 CUgd7bsLWIIroNFRKtKMnUh7HODcO/NDUPvBqPHIq/pdsPpB0S3zLNEcCOq6yCWLCN3Ce
	 dg0ZgdvIi2WN8LOj56RVPVG2AZaRQAHmx9QdB9wx147b/lm0SvBZhPyGiePnJTwXzae5S
	 1lVmss5OdYKjS23dapm+5HAx9ldjSKa41F9KFiUZP6541ckS/hitouUgsZLcLe26yVnIU
	 gzHYPIe4lOLywbgDEiR0QZ3Caj9nLiSTP1ssIWylXiAdb3yer9soqYW8E9yEKWVAnuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xQSYBRdpVJ7pv4fErT5YRhmibz1TKlB8S1/Xtyxo9jY=;
	b=OLi0yYo6OFcm8/oJkctOu+nRXADqgBuvhvhJew6aLwIUpmoPVE7ITIQ/sOnLIz0HzPj3
	 wbaL7aiEMtYVXjqTBBgO3UPFZsLQXJUIJyCyrau9y8MoRViTOCZo7RIm8BtlLN7clapAz
	 B5DogsmRUfa+PU+1M94CNpnwc+S1mGntE8mmXvwgRRyxtjlvFdAzGsk5R7J4PvIFeHWQc
	 4bertJQVz8/fg0Iadmi9qINerKDa0jTwoUynBRCrplTNO7rxvxfZJj5F173H1dlWYw9+L
	 NqowHZ/YJH+rU12ESbqE7cWpBsTpxZKZGARxguq7Au7YZ6qhgP/wCpx2e2EwRjosuhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PRzOlSe/";
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB289606A686
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 18:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB289606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRzOlSe/
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso1376328a12.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410619; x=1797015419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xQSYBRdpVJ7pv4fErT5YRhmibz1TKlB8S1/Xtyxo9jY=;
        b=PRzOlSe/XsJyoTj1a4Kyqw2GhJJQ0QccYIEql/byKX4URdeMs4sdje8Y/xyf7WD61P
         qNJy5P/zAnTZq3DNYwn0i79LNWAiBR9XEFOJPHLtk62476gTaFRmdw+m3KPN29nDpK8V
         zbuX0J86rfIHwZf2YAwSAShTjzPskFEWsHSnghXc8CIsOHgSaYCRVEa8TPtt7TaTdZA8
         L02M/aJnKGBRZjRaEuV6h3MMpiseh76Q17fc6ALE/UOCMKQZJdWNPdiRmwBNAmMXYsni
         OS5u6LojxwBxIVom6hePcyCPFsIRFxTonDNn/AqRl4o+K7IN4odsPLYiE/Qxd+16mTba
         rchQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410619; x=1797015419;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xQSYBRdpVJ7pv4fErT5YRhmibz1TKlB8S1/Xtyxo9jY=;
        b=bScyNxS1kHQbc6AGBhhKfhBJu6de8FaSqEZLINfWzgjcnbGXPrMk9t8Fj8qGdKu6MT
         Eft4oPpuWXMXS35BLXD5zNWmSpL4v/RKXENy2Cx8X8Y81fUvk9GI/AvjIq6Ua6ZHZJi4
         q+HsLqVrGQJa7laBmcv+fwDVTADQQQND1lmIgPyVfLqSlkx3eMjybFImYQz4mLMDvfaC
         DGhgTWDI/6/29/oHCqRdf1eZgAAx+hNqo48vmraoK/qOibBF7GNwwj0cF4giBIduYT9O
         CM7u+p2gudqgdNl11NG+V4YGBwrjEn+dn6aDXj8vGTRk0BxRw6M1c6xstP8oS315U45i
         qurg==
X-Gm-Message-State: APuU4Z9+Qtys+wXdvu9ihifiXF+TqqPJEm/ga2zd0LD+/dF/j3TnWAIs
	N4kFN//0bXEXrqJk6aCNOeTYKv3Q3munwj+sJ3Gs01CXfxudj/Z3u5PsYGgcDZRT5kQ=
X-Gm-Gg: AZFdTZceRA+cAYRFQMB0mlMJrr+EDxYvw0EBdC//WQ9PJqSu4ERQ0crxi4T/8Kz4wWo
	bFZ2H/yXI89pGhkpo79YnAxNFK7s1x2wJDxKaeGzj6+WkjcPZ7AuQo/VHbb5+p07Z23MIs3VPLl
	bvnecntnIwnXus5XiFQlEuFDjr7H88wFoI8abNXEf45zDs4GgMAU+EHEfkdn5Yca2RC8fmICiLL
	8Q4r2kZmjDcFn3Lzp0gDPLUUsd2AJTXPBmt7zsVo5BjPuK3kTC84KFQYxLsbXwOO0Iu2Ssn7gcj
	+W0kIBywRKQZatf/LPbxjAWt4+0UCa1Ec4eI0S5MfwGlFBQ7Dx1E7VNc34+wt+gfJptSkbdWkB9
	ezQ6GxqICCsqDn9YUrqu1zzlEj/9K0zhVO7q9UGADrztn/XVGEqUFKuS/xtwe7VBKFQh25c+JbX
	S/F/TLMFMwie3/J7TT1Eniyo0oQj3sexw0tv/IkGgt2RJoaRYx26uGg2gTOXCX8qTve0ui5RhS/
	nRDO6o6c0yQsy4euRdcN+u9ZATgb9YwW99jb0tzdZvmCFZSnJDdO2fC/8QaJVsU3gj9ONtuFi3y
	OgIl3LrGFlvC5z0ArekfMaZ3zgJHHOZY1lIjO62mKBHD9AiyuMb5LzctKSY7fXprvl1M0NRid8U
	+U4qOkGNyobRG9BYW
X-Received: by 2002:a05:6402:270d:b0:6b3:f891:c2d4 with SMTP id 4fb4d7f45d1cf-6bcc1c0ce05mr1699073a12.29.1796410619364;
        Fri, 04 Dec 2026 10:56:59 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00d2b2sm1197070a12.35.2026.12.04.10.56.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:56:59 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: netdev@vger.kernel.org
Cc: pavan.chebbi@broadcom.com,
	michael.chan@broadcom.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Magnus Lindholm <linmag7@gmail.com>,
	Benjamin Li <benli@broadcom.com>,
	Matt Carlson <mcarlson@broadcom.com>,
	Jaswinder Singh Rajput <jaswinderrajput@gmail.com>,
	Ivan Vecera <ivecera@redhat.com>,
	Prashant Sreedharan <prashant@broadcom.com>
Subject: [PATCH net 3/6] tg3: unregister the netdevice before releasing its resources
Date: Fri,  4 Dec 2026 19:54:47 +0100
Message-ID: <20261204185640.2332668-4-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204185640.2332668-1-linmag7@gmail.com>
References: <20261204185640.2332668-1-linmag7@gmail.com>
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

Removal releases PTP, firmware and PHY resources while the netdevice can
still be opened. Unregister it first so ndo_stop and outstanding netdev
operations finish while those resources are available.

A driver audit with Codex identified the teardown order. A modified
BCM5718 kernel paused removal before unregister. Concurrent opens and
closes completed before the driver released its resources. This port
uses neither PTP, PHYLIB nor host-loaded firmware, so the resource race
itself was not reproduced. PCI unbind also completed during watchdog
recovery.

With all six patches on a BCM5718, ring_reconfig.py passed channels and
skipped reconfig_tx_stall (no combined channels). Changing ring sizes
resets the PHY on this 5717-class ASIC. The ringparam traffic check
timed out at 1 RX / 31 TX with a nominal five-second startup window.
Peer reachability took 8.7 seconds at that depth in a separate run. TCP
then passed in both directions.

Fixes: 158d7abdae85 ("tg3: Add mdio bus registration")
Fixes: 077f849de42e ("firmware: convert tg3 driver to request_firmware()")
Fixes: 20d14a5d377a ("tg3: move init/deinit from open/close to probe/remove")
Cc: Benjamin Li <benli@broadcom.com>
Cc: Matt Carlson <mcarlson@broadcom.com>
Cc: Jaswinder Singh Rajput <jaswinderrajput@gmail.com>
Cc: Ivan Vecera <ivecera@redhat.com>
Cc: Prashant Sreedharan <prashant@broadcom.com>
Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 drivers/net/ethernet/broadcom/tg3.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/broadcom/tg3.c b/drivers/net/ethernet/broadcom/tg3.c
index 1cd7fc92aa96..d267d1e94322 100644
--- a/drivers/net/ethernet/broadcom/tg3.c
+++ b/drivers/net/ethernet/broadcom/tg3.c
@@ -18195,6 +18195,8 @@ static void tg3_remove_one(struct pci_dev *pdev)
 		tg3_reset_task_stop(tp);
 		rtnl_unlock();
 
+		unregister_netdev(dev);
+
 		tg3_ptp_fini(tp);
 
 		release_firmware(tp->fw);
@@ -18204,7 +18206,6 @@ static void tg3_remove_one(struct pci_dev *pdev)
 			tg3_mdio_fini(tp);
 		}
 
-		unregister_netdev(dev);
 		if (tp->aperegs) {
 			iounmap(tp->aperegs);
 			tp->aperegs = NULL;
-- 
2.43.0

