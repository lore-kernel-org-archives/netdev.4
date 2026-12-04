Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416304;
	b=SVizAjoXiNG/RlNSAfAQjaF9iTA6RCHUHF03jw3phat4547zXWLPzS7JELGCt+V2pVnr
	 fUoRUe/0JTJWXFYxo1c/0BSKtHYO4Jaj/I8rUnkfHMpcohm5/fV7mXp5JXG6g//oqWp5U
	 C4kQB336VhFMl4hhPg4E6ODsgJiEE3HB9m8FXKLUwBQziH5OYGrhncNwrrHgPtmU0fuvv
	 KfW0n6rpzrWBVm+mAA6WXdAzUxnwPfSsaX1ePy7ZIzBWjGC+02csTsTHVvJqS3w04bcAw
	 +XumphF5dRsfafTAEoyBLmTvloRS8AVQALdBhMkOJpPCgokbc7Iwbe26wD0eYNtDfZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eN9Eu33tHbl72Au28EywwghKCNJzBbTJPDzFU42wBZo=;
	b=G4WXVWEc4Tu7wSajYSGo74ARAew0ftsEG2I0topNNsqmMRoeW2RZ4ALgQ+Amyb3tuyty
	 JTd84mbSWqX++bDGhc6Yb0kM5vKIbQTJJ1pq/UDYFWoHUlJ5PbJ8Zv3EC34LD8z+1FapA
	 IVXBqCu98BtxbrLH32DTL7OawmH2tcOXc7NotRUHstKFKWwcWLJchSF/bpTJi+EEHwGNz
	 x3FBcV6ZUBvsWaCxEqEeo5u2WIrohtTJZMNLgkXN7gXic/4XLU3KRf/QiUUnJuYUpQPkk
	 tT7EsiHlDXfxKFWIMq2UiFyrVgCNxUmguffW92bwR3X6tJo7osYRq07RAf3Wf1tD1qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=eWpWASVu;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3632606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 20:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3632606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=eWpWASVu
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8633b750a12so624134a34.2
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 12:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1796416302; x=1797021102; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eN9Eu33tHbl72Au28EywwghKCNJzBbTJPDzFU42wBZo=;
        b=eWpWASVuAseN7ZaD97WS1LRpvUIT4jVYCp99AFptAj1Y5tlIyjAprkeyKBCtHdFTGa
         N/+3BMZUketuP8ACoQUrIGOvceAVAC07tvgfhKl/icafafdi0fyEes5bwj3UMZxnfc3p
         /qNNt0Q4wA5RBNF5bi3YgkBYU7wI18X5Adolc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796416302; x=1797021102;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eN9Eu33tHbl72Au28EywwghKCNJzBbTJPDzFU42wBZo=;
        b=C+I9O/CzcJzoDNF8S1IzLkCAxyetocPpq0UaGnVC/ucrwgEX4jLAj7epaiioluxLhu
         UvuFml90AImJ9DDPHROBQKevVqayfqSvaCsalBDPW9iLe+clGcwLnE68zK6fDqAWHxy4
         fctRoD2XEz4PrJxOfv3KbE6twovkga4Lx+u+fQhqRDg9siFVvjTLJrBt1msgwkEMiRil
         Pw5oRMAxOUwK9tQmqpYirclmNbvJruA80x14Urk79t9FT5ZsrKE1JMRFpkKsSwHp+IoX
         dxeI0vHlcxRwRK/HiwBB6GAv0Va+569jikT+ExZOwm9UPqOEFWV6cat5ch9H9fwKpbyE
         JyRw==
X-Forwarded-Encrypted: i=1; AL+hErE0DdDT0HL00VWg/8nwQ6HpTq89SImA5SLqWpYDiDKXP6C3Ug0gHOQXjcUv90awaprIOz9F+TQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8v9dg4+vM/P12LLcwTCqc13jBNAG+eRnOxHiUXnWv/GOjrY98L
	lnJrKcCsNfaIP3PsPSOKGuewzhELo8HT5wtP3IDtl8ZvUSs2QhIQtJMVCzR+4jCzIA==
