Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528085;
	b=Xe3RVkQ2zeUPHXtGpMek64rotzNKfz+Z+eXrygvZxnxqanPLeqf9De6ec+nCLMmLVobY
	 itS9eXsNAha/3bWjCAXKh2yVT1/tf5Tnl1MX7cbYZPvlu84dWM+pC1iDP8Q31nfRioh03
	 0sxjkQQXL3C52F9oii0GusEB1xb+y0IUBol5f/zLYYjPOdPn7GsEbxz7U+QCMCyEmzfez
	 l45hBYQPn1+kT9xZXg+0dnyoxEJ2L6zZMVDiAcE83MGnreTMusHm1tl4aKLvlFtAGW/57
	 l3cNdDq5WT0NlHLc5rOQpnLytOgsDoNHWBpgKUegPAzmRQ4at5IcdOXey9QFGSaPMUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=bGAaGSbTeVj15Vx8VmsXITVKJKxbdj6+naUJp9y/L4M=;
	b=pQVaGs9azDgBZ30UFOje9efXIz3B/Q0l9kREQK7FgWYjNlol9UvteyoXhC3TXSnmLeO0
	 nT0LItflcC6tKI2lLwz2wqGC6isIUTDCRxTTW1qC2VhuRpgeTlojSvDtDI+lrdiHdEGKL
	 5sUxLdIr8oqYLR0h5ZglJUyzWIWuRF1Cfk+VPzAmZR3g3lH6X40QbrPUFvuH6zdTzFbsT
	 xJJakIDf8+0CAfr/4hWzli710SZI0HgWZAmFG+ZaM/w/4amjVRUC7XszXpEHS7aoGYuDE
	 7acgvpUniiJQMO4lCDpsWg0rFGnSfVFiwdvX/WtK21AnpfbJtwDHIb3o+DA4DJE/GHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=e2otw6SJ;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B677606A33F
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B677606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=e2otw6SJ
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4e8cea62795so553250f8f.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797528083; x=1798132883; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bGAaGSbTeVj15Vx8VmsXITVKJKxbdj6+naUJp9y/L4M=;
        b=e2otw6SJhGElxkXlE/NcteBupvc6Vilwy9kpS2yjRFTZ9kFGt04CvFn/fO6375l77Z
         hO6Acc5X2FsFoewN2uJklAl7m1q3PfbHPG9cNEkcmoQ+UWlU+cXVqF686pyxVFL7ryj4
         Fv6mumG8QlyZxiKNvTdcPj2RaNO0YBp8knFto0Z9aHGojMptqD5Rh4QenjWAAONwpLJu
         mdiIr/GrEOZOoPYI39jMOYvp7zjNclwscTW/gxjYRoaRlmM8+PzpBU2Ov7s8xPnE/K9p
         CelaKTMK6pDW3G7HLTpTamPxSrBMeeVuyVs153hkTuVvg8RJs/4uRxN8ADC4Bcqf8Xiv
         G0xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528083; x=1798132883;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bGAaGSbTeVj15Vx8VmsXITVKJKxbdj6+naUJp9y/L4M=;
        b=pVe8z0buuqZ3YGEfqJI+pOeDzhWB+ueicMZFLc5Ofb0mHDdiQ17JkLK/QvH/6NZOCv
         ohIPySW/wocxP0Tbh/ZE3v/hwmx279/mLddjMLX0/ScmHbyXFdQqQ594JOWl98dO5Cvx
         ZIQcEhVACbV8iny9JrbExr3WvzVNwJdjFC4//ySyZ1P3E9pWdYkPHyIrQnAorKFfEC9F
         3YWIP6aoirn/KE47XeyDXOMGeuEnTtzmVEmWOg9l6d82pjagP2aJtmoU4ohOMT85rS3T
         atfgv2ix/uKC/0zPm4gB0VKv+qENVxgpjlw5vx60dJXI9J5SIfqtsTHezc8H2J4fbeut
         e5/g==
X-Forwarded-Encrypted: i=1; AL+hErHnzrPtG1Fb7XVMFfs/TT1CRyhYa39H4aPLMi4lwZ1Wh3g5yG6UZ/574JPY0NApAdcfgbvDGf0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvlb7Ten7DmzlIl4jAPsPIhm2/FIWqaed4t3vjLPTv099ZpoIQ
	mDV4EQRVzFw+dzPKrJgp0irkYFX2EB1mF+0DIOCQk+MQi8Nv/W6NgTZ4E0rVixPfDA==
X-Gm-Gg: AZFdTZemJ0iEcwo+NHXV9UHFm81YA7gR9yWf4k9VpeTF2cCeQBXmGdubvw3suhoHN/l
	ojRypIEJTTpt0KCkFwZSK8xgDcUpq4bdP9WFvorBLo/Bs+nSPNJkgqUNkUTtomiwG9sUm+omSPz
	ODYbl8rTkfwWV0COvHIyyl3V5sc57a5su2Gg1EcehjaiCDgkjzMuOmZLuNzPexsncj/Y/fK79rQ
	18bCghKbeYYfa8iIjuh00+iDCGMsr1xLPTr5xjNKKik67sH3YDXGBBSHkq2k2HiAd+PC4Nl0oR+
	+r+wPDQzj6Ow8s9Lto/rjfZS02cqFQyzscy0HK4dmsJ/mdGIkgglb58B0+3ypmyiFh7B21VgAHn
	tj9igdkmeilUrS6C8AWiC5pi+IidRsT9Y7Fdl3q/NWEgxHeGM1aKrPth2Tbb0OCxdKnqHv/f8Eq
	/BHSBLNRPSZibT+ZHMhRUimiziNwGxN10YCIM1KpIyzwvdA/kYrLkq0GWji9mdTUZCLNKc+2GYK
	erZXIIG8RYTAYgAgZLWMxCczQCzQqrEm7jP3jvn1u4W67e+Khw7m7YeP0xWfch2teammbpJTlGb
	1KWFlQf0fzrUccCtV+mL/3VUAND7wTUiubFaFi0lvEEN5ARDcCDnuZ9HFksBCKbVuBLtjHjVq6q
	Ju88=
X-Received: by 2002:a05:6000:238a:b0:4ab:1d39:92c3 with SMTP id ffacd0b85a97d-4eb84e00274mr8485553f8f.20.1797528082836;
        Thu, 17 Dec 2026 09:21:22 -0800 (PST)
Received: from localhost ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb6d1e21fbsm9918963f8f.47.2026.12.17.09.21.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:21:22 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 18:21:19 +0100
Message-Id: <DNN6IVVJ7N2D.3GEDP49AA2LOG@9elements.com>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <marcello.bauer@9elements.com>, <linux@armlinux.org.uk>,
 <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-3-8197af91cffb@9elements.com>
 <179743125681.3136.18174532911063210337@kernel.org>
 <DNM8ZTWZXPD7.2C7XZ731TKN6Y@9elements.com>
In-Reply-To: <DNM8ZTWZXPD7.2C7XZ731TKN6Y@9elements.com>

pw-bot: cr
