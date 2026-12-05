Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462381;
	b=GfJMOTrh4EJPBMpGvsU0FjGqlrLFYEF0XVwEaMPzwtM301QnwwLY89nVyz+jrdrFtP+J
	 OtCKEZFN5Tf0RqR2eVHV8autz0TYgktPmX8a7YH0UHRoq2j4aaYYMiWYoPTS+7QgWJ1xk
	 Ku2H1a2EZjpN8ac1/mngNEt4HyeYOArTg136hgxhSBfEVjFuqaR4ImDlDEaxmJ1XSH3Z9
	 S8VHnAFmW037K96VOLn+7BA3wjD/YO1IQf/IfHrHbuHn/nPKSIPioeq2DujPWN8CnAGiG
	 qwUFGy3QMEUdHMffPhNoVHVWuTjA3W7nea4XE5PzHtzI3P0qy25mCRZQ1SHAntTOVUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
	b=YjhKhOJPcXWkCLme1IPGo+m8Gfbkt6tce8It2ISoc0vbRXENPv9yGvkjWLOXTmWQnWXE
	 /HNBC8U+28IoBEc7fFqtHDGEjTGYZEtstLhiYBg+jxvpRUFKsHAEOuhVLCgUAPP++IBu0
	 eEt8BTAEtzvaclNCW+BBASNxwwhNBaZ7T7p23XX0r7+4XePLC7Yms6+9xK9GpxOndjd0p
	 atzj91cVM//3XHvLe91IhkDUt2xQRV74L9068AY+5qS1XVfoJx8HCddZ2vbFJ4U3E1GS8
	 JHEQdi/N5046gu/g2aUSLI2GnyEhQQlz/TGGMP9PfolZZMwSgKWmtTeMgTKVqUeR9nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zQ+lQ04x;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7872606A684
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 09:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7872606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zQ+lQ04x
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c14f7768acso1116215e87.3
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 01:19:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462378; x=1797067178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=zQ+lQ04xJJft0UvE843cKsvCYfMHXGTL5lHjH5m+Hva1cQwi57LeFDWhNvUQkHJPi5
         3Yiy9iTcGI68ezhI6ktqRXu4/gB+KShjAoco4wYZElQ5P4hvPEukIG+hBbPlc69dWMwg
         rsvsjOrQmVvubKxJiSTUWYfnLtt2K0G+EG7UjRSzTGogh/EvaTHr0jmZ3hcguZF0jQjN
         gmLU9+vmqYGBWHmbTtbKctv+f5h/+zEAwg7Hla6g0jDySfL5Wfza0lNp+Isu+wgYj+E0
         AcXBh8MO/3PuqzCO6J8ZbfsXtVzkTQqJKuZpWnXIhwn3aT2bYMGqE6Wtgl1EtqCn5cHL
         /mlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462378; x=1797067178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=CUds2cljLmm0vUOo8LX/KvdPpgoI4WrFnvNF1wJaDQCJDiywkk3k/c8r/HgtKZStUu
         27pS33wLEv/Bvk49pde4irsv2bPvBoH3b/FD3nLzMPdIXn7AIdSihPv80TXUx8Q1HC0O
         T7EGwlPQ2NwoCzVic6d3KGemHRQhook9oVeSj8g7Z5MveYLZyQrSoad5tcnOw37hGA+m
         xUDg4LxoWCVMI8ICxoJeKljPv+MADuaKjCQtxOePTWsTq80moc+IqT8L56JSUn1418oD
         N81ORHLhWPbhGTd9HWL5yqbEsE/mV4BZi2dcEaUgr5fver1PLk8d0qE1jD8DLK32H+0i
         LArw==
X-Forwarded-Encrypted: i=1; AL+hErEq5650mF99p4EHjpYiY11kS7wVYVkthhvIejYXfGEEv+ydg48BvXWeyAuGEAlOnh9q7bUdT/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuDtOy3m1opppjrRl3PQ+RswglrgUmSEYVS9L2pAvp/RmuulDX
	HRRMibGrDReAtaIeyLWw+mZeDFKXRFjdvcXvhf40yn1rWoxO0svSFUan
