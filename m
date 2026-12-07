Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644180;
	b=WGd1QyhlRLU5pR1+00iXjY6bBzpHfRNRWf05o7pSDcmkCS9MLA55qIpH9q3f9olS7i7h
	 8roGlKbwogtKOySKYsKpFWOH45mMnYmF3zaZXADj06lWUD1WKf/gQ6IUBHledueU0YTrv
	 mkPJ/RNpJmdGIH4iNjUARoVTe2JpAHC6G2GqUb/vrgzSKl9WkFcCbFhVES+x9YqLYTXuo
	 tnuOdS5NOUtAwbYYr0CX2GtpBwY3epe3dytM55wZlJM0UjyMVbC06h/R8H4kbqCvHxfUN
	 XpMmh+67pJJMjbmu/m0OomkPsJGOl8g0yur0p1lg3mtIdUj5yaGtQzBMatONHynOxmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=RU3sUy5Ouz1oYVCFjSMPK7gp816zJEJfMrYG0DVRf+A=;
	b=bd3A8KNT49szGTZvcGRWeL4xj00OIRmMA/9KnL8HoY2waLqLbd0o9VB9a8SufVi+vqKG
	 leZmsFuUKiJL9g4daIcLifyW6wdCe6FbvtyRlIuEN7zZ5pzu2fTlDteP2w9rtnfYDqfBr
	 ebk+jS/BwPP9gYhmPRLr0DYUM3WLGLGE9hWoBiUnUMCzVZU/MLn/oynbJ29Cp2mtcc6KC
	 0kr5Xo5BVzvq2DUfuNy7mktWVvqgs8BZSSdYHWKM/93xYtR2GcYcybJjx0FeoIQ71Ke3G
	 /1abn0Ad2lCI0v8lDO/B6lM+zdVj541okrQTcV2sAw6Lz9SZRVLnCw0B2wkcu/N4Umg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t6/VzEqi";
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407BF606A322
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 11:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 407BF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6/VzEqi
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2e9ae391a05so20804945ad.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 03:49:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644179; x=1797248979; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RU3sUy5Ouz1oYVCFjSMPK7gp816zJEJfMrYG0DVRf+A=;
        b=t6/VzEqi1dsWdMI2+cjUq38iIJs67zoTW/VxNpyIKp0+asPIIAq/+sITDZiOUDCZ0/
         l7kwjcoT9MdmFFUmaiEBgLozWp0g3jp4FYZJvp6VU7xHye4/URT14faKJmXSmKbRPs6S
         RHAFAo166D39CM2AfWJNH8e8KcEvN+Klqt7KJzXhpuX6QpjTqBw3iVAuv/rHRR0ZT/sf
         wITgy+lEe7GKWQdDnpd4OVSX/hyS5Rraj3L8SKmNkFIK2wcRoWQU3OxKl6hNIGG10ORQ
         1oRlyjGgqFBN8jcJvvSRyniwivR+hZcLuREri4ZzlwfVCvh3BfKlMD5r9as2AP8dyf9c
         15Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644179; x=1797248979;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RU3sUy5Ouz1oYVCFjSMPK7gp816zJEJfMrYG0DVRf+A=;
        b=BcX/RJfuLOICWTUGZMPIcKu9ovonAFeHQcU8ABbvbBEiPoREy4a3/V6fi0ksyaciP3
         cltIPkTt3OVSdT9O3ACcUJ1CIUcpYrOWxNeza+0HDQm2multUS3Th7tfrTIIYYra7ffu
         Qgc6DAKfK1bF97jPZ8Af6L/eQ+olFvCNpM2NOQ2wi6acAemm69fJ8k2Kp7TWXWEGp/2u
         i6d7MS/q/hN3cT4fOlu/IbcwO/hGK2bKkAfzChXlGGSDPglAqm/2zkLhMBbNTP4SNUAS
         IqGlUfFDv9XHdQBr73J+k4CJqDbWjDKxSm0GcEhYABxsnRLk0Zf+Uy+mgshPCJyI21km
         vjPQ==
