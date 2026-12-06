Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598554;
	b=bAvLprsp8KeE8uwm/oJYPrxc8rRXmORpTQRVB1ZuxBIrnW4WAAVtcKz7d7fgN7cSG4s7
	 As83gu4U5QOa8cqVA5jkcAfm2Yss+OlWRY3e3C0cXLaER1WXk7V9Fd8Jm9eAO7FGhRRvp
	 8FQK9Rmsyicp7tGkP7C5LFOGNu9fqCvcLES5Y3juPb5R2d8bgpZtaGYoZBkC/SSC/UVrL
	 qF3hZXkJnzMPEdHfUSg2NRbvHQNKEMR20k8wT71xvWcK+1kKdbIKzreA8G1V6rfJbpnns
	 /THmtfa479Y4BweOSlrtVP+SuiOQ18OTrMu6luDIcabHC5z0pJSJgNEQqkheVFHvG8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Jc5O7xs++9kWO71skZ5EoaiRI4lmjcybcOtp2nZXZGM=;
	b=X17gTtNh2BYuwiT+XQSWGi9p9vitJHHchGO3gVTsX0lYvdgiCAxZCRX/cQN7nKh8Lthh
	 Cg3nYdzJKIeFmUiN6QS9GDzQExwIHXugx7jbeoqGwzc6sEuXtc6jVaX7e0oxyJC4lrGyz
	 ov5LCJyQ7AFfLVsB33zUYqmGUrlMdQKEyTKHchvNQNeSvxykZUa9SLjq+bIYm0dUXy7Mw
	 laer3/VzNhLvBdXc/Xsf1yAKSQdWJtCZ/gpyVXCCOdYPDsBdo6G01ncOUseCN2AKXi06D
	 gRZQiiLBJTYVH93c+jZiQj6q6FuM3FNB2R00p2qku8y1LcPejlK1Rp4fl3de+Aj0Xxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PLr6tlgf;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2349606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 23:09:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2349606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PLr6tlgf
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5336a72359so190714866b.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 15:09:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598552; x=1797203352; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jc5O7xs++9kWO71skZ5EoaiRI4lmjcybcOtp2nZXZGM=;
        b=PLr6tlgfWXJH2qAod3e/Ra07TKoMWw7ioCOz7IXgPheWLjs19iOItJJslt/Fo0Gm/g
         y99WJRnMFa3iw4N4vzuDPaSSWrCk8dLrApS1Typ4EkTLifHJkG4HWsLgSsnf9XnrCDGx
         +keox2GAMsXDzLx07PLFmH2ZmAy8pohU8KiM1YrnWwF+Sa62KJ6OaY8BPehns/Ptu3+N
         HJjrdlYSwqj5oSKM9MoYK5OkR/jMFCAqqkellShT6shRchpBcQ1rG5vWzpBggSOtiqQj
         iY2s4dpwQFJn5/r8w0LMUkvqx5UG3PyUjqLlv4tmYTqOGnYbIpRJ1/ayetqtpeo3Prda
         /Log==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598552; x=1797203352;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jc5O7xs++9kWO71skZ5EoaiRI4lmjcybcOtp2nZXZGM=;
        b=Ft6vjN+hC2pzloGdBw8Pdq8r1/CV0HCL1JSwDWVyPcaq5qQ1/dOemWb6wsSBvm8FYk
         59nX/ZEI9UIdYlfKAfMGvbI7dQSA6aPuoLWGUemPtxT6W7GngvRg5aixFLn6VQjdH0CD
         oC0s+bExhuqzjWozm2Z32U5Asu5yc9MqGpDyUv3f9MVaMGK4DHBUm0m8koexKrq1ZE2C
         pEsIy+aOrYGY7bOUjt/2dPstEp9FRdNUjZjhX9Qd1znjh3P4LBZXmPPCverN91r14XGj
         zMoySFNcJALIR9DF2GMZaAM5Yz2odJiRusc6QYUTzJ3Ftm3f9KWjltHMqWeO0uHRHUTD
         zIrA==
