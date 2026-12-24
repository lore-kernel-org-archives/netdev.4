Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111700;
	b=gYW/2VFB9Njiw2cScpB1DexhFf05OUuOgeLp/3xEvOr4w2KNWalUiRMJpcT3kkHLTQRQ
	 hFRr3qpPzQqu9fKlINKK5/akvobwl5jrwNT6g/clLO2DKP/iUCtc8mwZ9hDRDKbdAh4dM
	 Z+cq+CeDSJ63IQaTDGTi+0w1kuZ/CCcxBr8O/ce2TfJ1JTr8DuByb8vsiBPqBuoAL3HvR
	 yzsAenLSou4c4ZvfW1CSw9FO1qBX6eVhQuEp4vMcM5IwB9hTZcl5WrpXieaU4QgwABf+3
	 Rw1hY9cCQlvAJyKKfoyvyLICePz2lSzq4mWlzMLebmjbHnnmoq4i+q4sfZiEGKDUDgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Y3zHPdRkLjmptpcsaGt19/K6Wci4kGgLOaiXZx0NLdA=;
	b=MQWy8MTxMB+Ss6nrgjkZtZFu+hQzG9DLrydAu8kDo6if9/+9+brllVyvJn2or6jEcxJR
	 3sAFb8qdH3mzgc2DD1KTxnrRuOTtl0g0W68dHHZV1X/oWTi5SvpWQ+WbnOrgKJOQLENIy
	 7MYQ5HeFdeBD0zjNh33MgqQF7BfOhK8E+aGzQUxM1p9z0xjtex2K2iszaBw4SLrYrb2DT
	 mlMgq1iEN0CrdPrSyuXng1fOzZndogZgMg3dZ55gg8ZI95zxz6oqRG++OrCRNcpuHU9An
	 L8RbEYxdr5W3KI72qtqk9NrSkEV6VDm7305QDkrfcHydnHBnFft5w/cupuH3hVgrzNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=leyihnfg;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126A3606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 11:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 126A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=leyihnfg
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38af265f23cso5464794eec.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 03:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798111699; x=1798716499; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y3zHPdRkLjmptpcsaGt19/K6Wci4kGgLOaiXZx0NLdA=;
        b=leyihnfgU4A5nMO1whB6qWwb6169uEZarUgH0fhs22LewnPGwBmc1RLdooPdLixtmA
         oUgo7L+V3oCCCFdpjDmDgHW8dXuNekXAXAofjxoSpm95HIu/T4f1u3aJzKwanJdKNMc2
         uXSohDQbTDacJcwp+K8ESEGn8UxrU/1+Ubk8Qsjuwid4JHuphk0r2iP0TPrRu6jKYIxD
         +fj/YgeQEi2iflJbYKIs+Zcz+F6dZkniDlt6iSvIGBuzSr5RqkNFM3jZnl8zxQwJ9QYg
         8+U2Q/G4Xq2NBPuEkkVEaIL/xTx5dIdDPtnn4kfLwC3nMS9iujyTRyZuzTcs78wS2xc8
         cVQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798111699; x=1798716499;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y3zHPdRkLjmptpcsaGt19/K6Wci4kGgLOaiXZx0NLdA=;
        b=rIOsbGcjiT4IAv8P2BZdZGpCmzdt7DY1qgYlG6ri8T9+AxLXB3jIM5IE9bkFlSaKV4
         lvRTJwOY2jas710cvsdZwf9HPfZLd//6tPoujuP0nQNES+KN2eF7l6wBNFLalSFgIrxU
         oIgUadCVPNfpc44HiShbx5Ui5BoWXw5FZSJhQ4jwrgHAw1odkTvVAHR6L5ZA1lPBiHU4
         bfUoqLrzcaVR0ar+UShRc15vcy+fWO0SPfxB2+ACx9upBBi6EVuH1KzB6odMxnT7MTHK
         osz8k5W0rBt3m+rnaDJINpevcC7KfLwakZcF4KIBVllFwtxM9retDxviJg/yIwN2w4fd
         kyaw==
X-Forwarded-Encrypted: i=1; AL+hErGZ72PcMeYT5Z5hPkJsOudtMaYniEJa6Ns8Y73gowVmLu9MiL9ahMAMUgyP9X38OZ14ZVZN5OQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGE1p4p1RLyGPIojABXrIk2sp9cVmVp6aARzG0+FAzIrAOeku6C
	WqcORFazIwbE6RyGMA3YS0xqzxfZ4UPvUv6GvS87y6e3KDXxZp0oIMNh
X-Gm-Gg: AZFdTZfe2OwCmYfbQzIIqGiEGRhjVm2IQDeF0bE4O+JrX8gSAS2zDdYvXclGIzlhN8Y
	kV2L2zXtv+zXiPFjIFfTEwsR18kf0Cniov9+amEiWm2twauTO/cwinONbRivAFA5a2RPOjuroFH
	bytuMM3oR12LaFaGCBr/kIaYQVw3rUKS3WFiRBrLyvfpkQLLiIXqiTc9MPSNbaNBicMIGa1Car1
	baFZVZpQFGwwMIMg+cJ4wAwU7eGCsl8Hzw6uXG/CgqopZQZW0g8beBWYXSYt9YsSBY5Mv8/7M5v
	gBNCABQ4htXubngCW/u3lZokX3qfhIfxf/gi7Mlg6A1T9dOp6eXv3LEn0VE70Iy3e59RVmFe0bv
	ThKVfI7I3KHG3fVB20otPBYZYgR7Mc1Ut4HTtuy2xyugPOZpuL4uTJlo328CxDk06KHsYGcR3i/
	rNACNIorkhQYojEFW19Kzed+BgZx3jVAOrBd4EVgK2Z3edAjefCQrL12C1jAdk7MJ2ZdyzqpQuu
	qON3OGlqBhtW0+FjbYWOv6hW6HUrD2sAwApTdiKkOrfVqHlHCKTziBBVrvzBFC0NqFo5ErR7Geb
	fuWuusRs6gXUgp7W3uX7KMRKTV0TktclBfOdOcL1lk/0+d3TwlMdXd4nrbM59Z6g2dcpDXje4hi
	FJSzwmoI=
X-Received: by 2002:a05:7300:8c2c:b0:387:52b8:e54f with SMTP id 5a478bee46e88-38b182d1f26mr11576938eec.10.1798111699161;
        Thu, 24 Dec 2026 03:28:19 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm52379625eec.19.2026.12.24.03.28.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:28:18 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: andrew@lunn.ch
Cc: olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, vadim.fedorenko@linux.dev,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net v2] net: dsa: sja1105: reset the PTP clock before
 registering it
Date: Thu, 24 Dec 2026 11:28:14 +0000
Message-ID: <179811169418.3889237.16363408043039675333@gmail.com>
In-Reply-To: <f108f758-e243-4eb8-8bd2-4005c0f25ef4@lunn.ch>
References: <f108f758-e243-4eb8-8bd2-4005c0f25ef4@lunn.ch>
Content-Type: text/plain; charset="utf-8"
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

On Thu, Dec 24, 2026 at 11:46:37AM +0100, Andrew Lunn wrote:
> Is there a real world reason this one SPI transaction would fail, when
> everything else so far has been successful? I assume this is not the
> first SPI transaction?
>
> In practise this never happens? Correct?

Yes. It is not the first SPI transaction: the static config has
already been uploaded over SPI by then.

> Please drop the fixed tag, and submit for net-next during the next
> cycle.

Sure. I will drop the Fixes tag and send v3 for net-next.

Thanks,
Alex
