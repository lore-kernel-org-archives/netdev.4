Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798603328;
	b=nwheAL7c2B1V9JjiKMQ7Jt2xVUfttVGlnG+O0GsboKPEp6yYKdtgVDr2juBbfCTZ8ahW
	 vMHRHpwkAYx5AkMOZDHKLhY0ptjndkdxENGFwF2DX+reP2pZ5R5Xs01ZbDLLUKsiL2NTj
	 ezAZa3HGtFKx9GnzuBy9XU2IkccpItU6S7wQX4SeltWa5xF2fahTM3WIt4y93Cp5wtCu/
	 Pk09YW4V1EjZaQdQiS8/zbHrUJhtkglyK4uCd4k3ZiWN4ZcvH6an0ujnflnGjDBqqDUQC
	 ojwRLWzVBiSgDu7t1q8HROSBNTf6F+nSrH+QVrLIsd/3oO870vg/73QElrAQKGG4hpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798603328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x1RGZrAC2P7yhRIfVPLNu3XR9YVOLKleyRAP1UpiMfs=;
	b=Udb6k2573mwAXFpOrf7rtUecVIWMZqJNDFP3JBpAYMw9Ey+l04ZcXNfghs4ZSHs1vnxn
	 WyCB8Jt61sFTkze6XdYt/k6lquHeLnpZt+Ar61WUh5RZdS+MeyGoeiAzvgKZQDy3w+3cC
	 DsHE0Hriiv2HRWy3/kXowXrxzeRgD1BDVyLt6lrafL+MJAOfwU9qBgvPZGicTOgz/iKid
	 5PJXD67CJ+u1sdrOSCzUTLSf70J9FsDFbCW564dqujJYhTPi8LQUVpZ9nfFUOHuoLGSvI
	 IKDwVlNXFnl5/3PsfoLP13jn4U7T7qC9XZ2Alv7goLigO+I3H2q6kqgcPMviCPiR7BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7VjpnwJ;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B77606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 04:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30B77606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7VjpnwJ
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f77259413aso35744465ad.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 20:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798603327; x=1799208127; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x1RGZrAC2P7yhRIfVPLNu3XR9YVOLKleyRAP1UpiMfs=;
        b=T7VjpnwJoXJ1bWy8zVoP7giNKxgFZjsV9Twd0zsSiPinJZ6rbu7BzikexddejbW245
         SQaZFxBE1R6WliPlkctN2PcAIVbKl3QR1TWTD1rFfiuyvZbAXS5vZjyz0m/nC6PXLXiu
         djAmX4kLTB7Px75EIifSGAd1sC8wIo5x6MvRKhZngu+4aSdzRkygFHrU4X/Rd6ErNTW4
         L1rFXwiGM+lBdjy+Sev4RlVK/gMbkWUL6E6QZ5oZUFYB2n2rf0IwmDklwtB0L2KN5ZkS
         VFnCy+QVa2lYDKklMS5JoH5TvaDqDDEbdsxGo6Tqo5jLKk4XUgiliHUk02jTnHc7d56I
         VY8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798603327; x=1799208127;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x1RGZrAC2P7yhRIfVPLNu3XR9YVOLKleyRAP1UpiMfs=;
        b=tjNcqZrV0YP1BmPDHZqLYxqydu6qycZA4AqY3Q9GTeUfXojssF+4p+uWRjLcG1TQIz
         HyWjnm78q1j69GaxSL9CIcQqy4VibNHmDv8jJKAbwmfeQdexAohzbv8Hka4uEUXrmCmx
         8d5s6YQnV/PJDqrkufYY6pHtofctRzEORbNy80fi1YKRJXNGrxzvmg/x6+ylDOiBc24B
         S1VaRzK9vpeiZLQS8fxl7HmM24qgNulPq7YiBZpn3HOc3blDWu7CRyhuppgVSz0zhPKu
         FScvdpydTeEYLsW5MhvvWcjrAbJaAGqloHg9fISJruDWIBtfIBElhsH5bFhXdHFzoWVL
         0hog==
