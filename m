Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017377;
	b=i+nyPCdvfWCLjg1hzUAx3jR3X3/Gisr2HX+uEbmxjmdCwhva1zqXETPx0l7UaSxJpLxj
	 FyVlu97CXEo2eHVpx8v62Vu/DuQZiq03kOoY+1P5ld5TFb9siZMFFXYXJ7hv6QtsBRYvU
	 4qt5Lg8C18V3XzJTSgbMER0wFFfLALHIKGFeKp5+ur2u1WcYU9yrbuW/1WnLxXzCpAVaS
	 BR6mDH2sU+5XJsDl6F3mtcajyFB5gCbbBEWXqLejQOe0vPde+NuwP2gZRESG6BZa2XEe4
	 69DOQNHWsTBW6DDplEtR5L9oMS+eJVkTuZhVgtpJ1cBpqzDOshZ1sBhtonr1gusa92g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID:In-Reply-To:References:User-Agent:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=oYcyLRIiKEOEOYazghzKjr5creg8RLYU6TFFgzvagTw=;
	b=XnY8gcYo2sjKYHKoeu5vfuhA3GswbqOGmZz0U6EjhaEY19DV56wjQY/bFu+o/1de9c7L
	 fay2IQP0gfSi+79MQTwOUEXM3U0S0zMH4zcao901NO6bRjQ25h2cNhzp0rvcrwgO0rT2+
	 +0a/S6gJy/nNPWlInVhYoBnCXQcQyqe5LLcl4oO4qYfbVLE/hHWPdBcn8+DBWzH8zzAQL
	 1JeS505nHHBreF0Avyh6Qv9lurkyvaHJ38WCzPYmSrg211Ty8ILwx+0mnxtK4JvFWlIwX
	 QrOnPcoNE2QisL9mKECTHSGE1m/1f+GN6lwKq9b9+n0ofzyRYUBY/U8egwrxhijbcgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCA6c9Um;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7765606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 19:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7765606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCA6c9Um
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b2382bf051so732867b3a.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:29:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797017376; x=1797622176; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:user-agent
         :references:in-reply-to:message-id:date:cc:to:from:subject:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=oYcyLRIiKEOEOYazghzKjr5creg8RLYU6TFFgzvagTw=;
        b=HCA6c9UmaLNqzApXUrBFUDooLlb0RVDotzYXn5fnnQM30I3eKHt52O+0F7TRBS77V/
         78g2Mrk4G3mutR/r40JyteIdgNZHpRj6Msh0C4vGIlW1FvhV5g56gZPVPWkjPJFdm/mC
         K/Wcw2HGlcMYw8U1kE1EZ04qyBdWk7sxIDG2Uddt6KuVpJqVvBwNcpUncQFZ4SICR6yt
         kfxzU6RPlSahGNsFiPlrpgrE0kuRu3aiVLerY4hCRvOyHixUu2v9/S7mUVJYz8RVSWqm
         u2Bk4iTyuNp5uO7RfB2M4w6Ka+BlH7LWEtC7aKW4egRLpQJ9LNGKz+pSPfzniT7RQ4rD
         RRuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017376; x=1797622176;
        h=content-transfer-encoding:content-type:mime-version:user-agent
         :references:in-reply-to:message-id:date:cc:to:from:subject:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oYcyLRIiKEOEOYazghzKjr5creg8RLYU6TFFgzvagTw=;
        b=k5e+G90QQ2bNAeWXQfpdaemYtd7XMEFH8kLABTBRh0+S/G0EmCpzJxNqEmYsm4jhDB
         9fpcnoyAh132amHfcsrDt/SNWx9EmLRZyGbxLHdHTZtJqa3fT/0akAWqvmE1Mt/10faz
         wXYJdsGijlPz5SVScLPDfPiUAFzi/4iAm1HhNZJWbcLFaCmOf/vTcK8qez/q4Mn9R4Cs
         EkWXCVJ9sI76V7HIPSUe/UhToz21hmr+PtX1Wmj0XU55C6D6/CHCGHnJx1CseKHAq9oe
         oYON7KgA3KksFMgH/+Y29wGH4lXUANWV4fxEbYLe7X9oMf93ldGln4D4hDKRY8vxzXs4
         bRgA==
X-Gm-Message-State: AB4q+uHNFfFnDizquqdjWdlwb8+QNwREK2bhV1ypTMoTJiMWiGr7IUq0
	vUgkIIJmOa5rudMDFRN5wbYuvcOlPXGWbXGPu7X+DDdxjABrIMdYdiyK