X-Gm-Gg: AZFdTZc9yqllVJQAi4VTOrxI8Za47/uvif5VgdDBeDe3YfCdyJ2z91AlhdXzGrYdepW
	8vkcYQ/b+k+Xw+Ai7ZZAnF5lvzrCNTe6PJpa+cDWiVnd+3w/6UPoZEXqsh4SpB6YIuRVOe0TGhO
	MsSv1RqIfZ4xXriOeOvqPk1D/acJCLmi9JCwemxcz+7iGjSDsmoY0+Rc9Hb/w9eNw/pNSuUwWCr
	P6TB1c3+9yaP+SXmHp0Moriwb0boKEeYhqH9kVoJOhWcPuqVOVgh3tjXp1bIrGNdSor541PBYpt
	z+p7ZxC6warbfWq88fWExj+6AbTCB0+flzr76es3P7l2XeFbooRufPFb6cbJcBgQb0ScGpsVeuZ
	32l6SSqtEG5l8dtcmozY6O6L24jg+2jCDMLKOqPdNLOHc5fAwalHfMasiE5mvWfBDpF90aDw713
	5fS1S21uxEpglodxlM6z1VrbdU+0wcEhjBU8grsAkGAKOhGVNJKdpHSs42E7rpD/3CcvNtIKRir
	LMRk3ESQ/Fg5O9VXX1IhbaT+MuG7IhyMalAcb8gq1JlApqKbNMj0OPi6EpvEoHyqYIuGZTYrJ/e
	g5eXhGJoml9ZziwF3Xa7ds4Iqg==
X-Received: by 2002:a05:6830:230b:b0:862:c3b7:c2b0 with SMTP id 46e09a7af769-863f898c267mr4087737a34.9.1796416301957;
        Fri, 04 Dec 2026 12:31:41 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.googlemail.com with ESMTPSA id 46e09a7af769-863f815f24dsm3124220a34.3.2026.12.04.12.31.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 12:31:41 -0800 (PST)
Message-ID: <10a2087e-71bd-4601-8587-514d4736217d@ieee.org>
Date: Fri, 4 Dec 2026 14:31:40 -0600
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2 1/3] dt-bindings: net: qcom,ipa: add
 qcom,sc8180x-ipa compatible
To: robertijtsma@gmail.com, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Alex Elder <elder@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail.com>
 <20261126-qcom-ipa-sc8180x-v2-1-89eba621da95@gmail.com>
Content-Language: en-US
From: Alex Elder <elder@ieee.org>
In-Reply-To: <20261126-qcom-ipa-sc8180x-v2-1-89eba621da95@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 2:14 AM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Document the Qualcomm SC8180X (IPA v4.1) compatible string in the
> Qualcomm IPA binding.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>

Looks good.

Reviewed-by: Alex Elder <elder@riscstar.com>

(Looking at these patches now...)


> ---
>   Documentation/devicetree/bindings/net/qcom,ipa.yaml | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/Documentation/devicetree/bindings/net/qcom,ipa.yaml b/Documentation/devicetree/bindings/net/qcom,ipa.yaml
> index 38e3830512feb375572c8801e06fbb97c33d9d89..99e5464dc47e53514dc8012ecd06654789ef6019 100644
> --- a/Documentation/devicetree/bindings/net/qcom,ipa.yaml
> +++ b/Documentation/devicetree/bindings/net/qcom,ipa.yaml
> @@ -48,6 +48,7 @@ properties:
>             - qcom,msm8998-ipa
>             - qcom,sc7180-ipa
>             - qcom,sc7280-ipa
> +          - qcom,sc8180x-ipa
>             - qcom,sdm845-ipa
>             - qcom,sdx55-ipa
>             - qcom,sdx65-ipa
> 

