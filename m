Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518492;
	b=GuBNHR8EwHMSOrf8Q5tPfts6RtFyO9gsgSId9eXugb7YNR0pgRTXUySIP4YqszhvQDIZ
	 qiMv2obJixubE7BoQoiIY7LJBh4/7d1XIkDorgUq6z8nNIxlE3ixhG+Sbl8GMH7fY7Opo
	 Q18sB+eiT3nSkKnUW59dVdAPcGntGhlURW0iC8fgpEIpSPf0di+Y1cgLzYy8zFQvIDUtG
	 oJZO39r51CIVFgcTQMSokbxZEx2h/uOmL0YC9CODxoAryU26q53ksHqCyUyDZWnFdruHj
	 JKL6rmQoUUR+/KdDWivzhArztFMGdm+lF6SfKCDFC342ONa++YwIdvDcZe7hXhDiKfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=s5YTMqsAUZPPr74dHgeO8llhV3jah5CTWV+yywyVlyM=;
	b=XhKO7Au20UwXylL8G87YDGMDn4a1u2JaHqX8+gIvJpeLRgu03bWhmB3vXaiH/2nxKyTU
	 hejxK0RZFdr19HEzmBrU/anqjBOfCR0nZjeRi+ofhXrcC3BoQ7LNtFjz6SbLnvl1TBKe4
	 jZDXwQ/Hg3WFJn8ZDweXD72hdO4tekrnpkol4qTtCAYb0TMcFzOgaWdso+hE/pF3j+vq4
	 7nHU4Cx981tOGcLvowmOhUMTly77Yi8CapO2eTqsiFMrd68CVh+L8Ddu1aSWL79dIdI4s
	 7ts7GLjZdi2Zkvq2sQ5KpAsuDBV/WPFyxQxc+mQ9O8a19UO0C2b5NkdP0b32Eaq7O9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fsqmKnmk;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54753606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54753606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fsqmKnmk
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a68f888a41so849715e9.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797518491; x=1798123291; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s5YTMqsAUZPPr74dHgeO8llhV3jah5CTWV+yywyVlyM=;
        b=fsqmKnmkG5rZKaJo+gV+lk8ipAeYKj/V7fTorq6ZDq1y9SyqaUnDR6AbuiZeuiXn9m
         gtnv4O+Ltcwjrf+RNrBnFh+rAlulyF+E6m+owETalp+WlwSnpV/A8EqmDlZ7iZhS3SoB
         XOo57z+W0dPYtCFoG5//QoO3m6KkYC8/T0/xk1QfT9WE3FToa+EvbNi3iPuXillnrj2S
         u3MlRmXgRd21mXRXJZ+LUrN8cTbij9+c6EcF1Q9DoceJu5MoEla+nGmsWfb1Wc0bul8O
         ZF3e8gd7vhY98scJAita+ehqfTpKMl0trFlJX2DK9e1l9pfoDFEEfOuEM2B+GQtaubxG
         l0iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518491; x=1798123291;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s5YTMqsAUZPPr74dHgeO8llhV3jah5CTWV+yywyVlyM=;
        b=2Hj24asQLX2rkNh6Wr1oQpyT4vZK3fnMlpbq9v9aZzKEpK6ndyFlKbnxGrnp80UUMC
         sg5vFK/ZkWUubmVFB4YiSmSTHCxMjBVRUexfzQDAhKlI3YEtYH/yzcUoeAoRogrKb7yR
         j2IC5lqAOCOrwrrlllDcRf5KsKYx/thUjifcU4nXKayGupVaZTPUHAX0Z39CuwTLP3M/
         pWgT+q+zFFM51eW6T8xek1aeI412V9B86NaRZlV24dOQafV3iKOOZar+FGNxPvA+bvRj
         RO2hEFD9Wm+p7shTBmNeMsWPIVh3b2YuQ8goL4FRQzM4q2lQX67pAWUnfUv07CESFbIp
         p9rQ==
