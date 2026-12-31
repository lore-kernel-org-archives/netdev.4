Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798758572;
	b=pcR0esXogDk9V0mbvAGk/RZYVikl/GEHtlTU88DjDRg2Hsn9k7pvx77VJE6yaQxajnMy
	 +yiN2gs7l+vgOBWhb6kS1EghddmYKvpHFS95QIfod+d8tBMamaiT7iUIio8WPGap+jZ/9
	 VZK+yedxhV8EUFXB7Yflr24Cc0nV2WL4Fnt3kRge5UB/XLfpXCbnwm9GKM132HLRRJOtZ
	 RXYyEuATEGoVe4u9asoBgRemUR8Z6TkYttYOV1SF2J0OnATyZc/baVofbNV0ur9xCmkVt
	 5ce8rF1eKpyZNoRhEwDocIR0VB8585xnXLwVx9WyQaob9eFNvrd26Wlcedm7+CJl42Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798758572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pkBkVrNXmF+gKP7ORCsGafOxyD1+aM4oFjRDP6mJL40=;
	b=4np3SdRnEMrPbJ79ZdiIsv9/aK5XkIaVNWfONbX3IXBTkfuPhf2swVMFqIXUFLU/M6wg
	 c6Tic/GFotxF00Jnr2eddRMWS3h+BiRcLNGj3cllb65twHpwr9870vZKZyoW7KaAYgUhQ
	 NOu8MKYc04yrQpgq4Dg2JTb/muyn83cWy0Z7fsymNF9UFGmNheAkzmImCkC25y9wgyjAo
	 3gKVFmg8qHwxA+Dk27wGptEeI0SC/pPszvwbWbyqvE80v61vHTjEMvrrIdU8LOnR+vKSI
	 pFSzQsU7xIrd6kVO1eYP46ZSYwThb1RbJkGPaTdzfst0PR4iOMxZqh6jkrsPc6o3QFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L2PIyLpE;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBCF606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 23:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BBCF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L2PIyLpE
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso51512395e9.2
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 15:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798758570; x=1799363370; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pkBkVrNXmF+gKP7ORCsGafOxyD1+aM4oFjRDP6mJL40=;
        b=L2PIyLpEXvN7VF+Y+YCCvZGW8N67HwhdLKOWIpnyEsDMp2QdlNN9iYgRtYmBHiSwcx
         9az+8VXQ5Oa0D9t947glfXXFeJsbX8Z/+F8kckuwIhHq0j9tPm2xnkC3IE6rEOCP6SQS
         /9lcEVe+Mt0sjuaqxPN6Ox9nyIBdiQUDwwsIa+8ARnqRCVwb7ZjlQPm17xsWcrAnMEGn
         4yqrNxk7P+tCv4GBAUn9g3x9507O1Kv2THR0HHkCsBUMXQ4az0Em5ng2dXI9/Ntg5HOG
         L0JX20P22Cg60ldW4lUklJsiSDpNQbGrtJkl8XHoeLyHFPVsftgG7t6OL+K/pjZxsQvH
         wiXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798758570; x=1799363370;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pkBkVrNXmF+gKP7ORCsGafOxyD1+aM4oFjRDP6mJL40=;
        b=PzXDp3YJ+yLFDrj3ltj6RRaLL5ZXSJ6/9wm5UBb/hM6+PNMToQz18qmmXvLX7YQPbU
         w35wNTHMKFhAKBN+16MBFNed2fjxGfqONGBt+CgZVZ0gt0kRd81SbiaXJp95FTeVrxty
         hAkScC9rgYbbbBEqjl55lD9oGr1tsM6GyHWcorYS7AtBji1OxIbgTC+rpwd2X/y6iZBM
         +6GNFqcSHGbuad8Ggo9TFdII/PcNKly/RQDzPTQ2xYyY/ZLLYg7qqwwCCufQQdbzm+Ib
         IRlFlCsZ5CnqW+dCDYUivyElrmkg+xe1XQfNZfAJY1+MY+PchhCJq5IzH5PbtUe3tBng
         DNtw==