X-Gm-Gg: AZFdTZeMI8WIhWUBY1BVjygknD2rHTFjdkfovWc6Ccoz9vAhn7LdUG3pPSEmm6+Neyt
	wy98y4pxCv7YPoItbfm4EHT0oqDjeorrPT+/3fJlDqpq+As9ohMXTAlHBWj4OWmhJhUw0mD2jEY
	ZuLaHuoZ1h60iMNNhGVN87Zh7jSTw6S6mfJoCTJb/M5Wak4BvBSXKGANL1WvQqxXYVCCKYeqG3n
	SHk/OMMdYRhtwuvPmzP4WtLFnq/D0+SGDaDSJ7P8zUefBzn9DETXbqzVEqkd3ef8PT/R6QXyz4T
	ewEramABio8tSiEalcJvap4eqeTVBV2DNIhEPKdvdEkINzDKt4kD6HpwyVmL17VLSGoC9pfTCTL
	+Pbb6zsXQ/yV9K46V0+DtCB74RJAnNGM9y0jhlGuKrdLpp4Biu2ysaQ+oT+eVeIE/j5TCP4PZyy
	iTPvHGdmZaRohNBCV2qzuPMHlNAdBElBfjgDUlP78MIdWAM8GwAwMvZ5kyD0MJfXTzmoEUzW3Wn
	rrBORpCFN4Dcd06uPmnkoC2aQa2p9byH1Oto2rnI4eFJ0L4csNjTaNhJQ+XNTMSWItRb7hkYhwC
	FjQPqSkHciUWhD6yTv9VNYXb/m1jcvKwDeEcSbuSolT0+qo=
X-Received: by 2002:a05:6512:a4c8:20b0:5c3:36ac:e0c6 with SMTP id 2adb3069b0e04-5c3861c9e33mr695032e87.54.1796462378041;
        Sat, 05 Dec 2026 01:19:38 -0800 (PST)
Received: from NB-6746.corp.yadro.com ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa29c8sm1290667e87.63.2026.12.05.01.19.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:19:37 -0800 (PST)
From: Artem Shimko <a.shimko.dev@gmail.com>
To: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	maxime.chevallier@bootlin.com,
	pavel@ucw.cz
Cc: Artem Shimko <a.shimko.dev@gmail.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net-next v10 1/2] net: phy: dap8211r: fix kernel-doc comments for extended register helpers
Date: Sat,  5 Dec 2026 12:19:30 +0300
Message-ID: <20261205091933.3244976-2-a.shimko.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205091933.3244976-1-a.shimko.dev@gmail.com>
References: <20261205091933.3244976-1-a.shimko.dev@gmail.com>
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

The kernel-doc comments for dap8211r_read_ext() and dap8211r_modify_ext()
incorrectly state that the caller must hold the MDIO bus lock.

Remove the misleading sentence from both comments since the functions
lock MDIO internally by themselves.

Fixes: d90265e75584d ("net: phy: add DAPU Telecom DAP8211R(I) Gigabit Ethernet PHY driver")
Signed-off-by: Artem Shimko <a.shimko.dev@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 drivers/net/phy/dap8211r.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/phy/dap8211r.c b/drivers/net/phy/dap8211r.c
index 0bf770f8ebbb..1fe20efd394d 100644
--- a/drivers/net/phy/dap8211r.c
+++ b/drivers/net/phy/dap8211r.c
@@ -69,7 +69,6 @@ static const int dap8211r_internal_delay[] = {0, 150, 300, 450, 600, 750, 900,
  * @reg: Extended register address
  *
  * Reads a PHY extended register using the indirect access method.
- * The caller must hold the MDIO bus lock.
  *
  * Return: Register value on success, or negative error code
  */
@@ -97,7 +96,6 @@ static int dap8211r_read_ext(struct phy_device *phydev, u16 reg)
  *
  * Modifies a PHY extended register using the indirect access method.
  * New value = (old value & ~mask) | set.
- * The caller must hold the MDIO bus lock.
  *
  * Return: 0 on success, or negative error code
  */
-- 
2.43.0

