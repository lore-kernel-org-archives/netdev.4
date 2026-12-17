Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472238;
	b=KtEcZ/i0V6jiGyUoFZARAgj2WOokJ5Ha08FjTDzta2ljDNLaDzXOlrR/kTIsa+ubjnn5
	 gZ6C+c1f5O+iw7HIGSs0hnJGBmmc5y09Nr43+lXfsYc1T9Aq86tEIfFJ0sb3Ki4/3W6xZ
	 3MYDnfiSdOF1GTNwyquBehub44odWQHxdS9s5Hgo4eH1f99de/hxDyzC8mKUQdjLsAQCE
	 dKCoiFDeWTZiB06c5cp7Z5phcVp1u+eivVNMgV6ruLTCeDv4DRn3raeZwkDFVYSrGbLkq
	 TDTaQIJNjZ+3AO72DMZ8QPzX2ZasBlfnrubE7jY1sPUnQFPOGKoA31G4bkIYC/pU+Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=pneNLpJWO7sYrjd/8M+VQ+M24IpeV2ZsPi10j19gtKA=;
	b=YkKA4FU7+p9dOodGdYJv1jyJO7XiVAj6fgDB8Vefot4GaVV5uOS29xpCL26Q/LjVqbgD
	 EIsp8oCqRL//pY//wxdsQlo2U+huO5RNN2o8rDD8xHHRr8jd8S1k8PmaIIjmU5XjjbNa/
	 uUi0ZR0qkEaSNlCkUzdRI/WCoSKhKFXbm4odFsjFd/tR6GfW7+ldRA3hKamK9G1OquGiH
	 SLDNpjaDkWmjn2iHrYgKvBU4DxdtzBzr2W0K4ipW/WqVOTaiggXAk9RB7u0g/rreuNROG
	 SQ1G4ytefWp8bF7n9hrwT+Dlbm4jSbx11hCOroW1OVMrn/9yBNsgLllwNGRbuGs7ZOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBtAFGTW;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC098606A321
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC098606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBtAFGTW
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a2dca7d39so298771eec.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797472237; x=1798077037; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pneNLpJWO7sYrjd/8M+VQ+M24IpeV2ZsPi10j19gtKA=;
        b=TBtAFGTWntUq0IpkAxrrw8J5+f9jK2Shr/lFfkAB0oiaT0vpWDQ1YoZcEyQTqKrG3S
         jQCZJfzBVn7tpuztf1K+5OhrCgc9lddS5XJ2CZpteyqvYIxd8h4SIP90aUj+AJUYwQRT
         1LKgMleYSPZnFV1Bj4gC70UcTRBEHCdMi2842RkEAD2zYlWkXLgSSV02zl8DyAQtOkJz
         R6cr1MrVE9nrQ6s8g1SzKaHgvtixx3l8t7C5NAnYej7GYp/P2DhiTMfM92aW3m7RTr5J
         PfKOP9DgXSCW2J8Qf/cAALovfrXK3p2MSn24Xn+vqC+d7EgKnRyv2SqzEGd7D7rMsmXd
         VJ8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472237; x=1798077037;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pneNLpJWO7sYrjd/8M+VQ+M24IpeV2ZsPi10j19gtKA=;
        b=tg/odo96BJ1V4tc5LWStTHSbUi5WIjtcVGXbuc4wYzo7YZ3/Fhlz/9rUsh1pk+BW/Y
         1BZn1WCkOEfh6y3QifoDVrsl3PPd55MqMaHRSHK8EV8gqXsxRZXxtexX1KdpglVDmGuQ
         MV7BMYxJTQBpIRjezPKLvk+M2DKWk3+FkfTMtpEDboOt2e7ZoMeB/ur4Dydrp5/nY0AX
         qW6/1bo34iTtF1D+ZuWuPAAWa11eA/5ZdKYqnFwo9YgbtBd5gf/9rL/DlBwK3t34YpKq
         cGf2epsgaIa1CwUBRNnTO7G4B8tvuQbnBFRsyRwp9xG40oMcdP78QRzDhlCpwmPf7Exe
         ShGQ==