X-Forwarded-Encrypted: i=1; AL+hErGuZVc6qQYYHjzbmWBYnK7e+Rm4RJobgn1P6AaGb71AFo2XOrGM3UkAPX09q5Isf8b9PvEQ/hg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG06tAnFsMJua8JnxHkquE+jTZ6W6jicgQ7af++WtpnFJJwoD7V
	hKmuOY44+eluVXd0jIsxFUFKqIv/CR6LyaeEDy3lCwBnw0iydEP9d3by
X-Gm-Gg: AZFdTZdSBs8BfWNIwRrT8z2+8SCHUrvhzAfQD7xPkHMuCE3yIFZG0vSpicY3DGtIZSy
	d+4Qq5xH5SWHygGgfZ7A0DaisLQJmDa8bIeUtsHjiEpiL2RYrsWpcWw+QbdDVKhUu2nyxFsc9JF
	iGlP4rKdqVE0AuYEmt0hd4h1Pg0607lkGWzqa0dnCOdVSutJy1cRqLNeWkN/ngF7ZoFRPR+92SZ
	judcDG/fI/mC3RIQT/GMr2S6iU+bphh3BXBl0nvMer15CX3j/TPFwYkuKp7N5dODbpQKfalMA9Z
	Eqa/v8B9DBMCJ0jkwicLqieleeIZeR2cFfwrSIZ+7KJ7I5Wi2KSZ3EUSJPNE1SmvwSDmhe8muem
	axCX2+vSlcnBe1UiWb1CE2e/azsDku7THmSWeQQ2hIQUDh35JixoKfSe4mIz0Q0jRepBdehdGcy
	HcdeuKvTUpdt4hJb5k9EJtNlgZuWhxJyNQ7uxr3VhVROYDq+ma+WPXZFqPYp6KF2RLP4KGqRdHX
	cEU3McBb3cmgqk10s3isunbJng29qdPi5BLRaVOenMgDNl6OVPNtgL0V2nVOFw5oWWYehKRumwx
	SgGkdRLVNWF4Odu7MKk8DqeGjoS3Hz3sEe7n4U+2ZGcfc3Y3Q7zzlskfqmWuqXY85uStz6qRI/5
	V7Wd8nkfW3WvLuNW3fC4kswcDPGJ6C1ybfUWnR2jAxYMTuD3tzpbbUXOLKjZhisDnig==
X-Received: by 2002:a17:903:37c6:b0:2f7:c5a1:ab0e with SMTP id d9443c01a7336-2f7c5b0f35dmr119937435ad.28.1798603327147;
        Tue, 29 Dec 2026 20:02:07 -0800 (PST)
Received: from flipper.lan (2403-580b-35b2-8-496c-cff6-3e34-b32b.ip6.aussiebb.net. [2403:580b:35b2:8:496c:cff6:3e34:b32b])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm218303775ad.67.2026.12.29.20.02.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:02:06 -0800 (PST)
From: Kel Modderman <kelvmod@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	nic_swsd@realtek.com,
	netdev@vger.kernel.org,
	Javen Xu <javen_xu@realsil.com.cn>,
	Stefan Lippers-Hollmann <s.l-h@gmx.de>
Subject: Re: [RFC PATCH net-next] r8169: stop phylink on shutdown
Date: Wed, 30 Dec 2026 14:01:35 +1000
Message-ID: <20261230040135.1465963-1-kelvmod@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <13491649-5246-4e1f-a914-8158e5ebbcc9@lunn.ch>
References: <13491649-5246-4e1f-a914-8158e5ebbcc9@lunn.ch>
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

On Tue, Dec 29, 2026 at 11:24:32PM +0100, Andrew Lunn wrote:
> Did you test WoL?
>
> Also, why is the PHY missing? What does phylink_stop() actually do
> which causes it to be found?

Please drop this patch, it does not help. In a reboot loop the card was
lost on the 3rd reboot without it, and on the 6th with it. My first
tests were too few.

It is not only the PHY, the whole PCIe device is missing: its link does
not come up after the reboot. I will look at the PCIe side next.

Thanks very much for asking the right questions, and sorry for the
noise.

Kel
