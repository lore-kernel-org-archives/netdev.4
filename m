Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952091;
	b=FiDUYG4pQGMP5cr+IjsgnXUm/A1WjbNEtz3p03ZCJ/COSxYbEOiwwzii3Z31KWpPX1Q3
	 3XrcuemLIFILaOQ6KYgcecGVFZZBhNdfjTehffVVpwqw+U2t1KL78XXUpFE+hx5b9477I
	 RwxginSA4jXbDjD08BImZw3c4Veft7A3md+J4yHA3bzSTXuHLS3V9fhPSR/n1/3J4VvCV
	 KbgXNF53/YeO6JG0N6JJrchBFb4fbdFAUcMtW4qE8p7huTPpq4vIQNRWbUV1VYlmXZANe
	 VzTmQ1zweprD1dRWut9LoMWMsp4rB1Ljns4KBmkr9uUbFroumzZQpzYkT2ynBmXbm8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=K3GxM3k4iEj35z/GONPBW659uEgwBgPDdyetx9eJqnQ=;
	b=BgvZ8RUPbY9NMxSt30PcfdsmvFap+tpWvvZwP/k9wdxg1cADdZNxv6NIGspV25g8/CbU
	 3JuyLOfIAwb/aAXCLYS4QR8mJABoY3CQKyrGLqSiDCUmMfp7NU39fR4HtSnRXttpFfOR5
	 FAWdZMfdR2HfEEmc+T4y2/v/jMMrzdR8ChB+oDtubgTZqnRZN9h3gMxD+9BrEOmsbVthT
	 VtM/JG7stpO2wwsWklwNIANGsOz1LqyfiVlV57gam5Ikbtun7+hTBPE4R/3ih/p3WylM9
	 lmr38YT+IfblTSeVy9H2UVNOXbNLT+pNwsTvd8hEylFPyu9Z2tjJNmKAMFP1UGW7XSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FjJSGSx9;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B027606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B027606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FjJSGSx9
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso171544a91.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796952091; x=1797556891; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K3GxM3k4iEj35z/GONPBW659uEgwBgPDdyetx9eJqnQ=;
        b=FjJSGSx9pA2wkL6Yqg/6tF69z/R6M9XkS28uztEUD78+lqWJFQA3zaXPuWnpsQDvSo
         IWQ0uZXs6YitqMEevM9HuhqGeealZ3ni7ieIN0ziG4TW73QxeQWCHoKQdMIKqOHWEohk
         xiG3kmn0h02mwB4kvak2s3yJPYiHGTrLsUfeqsHh+sDHwScGdCPbFLOMC8VwDFvq05OK
         dP7gpGgG7e/pzIEKjXyABChVHFDc8dL3IbRVw6IIZXGsmevUoDYXWG7L8FBbgGoyj7Id
         98VFq4IZvfEVm41RMKAGvSkpmxnTHIuX7t7m2m8B60vyNmlvbJYGdsbAG49t+8+jnGw6
         rwGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796952091; x=1797556891;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K3GxM3k4iEj35z/GONPBW659uEgwBgPDdyetx9eJqnQ=;
        b=o6cwRu0yNMUCz1M1zPPysVRqC7CFjjRkSDQ73kSIzLFaq2noMaZrecjKDqBLkzN2Df
         LXXkQMn93pgDE+K+6pOP5EzgAfR8fgWX2FgIyVswu4eDx3GcTtszXToGmuVr2XZeS4Eo
         oMpgdI2WFf5PfHX+NMK3gCnb39A+vezhEF/yeXDnTKGBDt1oIYUlRVb5OPe3NgjCDEBG
         CyGcCpg/s8/A+Ndvh6smcph6MBlsb4rY3qEod8DrIB7Bg/exlcSe7RTw+t7VYqEdj+DK
         0bC9mPdYxEArijEK1iX9AoKdQf7TKSNKBsdGAM+K7B0XJejl7wNNQPOGnvjzWpg5m7Jt
         V0HQ==
X-Gm-Message-State: AB4q+uEMpUygFEFuWmBAYnZCWg2GOaYlnXcDg3EHEGjzw4mc9JcWA32C
	BnCWea41+F5nBHgvD4+1QYZIHE8COpf0naJVIPiocX8/FTziOSTb3+sR
