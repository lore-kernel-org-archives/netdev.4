Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702434;
	b=oYZUCIcc79U6y8yBFWt45veOT62UGroHdanFq8eeaMEUgoLxgaEb2L2BWCi4ybIgH3Ce
	 VqAUWrKi3wYV3dgwMS0m2lwM8lmpUbfN/6T/7XdQdc1SNQwa9oETitDGJCl/TYS/a1d+x
	 8Gi34jEqbTCDgKGCPrkFXeOeur+IB00ZYCuhwpY6t4uiJ6MxRq6OUWCX8UVl1Or5SAAjU
	 MzAa96a3yAvKl371o8kgySJ3gahG4/zBs07S429LdX82JaJm7SU8qt/LTx5QCb/xp+3QZ
	 /M8NpoYNgeMm725HzFCW0EBxb8DBXL0NzqTJlyFQXOue/Qu5U6dzSY5j/hz5w3OQC3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JYcwjDFlGQwZYBxaJ5TgG5dpN4E+RxUz9qH0iaRADsw=;
	b=JzJHWC/spzdTLiCrin3CAr5zby8ZHOqwej5hRhLJmFTKLcNqcVcscf8OUZgoG52EoZoW
	 fGwToohizujMuAV1ViAirAKkS+Ub+Vn5jWorlJ8DzqMKFVP8tW5/oy1bL0k/Qou2jd7Dh
	 YhIL5aavUno3PNqwCGMbRMHUoCDCJxFT+Q8MVEELKhY5mvocL6G5zNvRA7tlbnnziVs4l
	 ZcpAz/6o24x0u1Nb3oYK9C+TShmiPqmntvbCsUjxIh4I6fUYtbKNwhjrPrj0WH/YijdNs
	 RaVhhyNRAwdncZlLEHDV2Vrph+N70W1HuF/tejvv/F5xxIh0EeLgXa5NZucz0zFuH6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYmJa6o8;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D884D606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 04:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D884D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYmJa6o8
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f037bc348dso30393595ad.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 20:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796702433; x=1797307233; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JYcwjDFlGQwZYBxaJ5TgG5dpN4E+RxUz9qH0iaRADsw=;
        b=XYmJa6o888pggN2if55aoTCff34mRvjVRi1nyaZf6kTIA6wFXOIJPODse++RiLC0Bg
         Ea5+EK0mXcnlLF19jfrd1JPbG0Teh7TA5PK5oM+8Vcj6HODW9Oq4HugnmO4jYjePKlB0
         Ojiy//PLQagPERJfl6dhR4FOt5oXK1a5OS3VLmb7Vnq9fDr7XqXMhVkvcimkLMjSJDi0
         ErgTB+eZgUu/yu7ZgHbhqRG5zR7+npUwuR2ShyYC6SYtjsRIaLmUV44m+zMj36fMey7V
         FPkmRW0diJWzuJYeysrtMDvV0xyD8ZzyjIeSYPq1BA1+XkxMo5tcG/R1LHV5UOSFk18D
         izog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796702433; x=1797307233;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JYcwjDFlGQwZYBxaJ5TgG5dpN4E+RxUz9qH0iaRADsw=;
        b=xswCApwlcg/5cowHugSRv29tpYRgcGcnUMlStRMKpGfMJnBc2c2F87deGsuyduMXlF
         vwAZnnQmx4nvqQTYFF3e5IldPV+N6ICXWQiIxCLJkVTpYV4NqFdfCSHkDWLzDcCxhJIe
         rVRTb8d25pPw5dYSEzsaGmrfG+3BvMpHaEgj/IFy8At1jVS4lWPyZqVA8QXHatqzbvlv
         KOyYyFvkqu+om+OlD19fyfEMhFlXWrHr04YzsV6m0XXLtkGywM5InsVMNJS/CYDVv6JX
         pEgLfjQXCfjJqFRc35WO8sToUTfcAQIlrz7DnjHm0kJrxYeddGbiBx8vJD6j5DpP+AY0
         ygEg==
X-Forwarded-Encrypted: i=1; AL+hErFUbNneFxTJ5usVVd8WM5luTRjc0J64m5xVKHSOo+rT85ZFUGKHQ+6Pze4DD8vXgefq8ttNuzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJvJO+kEV+ViNCWvmpO+/ovGlTgTb1prx1Mws4xFsC4NG40By1
	LwxPi7obprS05JPaRr64hWyBc+cQ9NRZaslwefS533tObdPTUf9aqokL
X-Gm-Gg: AZFdTZfoORUdrXeJJaUzPYkYknEzFxnt4B1aB4ldraq17bXOwyTdJ+krmkK4acn6i6P
	ixsxmhKD0EfePLZORINH/Q1LScvojPCzxWO8bNKM7Lh9SNQIwql2KbB+3FuMmzz5G6iKGaQGHdB
	WeAv5kPmqQzoeBpRO0IB7lzqKoO3xPeH6WiJb5h+H+gs2vTvRNYhrnIGi6dT0kHwz6geSKE+1LS
	MRFGZFOn8BojGl8kWI9QJ6q4echquTZZMLnDSJLqDesemCIs1RbWjcjAyZVJf7bjEZ6eBnPD9m8
	7RjGFpd7/fOUEcqpwUKy4ngD/9JzQOauPRtEjxZqetwP1yrlBfuuBhSSwcy68vjdoM9ApWgx+n7
	EpAO48kaEzunLG8XDQjYYO+sSj8EIK3b2T+Ezyi+KgkeLj6r3OTQzLZXx/myJiU+Bqo3cgWxnzk
	15ehsZuSQtyGtTgegZmiTTktdMffCJCjxWtY2Bmu/C4Dnx0g2FwksheVGhpd3/yLfM0LkJ4KVVa
	G4oqs+vlheQBV5+4pcOJT/RZzHwc8oZ6SKD5Fb+zrhu5kX11uK6CMs/1nldoAdvFtHEpIp7aCa3
	LhLFrCtBDTBWE+2s/YEj1RD1RaVlSmOrRG071dhQVA8U25uX+dz6cci650IlFglcz2jlzrIXOo3
	Kl+y6Fveq2Xp1d80=
X-Received: by 2002:a17:903:3905:b0:2ef:f37c:722 with SMTP id d9443c01a7336-2f1ba135620mr130522805ad.17.1796702433035;
        Mon, 07 Dec 2026 20:00:33 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d62bsm59216925ad.39.2026.12.07.20.00.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 20:00:32 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	netdev@vger.kernel.org
Subject: [PATCH net 0/2] net: sfp: fix work and hwmon teardown
Date: Tue,  8 Dec 2026 12:00:09 +0800
Message-ID: <20261208040011.12500-1-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Stop SFP work before releasing GPIOs on unbind or returning from
shutdown. On probe failure, stop the work and unregister hwmon before
freeing struct sfp.

Tested in QEMU on net and net-next. The mock SFP had no GPIOs, so
the unbind ordering was checked by inspection.

Zhao Li (2):
  net: sfp: disable state-machine work before releasing GPIOs
  net: sfp: remove hwmon device during SFP teardown

 drivers/net/phy/sfp.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)


base-commit: 654084d994427e8c77dad06a906f851b4c1759c3
-- 
2.56.1

