Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964861;
	b=TvljlXKECbv/R0z2lXwORlm2aQhYgEs3+SUCZuKiazGpfCT07rWwv256/p9W//P9liAN
	 8beEyfBjSybxrAhQo/9JWdq8r2cLIef+a3Cya70U720iaDsRq5cUecXQ/RiUSWERs9SdD
	 dcvHuy/2JE9XWorBHW7KUQuTWdbV67UQyW1jsJH/9K1vbBAoyMRfr9vXdSSGoNlc66MKa
	 Gj+xCMrgaTKWHzSlCbWX+Xca8m1hKOtAZQOMWLNjLI1TZjIMJOESIH77BO6ozV+dRW257
	 nIoGcE29+CQNPNrvsr+PdHrXvufLf7c7iwJqNOKnUfNauPuRFwtE4ZlV8g6ox/Gn2sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=TJQL5IFnAjyJfYH4ATBFubHbwDxI2jmm8Gm3H+XsjOw=;
	b=WCwAxUIOTgur477xh9QomrCam+/oQRiFCOfuv40AYEL13Mkh2qbieS5JVfHqeG4aZsJz
	 Jt0/oABo+QW/4y6ujBZh3HbEZV6RJJ2y/6U5NENUa9lHD+KwyPdLegsTQ6uYoaCLtj68h
	 w5h+d+VVMWseNdjlzqPd/h/qC/C5shojzuUZVt/l0xiBSP8FoAUx5keNOJ3hSvZ1ANaVT
	 ADUHzAdB/MPmdCkeTWGRCBoxUSrDt+WTJQGdsHVNIQLZ0+7VfIop9wUiLNivS3rPIOolR
	 vUH/WT79toBIEiFlRroiFiXSxYusGWJwIysVXbZSyfe3Bysxbkedf+rwRbmdV1Xt0iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0X5bFxp;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C29A606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C29A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0X5bFxp
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so150455b3a.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964860; x=1797569660; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TJQL5IFnAjyJfYH4ATBFubHbwDxI2jmm8Gm3H+XsjOw=;
        b=c0X5bFxpOz0qdmJRuYzOFU0Kt80pcRaZPBMS+3uVFaoCx2bhTlJNp1m/mpK/z8nsyO
         tFTYgQv2KPXKfphF182REf0PhKuUfMF+80rp1WpLtUazEJUVcWpBZrkPEEBRyCEKJrr7
         kR2XMsW2rrLjOH20EY2Omv1PeIKYSswF4+eMisI587ufBUwkZQ0T7N/E1aVhYKstkh/e
         wHQzIyd7fr2UcNf2t3Yf4NggakQfizgJQuXyS+rgtJKofWS2FFrOZkK+2LQtNEcbSFsQ
         3En8jg7oKS/PzmERR3XlCxQuecUFPcHrRCY0UPWqk0inL9jzUbMTzV1ce/RKfdSEI44G
         b1iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964860; x=1797569660;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TJQL5IFnAjyJfYH4ATBFubHbwDxI2jmm8Gm3H+XsjOw=;
        b=e4btE7m7Je0vn2E6YdDd1UWzNsCtEM28XGWFg6d8ygux9glNkJZ1pMRCg6HqBeou/n
         Cm8XautmeCHja3+yZxsEA1DiApO3oyI/M01bMZ9o0eu548qQgsN7s9+x/1ERDqC9hAwS
         S50Vwh1JnaXUWm8PmD2Xm8wsCQF3StWOAGbj+X492lcYwWIntdsGkZmt8hXvAs5NE+Lb
         xthz7lSeSrP/GXibVsq0s2kYKxxQ/MatnRPh1DO+jkrBn5ZSNdgpmu6dwUU2lELa/ZsQ
         Db7mJ19jW3gZALw52RM2Ji/idBQJE5uN22g4dI0LfoQlRxdz5cR9mFQ8ki1uBm3NW4dl
         NcNA==
X-Forwarded-Encrypted: i=1; AL+hErGoQY/xVcLRpDHiWUqjxpR7U7TgwMkYppS8DAZVxBxDhddx9cP4jLYyFtEzS0or+KeGI6dEby4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGY2Ny78WDnrAUIZ0PkgJ3lFaX8FfJb1qVNPId4s1IouPRBnJxs
	s+oDfmcBKs6HUDnL1htcMPfOGoEtrSxS/PPFWYH0CkbVuISiCJ4tPwIs
