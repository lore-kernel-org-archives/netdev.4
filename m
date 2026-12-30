Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635189;
	b=ou9Ar90kGzd9+HOSSqfrGzBstBi6P3ZeCJh5ezr+Ci1abkEoORpP/AbTVPkIeoYYF9Hm
	 dSA8b4bqSOlsjv+l7UFlXRImWM3G31QTVIo/bBZMYkmfop2uV9M8frY71Cs2a0PUpVYZv
	 jny1ZTm6Cvgd1764HlXH8gZggRJcaQ8eaV67BY9bLzDbpXA2aov2k3wOsh+Ofk6/JYOVx
	 gaPg3fwCiG6Hn/1gNPQDsZKpvXJz/G1mT/1I9RWpJiTD5FMRXBpPpjkwSSgZSqUkZYjhS
	 WZXaueCI4FSwtz+vppB6uK0AQig4JvAOoVUMJ/Rt2sTAsLTzTQKfm1a1p7RZe8JJGyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=nTd/5CocTkLwdFoiaH2Qa5cAm1GetIstZJECNUL1dkU=;
	b=KeQhSXVbVqD7aEFgQrwa1HKQda/SiQ3yd1CydZS7cSUsS0iIy2Muo4z+xGuWJgJeDidW
	 YmSzGpUxcP8afwFYKG0PWM10ff/m0HzFzKmIF8F2ebvgtmR0xePru1aP1QRVDnNh4gbY3
	 YQ8drLyjDiCQcS8+mtRNjivOItEKRh9TfiLBpE6WM6c6Ndv+WftzSsHANyt66rRiaoC22
	 f51Or6axKlg6JP0qrw2UTINI6N1lf/3b1TGLOPqM7v7raVk/iH2chS9k38GBPmNPIHyrV
	 nezmRrWC9hz51Q6wBHv++k1cXHgxiu18DN+W18nc+QBv4TnEE1FJUkov083OXTYgHig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=dzPr1HLi;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094E2606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 12:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 094E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=dzPr1HLi
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so64363865e9.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 04:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798635187; x=1799239987; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nTd/5CocTkLwdFoiaH2Qa5cAm1GetIstZJECNUL1dkU=;
        b=dzPr1HLisCZmmu1RCNpSynxoXH6UeIj3d7X0/216tTw0W65x7kVBaZl1i3IKcAU9nL
         80ELEKbizn8ccG6zI7IZLUOybQQd5vePZSL9diavBfiWVZ2iMp8hqDTLpSbROU2FUQhd
         i2bbqAQHjjLN78gS2mGiOSPMCrc9cgTg+8oeoYYWg005X6sCrmaitFYWyd3HE39V1XEE
         IupQoKFxAXH9Pg7Lj6R8+fuoF3/1chLQ1hbsKx3ZvjGl0xk7VS+qWls5rKuHxKAwV4yw
         FQnCEDRnMJJo54pE2o5yElw7Xh67tPGLC8IMlXNG7F6ZUFVTyE0kBRf4RdUE3BYomoVv
         M1ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635187; x=1799239987;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nTd/5CocTkLwdFoiaH2Qa5cAm1GetIstZJECNUL1dkU=;
        b=OKs17zrrEhgpzcEVzjf2D6rF0CBDMUk07/5jboaDty6umro1NAOuIwMx6YDpJqifTd
         dpc3sBQf6ET5olZMtVfFrcQRzUaieAhoQk1rn8700YnVwLVDdvCZt12DvFoLhfetaCmh
         IGM+DzOaIAN8pFYpKirDUronMFasN9nPA07H9/bL8bppeNhgsfn60vNRFpVc0/OItjlt
         TSDngvRZK8poRvBXMy1cfZ3p0xmFgnxCUJY0kC3hY1gY336i22RWDpe3di+O+QnGv429
         V7fnTjv6sIV/hNK2O2/9JASvdOO9L6Rj5uTmwMQgvdYhytTTBZ8xM9wgLITLlFa9rCTc
         wVaA==
X-Forwarded-Encrypted: i=1; AL+hErHvjOTDGtmRAhN6FCkwJ8++wmQgFwpJAOsFFCF7FMo1b1jJrAbCSk3fg5ulHQv9tFCRbGpF7nI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFlao4kmGOAPi0NuzJbqCbWqWJlggIiX0AGrDLsKW7LV5eHEEV
	jg6nNuKgZ3mOSGfsw905lNAUpGM9NOVOxssKEOpSlBTk1/U9NtM9Co/7zujSiz9VjYc=
