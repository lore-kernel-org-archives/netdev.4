Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117547;
	b=twA/Ouj1vkEM5aN1TUZR26WnM0vxHaBFs7NPAp6YwKkojpq2jqX8PQ5y4vrTkOKo010y
	 9lmvZthS15uShAe5eqXyqPoUI22l5mOoG0YI7oTv+Lxu6SnQ3RJdmsmxETl7i/4O1JtLu
	 c/TAerFw/lV1XwPBW9XCgH6uzC79QMNDWCK6FDiLSsW3abybinBbfEEd6QjLsRpftpV+5
	 tOLxJNCjjMBd0qXDDI/i+rB3xOM+ALY/Lug2x++44NyKDls8uiBpwjQzW1eoq9oz5oZLC
	 iQGpsoXC9l2xRbNQXWZIhzqQhHYB0TaCFrBKUgTIeIoELX5MepTmz9CbRNxRmYYNIbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117547;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=vaIDxeIIZEnP1YHasC0yHQqge34xuK+W1Fhy9uUer5M=;
	b=fy8XlUfX8Bk0jwexh8+xLF+bbHhJseae6iKryPUmcv8NjL18li8WRMuVu22nk4qXstLy
	 4BrOsO7VvguWefQb4fO2G7bPJDlg4BBSInuWx64X5JtBs/nxLFWoofjklnf7YSEeutllX
	 16YmYUUiYk93PRipNn6STLKUNasla+vLi+8wM/B7lifli6kNe5nRjkRaQjtz7CO520UYf
	 h4hHfJ188vNdfMjnulq6noc2IXxw/3e9Ucj/blwdxP7e5TJhGcDBUCzVnOooh2Emdb4hG
	 i2bOHAq58g33rED0MG65hDJds1m4mPeEko17aKkH0s5qV6cA9lG1KhS8i73UQeAYJGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A81606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 09:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48A81606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so5661112a12.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 01:32:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117546; x=1796722346;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vaIDxeIIZEnP1YHasC0yHQqge34xuK+W1Fhy9uUer5M=;
        b=L/zVC9yY5ryPEKHliKfJdstIuh/07Dam3nO1A+SpPXZeArcLNd2qhImKCRNuUS63m9
         Yr6gQz6HNtygzisI9fiU5N43hrisFv0h+8B/f92Hh9z2HLc+KY35KbAttsDfL+44pgox
         F2ZepwcrzpFzrQgjk6pZw5XTrOz3YlCrThlomEZ4NV4v6Ei2NTsqeDvZld8zfqNjYmHm
         a6mSJmdsogIlHzP5TA/lm2bJRwbp9CwncEc2XxiaixK/+YCjHV5+2euwdRY7jiLzw9ha
         qjD3iV8a1sRMlOmki/MOsLp3u6IqYcYDegyCfAiXXPR8ttA/scOKEDNbdtbWV8mMt4QM
         pzag==
X-Forwarded-Encrypted: i=1; AL+hErESdXUrbtGw/dfgM8g3ohx5jonpi4jv7OicVK5JvRk0iz985w2/uXHoORqGyYldio4MycEQlak=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Oba2WZQhrGPIa3f85LoXFRZw8jWWixwZzGOi4/msWh+X/sZGG
	+VamkqFScAb09NbvY1rCes8NDJREcsSwAWNnqDTHJXHb8UukzVu34ROqeUimJSpX
X-Gm-Gg: AZFdTZfJ018WL7ZS1VYj46sZDUAbuRaCTGRcTThGpMS/JlOR3hqMXqhwwkPiS67ZFRB
	xXqTckUScLOPEt/MBTJUybyzNaHZjsZAEjlEQfdYd8uqrk2n9PLMUqe1N2fmFRU+m/4C41LiWV0
	Cmmj08ECdMZKgnzIA6CUqtUlWms0leluoWNOov6FFV93mYlVHlVg6CSq4O78X4VpI6XRhGjoLze
	tkDSoSGSp1E8CH5l19yPwc1p0gyhA+0S3yhVoM0BbGQ24i2vdcmjCh5cGAfRkesv1q7MiGMIfLJ
	D/O/+KtVjXDzfJatA9ZzDJjT5Uhr5L7iUh8sQJtVfHVaXfdChozXgAEO5iNEUofiZrf7Dc8bofO
	WCgkFnSE+zRuNl7BZL8+do/Q+d6h+ubEPtRx1Bc/NjR5wx3n5XyKlihj12JFwb1XPhw8Ad7gBz3
	eekr/KxcRYzjA8T+WI23a8XyYvpJlG37cDB1SukOd/JmZ1EDxJcdld3f7VC01Rx/SerTETGbs0S
	Vu0zQFVl/D61P60qpHxZkWqKtWAbG2binZXSe1m2LTRgZMJ1msLLcLVZhggQ1vpRB/XdejHMFX2
	Y9o/4w96VCCWOdlAAf8dtciEuG4S+4J8s8WtOLOCRHByNbMgHwO2BQ6UFG1lyB8AsGDBPE/0Tgz
	x/5o9zj/YqBfDb3TiA75DahU1mm6wHl/fN0++xQpwH85AZFGCFg9jBFuXW2YZ
X-Received: by 2002:a17:90b:4d0a:b0:3ac:ea3b:f28b with SMTP id 98e67ed59e1d1-3b41c9cd21fmr32127267a91.24.1796117546434;
        Tue, 01 Dec 2026 01:32:26 -0800 (PST)
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com. [74.125.82.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d639fdsm60081395a91.10.2026.12.01.01.32.25
        for <netdev@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:32:25 -0800 (PST)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5b910c838so1633800c88.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 01:32:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHYQiL+SjOOUlEQobYwyHsQorCx+LYbk14p9VvN1mxAUTvgKvrE0FGGZ+CDLkES4Q5+LIHlo0I=@vger.kernel.org
X-Received: by 2002:a05:693c:87da:10b0:386:aaac:7017 with SMTP id
 5a478bee46e88-386aaac73a6mr27483592eec.26.1796117545078; Tue, 01 Dec 2026
 01:32:25 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-3-21e6f1c816a0@telaak.dev> <80f76cd1-5fac-4809-8ab9-c6ccbce647fd@bootlin.com>
In-Reply-To: <80f76cd1-5fac-4809-8ab9-c6ccbce647fd@bootlin.com>
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 1 Dec 2026 04:32:14 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ4hsvoPCcRKewzNmLdZr0jY15_tPe-Qcq=Pdc2Xu+H+VQ@mail.gmail.com>
X-Gm-Features: Aa3M54pm3-FnhQiyvyzO8ljGZ-hV6cavung4sYKUwmk-ESmglFh9Opu0t17ZJSY
Message-ID: <CAPY4CJ4hsvoPCcRKewzNmLdZr0jY15_tPe-Qcq=Pdc2Xu+H+VQ@mail.gmail.com>
Subject: Re: [PATCH iwl-next 3/4] e1000: attach a CE4100 PHY through phylink
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Russell King <linux@armlinux.org.uk>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Maxime,

On 12/1/26, Maxime Chevallier wrote:
> Nothing mandates that the PHY you've attached to the MAC is driven by the
> MAC's mdio bus. If you have an "mdio" node, register the bus and that's it
> no ?

Right, the PHY can be on any bus. The one limit I would keep is
registering it only with a fixed-link or phy-handle. Without either,
e1000 still drives the MDIO registers itself, and the bus would have a
second user. Does that sound right to you?

Thanks,
Joseph