X-Gm-Gg: AZFdTZfb/GhtTlTNSSAEbYTs3twIEpPPcVV5wwOjMkfB0BrD3uE0wUg/+mpBPMUKiCv
	Mouu5HvbxosZMpgNlCs0RcLdZiHczDFDaC5ofAZWXhkyq2TLywRAQqDE/uvSvaZSOBtJI0FqwSF
	LMcyNTY4aytuCCyQxKSnbtmdPNEueRn3dKM5ibbetNoCngXgAQh6F7WPjuUJrN/zQ018aBJDXBZ
	zhDZXIBQx9x3jnO8NbWJUhk7WnEgX8zhydAoMPYdAXDHD7qMtoCNoLgn0NTmyVnIUkGqj7Ydaf0
	dTdtAN0yqSziPN54av/WQLw1C14edMV/HG/PmeTkp7+xBCIeAGuzTY8h/Ll68SQIieP69VrBMAC
	3vdphjUesVp5xxHbGB9ZBR3TvPdcvd5wYz+VLX4Sjo/GmjLnUmZ6CV9hRej7NCkeQTAH3tF2vOV
	gPJAEhuArrCVc6a/yt8NsiJB9v6SKpn00oSF3quITiuxEmT+mxytqDQbMrfaqVzLnMzRjp0uOp/
	o/egl0DtaSHMkZpBY0mu0Uq2IlPQ91AnIx9nspp9WKsJgikikdWVa6QIBCMvD67vsIW75FoSQJm
	ec30vrrxzKbuM7lwWLrVrvujLh7wx4XuPnpKXmAf
X-Received: by 2002:a17:90b:584b:b0:3b7:e593:8b10 with SMTP id 98e67ed59e1d1-3b8ba6ccd33mr1056340a91.9.1796964859914;
        Thu, 10 Dec 2026 20:54:19 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf3440b4sm1317727a91.2.2026.12.10.20.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:54:19 -0800 (PST)
Subject: [PATCH iwl-net v2] i40e: report media type BASET for
 1000BASE_T_OPTICAL PHYs
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Jesse Brandeburg <jbrandeb@kernel.org>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 04:54:13 +0000
Message-ID: <179696485370.2234001.6506571797373415653@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

i40e_get_media_type() maps PHY types to a media type but has no case for
I40E_PHY_TYPE_1000BASE_T_OPTICAL, so it falls to the default and returns
I40E_MEDIA_TYPE_UNKNOWN. When the link is up, i40e_get_settings_link_up()
reports this PHY type as 1000baseT_Full, but with an unknown media type
the port is reported as PORT_OTHER without the TP mode, and
i40e_set_link_ksettings() refuses changes with -EOPNOTSUPP while the
link is up.

Treat I40E_PHY_TYPE_1000BASE_T_OPTICAL like I40E_PHY_TYPE_1000BASE_T and
report I40E_MEDIA_TYPE_BASET, which matches the link-up reporting added
by the commit below.

Fixes: 48becae60f7e ("i40e: Recognize 1000Base_T_Optical phy type when link is up")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Fixes: point to 48becae60f7e, which added the link-up handling of this
      PHY type; be405eb0e47f predates the PHY type (Sashiko review).
    - Commit message: only the link-up path reports this PHY type as
      1000baseT; the PHY capability path lists it under 1000baseX_Full
      (Sashiko review). No code change.
    - v1: https://lore.kernel.org/r/179682504540.1751088.2207882516178221625@gmail.com
    
    Similar fixes:
    - 48becae60f7e i40e: Recognize 1000Base_T_Optical phy type when link is
      up (added the ethtool half for this PHY type; the media type half was
      missed)
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/intel/i40e/i40e_common.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_common.c b/drivers/net/ethernet/intel/i40e/i40e_common.c
index 026b35e5a000..4182f1ece870 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_common.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_common.c
@@ -592,6 +592,7 @@ static enum i40e_media_type i40e_get_media_type(struct i40e_hw *hw)
 		break;
 	case I40E_PHY_TYPE_100BASE_TX:
 	case I40E_PHY_TYPE_1000BASE_T:
+	case I40E_PHY_TYPE_1000BASE_T_OPTICAL:
 	case I40E_PHY_TYPE_2_5GBASE_T_LINK_STATUS:
 	case I40E_PHY_TYPE_5GBASE_T_LINK_STATUS:
 	case I40E_PHY_TYPE_10GBASE_T:
-- 
2.43.0