X-Gm-Gg: AZFdTZcGllqzPJQN9pUzUU2HXybPQjThDfvXNUd/QhdqyZ/XCp99FaG0KS6+Js1oVCr
	fY8DLyJRp/9iZnhgTaVRi1EzYnnOWe9Ph5JrkGQP5QIMxdqEIeHMw1A5SQW9wQUHbGb9baEuXUg
	mQ92yANSkbiWxGThKgjc6+lkLXMfw6FkcNRsuyC8vCNxOIvP8hhEImnRAUDH3gLYi1vdO+iFN/G
	TNBqRItYD9kn/Wa3BU88Q8asGHKVXEzxuq8vMR1LqTrF1ND/wBgjXamDASFHpM5oUNgSftLcjTJ
	JO4/E+HvAwu10HkjM//Qw/mMkUg6msFLo2r/44poxIheUgoPdz60SEErjq0Ra2g1ZITJyzc04tV
	EqrY9q3ukoPVR3Vi5gCL5daXxv9Jr2u/oLveSGPv9eqv7TSu3eXvPQw4fpw6OjqFB/S3GzdiCtz
	cv+JgnjNPOWLybS9Lzgrt62Nx13mOanGgjiHEiLS/WffxFzwhvV3yMpQYi6nYHGbgR1t+BieihM
	Xz1iJR2vMH9T5+PZiGDF1yZxPz51OhDpFF1Rm41Nzr9wNZ88xoSTFryd1FW17jsimCmR9k2xB8y
	4MBhvL+QEvhYUJCxfmsbrnz5zhip+1tiP+Vvjk6F
X-Received: by 2002:a05:600c:468e:b0:4bd:c852:6e2e with SMTP id 5b1f17b1804b1-4bdcf8ce5eamr418920355e9.21.1798635187329;
        Wed, 30 Dec 2026 04:53:07 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm541959185e9.0.2026.12.30.04.53.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:53:06 -0800 (PST)
Date: Wed, 30 Dec 2026 15:53:03 +0300
From: Dan Carpenter <dan@pereq.eu>
To: "Frank.sae" <frank.sae@motor-comm.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Willem de Bruijn <willemb@google.com>,
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org
Subject: [bug report] net: phy: motorcomm: add YT8831 2.5G PHY basic support
Message-ID: <azT-r-WkHpE5CEz-@stanley.mountain>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello Frank.sae,

Commit 38150a87d4fc ("net: phy: motorcomm: add YT8831 2.5G PHY basic
support") from Nov 30, 2026 (linux-next), leads to the following
Smatch static checker warning:

	drivers/net/phy/motorcomm.c:2751 yt8831_top_init()
	warn: inconsistent returns '&phydev{0}->mdio.bus->mdio_lock'.

drivers/net/phy/motorcomm.c
    2729 static int yt8831_top_init(struct phy_device *phydev)
    2730 {
    2731 	int old_page, ret;
    2732 
    2733 	ret = old_page = phy_select_page(phydev, YT8831_RSSR_TOP_SPACE);
    2734 	if (old_page < 0) {
    2735 		phydev_err(phydev, "Failed to select page: %d\n",
    2736 				old_page);
    2737 		return old_page;
                        ^^^^^^^^^^^^^^^
phy_select_page() takes the MDIO bus lock even when it fails.  The
comment says "phy_restore_page() must always be called after this,
irrespective of success or failure of this call."  So this return
leaks the lock.

I really feel like phy_select_page() should drop the lock on the
error path.

    2738 	}
    2739 
    2740 	/* Disable broadcast */
    2741 	ret = ytphy_write_ext(phydev, YT8831_MDIO_ADDRESS_CTL, 0x101f);
    2742 	if (ret < 0)
    2743 		goto err_restore_page;
    2744 
    2745 	/* Gloable Reset */
    2746 	ret = ytphy_write_ext(phydev, YT8831_CHIP_MODE_SEL, 0x2000);
    2747 	if (ret < 0)
    2748 		goto err_restore_page;
    2749 
    2750 err_restore_page:
--> 2751 	return phy_restore_page(phydev, old_page, ret);
    2752 }

The same bug is in yt8831_serdes_init():

	drivers/net/phy/motorcomm.c:2785 yt8831_serdes_init()
	warn: inconsistent returns '&phydev{0}->mdio.bus->mdio_lock'.

regards,
dan carpenter