X-Forwarded-Encrypted: i=1; AL+hErERvigYOuRAXn0gz9vFFfYMms0kIPjgBzPhu3Wd2QA99pjlhzrv7Ncf3D8r04kffDglxRhA2lQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSRwd5UYNIrnY4Yz7WUFr78vQUpUgllmzLzg0SowBLfXbc6vKD
	dY8gUiTTn1pIkUKFBWtxtRPEUDxormF7710O0eqp4hhq3WVbq1yp7/dh
X-Gm-Gg: AZFdTZdoeop5njdz5+/XwSi9vFWoLoqimsJsVBWwE/V2OjzQdy27IWWbZEf8jkeFR1w
	AQ+pgyJwcI7xYVUmJN01EGquJFqX42Gn+Lr10oDC50TpsRikXYrHJpNyQTDoSvUpYQ778O/VQiN
	gNk276YcHDg9KTUPUNiy7JN1OUxLeAq4CZPDa8U0P8AStOA2OVRmBTZiLGIFjnGPqd+30AmZmvz
	dodR2ZTqa/Awcf/KrSXECYv5DaHPw9RtLqknE+5zvEMqVb4LbPwRZ6kVdPqLcclO44fmDTBAujR
	k+nF7pU65X4Nn9GSKaIhHOv9pA6UzmdWD+Rsxo6JxCcaVTCXclbi1Aon8VvVrRmC+NQxReJnN/H
	G6lM0yLq3wMlpe5/IHOtItvDfLYvI1lY5H40DuEo99dtQ1zFUEqkf4RkDMMZ+iWQrFM1HjlPoo4
	53f/q0UupZim/cKqrrwEcOYI74CeBT86l+//PP15GKgxk8EpL9DbtkvaOfzWHnJ3e3smuvG+g2P
	d2dgYqMjHY1SVVszxBfvyBDa7fkUL5DAWltnDTKBnSHy2Stl978yY1N7F77WkUbHVZXJSWVZ2vY
	XlsaSYffyOtoBQOZ8pw4MYxHmcE38ro3eKHzasGk80r1A1cLkOg/WkRR05St/vvAGZYfHm4BBoJ
	hfI1tDNEqrtM05TstTgYrT36XVg==
X-Received: by 2002:a17:903:1246:b0:2ef:f2e0:db0 with SMTP id d9443c01a7336-2f1ba24f2a4mr73292045ad.10.1796644179281;
        Mon, 07 Dec 2026 03:49:39 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f92b3sm49880335ad.21.2026.12.07.03.49.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:49:38 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>,
 Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 1/2] net: fec: ptp: guard PPS enable and adjfine when
 PTP clock is disabled
Date: Mon, 07 Dec 2026 19:49:32 +0800
Message-ID: <179664417251.2893787.1132038851093112975@gmail.com>
In-Reply-To: =?utf-8?q?=3CAS4PR04MB9338FA575C86EB22B071D85588572=40AS4PR04MB?=
 =?utf-8?q?9338=2Eeurprd04=2Eprod=2Eoutlook=2Ecom=3E?=
References: <20261207070110.2593457-1-shunsheng1218@gmail.com>
 <20261207070110.2593457-2-shunsheng1218@gmail.com> =?utf-8?q?=3CAS4PR04MB93?=
 =?utf-8?q?38FA575C86EB22B071D85588572=40AS4PR04MB9338=2Eeurprd04=2Eprod=2Eo?=
 =?utf-8?q?utlook=2Ecom=3E?=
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

Hi Wei,

Thank you for the review and for pointing out the additional clock-gated
accesses in fec_pps_interrupt() and fec_ptp_pps_perout().

I've sent v2 using tmreg_lock to synchronize the PTP clock state, while
keeping the sleeping clock operations outside the spinlock. It also
guards the PEROUT disable path and prevents it from clearing the shared
channel while PPS is active.

The revised series is available here:

https://lore.kernel.org/all/20261207114906.2893788-1-shunsheng1218@gmail.com/

Thanks,
Yaohan

