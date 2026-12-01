Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117539;
	b=sz3kso30wOqNRjPWEw7D6K8Odz4/tsm7oZsiINVVi8PPJ4xP4dmIDz5S7FRCSni/UNkV
	 gaPiz2HTUE4/61ew8x/nSuhXuM2VblLlpcmj/7H9QBdfU7fqiUcuGum741qEVvx+LphfA
	 aocd2eqrL1ihJ/40WM9cx5BxJjxwd1ejZuO7p/MetcS/ONW0Z7Z80X/hGA6XZbLqw/Hrf
	 bhHWHmb/x/3tRoclDSVimyIu7GEWYG3j+XvX55syuF+X/uQg7j7FMVwNTIPan4JZ41lGH
	 Sr5hbImKC3sH3O1MRGAkcg7Ax7W9RXEg8FliJUdhn/1oZJC8QbmUB6pfrdF4+5ks9sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117539;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=dq+ID7FAtdcljZ4POSlCeUgAZFqcMYg/JPsUedQ4tyI=;
	b=V+GwbUJ7+bC4JY/LO5/BTCOJTIxsAijmp1k3fp/zmfsJ6U6r2KgdmIANbSYqunxnIKWe
	 ml2mZsTmvWBiEOaRMwTfr/wYmS3ozsCw/NFY2l2uJwt9xfCnxXKKv0v5QnhXjmMJv6PHw
	 5xCLKUhMGfvzedHaMvM7qa9GiT8mjvxf+ycWWFc/CQjsHIt1OBQjpAzNqly4C13rM2Wbc
	 GZL/caj9AITd7Uj6eLhumRHrqW6MKzeTWdKm3zrxSj2z/Q9Rg4SmZpFd47KLoXOm646KL
	 Gq2OjiiPupwhAyItmEbJ3tQszLuJ0I3mCg5uItXADNKiTmy2erzwCEhAGtrGnFT5ivQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B7C606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 09:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10B7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-499f20c7054so6002859fac.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 01:32:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117538; x=1796722338;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dq+ID7FAtdcljZ4POSlCeUgAZFqcMYg/JPsUedQ4tyI=;
        b=uIEAul4MqjRPiF5nqebcFYOHlNdo1vkCNnvPwl/O/XFr8Tz2NvcOM9J4ZI8xt1fCCr
         1COvKa6URlElOiu6M7lE7NMnmiYLmI55MZ9pxQIMf2b/trCLThOp31g9AsqpOYROJf+i
         JEE5FP9kuh4ofX5cBhdqSKWohEJQAFxwzYs6BPORiR+AxOmGNzl0yNawx3czx3RlY77X
         9paqIYWJhLvvVq7ZJLY5BR9FOkq4IufE2Rv41+U5X8bjyCYaOYbruGUE4N4igQdpwS7L
         sx7LMmsN5BnZaIBZPyyAFVvVPssl3+k5cN57iE9qrIDfTooEPysjmf6fVl7KggAR2Lst
         gDqw==
X-Forwarded-Encrypted: i=1; AL+hErGQW8dq/eZpTWUMEBJ2nj1QpPBY9MH+aMG4kyWpZ79XY39Q5rIIYoM1pUHZnc+wSAkxGR/iO80=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9bbSvw+stqCNhe19DBxgVQ9+UFX4sL/XMNgJ2hHlha9HtVOdD
	ryNOyA6WTjO8qELleFp4iV0BcE0eLNr/wj+7cR7dn0Unf+WprEPPFRG78MAIHj74