X-Forwarded-Encrypted: i=1; AL+hErFysi6WJAuuBmFS9GgJa2RyGexe1ZgGfTz1i9ThWUg+olpqYxVB6LuNAcPXUPrYJlhFpNWcBzQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnBNC6mmSmNCr3I0EtBOmuFeoL3rEkcWfif5S/ewDJ9FWMjbKZ
	OeBd/PV8Gzm4KbXMImMjXMtJ4gGhfYkR+ju4uu3sjGxdMroqLBfE3qyq
X-Gm-Gg: AZFdTZdnNv0bVIiHYhtx1NbyGK4qLXmsB9O2zcsOWX+BCNZ55FTeLJfxCdNL1kqcId+
	vgbeYDY0EtIUyFMMsmYnIRmsykCbyi6FZfMjhskjgh6i9ItCqS2aguzdNIPfqcSNxlWSL123Bib
	NT6Jy+MFIpQ7i0SUdXXpdINjaxuflwWaAyguHbgBWA7fuITCn/8E+vaupwATQvbEEsZjUoSWPR+
	TTirhBLu3BXGkmfHQgSey4U0hxPcI6ZHLzkT3HFDMPtdFfIz7c8txssU1YYBfmsq/9OlK35jjxs
	b2xpLUgHQw1rnudl0IbbXezsL+6Wh5GNk8WMcZ/gfQVq6wl1BeyWuAsiZ5T59azerrRVyuWk2IE
	Tx2GJ6iMUhQ2IpTgYkwF6n5eOserXbM2azSLYA8myZSUCqmYimklG6T7fLDq8e+n0BBAis+jN1v
	NtczH1yS+JPGaEOXb9UF4pIYYqiS3e9A48s8flyA4s19Gnt1XBdaCdmSurvMCaY2+jr6fGf2bne
	cijskLvZ/EfDeQK0tkY0CocNniGUEbc1cVe8Lqg6OOcPxpTChfojWWMU3d2SlVbGGw5Gg06wAgm
	O5voKNDB2g69v0tYpYiHrVvDRC8YKDdkaLkmpykRaduByZHjoYd6Q6mwpmkdPR3+Zu0Y7Q==
X-Received: by 2002:a05:600c:34d3:b0:4bd:c114:f2a6 with SMTP id 5b1f17b1804b1-4bdcf8cc1a8mr474011245e9.16.1798758569789;
        Thu, 31 Dec 2026 15:09:29 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm624581555e9.1.2026.12.31.15.09.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:09:28 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Shannon Nelson <sln@onemain.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Subject: [PATCH iwl-net] ixgbe: do not handle VF IPsec requests without IPsec support
Date: Fri,  1 Jan 2027 02:07:22 +0300
Message-ID: <20261231230849.516139-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adapter->ipsec is NULL if the security engine is disabled in the device
or if its tables could not be allocated. The VF SA requests do not check
that, so a trusted VF can crash the PF by sending IXGBE_VF_IPSEC_DEL.

Reject the requests in this case.

Found by Sashiko. Compile tested only.

Fixes: eda0333ac293 ("ixgbe: add VF IPsec management")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
How to test: send IXGBE_VF_IPSEC_DEL from a trusted VF with adapter->ipsec == NULL

 drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
index bd397b3d7dea..a1ffb4530f17 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
@@ -883,7 +883,7 @@ int ixgbe_ipsec_vf_add_sa(struct ixgbe_adapter *adapter, u32 *msgbuf, u32 vf)
 	int err;
 
 	sam = (struct sa_mbx_msg *)(&msgbuf[1]);
-	if (!adapter->vfinfo[vf].trusted ||
+	if (!ipsec || !adapter->vfinfo[vf].trusted ||
 	    !(adapter->flags2 & IXGBE_FLAG2_VF_IPSEC_ENABLED)) {
 		e_warn(drv, "VF %d attempted to add an IPsec SA\n", vf);
 		err = -EACCES;
@@ -988,7 +988,7 @@ int ixgbe_ipsec_vf_del_sa(struct ixgbe_adapter *adapter, u32 *msgbuf, u32 vf)
 	u32 pfsa = msgbuf[1];
 	u16 sa_idx;
 
-	if (!adapter->vfinfo[vf].trusted) {
+	if (!ipsec || !adapter->vfinfo[vf].trusted) {
 		e_err(drv, "vf %d attempted to delete an SA\n", vf);
 		return -EPERM;
 	}
-- 
2.43.0