X-Forwarded-Encrypted: i=1; AL+hErEg/DTCVNSEDLELDxnjduztazShEgdcJ048r3Hqqo3yXmo9LR7isD4dLeU9NDUAAQ17Fktt/Zo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+z4tO5RICYK1bGufyXTz2bPKMB4RSiGXw+U2QRFDuCtjArO2f
	uxhv/937P23stsDF7MN3Bj+08q9552s7Aw2ONd5JBuqBFnkOA1LWGOLWFDO9lv3RvMAkQAgFwch
	TAGCcRCce
X-Gm-Gg: AZFdTZc0E73nEJV0mJeTKpC8U0C2ejuNWmZTHDSSNdY0HqBQc8+HmCzWchG2Ger8Eg/
	hJnPVQaIEiC5eQFSm6A0X42JLmMdS32oc0mFxUGSJw5F9Y6+uyP5Na+Ymx2rKjKXJEDfrnj2pZB
	EaGIazX2J/QW7PsdJ/teiEpznhhO3heU7LOfW6D3RiBUt04D2vY7jPhW0WGXOtOSuO07f7Lffh3
	RyTZTTmt/v8W3GdqFVaEUIWvbI4u2VWwCzy3NP///Nd9UyE7/i5R8Z0VawrsANhFGe0ApMajbBM
	lj4NOXAoWUZ9d6H3Mc3FYwt/sOob09N6cIlRhKtM51H+H7RnbQAAocAUdORS8CAcJqRgeuXU5CY
	IM3kcK+cuR+Nek/s2s1A2bFMjhjBVIrE0W4lduu+uZa0hYWnFXrrESXXQidh27xbWmEy9FH2icD
	sJC+5ZGzyR3IYOhOVtBlxZjSmxCzJIGeio675wKyukiIz7KJ6T3hYKPEz4v9MFm5wklVNi1yp6w
	9Jmyh/Iu284QHpX8JDvAlEk3Cd4GdvoaFe2iQ+TEnpWZAOaN7XXoBIAYBllAAiZ4Q7RuJr+9l4Q
	z417xCNunA3FFE27TABHeuZaZtosmKDB5VAMD0rqA6eDFPwvjtSfhRUPOw0N3QVmXazaDkHqfjt
	hhM50i8OwP2VcN0PVheJDe+ZX2DnuLy+/r0UXrQCqSz1ScQmylTZ2t5+aPujElPHuI+MFPW2JXY
	TPC5N0T0b2CvBoZ1pu6vrZFi+f+fnqZE+KlaGYdkZeZjE9FU7ZNvTAIsXdmHEyWnFiidwAktydi
	jZ3RN1V4hrJO+w5ch9dRcxVFEPy4Bl0f15OBVrWa41NXDFoib9qN1z7SlEt4edz6nPNjLi2ZWzs
	GJcD5av5u30O4/EGi3oXzB65wbw/T1XtKbZBDNhAA6gcvt0AhmmbfrVHvZ7p0zyd
X-Received: by 2002:a17:907:94ce:b0:c29:f5d8:9c82 with SMTP id a640c23a62f3a-c52626ccc15mr566668366b.49.1796598552128;
        Sun, 06 Dec 2026 15:09:12 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b825csm369043966b.43.2026.12.06.15.09.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:09:11 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: olteanv@gmail.com
Cc: andrew@lunn.ch,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	alvin.sipraga@analog.com,
	sdf.kernel@gmail.com,
	linusw@kernel.org,
	florian.fainelli@broadcom.com,
	f.fainelli@gmail.com,
	paweldembicki@gmail.com,
	tobias@waldekranz.com,
	daniel@makrotopia.org,
	linux@armlinux.org.uk,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 0/7] net: dsa: bridge numbers across switches
Date: Mon,  7 Dec 2026 00:09:10 +0100
Message-ID: <20261206230910.647001-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axWZAlNxFFH4Vko6@skbuf>
References: <20261206100504.1409651-1-julius@bairaktaris.de> <axWZAlNxFFH4Vko6@skbuf>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Sun, Dec 06, 2026 at 07:19:57PM +0200, Vladimir Oltean wrote:
> What problem are you really trying to solve here? What made you write
> these patches?

While working with an LLM on a tag_8021q tagger for qca8k in OpenWrt,
I had it review the bridge number code that tag_8021q relies on, and
that review and the ones of v1 and v2 flagged these. I reproduced them
with dsa_loop in QEMU.

Julius