X-Gm-Gg: AZFdTZd9tyS/TsoO3ojRdQldoi/5971vsPF80k9UFTNY+6vfnKSOj8U7m52Gh8pbQLc
	yXY4b8BnisQuxz70g1HZIX6WZCOzcNWKkXd2D12fa0N0BjwRNO1J9Uzf9zfC6RGtTf/Yaqx5e9h
	SSTrhI8Ypo8Lln8538k5YZES+Yy4Ib/oCzqW0cPX8+j9YWMRl6TBcAYUVkT7svsPTl9v4XGYzrC
	tUnRC+14mPrJ7E+I7jrZsbbnqFI4rNqBfe721uB2AsCXzJa6w4El4sOq5HuPe2CaIWbu5RFcV3Z
	XABcvjn0PQptLnOejU532MdJS3uzEiaz/1Nk5dynLILu07jP3fsQ8uGcxuWvJiP7qKU4+pxQpOQ
	AzVcpUIxr6KPzeB6MOOes5UQR7cx6+WbdLsMsxYeVcEJEcVJpQVmrMM+tWGF0fmOpwGEVkIotsN
	tXpLO/rdRLWOnwapTNAnnRKOCBhL+WXLzGdk+kYXgnfmYJWpbWUOqnMHyT8FH5803HMP9z//dtA
	VjViJKVKSQLcjtGC+fj8BhHfNeEn80YVRaMjWouOEr+dBmmSZKUxYgYcOhUFqlo6HC+ivZ7C7Hp
	kxpmxFIsjSIRF95ue9kSHoi7zJC4/WkBO9jomB5m6L/Wnxl3RkMAcuSlPwATMQUFm7eEUCQo/2B
	2uyvu4iRnHofheAuHIIyBPZKsV+OR7vEmVj+kzk/XvyTv3w==
X-Received: by 2002:a17:90b:568d:b0:3b3:cb3b:1965 with SMTP id 98e67ed59e1d1-3b8ba80cee0mr2680983a91.16.1797017375996;
        Fri, 11 Dec 2026 11:29:35 -0800 (PST)
Received: from ahduyck-xeon-server.home.arpa ([98.97.38.201])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm3579638a91.2.2026.12.11.11.29.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:29:35 -0800 (PST)
Subject: [net-next PATCH 1/5] fbnic: Do not accumulate PCS and RS-FEC stats
 from failed register reads
From: Alexander Duyck <alexander.duyck@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 horms@kernel.org, kernel-team@meta.com, kuba@kernel.org, pabeni@redhat.com
Date: Fri, 11 Dec 2026 11:27:18 -0800
Message-ID: 
 <179701723799.268913.12316404763253429985.stgit@ahduyck-xeon-server.home.arpa>
In-Reply-To: 
 <179701687884.268913.17750237306935361223.stgit@ahduyck-xeon-server.home.arpa>
References: 
 <179701687884.268913.17750237306935361223.stgit@ahduyck-xeon-server.home.arpa>
User-Agent: StGit/1.5
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

From: Alexander Duyck <alexanderduyck@fb.com>

The PCS and RS-FEC counters clear on read, so the
fbnic_pcs_rsfec_stat_rd32 function adds each value it reads to the
total. After a failed read disables CSR access both halves read as all
ones, and every stats update adds 0xffffffff to the total.

Skip the update once CSR access is disabled, as the other HW stats
helpers do.

Fixes: df4c5d9a290e ("eth: fbnic: Fetch PHY stats from device")
Signed-off-by: Alexander Duyck <alexanderduyck@fb.com>
---
 drivers/net/ethernet/meta/fbnic/fbnic_mac.c |    4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_mac.c b/drivers/net/ethernet/meta/fbnic/fbnic_mac.c
index 2aacbf0a6af4..afa6d921811a 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_mac.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_mac.c
@@ -755,6 +755,10 @@ fbnic_pcs_rsfec_stat_rd32(struct fbnic_dev *fbd, u32 reg, bool reset,
 	pcs_rsfec_stat = rd32(fbd, reg) & 0xffff;
 	pcs_rsfec_stat |= rd32(fbd, reg + 1) << 16;
 
+	/* A failed read disables CSR access and returns all ones */
+	if (!fbnic_present(fbd))
+		return;
+
 	/* RFSEC registers clear themselves upon being read so there is no
 	 * need to store the old_reg_value.
 	 */