X-Gm-Gg: AZFdTZdUFiEY1nHhXxD6Lhl5hYwAoveiJhaILuTQICssc6zQYx+nNzTTyVMIlpwC1zL
	LTKFfHI3VdHgu1ObEY8nqaX3Kqt3ADrsFrXTwh1zxYJOARJ/HbLKP/8TVChksesGfEtl12Q2WVF
	JfUAbo7S+bfVhCkIcvll0EWH6EknX+C0fEVdwUglmRqyWVoKFdzOa5J4zsSv8pZh7tZcCWaH1Hl
	o2aPA+iSq6QNCum0sJTLqQjq57CziUvUQuyP1y7gd7Aj78aw8GbYypWTTYSnlwNlWRcm6/XVCJJ
	sDxx9LQThwxoM25jsUkuWpsFBl058TSzkKUWXs2H0eG2bLv5fX0HtdNkCKoRrwzE3mVG11+iGD0
	XYzw+UCYo3RQSBrxBoT647YfWMq9Ky7ok7lCQsccPzzd/dM9e66VuQeMeegzy8bqkfHNOqzWtfs
	bZN40WoT1YikUjpb7IMkhakyjFy5GKCRjPglYRDYAuNlJWWoMWOueKVYSb/oyaN6uB2Roh3XgWC
	Rwe1VLG9nKYAoOCd4sQEnldDqxoeNzH6fnUdmB8cQe2037SIxapE5b/Op3rmj1CPmzuBDUVdfpl
	GYwUNHX2xWD8WarjAbtGoalwRW0mEoYIxEnk86n1lauIGD1NS9rH1nQnTUR0JDfKtIddPiuThJz
	ct/GKPE46h6ob24HwpAbzpoT7goE8s9Q85R1uaW7U
X-Received: by 2002:a05:6870:c26e:b0:49e:45d7:f3c with SMTP id 586e51a60fabf-4bc80ec7721mr34639611fac.28.1796117538015;
        Tue, 01 Dec 2026 01:32:18 -0800 (PST)
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com. [209.85.160.54])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bd3008160dsm33992973fac.16.2026.12.01.01.32.16
        for <netdev@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:32:17 -0800 (PST)
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-490d838b425so4867190fac.3
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 01:32:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFF01OirlqiONFObBhJubf9qm2UVG8lISQPvlH6+wRF7ZanmdcY3ZqUoSg9vbzrzFJeBHg1PEY=@vger.kernel.org
X-Received: by 2002:a05:7301:c00f:b0:387:7d6:a91e with SMTP id
 5a478bee46e88-38707d6aaecmr7246716eec.6.1796117103856; Tue, 01 Dec 2026
 01:25:03 -0800 (PST)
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
 <20261201-e1000-phylink-v1-4-21e6f1c816a0@telaak.dev> <692d8ade-7578-4c76-98f0-8329d4226500@bootlin.com>
In-Reply-To: <692d8ade-7578-4c76-98f0-8329d4226500@bootlin.com>
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 1 Dec 2026 04:24:52 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ7jNYQzHjQZAD9EQdrJPOnXPs-w_sXbnAYSZNuDmg6_Qg@mail.gmail.com>
X-Gm-Features: Aa3M54piLGfsUZiVGYRGgG0UxIZPAp_tFvd7hj2a3w5ycBdf4GzlYmKfipy463w
Message-ID: <CAPY4CJ7jNYQzHjQZAD9EQdrJPOnXPs-w_sXbnAYSZNuDmg6_Qg@mail.gmail.com>
Subject: Re: [PATCH iwl-next 4/4] e1000: disable EEE on a CE4100 PHY under phylink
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
> I haven't looked too much into that part yet, but this seems like a shortcoming
> in phylink itself. Can you look into why phylink behaves this way, and
> if there's no justification, maybe address this in phylink ?

I looked, and it is on purpose. When phylink gained EEE management in
03abf2a7c654 ("net: phylink: add EEE management"), it kept the old
behavior for MACs without the LPI operations, since those may still
handle EEE themselves and pass get_eee/set_eee straight to the PHY.
Disabling EEE in the PHY would break them. The same commit describes
providing the operations with no LPI capabilities as the way for a MAC
to say it has no EEE, which is what this patch does.

Thanks,
Joseph