X-Forwarded-Encrypted: i=1; AL+hErEL0gsbQgFPmPTXMiq5Zf1QlFtVWk+w114GTce/4VqGYOf6dyPpMEx9iouOQ/MopQSeJJMuVO4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5v9sm+YBcTrpN5wQFnD6+PL9C9GoTgx9B4yK1VY0cqKX9ng64
	aCpB1Pn2zokUu64nHaeRQc/kc/VWp84YZzfoLcf8Kq9bFiTl48Y6Osbj
X-Gm-Gg: AZFdTZehX73bj0EeuZyWvb1fxmiQBwBBWm4TztaCHnffZVaRLxYbOsgxQbtvc3YHUU+
	jn0PFvMcEDvoi7g7eB0DDU/hScurQpF8lEMJOPhFjT7Pf149g9JlmoYVGwSmedqgIla+rnEZAQ0
	3ixaDdZqI3XKesg9Atv4RbJtxWNedOEato7XxRiKOM3V8NV9UPbvJIlieurYpi6IK4ndmsVuyrY
	jnPuWMfqUhnWG2Ra8Tvj6vadzct9NRJOpTk3SMrID89mO2YrmTpOTNqkGXjNIi7KhJ4xLn3+65O
	KPkmr7Ox2ZAZj9tNyfiy3sDs6PuZxZFdiK0wDsFC4H+FqNjspIlWaI+PpE728jNTfHxhQu638kM
	iypLm6POowt4Hg381PbQa4p6VIgGmGRLcTG5F50zz0EmNWyh9A7iDd7ZQXIvHM+yCrCvrk8wAQB
	E0VwthywSSmWEVTPWisLFTLlx37Um3i3s9yc2jSQP3XM+CsOhnKFBdrbTAmi+R1PHCZoyU8yn0T
	PBxvpSQA2V2RDAILdB8GPhatOJn/feHqbfV6rNQPRAmW98qeNII3l3XpNRVnGcUG2aSMs3iRbJA
	dzMuAL0auRBStFcUiJ5JIQ9WxsgmPN3NmLhRXv3rPSj0QXEFpwS/32ct2u9pZ0V+yCSf2tA5cnw
	6kWzutfm+bSRiPUlbACx/FXZJMCn0Vxqni4gVPr1MyZ/8zQ==
X-Received: by 2002:a05:7301:9f0a:b0:38a:44df:5d19 with SMTP id 5a478bee46e88-38a725efbedmr226491eec.19.1797472236355;
        Wed, 16 Dec 2026 17:50:36 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b783dc76c5sm13976295c88.0.2026.12.16.17.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:50:35 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: sashiko-bot@kernel.org, Wei Fang <wei.fang@nxp.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li <frank.li@nxp.com>, Frank.Li@kernel.org, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v4 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Thu, 17 Dec 2026 09:50:31 +0800
Message-ID: <179747223111.1071602.5972796294387759059@gmail.com>
In-Reply-To: <sashiko-outbox-272125@kernel.org>
References: <20261215050030.1809001-1-shunsheng1218@gmail.com> <20261215050030.1809001-3-shunsheng1218@gmail.com> <sashiko-outbox-272125@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 16, 2026 at 05:01:05AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can acquiring fep->tmreg_lock in fec_pps_interrupt() introduce lock
> contention and hardirq latency when hardware timestamping is active
> alongside PPS or PEROUT?
>
> fec_pps_interrupt() now holds fep->tmreg_lock across the cross-clock-domain
> FEC_TCSR write/readback polling loop. That same lock is taken on every
> received packet in fec_build_skb() -> fec_enet_hwtstamp() whenever RX
> hardware timestamping is enabled, and held across udelay(1) in
> fec_ptp_read() on FEC_QUIRK_BUG_CAPTURE SoCs.

Thanks for the review.

Some additional contention on tmreg_lock is possible.  The per-packet
timestamp conversion uses timecounter_cyc2time() without reading the
hardware counter, while the TCSR readback loop already exists in
fec_pps_interrupt().

The shared lock is intended to serialize PTP register accesses with
clock gating.  I don't have i.MX hardware to quantify the additional
contention.

Wei, do you think this warrants a separate channel lock, or is the
current locking scheme acceptable?

Thanks,
Yaohan