X-Forwarded-Encrypted: i=1; AL+hErFBJ5XdQBx/aVnf74RSY8fKnLNyqGySHsQ3LNrFFh4xNgA7jvvrwSFDXzB6R0zImUzj7zIgpqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXGUTVIw/Do03Scowla7PCxUWbDQNvohWEjJMNMcWB3mGamnbw
	7jB7umfXntaReNwT/k/PEfKLlxIaj5/ScnDx2ThXvfRZmpl9aBAOqgSX
X-Gm-Gg: AZFdTZfUC5yKVW0j9RYYJyRr1S9GFSAae3k81IBQtwhPVm4Gps4H96Q10oJmbsKDVk6
	ZYlsau/nw/ibOn0W6sVkQ060qvY1l7B8J8+3wVDmT7jQQ48LEu6oa6aQzX87whk1dUGcp67qOh6
	iBjuBnzNH3/cs0Dt8lzT3Nsb8vJgPSqHsrNmX23NI3nnB7Rzxx7T8SiZ8r589j7dHw+4WoDOr/O
	70G9Qlyq2GHXWjlvA08OCUwGMoYLwkauxNpU5OnvPjiylXojI5EuXvoMoommgbCPtctxnX2We2j
	HyXK8U1vBu4ghfdR+CtV5E/2+WD8Vx7mWk3CSm7hq/RzZZ8GlzLpxX/pbwRj2RBAYS7mIC1Fp76
	i1VChmCgsyFqbiHkj8pdhPWRIco3zFM5wIa/uOvfkmP2c99jwZN0PgxXck5O1DP6DiiRlh6SIyW
	aE4UX5qlwGmnWlj2aFjVXJcbIfXpaBDGEyRD2w35LXKMTl+iCz1zS72tfU4+wd4k+TxUAMsUHzV
	smFKaLKVpCu6/SSPU4sYlZCin1dOiQ5olWWnvN7O8mROLDxI6hi57iYLOJ2wp39hlAM0P/Ox1pP
	RK0VtadEKaQ2/7Itf2mwVqaQalTHEWK8QNj+FKntF/4=
X-Received: by 2002:a05:600d:c:b0:4bd:857f:c20e with SMTP id 5b1f17b1804b1-4bd9e0bb301mr28238015e9.2.1797518490695;
        Thu, 17 Dec 2026 06:41:30 -0800 (PST)
Received: from skbuf ([2a02:2f04:d204:2901:cab3:127d:5571:8ee0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm312256865e9.15.2026.12.17.06.41.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:41:29 -0800 (PST)
Date: Thu, 17 Dec 2026 16:41:25 +0200
From: Vladimir Oltean <olteanv@gmail.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: theo.lebrun@bootlin.com, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Conor Dooley <conor.dooley@microchip.com>, davem@davemloft.net, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Madalin Bucur <madalin.bucur@nxp.com>, Marcin Wojtas <marcin.s.wojtas@gmail.com>, 
	Alexander Duyck <alexanderduyck@fb.com>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Russell King <linux@armlinux.org.uk>, kernel-team@meta.com, 
	Stanislav Fomichev <sdf.kernel@gmail.com>, Bobby Eshleman <bobbyeshleman@meta.com>, bjorn@kernel.org, 
	Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>, Daniel Zahka <daniel.zahka@gmail.com>, 
	thomas.petazzoni@bootlin.com, alexis.lothore@bootlin.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 4/5] net: dsa: Let phylink manage the carrier
 state for user ports
Message-ID: <ayP0fS6uSRqrd9cO@skbuf>
References: <20261216105015.599270-1-maxime.chevallier@bootlin.com>
 <20261216105015.599270-5-maxime.chevallier@bootlin.com>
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
In-Reply-To: <20261216105015.599270-5-maxime.chevallier@bootlin.com>

On Wed, Dec 16, 2026 at 11:50:13AM +0100, Maxime Chevallier wrote:
> The carrier state is set to off on user ports, right before setting
> phylink up for the port in question. phylink_create() will set the
> carrier off too, so let it do so.
> 
> This should have no visible effect.
> 
> Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> ---

Reviewed-by: Vladimir Oltean <olteanv@gmail.com>
Tested-by: Vladimir Oltean <olteanv@gmail.com>