X-Gm-Gg: AZFdTZdcSx/RsCyOsR0MjgbhjaRPEJ8ivjm7e/ePlGi02JXw4yL2zumHeeQ6JY1ukZl
	7wKVUR/v3V3TjDUaAYjk6nNNQW5BV7TimWAhSZj5igSXfwSuuAovIh30JN6732dCTMMAdibKes+
	yVZBmYfcGy5Q4NX4RGQTryw2dqnVowL897C+63O5kBoxjsPDWpytsTRaAxGJw3IlIHc/zYeiM7u
	9IXKRwNd8O8MW8pOSDecLcq7KvqYXBanUwnosIxHsdXd+qMxNW9YuNJCt8lSQfF2wH22FhB5NTc
	gNMurFXK0DkqdNoVU/aFXI0cxyxY0F4V10/GxgTx+o0+/Y2Q4QVWNoU4kYBZFD8PFocd6+X0fSw
	zn2gKjOCTIbP4E+sbCQ5cymJxOmSB8kbDQu5Y0Xg6/MOODXP9TwFtuzHbAsaEsx33u5AZ9uJzH4
	cEmyZDSjU0F9JGTbwnQyAtKUBLP7vLsCxg1MLMHwzgvsquW9f0GfGSHndaX9lU8Foxr4+EXG6CL
	1h4w5DdOcU77dznhwoRHKSw/1G9oiPz0X7ioaP+wbnHtWl8vUN0B4LpP86UxJevDFiGtT0aAjRE
	CXZfjWszt/t0dT8r1MPNkapMddT1bBWjdG0mlgP3sHQWpTpbxpiS4uvC4W6ANJDdeoiPN6QTstw
	s3LBjQFLhTxd/wszEiMDS/BfkK6cXryCjnvpblqZC5A==
X-Received: by 2002:a17:90b:5685:b0:3b4:409:f173 with SMTP id 98e67ed59e1d1-3b8ba42106dmr766399a91.5.1796952090540;
        Thu, 10 Dec 2026 17:21:30 -0800 (PST)
Received: from magnetar.tailcd130b.ts.net ([103.11.48.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90e89a9sm804862a91.0.2026.12.10.17.21.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:21:30 -0800 (PST)
From: =?UTF-8?q?Fran=C3=A7ois-Xavier=20Gsell?= <fxgsell@gmail.com>
To: intel-wired-lan@lists.osuosl.org,
	anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	sasha.neftin@intel.com,
	=?UTF-8?q?Fran=C3=A7ois-Xavier=20Gsell?= <fxgsell@gmail.com>
Subject: [PATCH iwl-net v2 2/2] igb: restore hw_addr on resume after a failed register read
Date: Fri, 11 Dec 2026 09:20:57 +0800
Message-ID: <20261211012057.3209941-3-fxgsell@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211012057.3209941-1-fxgsell@gmail.com>
References: <20261211012057.3209941-1-fxgsell@gmail.com>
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

igb_rd32() sets hw->hw_addr to NULL when a register read returns
all-ones, after which every register access is a no-op. __igb_resume()
restores PCI state and re-attaches the netdev but never restores
hw_addr, so an adapter that saw a single failed read stays unusable
across suspend/resume while appearing attached. Only
igb_io_slot_reset() restores it today.

Restore hw_addr once the device is enabled again, at the same point
igb_io_slot_reset() does. igc has the same problem and gets the same
fix.

A similar change was discussed for igb in 2016, when a register read
during suspend triggered the detach, and was not merged because that
read was the real bug. Here the failure happens while the device is
running and powered, so there is no stray access to fix; the device
needs a path back once it is reachable again.

Written with the help of an AI coding assistant (Claude Opus 5.5),
which drafted the patch and this message. Compile-tested only.

Fixes: 22a8b2915998 ("igb: add register rd/wr for surprise removal")
Signed-off-by: François-Xavier Gsell <fxgsell@gmail.com>
---
 drivers/net/ethernet/intel/igb/igb_main.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 131df3e09ba1..426254c6f71a 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -9615,6 +9615,9 @@ static int __igb_resume(struct device *dev, bool rpm)
 	}
 	pci_set_master(pdev);
 
+	/* A failed register read may have cleared hw_addr. */
+	WRITE_ONCE(hw->hw_addr, adapter->io_addr);
+
 	pci_enable_wake(pdev, PCI_D3hot, 0);
 	pci_enable_wake(pdev, PCI_D3cold, 0);
 
-- 
2.56.1

